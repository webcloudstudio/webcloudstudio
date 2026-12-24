---
title: Drydock UAT Projects
title_sub:
eyebrow: User Acceptance Testing
subtitle:
logo: drydock_logo.png
author: Ed Barlow
studio: www.webcloudstudio.com
year: December 23, 2026
header_title: Drydock UAT Projects
copyright: Copyright © 2026 Web Cloud Studio. All rights reserved.
---

Drydock is tested on 17 known projects, each taken from a specification or a change request to a scored release. Each project is a public repository holding its specification, its grader, and the full record of every published run.

## Results

**Pass** means Drydock has built the project with that model family and the release passed. A dash means no such run is recorded.

| Group | Project | Claude | Codex |
| --- | --- | --- | --- |
| Core projects | CommonMark | Pass | Pass |
| Core projects | CsvStat | Pass | Pass |
| Core projects | DrydockStats | Pass | Pass |
| Core projects | DupFind | Pass | Pass |
| Core projects | FxRates | Pass | Pass |
| Core projects | jq | – | Pass |
| Core projects | LayersTesting | Pass | Pass |
| Core projects | Quakes | Pass | Pass |
| Core projects | ReadingList | Pass | Pass |
| Core projects | Toml | Pass | Pass |
| GitHub Spec Kit | CsvStat | – | Pass |
| GitHub Spec Kit | DupFind | – | Pass |
| GitHub Spec Kit | FxRates | Pass | – |
| GitHub Spec Kit | ReadingList | – | Pass |
| GitHub Spec Kit | WordCount | Pass | – |
| Refit | FxRates_RefitSuite | Pass | Pass |
| Refit | FxRates_RefitTest | – | Pass |

## Projects

### Core projects

Built from a written specification and supplied data, from import to release scoring.

**[CommonMark](https://webcloudstudio.github.io/drydock-example-commonmark/)** — Commonmark tests specification-only test case.  The kit consists of a text file containing CommonMark 0.31.2 Markdown to Html tests and a python self test script to score the release.  Their README provides minimal other which i have converted in instructions.md.  For drydock uat, we specify python in the TECHNOLOGY_STACK.md but this should build in any language for which you provide Rigging/ (copy the python.md format).  Run with drydock uat CommonMark.  Source Repo: github.com/commonmark/commonmark-spec.

**[CsvStat](https://webcloudstudio.github.io/drydock-example-csvstat/)** — CsvStat builds a Go CSV column profiler. The source is an original brief: infer each column's type (integer, number, date, boolean, text, empty), report rows, nulls, distinct, min, max, sum, mean, and median, and list a column's most frequent values. The supplied grader, sources/run.sh, builds ./cmd/csvstat with go build and runs 22 checks of exit code and output against five seeded random CSV files with known answers: quoted commas, null spellings, padded text, an invalid calendar date, a header-only file, and a ragged file. Standard library only, no database. Run with drydock uat CsvStat. Source Repo: none, the brief is original to this kit.

**[DrydockStats](https://webcloudstudio.github.io/drydock-example-drydockstats/)** — DrydockStats builds a Go reporter for Drydock's own LLM execution log (logs/llm.jsonl). The source is an original brief: read JSON Lines, skip malformed and duplicate records without failing, and write six CSV reports (summary, commands, targets, models, daily, failures) with Target and date filters. The supplied grader, sources/run.sh, builds ./cmd/ddkstat with go build and runs 20 checks of exit code and output against a 37-line synthetic sample with known totals. Standard library only, no database. Run with drydock uat DrydockStats. Source Repo: none, the brief is original to this kit.

**[DupFind](https://webcloudstudio.github.io/drydock-example-dupfind/)** — DupFind is the simplest Go kit and exercises go build end to end. The source is an original brief for a command-line duplicate file finder that groups regular files by size and SHA-256 digest and reports each group or a summary of reclaimable bytes. The supplied grader, sources/run.sh, builds ./cmd/dupfind with go build, creates a fixed directory tree (hidden files, a symbolic link, empty files, a path with a comma), and runs 15 checks of exit code and output. Standard library only, no database. Run with drydock uat DupFind. Source Repo: none, the brief is original to this kit.

**[FxRates](https://webcloudstudio.github.io/drydock-example-fxrates/)** — FxRates is the web-service kit and the first to exercise FastAPI. The source is an original brief for a currency rates service: a command line loads the European Central Bank euro reference rate history into SQLite, and a FastAPI JSON API serves rates by date (resolved to the latest publication on or before it), conversions between any two currencies with exact decimal rounding, and a currency's history. The supplied grader, sources/run.sh, loads real ECB files for January 2025 plus two February dates, starts the server on a free local port, and makes 35 checks of command output and HTTP status and JSON body. Run with drydock uat FxRates. Source Repo: none, the brief is original to this kit; data from the ECB euro foreign exchange reference rates.

**[jq](https://webcloudstudio.github.io/drydock-example-jq/)** — jq builds a Python interpreter for the jq language, the command-line JSON processor, from the jq manual, grammar and test suite. Flagship drydock UAT kit. ~620 conformance test conditions from the upstream jq test suite (46 excluded, reasons in exclusions.txt). Provenance: byte-for-byte upstream files from github.com/jqlang/jq at tag jq-1.8.2, SHA-256 verified in PROVENANCE.md.

**[LayersTesting](https://webcloudstudio.github.io/drydock-example-layerstesting/)** — LayersTesting exercises the language and persistence layers. The source is an original brief for a command-line cash ledger with three tables (accounts, categories, transactions) reached only through the shipped persistence library. The supplied grader, sources/run.sh, initializes a fresh database, loads 131 known rows, and runs 43 checks of exit code and output: row counts, three reports with known totals, create/read/update/delete on accounts and transactions, atomic rejected loads and transfers, the non-negative balance rule, and a final ledger reset. This build is in Python over SQLite. Run with drydock uat LayersTesting. Source Repo: none, the brief is original to this kit.

**[Quakes](https://webcloudstudio.github.io/drydock-example-quakes/)** — Quakes is the get-data-and-report kit. The source is an original brief for a Python command-line tool that downloads the USGS earthquake feed as GeoJSON and writes five CSV reports from a saved file: summary, largest events, events per day, events per region, and events within a haversine distance of a point. The supplied grader, sources/run.sh, runs 26 checks of exit code and output against a frozen real USGS snapshot of the 44 magnitude 5+ events of 2025-01-01 to 2025-01-07 (non-ASCII place names, quoted commas, the Tibet aftershock cluster). The grader never uses the network; fetch is tested against a stub. Run with drydock uat Quakes. Source Repo: none, the brief is original to this kit; data from the USGS FDSN event service.

**[ReadingList](https://webcloudstudio.github.io/drydock-example-readinglist/)** — ReadingList is the smallest kit and the only one written from scratch rather than taken from an upstream project.  It proves that a few paragraphs of plain English are enough input: the source is a short brief asking for a web application that keeps a list of books to read, and Drydock designs the schema, the routes, and the test suite itself rather than transcribing a specification.  TECHNOLOGY_STACK.md specifies Python with Flask and SQLite, but the brief names no stack, so any framework with a Rigging file builds it (copy the python.md format).  Run with drydock uat ReadingList.  Source Repo: none, the brief is original to this kit.

**[Toml](https://webcloudstudio.github.io/drydock-example-toml/)** — Toml proves that the Drydock framework, itself written in Python, drives a build in a language other than Python.  The kit consists of the TOML v1.0.0 specification as Markdown, the upstream toml-test conformance harness, and shell scripts that install it and score the decoder.  TECHNOLOGY_STACK.md specifies Go, and the build is governed by Rigging/stack/go.md; any other language works the same way once you supply its Rigging file (copy the python.md format).  It also proves staged scoring: architecture, decoder contract, and seven parser phases are each graded on their own slice of the suite before the full conformance run, and rejecting malformed input is graded as heavily as accepting valid input, so a merely permissive parser fails outright.  Run with drydock uat Toml.  Source Repo: github.com/toml-lang/toml and github.com/toml-lang/toml-test.

### GitHub Spec Kit

Built directly from a GitHub Spec Kit project, then changed through a specification edit.

**[CsvStat_speckit](https://webcloudstudio.github.io/drydock-example-csvstat-speckit/)** — CsvStat_speckit builds a Python command-line profiler for a CSV column of integers from a GitHub Spec Kit project (constitution, spec and plan). It reports rows, nulls, distinct, minimum, maximum, sum, mean and median, with the mean and median rounded half away from zero. A separate grader, never shown to the build, runs 6 checks of exit code and exact output. The kit then edits the specification to add an optional --range column, and 6 more checks confirm that the new option works and the default report is unchanged. A final refit with no edit must schedule nothing. It is a smaller version of the CsvStat kit, which is written in Go. Standard library only, no database. Run with drydock uat CsvStat_speckit. Source Repo: none, the specification is original to this kit.

**[DupFind_speckit](https://webcloudstudio.github.io/drydock-example-dupfind-speckit/)** — DupFind_speckit builds a Python command-line duplicate file finder from a GitHub Spec Kit project (constitution, spec and plan). It searches one or more directory trees, ignores symbolic links, and prints each group of byte-identical files in a fully specified order. A separate grader, never shown to the build, runs 9 checks of exit code and exact output. The kit then edits the specification to add an optional --min-size, and 7 more checks confirm that small files are skipped and the default output is unchanged. A final refit with no edit must schedule nothing. Standard library only, no database. Run with drydock uat DupFind_speckit. Source Repo: none, the specification is original to this kit.

**[FxRates_speckit](https://webcloudstudio.github.io/drydock-example-fxrates-speckit/)** — FxRates_speckit builds a Python command line that looks up euro exchange rates by date and currency in a CSV file, from a GitHub Spec Kit project that includes a task list. A separate grader, never shown to the build, runs 10 checks of exit code and exact output, including unknown currencies, missing dates and malformed files. The kit then adds a second Spec Kit feature, rate history over a date range, that depends on the first. 8 more checks confirm that history works and quotes are unchanged, and only the new feature may be built. A final refit with no edit must schedule nothing. The rates file is hand-written sample data. Standard library only, no database. Run with drydock uat FxRates_speckit. Source Repo: none, the specification is original to this kit.

**[ReadingList_speckit](https://webcloudstudio.github.io/drydock-example-readinglist-speckit/)** — ReadingList_speckit builds a Python command line that keeps a list of books to read in SQLite, from a GitHub Spec Kit project that includes a data model. It adds titles, marks them read and lists them, and entries must survive a rebuild of the application. A separate grader, never shown to the build, runs 10 checks of exit code and exact output. The kit then stores three books, edits the specification to filter the list by read status, and rebuilds. 5 more checks cover the filter, and the three stored books must come back unchanged. A final refit with no edit must schedule nothing. Standard library only. Run with drydock uat ReadingList_speckit. Source Repo: none, the specification is original to this kit.

**[WordCount_speckit](https://webcloudstudio.github.io/drydock-example-wordcount-speckit/)** — WordCount_speckit builds a Python word counter that reads standard input. It is the smallest GitHub Spec Kit project Drydock accepts: a constitution and one spec, with no plan, tasks or data model. A separate grader, never shown to the build, runs 8 checks of exit code and exact output, including non-ASCII text and invalid UTF-8. The kit then edits the specification to add a --lines mode, and 8 more checks confirm that line counting works and word counting is unchanged. A final refit with no edit must schedule nothing. Standard library only, no database. Run with drydock uat WordCount_speckit. Source Repo: none, the specification is original to this kit.

### Refit

Start from a finished FxRates build and apply changes to it.

**[FxRates_RefitSuite](https://webcloudstudio.github.io/drydock-example-fxrates-refitsuite/)** — FxRates_RefitSuite tests change management. It starts from a copy of a finished FxRates build, a currency rates service in Python with FastAPI and SQLite, and changes it in 12 phases. The phases cover a direct specification edit, change tickets, plain-text requests that Drydock must route to the right owner, two tickets that contradict each other, database changes, a batch of small changes and a request that nothing owns. After each change the kit checks which parts Drydock scheduled for rebuilding, then runs the 35 original FxRates checks plus a live check of each new behavior. The last phase changes nothing and must schedule nothing. Run with drydock uat FxRates_RefitSuite --original-run &lt;FxRates run&gt;. Source Repo: none, the kit is original.

**[FxRates_RefitTest](https://webcloudstudio.github.io/drydock-example-fxrates-refittest/)** — FxRates_RefitTest is the short change-management test. It starts from a copy of a finished FxRates build, a currency rates service in Python with FastAPI and SQLite, and applies four changes at once: a specification edit, a change ticket, a plain-text request that names no owner, and a database index. One refit and one build must deliver all four. The kit then runs the 35 original FxRates checks plus a live check of each visible change, folds the ticket into its specification, and confirms that nothing is left to build. Run with drydock uat FxRates_RefitTest --original-run &lt;FxRates run&gt;. Source Repo: none, the kit is original.

## Comparison

One row per project and model family: the latest run that passed its release. **Calls** counts LLM calls. **Repairs** counts the build calls that corrected a failed step. **Output** is output tokens. **LLM min** is time spent in LLM calls. **Story checks** are the acceptance tests of the individual stories. **Grader** is the project's own independent test, shown when the run log records a count.

| Project | Family | Stories | Calls | Repairs | Output | LLM min | Story checks | Grader |
| --- | --- | --: | --: | --: | --: | --: | --: | --: |
| CommonMark | Claude | 28 | 35 | 0 | 903K | 79 | 388/388 | – |
| CommonMark | Codex | 21 | 54 | 23 | 174K | 74 | 46/46 | – |
| CsvStat | Claude | 25 | 22 | 0 | 224K | 22 | 126/126 | 22/22 |
| CsvStat | Codex | 12 | 18 | 1 | 43K | 6 | 35/35 | 22/22 |
| DrydockStats | Claude | 20 | 21 | 0 | 213K | 20 | 91/91 | 20/20 |
| DrydockStats | Codex | 3 | 13 | 2 | 25K | 6 | 8/8 | 20/20 |
| DupFind | Claude | 12 | 11 | 0 | 109K | 11 | 45/45 | 15/15 |
| DupFind | Codex | 9 | 9 | 0 | 21K | 5 | 17/17 | 15/15 |
| FxRates | Claude | 30 | 32 | 2 | 358K | 80 | 107/107 | 35/35 |
| FxRates | Codex | 14 | 20 | 1 | 50K | 21 | 32/32 | 35/35 |
| jq | Codex | 25 | 61 | 10 | 394K | 123 | 32/32 | – |
| LayersTesting | Claude | 25 | 26 | 1 | 327K | 51 | 144/144 | 43/43 |
| LayersTesting | Codex | 16 | 36 | 6 | 131K | 30 | 42/42 | 43/43 |
| Quakes | Claude | 17 | 15 | 0 | 199K | 21 | 78/78 | 26/26 |
| Quakes | Codex | 7 | 10 | 0 | 23K | 4 | 2/2 | 26/26 |
| ReadingList | Claude | 8 | 13 | 0 | 101K | 7 | 19/19 | – |
| ReadingList | Codex | 9 | 15 | 1 | 57K | 10 | 22/22 | – |
| Toml | Claude | 10 | 18 | 0 | 252K | 19 | 29/29 | – |
| Toml | Codex | 10 | 18 | 0 | 86K | 16 | 11/18 | – |
| CsvStat_speckit | Codex | 1 | 3 | 0 | 4K | 2 | 4/4 | – |
| DupFind_speckit | Codex | 1 | 4 | 0 | 12K | 4 | 14/14 | – |
| FxRates_speckit | Claude | 4 | 7 | 0 | 75K | 6 | 36/36 | – |
| ReadingList_speckit | Codex | 3 | 10 | 3 | 26K | 10 | 19/19 | – |
| WordCount_speckit | Claude | 1 | 3 | 0 | 17K | 1 | 10/10 | – |
| FxRates_RefitSuite | Claude | 23 | 20 | 2 | 114K | 11 | 62/63 | 35/35 |
| FxRates_RefitSuite | Codex | 23 | 20 | 2 | 41K | 16 | 62/63 | 35/35 |
| FxRates_RefitTest | Codex | 16 | 4 | 0 | 12K | 5 | 28/28 | 35/35 |

These runs show what has been built. They do not rank models. Drydock versions, model versions and project revisions differ between rows, some runs used a stronger model for planning, some were resumed after a stop, and failed attempts are not counted. A release can pass with a failed or unverified story check, because the release is judged against the original requirements.

## Models

| Project | Family | Models recorded | Drydock | Run |
| --- | --- | --- | --- | --- |
| CommonMark | Claude | claude-sonnet-5-5, claude-haiku-5-5 | 0.9.0 | 20261119.215715 |
| CommonMark | Codex | gpt-6-luna, gpt-6.1-terra | 0.8.0 | 20261027.211306 |
| CsvStat | Claude | claude-haiku-5-5, claude-sonnet-5-5 | 0.8.0 | 20261025.051314 |
| CsvStat | Codex | gpt-5.6-luna | 0.2.0 | 20261023.222823 |
| CsvStat_speckit | Codex | gpt-6-luna | 0.9.0 | 20261205.030505 |
| DrydockStats | Claude | claude-haiku-5-5, claude-sonnet-5-5 | 0.8.0 | 20261026.152123 |
| DrydockStats | Codex | gpt-6-luna | 0.8.0 | 20261024.141859 |
| DupFind | Claude | claude-haiku-5-5, claude-sonnet-5-5 | 0.8.0 | 20261025.174005 |
| DupFind | Codex | gpt-6-luna | 0.8.0 | 20261024.140514 |
| DupFind_speckit | Codex | gpt-6-luna | 0.9.0 | 20261205.022219 |
| FxRates | Claude | claude-haiku-5-5, claude-sonnet-5-5 | 0.8.0 | 20261105.003933 |
| FxRates | Codex | gpt-6-luna | 0.8.0 | 20261105.034406 |
| FxRates_RefitSuite | Claude | claude-haiku-5-5 | 0.9.0 | 20261105.034406 |
| FxRates_RefitSuite | Codex | gpt-5.6-luna | 0.8.0 | 20261105.034406_b |
| FxRates_RefitTest | Codex | gpt-5.6-luna | 0.8.0 | 20261105.034406 |
| FxRates_speckit | Claude | claude-haiku-5-5 | 0.9.0 | 20261204.134718 |
| jq | Codex | gpt-6-luna, gpt-6.1-terra, gpt-5.6-luna | 0.8.0 | 20261028.145919 |
| LayersTesting | Claude | claude-haiku-5-5, claude-sonnet-5-5 | 0.8.0 | 20261027.135355 |
| LayersTesting | Codex | gpt-5.6-luna | 0.2.0 | 20261020.191708 |
| Quakes | Claude | claude-haiku-5-5, claude-sonnet-5-5 | 0.8.0 | 20261025.010423 |
| Quakes | Codex | gpt-6-luna | 0.8.0 | 20261024.065111 |
| ReadingList | Claude | claude-haiku-5-5 | 1.0.0 | 20261223.043302 |
| ReadingList | Codex | gpt-5.6-luna | 0.2.0 | 20261023.210132 |
| ReadingList_speckit | Codex | gpt-6-luna | 0.9.0 | 20261204.215621 |
| Toml | Claude | claude-haiku-5-5 | 0.9.0 | 20261121.074125 |
| Toml | Codex | gpt-5.6-luna | 0.2.0 | 20261021.013141 |
| WordCount_speckit | Claude | claude-haiku-5-5 | 0.9.0 | 20261204.214135 |
