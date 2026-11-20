# Problem statement: LIONG People Graph (Ontology 101)

LIONG Energy (Texas Teaching Example) is a fictional integrated energy enterprise used throughout this repository to design and test an enterprise People Graph with synthetic data. This teaching scenario adapts the repository's core problem from [LIONG-001](../../../LIONG_Design_Document_Package/LIONG-001_Problem_Statement_and_Simulation_Charter.md) into a compact case you can load and query in 30 minutes.

## The business problem

Employee records sit across separate systems. An HR system tracks business units, sites, reporting lines, and roles. A skills portal stores self-reported or system-supplied skill claims. A learning system logs completed courses. Project and turnaround documents capture real work contributions. Promotion nominations and panel reviews live in separate forms and notes.

Because those records are disconnected, managers and HR reviewers struggle to answer two routine questions with traceable proof:

1. For a promotion nomination, which target-role requirements apply, what documented work evidence supports each requirement, and which requirements still lack a human assessment?
2. For career growth and internal redeployment, which employees across business units hold relevant skills backed by real work evidence rather than an unverified claim or a completed course alone?

A dashboard or flat spreadsheet can count nominations or list training completions. It cannot trace how a person, a role requirement, a skill hierarchy, a work artifact, and a human assessment connect, and it hides what is missing.

## Guardrails that the model must enforce

The ontology encodes four rules directly from [LIONG-001](../../../LIONG_Design_Document_Package/LIONG-001_Problem_Statement_and_Simulation_Charter.md) and [LIONG-003](../../../LIONG_Design_Document_Package/LIONG-003_Use_Cases_and_MVP_Requirements.md):

1. A nomination is a proposal, not proof that an employee is ready for promotion.
2. A supplied skill claim stays separate from an inferred skill and from a human assessment.
3. Completing a training course shows learning exposure and never establishes proven skill competence on its own.
4. Every inferred skill and every promotion assessment must trace back to documented work evidence and remain an aid for human review, never an automated personnel decision.

## The four-employee teaching case

To test these rules without overwhelming the session, the teaching knowledge graph models four synthetic LIONG employees across two business units (Refining and Manufacturing, Maintenance and Reliability) and two sites (Houston Refining Complex, Baytown Gas Processing Center).

| Employee | Role, unit, and site | Records in the synthetic data | Question this case tests |
| --- | --- | --- | --- |
| Alice Carter | Senior Process Engineer, Refining and Manufacturing, Houston Refining Complex | Holds a `HAZOP Facilitation` skill claim, contributed to the Houston Turnaround Safety Review, is nominated for `Lead Process Engineer`, and has a promotion assessment for `Process Safety` | Can the graph infer `Process Safety` from `HAZOP Facilitation` plus work evidence, and expose that `Asset Reliability` is still unassessed on her nomination? |
| David Brooks | Process Operations Manager, Refining and Manufacturing, Houston Refining Complex | Typed as a `Line Manager`, nominated Alice, and wrote her `Process Safety` assessment | Can the W3C ontology infer automatically that David is both a person and an auditable agent, whereas Neo4j requires explicit labels? |
| Chris Miller | Process Engineer, Refining and Manufacturing, Houston Refining Complex | Completed the `Process Safety Basics` course with no work evidence or assessment | Does the skills-inference query exclude Chris so a course completion is never mistaken for proven competence? |
| Hannah Reed | Reliability Engineer, Maintenance and Reliability, Baytown Gas Processing Center | Holds a `Root Cause Analysis` skill claim and contributed to the Baytown Compressor Reliability Study | Can skills inference surface Hannah across business units as a candidate for `Asset Reliability`? |

## What this simplified case leaves out

Production LIONG ([LIONG-006](../../../LIONG_Design_Document_Package/LIONG-006_People_Ontology_and_Canonical_Domain_Model.md)) separates evaluation criteria from role skills, tracks valid and availability time intervals across multiple review cycles, enforces field-level access controls, and stores durable datasets in isolated Cloudflare R2 buckets. This 101 build simplifies promotion assessments to evaluate target-role skills directly so one compact skill taxonomy drives both promotion calibration and skills inference inside a 30-minute walkthrough.
