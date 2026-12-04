# Restful Booker API Test Plan

## 1. Project Overview

| Item | Description |
|---|---|
| Project Name | Restful Booker API Testing |
| Document | API Test Plan |
| Version | 1.0 |
| Status | In Progress |
| Testing Type | Functional API Testing |
| Testing Tool | Postman |

Restful Booker is a public demonstration API designed for API testing practice. The project focuses on authentication, booking management, response validation, and automated functional testing.

This is a self-directed QA portfolio project using a public demonstration environment.

## 2. Objective

The objective of this project is to verify the functionality, response structure, and observable data consistency of the Restful Booker API throughout the booking lifecycle.

The testing activities aim to:

- Verify authentication with valid and invalid credentials.
- Validate booking creation, retrieval, full updates, partial updates, and deletion.
- Verify HTTP status codes and response formats against the documented API behavior.
- Validate required fields, data types, and relevant business data.
- Identify functional defects, unexpected behavior, and potential business risks.
- Build a reusable Postman collection with automated assertions.

## 3. Scope

### 3.1 In Scope

| API Operation | Method | Endpoint |
|---|---|---|
| Create Token | POST | /auth |
| Get Booking IDs | GET | /booking |
| Get Booking Details | GET | /booking/{id} |
| Create Booking | POST | /booking |
| Update Booking | PUT | /booking/{id} |
| Partial Update Booking | PATCH | /booking/{id} |
| Delete Booking | DELETE | /booking/{id} |
| Health Check | GET | /ping |

The following testing activities are included:

- Positive and negative authentication testing.
- Booking lifecycle testing.
- Query parameter and filtering validation.
- Request and response data validation.
- Required field and data type validation.
- Nested JSON object validation.
- Booking ID uniqueness checks.
- Cross-request data verification.
- Invalid input and documented boundary condition testing.
- Automated assertion execution.
- Collection-level regression testing.

### 3.2 Out of Scope

The following activities are excluded from this project:

- User interface and visual testing.
- Cross-browser compatibility testing of a user interface.
- Performance, load, and stress testing.
- Security penetration testing.
- Direct database validation.
- Production environment testing.
- Advanced role-based access control testing requiring multiple user roles.
- Infrastructure and deployment testing.

## 4. Test Environment

| Environment Item | Configuration |
|---|---|
| Operating System | Windows 11 |
| Browser | Google Chrome |
| Testing Tool | Postman Web |
| API Environment | Restful Booker Public Demo |
| Base URL | https://restful-booker.herokuapp.com |
| Request and Response Format | JSON |
| Authentication Method | Cookie-based Token Authentication |
| Version Control | Git and GitHub |

Official API Documentation:

https://restful-booker.herokuapp.com/apidoc/index.html

Collection variables:

| Variable | Purpose |
|---|---|
| baseUrl | Stores the API base URL |
| authToken | Stores the authentication token dynamically |
| bookingId | Stores the ID of a booking created by the test workflow |

The public demonstration environment is shared and may be reset periodically. Test data availability cannot be guaranteed between separate executions.

## 5. Test Approach

### 5.1 API Contract Analysis

Review the API documentation to identify supported methods, endpoints, input parameters, authentication requirements, expected status codes, and response structures.

Document unclear or inconsistent requirements separately.

### 5.2 Positive Testing

Use valid credentials and valid booking data to verify that supported API operations behave as expected.

### 5.3 Negative Testing

Use invalid credentials, missing authentication information, invalid inputs, and unavailable resources to verify error handling.

Expected outcomes must be based on documented behavior or explicitly identified assumptions.

### 5.4 Boundary Value Testing

Validate boundary conditions where business constraints are documented or otherwise established.

Unconfirmed business constraints will be treated as exploratory findings rather than confirmed defects.

### 5.5 Response Validation

Validate:

- HTTP status codes.
- Content-Type headers.
- JSON response structures.
- Required field existence.
- Data types.
- Relevant field values.
- Nested booking date structures.
- Booking ID uniqueness.

### 5.6 Cross-request Validation

Use related API requests to verify observable business outcomes.

For example:

- Create a booking and retrieve it using its returned ID.
- Update a booking and retrieve it again to verify the changes.
- Verify that fields not targeted by a partial update remain unchanged.
- Delete a test booking and verify that it can no longer be retrieved.
- Verify that known matching bookings are included in filtered results.

### 5.7 Automated Testing

Use Postman scripts to implement automated assertions and dynamic variable extraction.

Organize requests into logical folders and execute related requests in an appropriate sequence using Collection Runner.

### 5.8 Defect Investigation

Investigate unexpected results before reporting defects.

Potential causes include:

- Product defects.
- Incorrect test assertions.
- Invalid or unavailable test data.
- Request configuration errors.
- Environment-related issues.
- Unclear requirements.

## 6. Test Data Management

Test data should be synthetic and suitable for the public demonstration environment.

The planned booking lifecycle workflow will create its own test bookings and dynamically capture their generated IDs.

Existing shared booking records may be used for read-only exploratory testing.

Update and delete operations must target only records created by the test workflow.

Authentication tokens and booking IDs must be refreshed when necessary.

Sensitive credentials and active tokens must not be included in public project files or screenshots.

## 7. Risks and Mitigation

| Risk | Potential Impact | Mitigation |
|---|---|---|
| Environment reset | Previously available records may disappear | Prepare fresh test data and execute dependent requests together |
| Shared test data | Records may change unexpectedly | Use independently created test bookings for write operations |
| Stale authentication token | Protected requests may fail | Generate a fresh token when necessary |
| Hardcoded booking ID | Tests may fail when the record becomes unavailable | Extract and reuse dynamically generated booking IDs |
| Incorrect assertions | False test results or missed defects | Review assertion logic against documented expectations |
| Incomplete filtering validation | Incorrect or missing records may remain undetected | Use known matching records and additional cross-request validation |
| Unclear business rules | Expected results may be uncertain | Document assumptions and separate exploratory findings from confirmed defects |
| Public API unavailability | Testing may be temporarily blocked | Record the blockage and repeat affected tests when the environment is available |

## 8. Entry Criteria

Testing may begin when the relevant conditions are satisfied:

- API documentation is available for review.
- The target API environment is accessible.
- Valid public test credentials are available where required.
- Postman is configured correctly.
- Required collection variables are configured.
- Test scenarios and expected results have been identified.
- Required test data is available or can be created.
- The intended operations are permitted in the demonstration environment.

## 9. Exit Criteria

The test cycle may be considered complete when:

- Planned test scenarios have been executed or their execution limitations have been documented.
- Test results have been recorded accurately.
- Failed tests have been investigated and classified.
- Critical functional issues and unresolved risks have been documented.
- The core booking lifecycle has been tested.
- The Postman collection can be imported and executed with the documented configuration.
- Remaining coverage gaps and environment limitations have been identified.
- Required project documentation and deliverables have been prepared.

Completion of the test cycle does not imply that the API is defect-free.

## 10. Deliverables

The planned project deliverables include:

1. API Test Plan.
2. API Contract Matrix.
3. API Test Scenarios.
4. Postman Collection with automated assertions.
5. API Test Execution Report.
6. Defect reports, where confirmed defects are identified.
7. Relevant test evidence.
8. README with setup and execution instructions.

## 11. Current Project Status

The initial authentication and read-only API requests have been implemented and executed individually.

| Request ID | Test Scenario | Latest Reported Result |
|---|---|---|
| RB-001 | Create Token — Valid Credentials | 3/3 Passed |
| RB-002 | Create Token — Invalid Credentials | 4/4 Passed |
| RB-003 | Get All Booking IDs | 5/5 Passed |
| RB-004 | Get Booking IDs — Filter by Name | 5/5 Passed |
| RB-005 | Get Booking Details | 9/9 Passed |

Five requests and 26 retained automated test items have passed in their respective individual executions.

Additional temporary filtering assertions were also exercised during exploratory testing.

The complete booking lifecycle, dynamic booking ID management, comprehensive filtering validation, and collection-level regression testing remain planned activities.

## 12. Testing Limitations

This project is conducted against a shared public demonstration API rather than a controlled production-like environment.

The tester does not have direct database access or full control over server-side test data.

Successful API responses and assertions provide evidence of the tested behavior but do not establish complete system correctness, database integrity, or production readiness.

All final conclusions must be limited to the actual test scope and available evidence.