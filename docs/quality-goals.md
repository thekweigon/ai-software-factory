# Quality goals (ISO/IEC 25010)

The **top 3** steer architecture decisions; thresholds are checked in CI.

| Rank | Quality characteristic | Goal | Threshold / gate |
|---|---|---|---|
| 1 | Functional suitability | All acceptance criteria tested automatically | `trace.sh`: 0 stories without tests |
| 2 | Maintainability | Understandable, modular code | Test coverage ≥ 80%, linter without errors |
| 3 | Security | No known vulnerabilities | Dependency scan without high/critical |
| – | Usability | | |
| – | Reliability | | |
| – | Efficiency | | |
| – | Portability | | |
