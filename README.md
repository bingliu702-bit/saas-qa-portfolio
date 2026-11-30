# saas-qa-portfolio

QA testing portfolio covering manual functional testing, exploratory testing, REST API testing, bug reporting, and automated API assertions using Postman.

## Repository Structure

- `bug-reports/` - Bug reports with reproduction steps, expected results, actual results, severity, priority, and evidence.
- `test-scenarios/` - Functional, negative, and boundary test scenarios.
- `notes/` - QA concepts and daily learning notes.
- `evidence/` - Screenshots collected during testing to support test observations and results.
- `api-testing/` - REST API test scenarios, Postman collections, automated assertions, execution guides, and test reports.

## Current Focus

- Manual functional and exploratory testing
- Equivalence partitioning and boundary value analysis
- Severity and priority assessment
- Writing clear and reproducible bug reports in English
- Chrome DevTools: Elements, Console, Network, and Application
- Browser storage and session behavior testing
- Responsive layout testing using mobile, tablet, and desktop viewports

- REST API testing using Postman
- HTTP methods, status codes, headers, and JSON response validation
- Automated API assertions and collection-level test execution
- API troubleshooting and test result analysis

## Selected QA Work

### Test Scenarios

- [Decision Table Test Scenarios - Day 17](test-scenarios/day17-decision-table-scenarios.md)
- [State Transition Test Scenarios - Day 18](test-scenarios/day18-state-transition-scenarios.md)

### Bug Reports

- [BR-001: Incorrect Cart Grand Total](bug-reports/BR-001-incorrect-cart-grand-total.md)
- [BR-002: Currency Selection Crash](bug-reports/BR-002-currency-selection-crash.md)
- [BR-004: Cart Quantity Resets After Update](bug-reports/BR-004-cart-quantity-resets-after-update.md)

### Learning Reviews

- [Week 3 QA Review](notes/day20-week3-review.md)
- [Week 3 English QA Report](notes/day21-week3-english-report.md)

### Portfolio Overview

- [Manual QA Portfolio Overview](portfolio-overview.md)

## API Testing Portfolio

This project demonstrates foundational REST API testing skills using Postman, JSONPlaceholder, and Postman Echo.

### Project Highlights

- 18 API requests organized into 5 folders.
- 5 HTTP methods: GET, POST, PUT, PATCH, and DELETE.
- 36 configured automated tests.
- Reusable collection variables.
- HTTP status code and response header validation.
- JSON structure, field value, field existence, and data type validation.
- Query parameter filtering and empty response validation.
- API troubleshooting and collection-level test execution.

### Collection Runner Results

| Metric | Result |
| --- | ---: |
| API Requests | 18 |
| Automated Tests | 36 |
| Passed | 36 |
| Failed | 0 |
| Skipped | 0 |
| Execution Errors | 0 |
| Test Pass Rate | 100% |
| Duration | 17.088 seconds |
| Average Response Time | 386 ms |

Nine of the eighteen requests contain automated test scripts. The remaining requests are used for manual API exploration and HTTP practice.

### API Testing Deliverables

- [Week 1 API Testing Summary](api-testing/week-1-api-testing-summary.md)
- [Postman Collection](api-testing/month-2-api-practice.postman_collection.json)
- [Collection Setup and Execution Guide](api-testing/collection-guide.md)
- [API Test Scenarios](api-testing/scenarios/)
- [Postman Assertion Notes](api-testing/postman-assertions-notes.md)
- [Collection Runner Results](evidence/day35-api/collection-run-results.png)
- [Collection Runner Details](evidence/day35-api/collection-run-details.png)

### Known Limitations

- JSONPlaceholder is a mock API. Successful write operations do not demonstrate persistent data changes.
- Automated assertions do not cover all requests or all possible API behaviors.
- A 100% test pass rate does not indicate complete test coverage.
- Authentication, authorization, and expanded negative testing are planned for future practice.