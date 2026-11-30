# Postman Collection Setup and Execution Guide

## 1. Project Overview

This collection demonstrates foundational REST API testing skills using Postman, JSONPlaceholder, and Postman Echo.

It covers manual API testing, automated assertions, collection variables, and batch test execution.

## 2. Collection Structure

| Folder | Requests | Automated Tests |
| --- | ---: | ---: |
| Users | 2 | 3 |
| Posts | 6 | 9 |
| Comments | 2 | 0 |
| HTTP Basics | 3 | 0 |
| Day 35 - Independent Practice | 5 | 24 |
| Total | 18 | 36 |

HTTP methods: GET, POST, PUT, PATCH, and DELETE.

## 3. Import the Collection

1. Download the [Postman Collection JSON file](./month-2-api-practice.postman_collection.json).
2. Open Postman Web or Postman Desktop.
3. Click Import.
4. Select the downloaded JSON file.
5. Confirm the import.
6. Verify that the collection contains five folders and eighteen requests.

No API credentials are required for the requests included in this collection.

## 4. Collection Variables

| Variable | Base URL |
| --- | --- |
| baseUrl | https://jsonplaceholder.typicode.com |
| echoBaseUrl | https://postman-echo.com |

Collection variables reduce duplicate URL configuration and improve maintainability.

Verify that both variables contain the correct values before execution.

Select No Environment for normal testing.

The QA Practice environment was created separately to demonstrate variable scope and precedence. It is not required to run this collection.

## 5. Execute Individual Requests

1. Open a request from the appropriate folder.
2. Verify the HTTP method and request URL.
3. Check query parameters, headers, and request body when applicable.
4. Click Send.
5. Review the HTTP status code and response body.
6. Review the automated test results when available.

## 6. Execute the Complete Collection

1. Open the Month 2 API Practice collection menu.
2. Select Run.
3. Select all eighteen requests.
4. Configure the Collection Runner.
5. Click Start run.
6. Review the execution results.

### Recommended Runner Configuration

| Setting | Value |
| --- | --- |
| Run Type | Functional |
| Run Method | Local |
| Environment | No Environment |
| Iterations | 1 |
| Iteration Data | None |
| Request Delay | 500 ms |
| Stop Run on Error | Disabled |
| Keep Variable Values | Disabled |

## 7. Automated Test Coverage

The configured automated tests include:

- HTTP status code validation.
- Content-Type header validation.
- JSON Object and Array validation.
- Field value verification.
- Field existence verification.
- Data type validation.
- Query parameter filtering.
- Response record count validation.
- Generated resource ID verification.
- Updated and unchanged field validation.
- Empty JSON Object validation.

Nine of the eighteen requests contain automated test scripts. The remaining requests are used for manual API exploration and HTTP practice.

## 8. Reference Execution Results

| Metric | Result |
| --- | ---: |
| Requests | 18 |
| Iterations | 1 |
| Total Tests | 36 |
| Passed | 36 |
| Failed | 0 |
| Skipped | 0 |
| Execution Errors | 0 |
| Test Pass Rate | 100% |
| Duration | 17.088 seconds |
| Average Response Time | 386 ms |

### Test Evidence

- [Collection Runner Results](../evidence/day35-api/collection-run-results.png)
- [Collection Runner Details](../evidence/day35-api/collection-run-details.png)

## 9. Troubleshooting

| Issue | Recommended Check |
| --- | --- |
| Invalid URL | Verify collection variable values. |
| Unexpected status code | Check the request configuration and API availability. |
| JSON parsing error | Inspect the response body and Content-Type header. |
| Assertion failure | Compare actual and expected values. |
| Script error | Check JavaScript syntax and field references. |
| 502 Bad Gateway | Check API accessibility and retry when appropriate. |

An assertion failure should not automatically be classified as an API defect. Request configuration, test data, and assertion logic must also be reviewed.

## 10. Known Limitations

- JSONPlaceholder is a mock API. POST, PUT, PATCH, and DELETE operations do not permanently change the underlying data.
- Postman Echo is used for HTTP request practice.
- Authentication and authorization testing are not included.
- Automated assertions do not cover all requests or possible API behaviors.
- A 100% test pass rate does not indicate complete test coverage.
- Response times may vary depending on network conditions.
- This collection is intended for functional testing practice, not formal performance testing.

## 11. Related Documentation

- [Week 1 API Testing Summary](./week-1-api-testing-summary.md)
- [API Test Scenarios](./scenarios/)
- [Postman Assertion Notes](./postman-assertions-notes.md)
- [Main Portfolio README](../README.md)