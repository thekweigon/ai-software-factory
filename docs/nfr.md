# Non-functional requirements

Every NFR must be **measurable**. The architect derives checks in `scripts/check.d/` from them.

| ID | Category | Requirement | Measurement / evidence |
|---|---|---|---|
| NFR-01 | Performance | 95% of API responses < 300 ms with 50 concurrent users | load test |
| NFR-02 | Security | No known vulnerabilities with severity high/critical in dependencies | dependency scan in CI |
| NFR-03 | Accessibility | WCAG 2.2 AA for all user interfaces | automated a11y test + review |
| NFR-04 | Privacy | Personal data only for a stated purpose; deletion possible on request | review |
