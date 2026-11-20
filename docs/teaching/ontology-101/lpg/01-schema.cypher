// =============================================================================
// LIONG Ontology 101 — Neo4j Community Edition Schema (Constraints)
// Note: Enable "Multi statement query editor" in Neo4j Browser Settings to
// run all constraints in one paste, or run via cypher-shell.
// =============================================================================

// === BLOCK 1: Uniqueness constraints (lightweight LPG schema) ===
CREATE CONSTRAINT person_id IF NOT EXISTS
FOR (p:Person) REQUIRE p.id IS UNIQUE;

CREATE CONSTRAINT unit_id IF NOT EXISTS
FOR (u:OrganizationalUnit) REQUIRE u.id IS UNIQUE;

CREATE CONSTRAINT site_id IF NOT EXISTS
FOR (s:Site) REQUIRE s.id IS UNIQUE;

CREATE CONSTRAINT role_id IF NOT EXISTS
FOR (r:Role) REQUIRE r.id IS UNIQUE;

CREATE CONSTRAINT skill_id IF NOT EXISTS
FOR (k:Skill) REQUIRE k.id IS UNIQUE;

CREATE CONSTRAINT evidence_id IF NOT EXISTS
FOR (e:WorkEvidence) REQUIRE e.id IS UNIQUE;

CREATE CONSTRAINT course_id IF NOT EXISTS
FOR (c:CourseCompletion) REQUIRE c.id IS UNIQUE;

CREATE CONSTRAINT nomination_id IF NOT EXISTS
FOR (n:Nomination) REQUIRE n.id IS UNIQUE;

CREATE CONSTRAINT assessment_id IF NOT EXISTS
FOR (a:PromotionAssessment) REQUIRE a.id IS UNIQUE;

CREATE CONSTRAINT inference_id IF NOT EXISTS
FOR (i:SkillInference) REQUIRE i.id IS UNIQUE;
