# Ontology 101 live-demo runbook

This kit supports a 60-minute Ontology 101 class: 30 minutes of lecture followed by a 30-minute instructor-led walkthrough. Students do not install anything or type commands. You show each logical code block on screen, explain what it models, load it into GraphDB Free and Neo4j Community Edition, and run the prewritten queries together.

Read [problem-statement.md](problem-statement.md) to introduce the HR scenario, keep [GLOSSARY.md](GLOSSARY.md) handy for domain terms, and close with [comparison.md](comparison.md). To teach from a single offline browser page with one-click copy buttons, a 30-minute timer, step checkboxes, and expected result tables, open [runbook.html](runbook.html) locally in your browser.

## Before class: start GraphDB and Neo4j

Start both databases locally with Docker Compose from this directory:

```bash
cd docs/teaching/ontology-101
docker compose up -d
```

Wait about 20 seconds for both services to initialize, then open two browser tabs:

1. GraphDB Workbench at `http://127.0.0.1:7200`. Create a repository named `liong-101` (Setup -> Repositories -> Create new repository -> GraphDB Repository). Keep the default ruleset `RDFS-Plus (Optimized)` and select `liong-101` as the active repository.
2. Neo4j Browser at `http://127.0.0.1:7474`. Connect to `bolt://127.0.0.1:7687` with username `neo4j` and password `teaching-password`. Open Settings (gear icon at bottom left) and enable "Enable multi statement query editor" so Block 1 of `01-schema.cypher` runs in one paste.

## Four-stage walkthrough schedule (30 minutes)

| Minutes | Stage | Files to show and load | Key takeaway for students |
| --- | --- | --- | --- |
| 0 to 3 | Frame the problem | [problem-statement.md](problem-statement.md) | Why flat HR tables lose provenance, hide gaps, and confuse course completions with competence |
| 3 to 7 | GraphDB Stage 1: Ontology and SKOS | [01-ontology.ttl](w3c/01-ontology.ttl), [02-skills-taxonomy.ttl](w3c/02-skills-taxonomy.ttl) | Standards reuse (FOAF, ORG, SKOS, PROV-O) defines the ontology and skills hierarchy with zero employees loaded yet |
| 7 to 9 | GraphDB Stage 2: Load synthetic HR data | [03-hr-data.ttl](w3c/03-hr-data.ttl) | Injecting four employees (Houston and Baytown, Texas) turns the ontology into a knowledge graph |
| 9 to 11 | GraphDB Stage 3: Query one employee | [04-queries.sparql](w3c/04-queries.sparql) (Queries 1 and 2) | Pull Alice Carter's Employee 360 profile and expose Asset Reliability as unassessed on her promotion nomination |
| 11 to 15 | GraphDB Stage 4: Make inferences | [04-queries.sparql](w3c/04-queries.sparql) (Queries 3 to 5B), verbal mention of [05-shacl-optional.ttl](w3c/05-shacl-optional.ttl) | RDFS-Plus infers David Brooks as `foaf:Person` and `prov:Agent`. SKOS plus work evidence infers skills while excluding Chris Miller. `CONSTRUCT` previews before `INSERT` saves |
| 15 to 17 | Neo4j Stage 1: Data model constraints | [01-schema.cypher](lpg/01-schema.cypher) | Lightweight uniqueness constraints replace the formal OWL class hierarchy |
| 17 to 21 | Neo4j Stage 2: Load synthetic HR data | [02-hr-data.cypher](lpg/02-hr-data.cypher) | Explicit `:Person:LineManager` labels on David, native `{source: "SkillsPortal"}` edge property, and visual graph via `MATCH (n) RETURN n` |
| 21 to 23 | Neo4j Stage 3: Query one employee | [03-queries.cypher](lpg/03-queries.cypher) (Queries 1 and 2) | Same Employee 360 answer (plus edge source) and identical promotion gap table for Alice Carter |
| 23 to 26 | Neo4j Stage 4: Labels and skills inference | [03-queries.cypher](lpg/03-queries.cypher) (Queries 3 to 5; optional Query 6) | Explicit multi-label contrast, `[:BROADER*1..]` skills inference excluding Chris Miller, and `MERGE` materialized `:SkillInference` nodes |
| 26 to 30 | Compare and wrap up | [comparison.md](comparison.md) | When to pick W3C versus LPG, and how teams bridge both in production |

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
