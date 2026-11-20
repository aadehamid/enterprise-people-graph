// =============================================================================
// LIONG Ontology 101 — Cypher Queries (Paste One Block at a Time in Neo4j Browser)
// =============================================================================

// === QUERY 1: Explicit multi-labels (contrast with GraphDB RDFS inference) ===
// Tip: Run `MATCH (n) RETURN n` right after this to show the full visual graph.
MATCH (p:Person)
RETURN p.id AS id, p.name AS name, labels(p) AS labels
ORDER BY name;


// === QUERY 2: Skills inference via [:BROADER*1..] + WorkEvidence (read-only) ===
// Returns Amaka (Process Safety, Refining) and Fatima (Asset Reliability,
// Maintenance — cross-unit match). Excludes Chidi (course completion only).
MATCH (role:Role {id: "role-lead-pe"})-[:REQUIRES_SKILL]->(targetSkill:Skill)
MATCH (narrower:Skill)-[:BROADER*1..]->(targetSkill)
MATCH (person:Person)-[:CONTRIBUTED_TO]->(ev:WorkEvidence)-[:DEMONSTRATES_SKILL]->(narrower)
MATCH (person)-[:MEMBER_OF]->(unit:OrganizationalUnit)
RETURN person.name       AS employee,
       unit.name         AS unit,
       targetSkill.name  AS inferredSkill,
       narrower.name     AS narrowerSkill,
       ev.title          AS evidence
ORDER BY employee;


// === QUERY 3: Materialize SkillInference nodes with provenance (mirrors SPARQL 3B) ===
MATCH (role:Role {id: "role-lead-pe"})-[:REQUIRES_SKILL]->(targetSkill:Skill)
MATCH (narrower:Skill)-[:BROADER*1..]->(targetSkill)
MATCH (person:Person)-[:CONTRIBUTED_TO]->(ev:WorkEvidence)-[:DEMONSTRATES_SKILL]->(narrower)
MERGE (inference:SkillInference {id: "infer-" + person.id + "-" + targetSkill.id})
SET inference.inferenceBasis = "SKOS-style BROADER hierarchy plus WorkEvidence"
MERGE (inference)-[:FOR_PERSON]->(person)
MERGE (inference)-[:INFERS_SKILL]->(targetSkill)
MERGE (inference)-[:WAS_DERIVED_FROM]->(ev)
RETURN inference.id AS inferenceId,
       person.name AS employee,
       targetSkill.name AS inferredSkill,
       ev.title AS derivedFrom
ORDER BY employee;


// === QUERY 4: Promotion calibration — trace evidence and expose missing skill ===
// Returns the exact same two rows as SPARQL Query 4.
MATCH (nom:Nomination)-[:FOR_PERSON]->(candidate:Person)
MATCH (nom)-[:TARGET_ROLE]->(role:Role)-[:REQUIRES_SKILL]->(skill:Skill)
OPTIONAL MATCH (assess:PromotionAssessment)-[:FOR_NOMINATION]->(nom)
WHERE (assess)-[:EVALUATES_SKILL]->(skill)
OPTIONAL MATCH (assess)-[:WAS_ASSOCIATED_WITH]->(assessor:Person)
OPTIONAL MATCH (assess)-[:WAS_DERIVED_FROM]->(ev:WorkEvidence)
RETURN candidate.name AS candidate,
       role.name      AS targetRole,
       skill.name     AS requiredSkill,
       assessor.name  AS assessor,
       ev.title       AS evidence
ORDER BY requiredSkill;


// === QUERY 5 (Optional): Validation check mirroring the optional SHACL rule ===
// Neo4j Community Edition enforces uniqueness constraints, not mandatory edges.
// Teams pair it with validation queries like this one.
MATCH (a:PromotionAssessment)
WHERE NOT EXISTS { (a)-[:WAS_DERIVED_FROM]->(:WorkEvidence) }
RETURN a.id AS invalidAssessment,
       "PromotionAssessment is missing a WAS_DERIVED_FROM WorkEvidence link" AS reason;
