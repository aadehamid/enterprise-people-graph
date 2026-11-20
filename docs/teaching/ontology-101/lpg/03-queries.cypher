// =============================================================================
// LIONG Ontology 101 — Cypher Queries (Paste One Block at a Time in Neo4j Browser)
// Ordered to match the live walkthrough and mirror w3c/04-queries.sparql:
//   Stage 3: Specific questions about one employee (Alice Carter)
//   Stage 4: Multi-label contrast and evidence-backed skills inference
//   Stage 5: Optional validation check
// =============================================================================

// === QUERY 1: Specific employee profile (Alice Carter - Employee 360) ===
// Mirrors SPARQL Query 1 and also reads the native edge property `claim.source`.
MATCH (p:Person {id: "emp-001"})-[:MEMBER_OF]->(u:OrganizationalUnit)
MATCH (p)-[:BASED_AT]->(s:Site)
MATCH (p)-[:HOLDS_ROLE]->(r:Role)
MATCH (p)-[claim:HAS_SKILL_CLAIM]->(sk:Skill)
MATCH (p)-[:CONTRIBUTED_TO]->(ev:WorkEvidence)
RETURN p.name       AS employee,
       u.name       AS unit,
       s.name       AS site,
       r.name       AS currentRole,
       sk.name      AS skillClaim,
       claim.source AS claimSource,
       ev.title     AS workEvidence;


// === QUERY 2: Specific employee promotion check (evidence and missing gap) ===
// Returns the exact same two rows as SPARQL Query 2.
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


// === QUERY 3: Inference A contrast — Explicit multi-labels in Neo4j ===
// Contrast with GraphDB Query 3: David matches :Person only because we wrote
// both :Person and :LineManager explicitly on his node.
MATCH (p:Person)
RETURN p.id AS id, p.name AS name, labels(p) AS labels
ORDER BY name;


// === QUERY 4: Inference B — Skills inference via [:BROADER*1..] + WorkEvidence ===
// Returns Alice (Process Safety, Refining) and Hannah (Asset Reliability,
// Maintenance — cross-unit match). Excludes Chris (course completion only).
MATCH (role:Role {id: "role-lead-pe"})-[:REQUIRES_SKILL]->(targetSkill:Skill)
MATCH (narrower:Skill)-[:BROADER*1..]->(targetSkill)
MATCH (person:Person)-[:CONTRIBUTED_TO]->(ev:WorkEvidence)-[:DEMONSTRATES_SKILL]->(narrower)
MATCH (person)-[:MEMBER_OF]->(unit:OrganizationalUnit)
RETURN person.name      AS employee,
       unit.name        AS unit,
       targetSkill.name AS inferredSkill,
       narrower.name    AS narrowerSkill,
       ev.title         AS evidence
ORDER BY employee;


// === QUERY 5: Materialize SkillInference nodes with provenance (mirrors SPARQL 5B) ===
MATCH (role:Role {id: "role-lead-pe"})-[:REQUIRES_SKILL]->(targetSkill:Skill)
MATCH (narrower:Skill)-[:BROADER*1..]->(targetSkill)
MATCH (person:Person)-[:CONTRIBUTED_TO]->(ev:WorkEvidence)-[:DEMONSTRATES_SKILL]->(narrower)
MERGE (inference:SkillInference {id: "infer-" + person.id + "-" + targetSkill.id})
SET inference.inferenceBasis = "SKOS-style BROADER hierarchy plus WorkEvidence"
MERGE (inference)-[:FOR_PERSON]->(person)
MERGE (inference)-[:INFERS_SKILL]->(targetSkill)
MERGE (inference)-[:WAS_DERIVED_FROM]->(ev)
RETURN inference.id     AS inferenceId,
       person.name      AS employee,
       targetSkill.name AS inferredSkill,
       ev.title         AS derivedFrom
ORDER BY employee;


// === QUERY 6 (Optional): Validation check mirroring the optional SHACL rule ===
// Neo4j Community Edition enforces uniqueness constraints, not mandatory edges.
// Teams pair it with validation queries like this one.
MATCH (a:PromotionAssessment)
WHERE NOT EXISTS { (a)-[:WAS_DERIVED_FROM]->(:WorkEvidence) }
RETURN a.id AS invalidAssessment,
       "PromotionAssessment is missing a WAS_DERIVED_FROM WorkEvidence link" AS reason;
