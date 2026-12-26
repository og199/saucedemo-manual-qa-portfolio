# SauceDemo Manual QA & Functional Testing Portfolio

Welcome to my Quality Assurance testing repository for **[Swag Labs (SauceDemo)](https://saucedemo.com)**. This project demonstrates structured manual test case design, positive and negative scenario coverage, exploratory testing, and defect reporting.

## Skills & Concepts Demonstrated
* **Test Case Design:** Structured functional and negative test cases covering authentication, cart state management, sorting, and checkout validation.
* **Defect Reporting:** Reproducible bug reports categorized by severity and priority with clear expected vs. actual results.
* **Cross-User Exploratory Testing:** Comparative testing across `standard_user`, `locked_out_user`, and `problem_user` accounts.

## Repository Contents
* **[`test-cases.md`](./test-cases.md)** — 10 end-to-end manual test cases with pass/fail execution status.
* **[`bug-reports.md`](./bug-reports.md)** — Detailed defect reports (`BUG-001` & `BUG-002`) discovered during exploratory testing.
* [`sql-queries/ecommerce-qa-verification.sql`](./sql-queries/ecommerce-qa-verification.sql) — Backend database integrity checks (`INNER JOIN`, orphaned record detection, duplicate & order total validation).
* [`api-testing/jsonplaceholder-api.spec.js`](./api-testing/jsonplaceholder-api.spec.js) — Automated REST API test suite verifying `GET` (`200 OK`), `POST` (`201 Created`), negative `404` handling, latency (`< 1000ms`), and JSON payloads.
* [`ui-automation/saucedemo-e2e.spec.ts`](./ui-automation/saucedemo-e2e.spec.ts) — Automated end-to-end UI tests built with Playwright (valid login + cart badge verification and locked-out user negative scenario).
