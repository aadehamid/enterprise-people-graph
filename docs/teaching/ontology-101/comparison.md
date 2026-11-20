# W3C ontology versus Neo4j labelled property graph

This comparison focuses on behavior rather than declaring one database better. Both stores answer the same business questions while showing how the underlying mechanisms differ, and Neo4j also demonstrates a native relationship property (`claimSource`) in the Employee 360 query.

## Side-by-side comparison

| Dimension | W3C stack in GraphDB | Labelled property graph in Neo4j Community |
| --- | --- | --- |
| Core data unit | Subject, predicate, and object triples with global IRIs | Nodes with labels, directed relationships with types, and key-value properties on both |
| Standards reuse | Directly extends published standards (`foaf:`, `org:`, `skos:`, `prov:`, `rdfs:`, `owl:`) | Uses the same conceptual names as local labels and relationship types (`:Person`, `:BROADER`, `:WAS_DERIVED_FROM`) without global URIs |
| Ontology versus knowledge graph | `01-ontology.ttl` and `02-skills-taxonomy.ttl` define classes, properties, and taxonomy. `03-hr-data.ttl` populates the knowledge graph | `01-schema.cypher` defines uniqueness constraints. `02-hr-data.cypher` populates the knowledge graph |
| Class hierarchy and inference | GraphDB RDFS-Plus automatically infers `David` as `foaf:Person` and `prov:Agent` from `liong:LineManager` | No automatic superclass reasoning. `David` carries explicit `:Person:LineManager` labels |
| Attributes on relationships | Plain RDF 1.1 triples (`liong:hasSkillClaim`) cannot carry edge attributes without reification or RDF 1.2 | Native edge properties let you write `[:HAS_SKILL_CLAIM {source: "SkillsPortal"}]` directly |
| Multi-party provenance | `PromotionAssessment` and `SkillInference` are nodes linked with `prov:wasDerivedFrom` | `PromotionAssessment` and `SkillInference` stay nodes too, because one judgment connects a person, a role or skill, an assessor, and evidence |
| Skills inference | SPARQL `skos:broader+` joins work evidence. `CONSTRUCT` previews and `INSERT` materializes `SkillInference` | Cypher `[:BROADER*1..]` joins work evidence. `MERGE` materializes `:SkillInference` |
| Data validation | W3C SHACL enforces closed-world rules such as required evidence on every assessment (optional in this class) | Neo4j Community enforces uniqueness constraints. Mandatory edges and properties are checked with validation Cypher queries (property existence constraints require Neo4j Enterprise) |
| Query language | SPARQL 1.1 | Cypher |

## Not every guardrail is enforced by OWL alone

Beginners often assume the ontology enforces every business rule on its own. In practice, five separate layers divide the work:

| Layer | What it enforces in this example |
| --- | --- |
| Ontology and data model | Separates nominations, skill claims, course completions, work evidence, inferred skills, and promotion assessments |
| Inference rules | A skill claim alone is insufficient. Documented work evidence drives the inference, and the skill taxonomy connects the narrower skill to the target-role skill |
| Queries | Excludes unsupported claims and course-only records, and exposes missing assessments on Alice Carter's nomination |
| Validation rules | Requires provenance links (`prov:wasDerivedFrom` in SHACL or validation Cypher in Neo4j Community) |
| Human workflow and governance | Keeps outputs as review aids for managers and panels rather than automated personnel decisions |

## When each approach fits best

Use W3C standards and a triple store like GraphDB when shared meaning across teams or organizations matters most. Global IRIs, published vocabularies (FOAF, ORG, SKOS, PROV-O), built-in subclass reasoning, and formal SHACL validation make the ontology portable and machine-checkable.

Use a labelled property graph like Neo4j when application teams need intuitive visual exploration, fast multi-hop traversals, and native properties on relationships.

## How teams combine them

Organizations do not have to maintain two separate models by hand. A common pattern is to author and govern the canonical ontology in W3C Turtle and project the verified graph into Neo4j for application queries (for example, using Neo4j's `n10s` neosemantics plugin, which this repository tracks under [LIONG-011](../../../LIONG_Design_Document_Package/LIONG-011_Open_Source_Technology_Options_and_Reference_Stack.md)).

For lightweight agent workflows and local testing, embedded Cypher engines are also emerging. One example is Relate ([relatedb.ai](https://relatedb.ai/)), an open-source, in-process Rust property graph backed by Neo4j that speaks Cypher, stores graphs as local `.rl` files with Parquet checkpoints, and can expose MCP directly to AI agents without running a full database server.
