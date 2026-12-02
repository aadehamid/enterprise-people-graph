# LIONG People Graph — Consolidated Reference Register

| Document control | Value |
| --- | --- |
| Document ID | LIONG-REF-001 |
| Version | 0.4 |
| Date | 2026-11-08 |
| Status | Expansion reference draft for review |
| Evidence boundary | Earlier links carried forward; rows added 2026-11-08 describe public standards, registries, and papers without artifact import or license clearance |

## 1. How to use this register

This register consolidates sources already cited in the design package. A URL is a discovery reference, not a pinned artifact or reuse clearance. Consult LIONG-005/006/007 for artifact terms and mappings, and LIONG-011 for component gates. Store selected immutable packages, license evidence, digests, imports, attribution and mapping versions in R2.

## 2. Ontologies and linked vocabularies

| Reference | Brief description | LIONG use | Approved assessment direction |
| --- | --- | --- | --- |
| [PSDO](https://www.ebi.ac.uk/ols4/ontologies/psdo) | Performance summary and feedback-display concepts | Describe performance communication and displays; retain core LIONG assessments and decisions | Selective supporting reuse; exact release/license closure open |
| [ORG](https://www.w3.org/TR/vocab-org/) | Organizational structure, posts, roles, sites, and membership | Map business units, positions, and dated organizational context | Assess for MVP |
| [CTDL-ASN](https://credreg.net/ctdlasn/terms) | Competency frameworks, competencies, rubrics, criteria, and levels | Describe target-level expectations and evaluation rubrics | Assess for MVP |
| [Web Annotation](https://www.w3.org/TR/annotation-model/) | Associations between an annotation body and a resource or selected passage | Link reviewer comments and assessments to exact evidence passages | Assess for MVP |
| [SEPIO](https://www.ebi.ac.uk/ols4/ontologies/sepio) | Scientific claims, evidence lines, supporting information, methods, and agents | Pilot claim-to-evidence links in one promotion dossier | Bounded pilot; cross-domain fit open |
| [PROV-O](https://www.w3.org/TR/prov-o/) | Entities, activities, agents, and provenance relationships | Trace assessment authorship, source versions, derivation, and revisions | Existing alignment; make mappings explicit |
| [OWL-Time](https://www.w3.org/TR/owl-time/) | Temporal instants, intervals, and their relationships | Represent assignment and review periods | Assess a small subset |
| [ESCO](https://esco.ec.europa.eu/en/use-esco) | Linked occupations and skill concepts with relationships | Candidate role-skill mapping for the bounded skills pilot | Existing source assessment; release gate open |
| [NICE Framework](https://niccs.cisa.gov/tools/nice-framework) | Cybersecurity work roles, tasks, knowledge, and skills | Candidate subset for relevant digital roles | New assessment; release and reuse gate open |
| [Department of Labor taxonomy](https://www.dol.gov/agencies/odg/taxonomy) | Plain-language dataset descriptions and keywords | Example for source-data discovery, not employee skills | New assessment; exact file terms open |
| [SKOS](https://www.w3.org/TR/skos-reference/) | Concept schemes, labels, semantic relations, and mappings | Maintain controlled terms and reviewed reference mappings | Existing alignment |
| [CTDL](https://www.credreg.com/ctdl/handbook) | Credentials, assessment offerings, learning opportunities, and pathways | Describe later learning and career options | Later scope |
| [ODRL](https://www.w3.org/TR/odrl-model/) | Permissions, prohibitions, duties, and constraints | Express evidence-use policies after access rules are defined | Deferred; enforcement remains in application |
| [SSSOM](https://mapping-commons.github.io/sssom/) | Tabular standard for sharing ontology mappings with provenance | Exchange and cross-check the reviewed term and role-skill mappings | Assess for MVP; format candidate for OI-13 |
| [ISO 25964-1/2](https://www.iso.org/standard/53657.html) | International thesaurus standards: term selection, structure, and inter-vocabulary mapping practice | Method reference for taxonomy construction and crosswalk work | Method reference; no import |
| [ANSI/NISO Z39.19 (R2010)](https://niso.org/publications/ansiniso-z3919-2005-r2010) | Guidelines for constructing monolingual controlled vocabularies | Method reference for the skills-vocabulary construction | Method reference; no import |
| [SKOS-Thes](https://www.dublincore.org/specifications/skos-thes/ns) | ISO 25964 thesaurus features expressed as a SKOS extension | Carry thesaurus features if the skills pilot adopts a thesaurus | Assess for MVP alongside the taxonomy choice |
| [RDF 1.2 / RDF-star](https://www.w3.org/TR/rdf12-concepts/) | Triple terms: statements about statements | Compare with the record-version pattern for rating and decision provenance | Assess against LIONG-006/007; no adoption implied |
| [JSON-LD 1.1](https://www.w3.org/TR/json-ld11/) | RDF serialized as JSON | API and export serialization option | Assess for MVP |
| [DCMI Terms](https://www.dublincore.org/specifications/dublin-core/dcmi-terms/) | Dublin Core element set as an RDF vocabulary | Field and date conventions for record descriptions | Assess a small subset |
| [Skosmos](https://skosmos.org) | Browser and publishing front end for SKOS vocabularies | Vocabulary browsing interface | LIONG-014 to assess |
| [WebVOWL](https://service.tib.eu/webvowl) | Browser visualization of ontologies | Graph and ontology visualization candidate | LIONG-014 to assess |
| [BARTOC](https://bartoc.org) | Registry of 5,000+ knowledge organization systems | Discover existing vocabularies before building one | Discovery aid only |
| [Linked Open Vocabularies](https://lov.linkeddata.es) | Registry of reusable RDF vocabularies with usage statistics | Reuse check before defining new LIONG terms | Discovery aid only |
| [Linked Open Data Cloud](https://lod-cloud.net) | Diagram and dataset registry of the linked-data cloud | Locate linked datasets and their endpoints | Discovery aid only |
| [Allemang and Sequeda, ISWC 2024](https://arxiv.org/abs/2405.11706) | Study of ontologies increasing LLM question-answering accuracy over enterprise data | Design evidence for the ontology and MCP layer | Reading; no selection |
| [OG-RAG, 2024](https://arxiv.org/abs/2412.15235) | Ontology-grounded retrieval-augmented generation | Reading for LIONG-014 tool design | Reading; no selection |
| [Edge et al., Graph RAG, 2024](https://arxiv.org/abs/2404.16130) | Graph-based retrieval for query-focused summarization | Reading for LIONG-014 corpus and retrieval rationale | Reading; no selection |
| [Evidence and Conclusion Ontology (ECO)](https://obofoundry.org/ontology/eco/) | Evidence types and assertion methods that support claims; records whether a human or machine made an assertion | Type the evidence behind assessments and dossier claims, including assessor kind | Assess for MVP; cross-domain biological-curation origin; CC0 confirmed from the repository on 2026-11-08 |
| [Common Core Ontologies (CCO)](https://commoncoreontology.github.io/cco-webpage/) | BFO-grounded mid-level OWL suite; its Agent Ontology covers persons, organizations, and roles | Pattern source for employee, organization, position, and role semantics | Assess patterns only; artifact license and repository location gate open |
| [Core-O](http://purl.org/coreo) | Competence reference ontology with an OWL artifact (FOIS 2024) | Candidate base for the competency layer the skills pilot maps into | Assess; artifact license and maintenance-stability gates open |
| [LRMI](https://www.dublincore.org/about/lrmi/) | Learning-resource metadata vocabulary extending schema.org | Describe courses and learning resources alongside CTDL credentials | Assess for MVP; publisher terms to verify |
| [FOAF](https://xmlns.com/foaf/spec/) | Lightweight person and agent vocabulary | Person identity and agent relations at the graph margin | Assess for MVP |
| [ResumeRDF](http://rdfs.org/resume-rdf/) | CV and employment-record vocabulary (DERI Galway) | Reference for employment-term modeling; not an adoption candidate | Patterns reference only; stale (2002-2006) |

PSDO upstream and registry license declarations differ in the existing assessment. Resolve the selected immutable release and dependency terms before import or redistribution. SEPIO is a bounded scientific-evidence pilot; cross-domain suitability remains open. ODRL is deferred and does not enforce access. Public classifications do not define Nigerian employment policy or LIONG levels. Approved shortlist descriptions do not approve full imports or class equivalence.

The rows added on 2026-11-08 describe standards, registries, interface candidates, and research papers. A discovery aid or a reading row selects nothing. Method references guide practice without import. The four tool components behind SSSOM, qSKOS, Skosify, and neosemantics are assessed in LIONG-011 §7 and remain gated there.

The rows added on 2026-11-08 (second addition) record workforce-domain and evidence-typing candidates found through a web search pass. The running list of artifacts the project actually touches is LIONG-OBJ-001 (Published Ontology Registry), linked from the package index.

## 3. Existing reference links by source document

The table below deduplicates exact URLs and retains every source-document association. It includes core standards, data/license references, candidate software, optional tools and model examples, MCP specifications, and writing/project references. Listing an optional component or model does not select it. Mutable branches, model cards and specification URLs require version-specific checks at implementation.

| ID | Existing reference link | Cited in |
| --- | --- | --- |
| REF-001 | [CTDL-ASN](https://credreg.net/ctdlasn/terms) | LIONG-005, LIONG-006, LIONG-013, LIONG-014 |
| REF-002 | [R2 S3 API compatibility](https://developers.cloudflare.com/r2/api/s3/api/) | LIONG-012 |
| REF-003 | [R2 authentication](https://developers.cloudflare.com/r2/api/tokens/) | LIONG-012 |
| REF-004 | [R2 bucket locks](https://developers.cloudflare.com/r2/buckets/bucket-locks/) | LIONG-012 |
| REF-005 | [Python license](https://docs.python.org/3/license.html) | LIONG-011 |
| REF-006 | [ESCO official FAQ](https://esco.ec.europa.eu/en/about-esco/faq?page=1) | LIONG-005 |
| REF-007 | [ESCO](https://esco.ec.europa.eu/en/use-esco) | LIONG-005, LIONG-006, LIONG-013, LIONG-014 |
| REF-008 | [ESCO downloads](https://esco.ec.europa.eu/en/use-esco/download) | LIONG-005 |
| REF-009 | [ESCO API access and software license](https://esco.ec.europa.eu/en/use-esco/use-esco-services-api) | LIONG-005 |
| REF-010 | [pySHACL](https://github.com/RDFLib/pySHACL) | LIONG-011 |
| REF-011 | [RDFLib](https://github.com/RDFLib/rdflib) | LIONG-011 |
| REF-012 | [reference repository README](https://github.com/aadehamid/pearland-petroleum-corporation/blob/main/README.md) | LIONG-001 |
| REF-013 | [PPC architecture and stack](https://github.com/aadehamid/pearland-petroleum-corporation/blob/main/docs/PPC-002_Enterprise_Architecture_and_Technology_Stack.md) | LIONG-012 |
| REF-013b | [PPC ADR-0057 two-bucket R2 isolation at commit 9a72f03](https://github.com/aadehamid/pearland-petroleum-corporation/blob/9a72f030e264ddf31ea551374a3bd238f037b400/docs/adr/0057-two-bucket-r2-hidden-isolation-and-legacy-bucket-retirement.md) | LIONG-011, LIONG-012, README |
| REF-014 | [OLMo code](https://github.com/allenai/OLMo) | LIONG-011 |
| REF-015 | [Apache Jena license](https://github.com/apache/jena/blob/main/LICENSE) | LIONG-011 |
| REF-016 | [Apache Superset](https://github.com/apache/superset) | LIONG-011 |
| REF-017 | [Dagster OSS](https://github.com/dagster-io/dagster) | LIONG-011 |
| REF-018 | [DuckDB source and license](https://github.com/duckdb/duckdb) | LIONG-011 |
| REF-019 | [FastAPI](https://github.com/fastapi/fastapi) | LIONG-011 |
| REF-020 | [Frappe HR license](https://github.com/frappe/hrms/blob/develop/license.txt) | LIONG-011 |
| REF-021 | [llama.cpp license](https://github.com/ggml-org/llama.cpp/blob/master/LICENSE) | LIONG-011 |
| REF-022 | [Transformers](https://github.com/huggingface/transformers) | LIONG-011 |
| REF-023 | [Faker license](https://github.com/joke2k/faker/blob/master/LICENSE.txt) | LIONG-011 |
| REF-024 | [Keycloak](https://github.com/keycloak/keycloak) | LIONG-011 |
| REF-025 | [LangGraph library](https://github.com/langchain-ai/langgraph) | LIONG-011 |
| REF-026 | [MCP Python SDK](https://github.com/modelcontextprotocol/python-sdk) | LIONG-011 |
| REF-027 | [Moodle core](https://github.com/moodle/moodle) | LIONG-011 |
| REF-028 | [Neo4j core and edition licensing](https://github.com/neo4j/neo4j) | LIONG-011 |
| REF-029 | [NetworkX license](https://github.com/networkx/networkx/blob/main/LICENSE.txt) | LIONG-011 |
| REF-030 | [Open Policy Agent](https://github.com/open-policy-agent/opa) | LIONG-011 |
| REF-031 | [Jinja license](https://github.com/pallets/jinja/blob/main/LICENSE.txt) | LIONG-011 |
| REF-032 | [pgvector license](https://github.com/pgvector/pgvector/blob/master/LICENSE) | LIONG-011 |
| REF-033 | [Podman](https://github.com/podman-container-tools/podman) | LIONG-011 |
| REF-034 | [Pydantic license](https://github.com/pydantic/pydantic/blob/main/LICENSE) | LIONG-011 |
| REF-035 | [PyTorch](https://github.com/pytorch/pytorch) | LIONG-011 |
| REF-036 | [OLMo 2 7B Instruct model card](https://huggingface.co/allenai/OLMo-2-1124-7B-Instruct) | LIONG-011 |
| REF-037 | [MCP authorization specification](https://modelcontextprotocol.io/specification/2026-07-28/basic/authorization) | LIONG-014 |
| REF-038 | [MCP tools specification](https://modelcontextprotocol.io/specification/2026-07-28/server/tools) | LIONG-014 |
| REF-039 | [OBO Foundry registry](https://obofoundry.org/ontology/psdo.html) | LIONG-005 |
| REF-040 | [OPITO sample competence-assessment product](https://opito.com/standards-and-qualifications/industry-standards-library/drilling-rigger-competence-assessment-standard) | LIONG-005 |
| REF-041 | [OPITO oil-and-gas catalogue](https://opito.com/standards-and-qualifications/industry-standards-library/oil-and-gas) | LIONG-005 |
| REF-042 | [OPITO website terms](https://opito.com/website-terms) | LIONG-005 |
| REF-043 | [upstream OWL artifact](https://raw.githubusercontent.com/Display-Lab/psdo/master/psdo.owl) | LIONG-005 |
| REF-044 | [ASD Simplified Technical English](https://www.asd-ste100.org/index.html) | LIONG-001 |
| REF-045 | [CTDL](https://www.credreg.com/ctdl/handbook) | LIONG-005, LIONG-006 |
| REF-046 | [Performance Summary Display Ontology (PSDO)](https://www.ebi.ac.uk/ols4/ontologies/psdo) | LIONG-005, LIONG-006, LIONG-007, LIONG-011, LIONG-012, LIONG-013, LIONG-014 |
| REF-047 | [SEPIO](https://www.ebi.ac.uk/ols4/ontologies/sepio) | LIONG-005, LIONG-006, LIONG-013, LIONG-014 |
| REF-048 | [O*NET database and formats](https://www.onetcenter.org/database.html) | LIONG-005 |
| REF-049 | [O*NET database license](https://www.onetcenter.org/license_db.html) | LIONG-005 |
| REF-050 | [PostgreSQL license](https://www.postgresql.org/about/licence/) | LIONG-011 |
| REF-051 | [Web Annotation](https://www.w3.org/TR/annotation-model/) | LIONG-005, LIONG-006, LIONG-013, LIONG-014 |
| REF-052 | [ODRL](https://www.w3.org/TR/odrl-model/) | LIONG-005, LIONG-006 |
| REF-053 | [OWL-Time](https://www.w3.org/TR/owl-time/) | LIONG-005, LIONG-006, LIONG-013, LIONG-014 |
| REF-054 | [PROV-O](https://www.w3.org/TR/prov-o/) | LIONG-005, LIONG-006, LIONG-013, LIONG-014 |
| REF-055 | [S3 — SHACL](https://www.w3.org/TR/shacl/) | LIONG-006 |
| REF-056 | [SKOS](https://www.w3.org/TR/skos-reference/) | LIONG-005, LIONG-006, LIONG-013, LIONG-014 |
| REF-057 | [ORG](https://www.w3.org/TR/vocab-org/) | LIONG-005, LIONG-006, LIONG-013, LIONG-014 |
| REF-058 | [NICE Workforce Framework overview](https://niccs.cisa.gov/tools/nice-framework) | LIONG-005 |
| REF-059 | [NICE Framework: current versions](https://www.nist.gov/itl/applied-cybersecurity/nice/nice-framework-resource-center/nice-framework-current-versions) | LIONG-005 |
| REF-060 | [Department of Labor data taxonomy](https://www.dol.gov/agencies/odg/taxonomy) | LIONG-005 |
| REF-061 | [ESCO ontology](https://data.europa.eu/esco/model) | LIONG-005 |

## 4. Artifact acceptance record to complete

For each actually used artifact record owner, publisher, exact version/commit, original URL, retrieval date, digest, R2 locator, license and attribution, imported dependencies, permitted redistribution, reviewed definitions/mappings, validation result, and release dependencies. For software include edition and enabled features. For hosted services/models include terms, provider revision, data handling and capabilities.

No selected artifact pin, compatibility result, or legal clearance is invented by this register. Existing document assessments remain the source of their claims; current provider terms must be checked when a selection is made.
