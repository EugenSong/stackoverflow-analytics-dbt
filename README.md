# Stack Overflow Analytics — dbt + BigQuery

A multi-layer dbt project modeling Stack Overflow public data (23M+ rows) 
on Google BigQuery across staging, intermediate, and mart layers.

## Project Structure

```
models/
├── staging/        # 1:1 with source tables, light cleaning and renaming
├── intermediate/   # joins and business logic
└── marts/          # final consumption layer, materialized as tables
```

## Models

**Staging**
- `stg_questions` — cleaned questions from posts_questions source
- `stg_users` — cleaned users
- `stg_votes` — cleaned votes
- `stg_comments` — cleaned comments

**Intermediate**
- `int_question_votes` — vote aggregates per question (upvotes, downvotes)
- `int_question_comments` — comment counts and avg score per question

**Marts**
- `mart_question_engagement` — full engagement picture per question: 
votes, comments, author info, score, and view count

## Tech Stack
- dbt Core 1.11
- Google BigQuery
- Source: bigquery-public-data.stackoverflow public dataset

## Key Features
- `source()` and `ref()` abstractions for dependency management and lineage
- Materialization strategies: views for staging/intermediate, tables for marts
- Generic data quality tests (unique, not_null) with severity configuration
- Auto-generated lineage documentation via `dbt docs generate`

## Lineage Graph
![Lineage](lineage.png)

## Setup
1. Install dbt-bigquery: `pip install dbt-bigquery`
2. Configure `~/.dbt/profiles.yml` with your GCP project and dataset
3. Authenticate: `gcloud auth application-default login`
4. Run: `dbt run`
5. Test: `dbt test`
6. Docs: `dbt docs generate && dbt docs serve`