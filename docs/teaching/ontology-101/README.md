# Ontology 101 live-demo runbook

This kit supports a 60-minute Ontology 101 class: 30 minutes of lecture followed by a 30-minute instructor-led walkthrough. Students do not install anything or type commands. You show each logical code block on screen, explain what it models, load it into GraphDB Free and Neo4j Community Edition, and run the prewritten queries together.

Read [problem-statement.md](problem-statement.md) to introduce the LIONG HR scenario, keep [GLOSSARY.md](GLOSSARY.md) handy for domain terms, and close with [comparison.md](comparison.md). To teach from a single browser page with one-click copy buttons, a 30-minute timer, and step checkboxes, open [runbook.html](runbook.html) locally in your browser.

## Before class: start GraphDB and Neo4j

Start both databases locally with Docker Compose from this directory:

```bash
cd docs/teaching/ontology-101
docker compose up -d
```

Wait about 20 seconds for both services to initialize, then open two browser tabs:

1. GraphDB Workbench at `http://127.0.0.1:7200`. Create a repository named `liong-101` (Setup -> Repositories -> Create new repository -> GraphDB Repository). Keep the default ruleset `RDFS-Plus (Optimized)` and select `liong-101` as the active repository.
2. Neo4j Browser at `http://127.0.0.1:7474`. Connect to `bolt://127.0.0.1:7687` with username `neo4j` and password `teaching-password`. Open Settings (gear icon at bottom left) and enable "Enable multi statement query editor" so Block 1 of `01-schema.cypher` runs in one paste.

## 30-minute walkthrough schedule

| Minutes | Stage | Files to show and load | Key takeaway for students |
| --- | --- | --- | --- |
| 0 to 3 | Frame the problem | [problem-statement.md](problem-statement.md) | Why flat HR tables lose provenance, hide gaps, and confuse course completions with competence |
| 3 to 9 | Build W3C ontology and knowledge graph | [01-ontology.ttl](w3c/01-ontology.ttl), [02-skills-taxonomy.ttl](w3c/02-skills-taxonomy.ttl), [03-hr-data.ttl](w3c/03-hr-data.ttl) | Standards reuse (FOAF, ORG, SKOS, PROV-O) defines the ontology. Injecting synthetic HR data turns it into a knowledge graph |
| 9 to 15 | Run W3C inference and HR queries | [04-queries.sparql](w3c/04-queries.sparql) (plus verbal mention of [05-shacl-optional.ttl](w3c/05-shacl-optional.ttl)) | RDFS-Plus infers `Tunde` as `foaf:Person` and `prov:Agent`. SKOS plus work evidence infers skills while excluding Chidi. `CONSTRUCT` previews before `INSERT` saves |
| 15 to 21 | Build Neo4j schema and knowledge graph | [01-schema.cypher](lpg/01-schema.cypher), [02-hr-data.cypher](lpg/02-hr-data.cypher) | Lightweight uniqueness constraints, explicit `:Person:LineManager` labels, native `{source: "SkillsPortal"}` edge property, and visual graph exploration |
| 21 to 26 | Run matching Cypher queries | [03-queries.cypher](lpg/03-queries.cypher) | Exact same skills inference, materialized `:SkillInference` nodes, and promotion gap from Cypher |
| 26 to 30 | Compare and wrap up | [comparison.md](comparison.md) | When to pick W3C versus LPG, and how teams bridge both in production |

## Step-by-step live demo script

### Part 1: W3C ontology and knowledge graph in GraphDB

Open GraphDB Workbench (`http://127.0.0.1:7200`) with `liong-101` selected. To load each Turtle block, go to **Import -> User data -> Import RDF text snippet**, set Format to **Turtle**, paste the block, and click **Import**.

1. Show and paste Blocks 1, 2, and 3 from [01-ontology.ttl](w3c/01-ontology.ttl). Point out that we reuse `foaf:Person`, `org:OrganizationalUnit`, `org:Site`, `org:Role`, `skos:Concept`, `prov:Entity`, `prov:Activity`, and `prov:Agent` instead of inventing them from scratch. Point out the two-hop hierarchy: `liong:LineManager` -> `foaf:Person` -> `prov:Agent`.
2. Show and paste Block 1 from [02-skills-taxonomy.ttl](w3c/02-skills-taxonomy.ttl). Explain how `skos:broader` links narrower skills (`HAZOP Facilitation`, `Root Cause Analysis`) up to parent skills (`Process Safety`, `Asset Reliability`).
3. Pause and note the milestone: right now GraphDB holds an **ontology** and a **taxonomy**, with zero employees.
4. Show and paste Blocks 1 and 2 from [03-hr-data.ttl](w3c/03-hr-data.ttl). Point out that Tunde is typed only as `liong:LineManager`, Chidi has only a `CourseCompletion`, and Amaka has a `PromotionAssessment` for `Process Safety` but not for `Asset Reliability`. Now the ontology has become a **knowledge graph**.
5. Switch to the **SPARQL** tab and run the blocks in [04-queries.sparql](w3c/04-queries.sparql) one by one:
   - Run **Query 1** with "Include inferred data in results" toggled **ON** (all four employees appear as `prov:Agent`, including Tunde). Toggle it **OFF** and re-run (zero rows return). This shows built-in RDFS-Plus reasoning live.
   - Run **Query 2** to infer target-role skills from `skos:broader+` and `WorkEvidence`. Point out that Amaka matches `Process Safety` in Refining, Fatima surfaces from Maintenance at Ogun for `Asset Reliability`, and Chidi is excluded because a course completion is not work evidence.
   - Run **Query 3A** (`CONSTRUCT`) to preview the derived `SkillInference` triples without mutating the store, then run **Query 3B** (`INSERT`) to save them into GraphDB with `prov:wasDerivedFrom` links.
   - Run **Query 4** to trace Amaka's nomination. `Process Safety` shows Tunde and the turnaround safety review, while `Asset Reliability` is blank and exposes the unassessed gap for the calibration panel.
6. Mention [05-shacl-optional.ttl](w3c/05-shacl-optional.ttl) briefly in 30 seconds: in production, SHACL adds closed-world validation rules (such as rejecting any `PromotionAssessment` that lacks `prov:wasDerivedFrom` work evidence).

### Part 2: Labelled property graph in Neo4j Community Edition

Switch to Neo4j Browser (`http://127.0.0.1:7474`).

1. Show and paste Block 1 from [01-schema.cypher](lpg/01-schema.cypher). Contrast this lightweight set of uniqueness constraints with the richer OWL and RDFS ontology in GraphDB.
2. Show and paste Blocks 1, 2, and 3 from [02-hr-data.cypher](lpg/02-hr-data.cypher) one block at a time. Call out two deliberate differences in Block 2: Tunde carries explicit `:Person:LineManager` labels because Neo4j does not infer superclasses automatically, and `[:HAS_SKILL_CLAIM {source: "SkillsPortal"}]` stores provenance directly on the relationship, which plain RDF 1.1 cannot do without reification.
3. Run `MATCH (n) RETURN n` in Neo4j Browser so students can see the connected HR knowledge graph visually.
4. Run Queries 1 through 4 from [03-queries.cypher](lpg/03-queries.cypher) one by one:
   - **Query 1** shows explicit multi-labels on Tunde.
   - **Query 2** traverses `[:BROADER*1..]` plus `WorkEvidence` and returns the exact same Amaka and Fatima matches while excluding Chidi.
   - **Query 3** materializes `:SkillInference` nodes with `[:WAS_DERIVED_FROM]` links using `MERGE`.
   - **Query 4** returns the exact same promotion gap table as SPARQL Query 4.
   - Mention **Query 5** if students ask about validation in Neo4j Community Edition (uniqueness constraints are built in, while mandatory relationships are checked with validation queries).

### Part 3: Wrap-up

Walk through [comparison.md](comparison.md) in the final four minutes.

## Reset between rehearsals and teardown after class

To reset Neo4j quickly inside Neo4j Browser without restarting Docker:

```cypher
MATCH (n) DETACH DELETE n;
```

To reset GraphDB quickly inside GraphDB Workbench, open **Setup -> Repositories**, click the clear-data icon on `liong-101`, or delete and recreate `liong-101`.

To wipe both containers and volumes completely after class:

```bash
cd docs/teaching/ontology-101
docker compose down -v
```

To delete this teaching branch once you no longer need it:

```bash
git checkout main
git branch -D teaching/ontology-101
```
