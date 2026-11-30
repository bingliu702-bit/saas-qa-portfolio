# Week 1 API Testing Summary

## 1. Project Overview

This project demonstrates fundamental REST API testing skills using Postman. It covers manual API testing, request configuration, JSON response validation, automated assertions, and collection-level test execution.

The project uses two public API services:

- JSONPlaceholder
- Postman Echo

## 2. Testing Objectives

- Understand HTTP requests and responses.
- Construct API requests using different HTTP methods.
- Validate status codes, headers, and JSON responses.
- Verify query parameters and resource identifiers.
- Design and implement automated assertions.
- Execute multiple API requests using Postman Collection Runner.
- Identify and troubleshoot request and assertion failures.

## 3. Testing Environment

| Item | Details |
| --- | --- |
| Operating System | Windows 11 |
| Testing Tool | Postman Web |
| API Services | JSONPlaceholder and Postman Echo |
| Data Format | JSON |
| Collection Format | Postman Collection v2.1 |
| Version Control | Git and GitHub |
| Execution Environment | No Environment |

## 4. Testing Scope

The collection contains 18 API requests organized into five folders.

| Folder | Requests | Automated Tests |
| --- | ---: | ---: |
| Users | 2 | 3 |
| Posts | 6 | 9 |
| Comments | 2 | 0 |
| HTTP Basics | 3 | 0 |
| Day 35 - Independent Practice | 5 | 24 |
| Total | 18 | 36 |

The HTTP methods covered are:

- GET: Retrieve and filter resources.
- POST: Create resources.
- PUT: Replace resource data.
- PATCH: Partially update resources.
- DELETE: Delete resources.

## 5. Test Design and Validation

The testing activities included:

- HTTP status code validation.
- Content-Type header validation.
- JSON Object and Array validation.
- Field value verification.
- Required field existence verification.
- Data type validation.
- Query parameter filtering.
- Empty response validation.
- Generated resource ID verification.
- Verification of updated and unchanged fields.

For filtering scenarios, all returned records were checked against the specified filter condition instead of checking only the first record.

For PATCH requests, the updated field and the remaining unchanged fields were verified against the expected response.

## 6. Day 35 Practical Test Results

| Request | Automated Tests | Result |
| --- | ---: | --- |
| B1 - GET Filter Posts | 5 | Passed |
| B2 - POST Create Post | 6 | Passed |
| B3 - PUT Replace Post | 5 | Passed |
| B4 - PATCH Update Post | 5 | Passed |
| B5 - DELETE Post | 3 | Passed |
| Total | 24 | Passed |

The requests and test scripts were completed through practical exercises, troubleshooting, corrections, and guided review.

## 7. Collection Runner Execution Results

The complete collection was executed using Postman Collection Runner.

| Metric | Result |
| --- | --- |
| Selected Requests | 18 |
| Iterations | 1 |
| Total Tests | 36 |
| Passed | 36 |
| Failed | 0 |
| Skipped | 0 |
| Execution Errors | 0 |
| Test Pass Rate | 100% |
| Total Duration | 17.088 seconds |
| Average Response Time | 386 ms |

All configured tests passed during the recorded collection run.

Nine of the eighteen requests contain automated test scripts. The remaining requests are primarily used for manual API exploration and HTTP practice.

A 100% test pass rate does not indicate complete test coverage or the absence of defects.

## 8. Troubleshooting Experience

During DELETE API testing, a 502 Bad Gateway response was encountered.

The following troubleshooting activities were performed:

1. Checked the request URL and HTTP method.
2. Reviewed the collection variable configuration.
3. Sent a GET request to check API accessibility.
4. Retried the DELETE request using the full URL.
5. Restored the collection variable and executed the request again.
6. Verified that all three associated tests passed.

The request succeeded after retrying. However, the exact root cause of the original error was not confirmed.

Other corrected issues included incorrect JSON field references, data type mismatches, JavaScript syntax errors, and incomplete test coverage.

## 9. Known Limitations

- JSONPlaceholder is a mock API. Successful POST, PUT, PATCH, and DELETE responses do not demonstrate persistent data changes.
- Authentication and authorization testing are not included in the current collection.
- Not all requests contain automated assertions.
- Negative API testing requires further expansion.
- Response times may vary depending on network conditions.
- The recorded execution results do not represent a formal performance test.
- Independent test design and script development skills are still being improved.

## 10. Project Deliverables

- [Postman Collection](./month-2-api-practice.postman_collection.json)
- [Collection Guide](./collection-guide.md)
- [API Test Scenarios](./scenarios/)
- [Postman Assertion Notes](./postman-assertions-notes.md)
- [Collection Runner Results](../evidence/day35-api/collection-run-results.png)
- [Collection Runner Details](../evidence/day35-api/collection-run-details.png)

## 11. Future Improvements

- Expand negative API test scenarios.
- Increase automated assertion coverage.
- Improve independent test script development.
- Practice authentication and authorization testing.
- Develop API test data management skills.
- Integrate API testing with future automation and CI/CD workflows.

## 12. Conclusion

This project demonstrates a foundational API testing workflow, including test design, request execution, response validation, automated assertions, troubleshooting, and collection-level test execution.

The recorded collection run successfully completed all 36 configured tests without failures or execution errors.