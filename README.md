# Governed Analytics Agent

A natural-language-to-SQL agent for Snowflake with metadata RAG, safety guardrails,
and an MCP server interface, built on AWS.

## Problem
Business users can't query the warehouse without SQL, and ungoverned LLM-to-SQL
is unsafe: it can run expensive queries, touch restricted data, or return wrong
answers with confidence.

## Solution
An agent that retrieves relevant schema and business-metric context (RAG),
generates SQL, validates it (read-only, allow-listed tables, cost limits),
self-corrects on errors, and is exposed as an MCP server.

## Success metrics (targets)
- Execution accuracy >= 80% on a 100-question benchmark
- p95 latency < 8 s
- Cost per query < $0.02
- 100% of non-SELECT statements blocked

## Stack
AWS (S3, IAM/STS) | Snowflake | Terraform | Airflow | dbt | pgvector | LLM + LangGraph | MCP

## Status
- [x] Phase 0: setup
- [ ] Phase 1: infrastructure (Terraform)
- [ ] Phase 2: ingestion
- [ ] Phase 3: dbt transformations
- [ ] Phase 4: metadata RAG
- [ ] Phase 5: NL-to-SQL agent
- [ ] Phase 6: evaluation
- [ ] Phase 7: MCP server
- [ ] Phase 8: deployment