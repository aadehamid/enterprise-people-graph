// =============================================================================
// LIONG Ontology 101 — Inject Synthetic HR Data into Neo4j Community Edition
// Each block is a single Cypher statement so you can paste and run it directly
// in Neo4j Browser one block at a time.
// =============================================================================

// === BLOCK 1: Organization units, sites, roles, and skill hierarchy ===
CREATE
  (liong:Organization       {id: "org-liong",        name: "Lagos Integrated Oil and Gas Company (LIONG)"}),
  (refining:OrganizationalUnit    {id: "unit-refining",    name: "Refining and Manufacturing"}),
  (maintenance:OrganizationalUnit {id: "unit-maintenance", name: "Maintenance and Reliability"}),
  (lekki:Site               {id: "site-lekki",       name: "Lekki Refining Complex"}),
  (ogun:Site                {id: "site-ogun",        name: "Ogun Gas Processing Centre"}),

  (processEng:Role     {id: "role-process-eng",     name: "Process Engineer"}),
  (seniorPe:Role       {id: "role-senior-pe",       name: "Senior Process Engineer"}),
  (opsMgr:Role         {id: "role-ops-mgr",         name: "Process Operations Manager"}),
  (reliabilityEng:Role {id: "role-reliability-eng", name: "Reliability Engineer"}),
  (leadPe:Role         {id: "role-lead-pe",         name: "Lead Process Engineer"}),

  // Parent skills
  (processSafety:Skill    {id: "skill-process-safety",    name: "Process Safety"}),
  (assetReliability:Skill {id: "skill-asset-reliability", name: "Asset Reliability"}),

  // Narrower skills
  (hazop:Skill            {id: "skill-hazop",             name: "HAZOP Facilitation"}),
  (turnaroundSafety:Skill {id: "skill-turnaround-safety", name: "Turnaround Safety Planning"}),
  (rca:Skill              {id: "skill-rca",               name: "Root Cause Analysis"}),
  (fmea:Skill             {id: "skill-fmea",              name: "Failure Modes Analysis"}),

  (refining)-[:UNIT_OF]->(liong),
  (maintenance)-[:UNIT_OF]->(liong),
  (hazop)-[:BROADER]->(processSafety),
  (turnaroundSafety)-[:BROADER]->(processSafety),
  (rca)-[:BROADER]->(assetReliability),
  (fmea)-[:BROADER]->(assetReliability),
  (leadPe)-[:REQUIRES_SKILL]->(processSafety),
  (leadPe)-[:REQUIRES_SKILL]->(assetReliability);


// === BLOCK 2: Four synthetic LIONG employees, evidence, and course completion ===
// Notice two LPG contrasts:
// 1. Tunde carries explicit :Person:LineManager labels (no RDFS inference).
// 2. HAS_SKILL_CLAIM carries {source: "SkillsPortal"} directly on the edge.
MATCH
  (refining:OrganizationalUnit    {id: "unit-refining"}),
  (maintenance:OrganizationalUnit {id: "unit-maintenance"}),
  (lekki:Site                     {id: "site-lekki"}),
  (ogun:Site                      {id: "site-ogun"}),
  (processEng:Role                {id: "role-process-eng"}),
  (seniorPe:Role                  {id: "role-senior-pe"}),
  (opsMgr:Role                    {id: "role-ops-mgr"}),
  (reliabilityEng:Role            {id: "role-reliability-eng"}),
  (processSafety:Skill            {id: "skill-process-safety"}),
  (hazop:Skill                    {id: "skill-hazop"}),
  (rca:Skill                      {id: "skill-rca"})
CREATE
  (amaka:Person             {id: "emp-001", name: "Amaka Okafor"}),
  (tunde:Person:LineManager {id: "emp-002", name: "Tunde Balogun"}),
  (chidi:Person             {id: "emp-003", name: "Chidi Nwosu"}),
  (fatima:Person            {id: "emp-004", name: "Fatima Yusuf"}),

  (ev1:WorkEvidence     {id: "ev-001",     title: "Lekki Turnaround Safety Review 2025"}),
  (ev2:WorkEvidence     {id: "ev-002",     title: "Ogun Compressor Reliability Study 2025"}),
  (course1:CourseCompletion {id: "course-001", title: "Process Safety Basics"}),

  (amaka)-[:MEMBER_OF]->(refining),
  (amaka)-[:BASED_AT]->(lekki),
  (amaka)-[:HOLDS_ROLE]->(seniorPe),
  (amaka)-[:HAS_SKILL_CLAIM {source: "SkillsPortal"}]->(hazop),
  (amaka)-[:CONTRIBUTED_TO]->(ev1),
  (ev1)-[:DEMONSTRATES_SKILL]->(hazop),
  (ev1)-[:WAS_ATTRIBUTED_TO]->(amaka),

  (tunde)-[:MEMBER_OF]->(refining),
  (tunde)-[:BASED_AT]->(lekki),
  (tunde)-[:HOLDS_ROLE]->(opsMgr),

  (chidi)-[:MEMBER_OF]->(refining),
  (chidi)-[:BASED_AT]->(lekki),
  (chidi)-[:HOLDS_ROLE]->(processEng),
  (chidi)-[:COMPLETED_COURSE]->(course1),
  (course1)-[:COVERS_SKILL]->(processSafety),

  (fatima)-[:MEMBER_OF]->(maintenance),
  (fatima)-[:BASED_AT]->(ogun),
  (fatima)-[:HOLDS_ROLE]->(reliabilityEng),
  (fatima)-[:HAS_SKILL_CLAIM {source: "SkillsPortal"}]->(rca),
  (fatima)-[:CONTRIBUTED_TO]->(ev2),
  (ev2)-[:DEMONSTRATES_SKILL]->(rca),
  (ev2)-[:WAS_ATTRIBUTED_TO]->(fatima);


// === BLOCK 3: Promotion nomination and assessment (Asset Reliability left unassessed) ===
MATCH
  (amaka:Person        {id: "emp-001"}),
  (tunde:LineManager   {id: "emp-002"}),
  (leadPe:Role         {id: "role-lead-pe"}),
  (processSafety:Skill {id: "skill-process-safety"}),
  (ev1:WorkEvidence    {id: "ev-001"})
CREATE
  (nom:Nomination {id: "nom-2026-001", window: "2026-04"}),
  (assess:PromotionAssessment {id: "assess-001", assessedOn: date("2026-03-18")}),

  (nom)-[:FOR_PERSON]->(amaka),
  (nom)-[:TARGET_ROLE]->(leadPe),
  (nom)-[:NOMINATED_BY]->(tunde),

  (assess)-[:FOR_NOMINATION]->(nom),
  (assess)-[:EVALUATES_SKILL]->(processSafety),
  (assess)-[:WAS_ASSOCIATED_WITH]->(tunde),
  (assess)-[:WAS_DERIVED_FROM]->(ev1);
