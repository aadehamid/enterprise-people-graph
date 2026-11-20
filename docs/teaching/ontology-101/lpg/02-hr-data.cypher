// =============================================================================
// LIONG Ontology 101 — Inject Synthetic HR Data into Neo4j Community Edition
// Each block is a single Cypher statement so you can paste and run it directly
// in Neo4j Browser one block at a time.
// =============================================================================

// === BLOCK 1: Organization units, sites, roles, and skill hierarchy ===
CREATE
  (liong:Organization       {id: "org-liong",        name: "LIONG Energy (Texas Teaching Example)"}),
  (refining:OrganizationalUnit    {id: "unit-refining",    name: "Refining and Manufacturing"}),
  (maintenance:OrganizationalUnit {id: "unit-maintenance", name: "Maintenance and Reliability"}),
  (houston:Site               {id: "site-houston",       name: "Houston Refining Complex"}),
  (baytown:Site                {id: "site-baytown",        name: "Baytown Gas Processing Center"}),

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
// 1. David carries explicit :Person:LineManager labels (no RDFS inference).
// 2. HAS_SKILL_CLAIM carries {source: "SkillsPortal"} directly on the edge.
MATCH
  (refining:OrganizationalUnit    {id: "unit-refining"}),
  (maintenance:OrganizationalUnit {id: "unit-maintenance"}),
  (houston:Site                     {id: "site-houston"}),
  (baytown:Site                      {id: "site-baytown"}),
  (processEng:Role                {id: "role-process-eng"}),
  (seniorPe:Role                  {id: "role-senior-pe"}),
  (opsMgr:Role                    {id: "role-ops-mgr"}),
  (reliabilityEng:Role            {id: "role-reliability-eng"}),
  (processSafety:Skill            {id: "skill-process-safety"}),
  (hazop:Skill                    {id: "skill-hazop"}),
  (rca:Skill                      {id: "skill-rca"})
CREATE
  (alice:Person             {id: "emp-001", name: "Alice Carter"}),
  (david:Person:LineManager {id: "emp-002", name: "David Brooks"}),
  (chris:Person             {id: "emp-003", name: "Chris Miller"}),
  (hannah:Person            {id: "emp-004", name: "Hannah Reed"}),

  (ev1:WorkEvidence     {id: "ev-001",     title: "Houston Turnaround Safety Review 2025"}),
  (ev2:WorkEvidence     {id: "ev-002",     title: "Baytown Compressor Reliability Study 2025"}),
  (course1:CourseCompletion {id: "course-001", title: "Process Safety Basics"}),

  (alice)-[:MEMBER_OF]->(refining),
  (alice)-[:BASED_AT]->(houston),
  (alice)-[:HOLDS_ROLE]->(seniorPe),
  (alice)-[:HAS_SKILL_CLAIM {source: "SkillsPortal"}]->(hazop),
  (alice)-[:CONTRIBUTED_TO]->(ev1),
  (ev1)-[:DEMONSTRATES_SKILL]->(hazop),
  (ev1)-[:WAS_ATTRIBUTED_TO]->(alice),

  (david)-[:MEMBER_OF]->(refining),
  (david)-[:BASED_AT]->(houston),
  (david)-[:HOLDS_ROLE]->(opsMgr),

  (chris)-[:MEMBER_OF]->(refining),
  (chris)-[:BASED_AT]->(houston),
  (chris)-[:HOLDS_ROLE]->(processEng),
  (chris)-[:COMPLETED_COURSE]->(course1),
  (course1)-[:COVERS_SKILL]->(processSafety),

  (hannah)-[:MEMBER_OF]->(maintenance),
  (hannah)-[:BASED_AT]->(baytown),
  (hannah)-[:HOLDS_ROLE]->(reliabilityEng),
  (hannah)-[:HAS_SKILL_CLAIM {source: "SkillsPortal"}]->(rca),
  (hannah)-[:CONTRIBUTED_TO]->(ev2),
  (ev2)-[:DEMONSTRATES_SKILL]->(rca),
  (ev2)-[:WAS_ATTRIBUTED_TO]->(hannah);


// === BLOCK 3: Promotion nomination and assessment (Asset Reliability left unassessed) ===
MATCH
  (alice:Person        {id: "emp-001"}),
  (david:LineManager   {id: "emp-002"}),
  (leadPe:Role         {id: "role-lead-pe"}),
  (processSafety:Skill {id: "skill-process-safety"}),
  (ev1:WorkEvidence    {id: "ev-001"})
CREATE
  (nom:Nomination {id: "nom-2026-001", window: "2026-04"}),
  (assess:PromotionAssessment {id: "assess-001", assessedOn: date("2026-03-18")}),

  (nom)-[:FOR_PERSON]->(alice),
  (nom)-[:TARGET_ROLE]->(leadPe),
  (nom)-[:NOMINATED_BY]->(david),

  (assess)-[:FOR_NOMINATION]->(nom),
  (assess)-[:EVALUATES_SKILL]->(processSafety),
  (assess)-[:WAS_ASSOCIATED_WITH]->(david),
  (assess)-[:WAS_DERIVED_FROM]->(ev1);
