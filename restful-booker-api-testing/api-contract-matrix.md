# Restful Booker API Contract Matrix

## 1. Document Overview

| Item | Description |
|---|---|
| Project | Restful Booker API Testing |
| Document | API Contract Matrix |
| Version | 1.0 |
| Status | In Progress |
| Base URL | https://restful-booker.herokuapp.com |
| Primary Data Format | JSON |
| Testing Tool | Postman |

This document summarizes the API contracts, request requirements, expected responses, request dependencies, and validation criteria for the Restful Booker QA portfolio project.

Documented expectations, observed behavior, and unconfirmed business rules are distinguished throughout this project.

## 2. Reference Documentation

- Official API documentation: https://restful-booker.herokuapp.com/apidoc/index.html
- Project homepage: https://restful-booker.herokuapp.com/
- Project repository: https://github.com/mwinteringham/restful-booker

## 3. API Endpoint Matrix

| API ID | Operation | Method | Endpoint | Expected Success Status | Authentication |
|---|---|---|---|---|---|
| API-01 | Create Token | POST | /auth | 200 | Credentials in body |
| API-02 | Get Booking IDs | GET | /booking | 200 | Not required |
| API-03 | Get Booking Details | GET | /booking/{id} | 200 | Not required |
| API-04 | Create Booking | POST | /booking | 200 | Not required |
| API-05 | Update Booking | PUT | /booking/{id} | 200 | Required |
| API-06 | Partial Update Booking | PATCH | /booking/{id} | 200 | Required |
| API-07 | Delete Booking | DELETE | /booking/{id} | 201 | Required |
| API-08 | Health Check | GET | /ping | 201 | Not required |

The expected success status codes are based on the project documentation reviewed during contract analysis. Unexecuted operations remain subject to runtime verification.

The project uses Cookie-based Token authentication for protected operations. Other supported authentication methods are outside the primary test workflow.

## 4. Request Specification Matrix

| API ID | Path Parameters | Query Parameters | Request Body |
|---|---|---|---|
| API-01 | None | None | username, password |
| API-02 | None | firstname, lastname, checkin, checkout (optional) | None |
| API-03 | id | None | None |
| API-04 | None | None | Booking object |
| API-05 | id | None | Complete booking object |
| API-06 | id | None | Selected booking fields |
| API-07 | id | None | None |
| API-08 | None | None | None |

### 4.1 Request Headers

| Header | Value | Usage |
|---|---|---|
| Content-Type | application/json | Requests containing JSON bodies |
| Accept | application/json | Requests expecting JSON responses |
| Cookie | token={{authToken}} | Protected PUT, PATCH, and DELETE operations |

### 4.2 Authentication Request Fields

| Field | JSON Type | Description |
|---|---|---|
| username | String | Public test account username |
| password | String | Public test account password |

### 4.3 Booking Data Model

| Field | JSON Type | Description |
|---|---|---|
| firstname | String | Guest's first name |
| lastname | String | Guest's last name |
| totalprice | Number | Total booking price |
| depositpaid | Boolean | Deposit payment status |
| bookingdates | Object | Booking date information |
| bookingdates.checkin | String | Check-in date |
| bookingdates.checkout | String | Check-out date |
| additionalneeds | String | Additional booking requirements |

The baseline create and full-update test payloads include all listed booking fields.

Date values are represented as strings using the YYYY-MM-DD format in the documented examples.

The current read-only validation treats additionalneeds as conditional. Its required-field behavior must be reviewed before strict contract enforcement.

Business constraints such as allowed price ranges, name lengths, and date relationships require further confirmation.

## 5. Response Specification Matrix

| API ID | Response Structure | Key Response Data |
|---|---|---|
| API-01 | JSON Object | token on successful authentication |
| API-02 | JSON Array | Objects containing bookingid |
| API-03 | JSON Object | Booking details |
| API-04 | JSON Object | bookingid and nested booking object |
| API-05 | JSON Object | Updated booking details |
| API-06 | JSON Object | Updated booking details |
| API-07 | Success response | Deletion confirmation |
| API-08 | Success response | Service availability indication |

### 5.1 Response Field Paths

| Operation | Target Data | JSON Path |
|---|---|---|
| Create Token | Authentication token | data.token |
| Get Booking IDs | First booking ID | data[0].bookingid |
| Get Booking Details | Guest first name | data.firstname |
| Get Booking Details | Total price | data.totalprice |
| Get Booking Details | Check-in date | data.bookingdates.checkin |
| Create Booking | Generated booking ID | data.bookingid |
| Create Booking | Total price | data.booking.totalprice |
| Update Booking | Updated total price | data.totalprice |
| Partial Update Booking | Updated total price | data.totalprice |

The Create Booking response contains a nested booking object, while the Get Booking Details response exposes booking fields directly.

Array elements must not be accessed by index without confirming that the required elements exist.

## 6. Dynamic Variables and Request Dependencies

| Variable | Data Source | Usage |
|---|---|---|
| baseUrl | Collection configuration | All requests |
| authToken | Create Token response | Protected write operations |
| bookingId | Create Booking response | Operations on a test-created booking |

### 6.1 Planned Booking Lifecycle

1. Generate a valid authentication token.
2. Create a new booking with synthetic test data.
3. Extract and store the generated booking ID.
4. Retrieve the booking and verify its data.
5. Perform a full update and verify the updated data.
6. Perform a partial update and verify changed and unchanged fields.
7. Delete the test-created booking.
8. Attempt to retrieve the deleted booking and verify the expected result.

Token extraction and booking ID extraction must be validated before their values are used by dependent requests.

Failed setup operations must not cause subsequent requests to modify unrelated records.

Only bookings created by the test workflow may be updated or deleted.

## 7. Validation Matrix

| API ID | Primary Validation Criteria |
|---|---|
| API-01 | Expected status, response format, token existence, type, and non-empty value |
| API-02 | Expected status, array structure, integer booking IDs, uniqueness, and filtering behavior |
| API-03 | Expected status, object structure, required fields, data types, and nested date fields |
| API-04 | Expected status, generated booking ID, returned booking data, and subsequent retrieval |
| API-05 | Expected status, complete updated data, and subsequent retrieval |
| API-06 | Expected status, modified field values, unchanged fields, and subsequent retrieval |
| API-07 | Expected status and subsequent confirmation that the target booking is unavailable |
| API-08 | Expected health-check response |

Field existence, data type, specific field values, and business rules represent different validation layers.

Successful structural validation alone does not establish full business correctness.

## 8. Negative and Exceptional Behavior

| Scenario | Expected or Observed Behavior | Basis |
|---|---|---|
| Invalid authentication credentials | 200 with reason "Bad credentials" and no token | Observed |
| Name filter with no matching records | 200 with an empty array | Observed for the tested input |
| Get unavailable booking ID | 404 Not Found | Observed |
| Protected operation without valid authentication | Expected rejection; 403 indicated by reviewed implementation | Pending execution |
| Get deleted booking | Expected 404 | Pending execution |
| Missing required booking fields | To be investigated | Unconfirmed |
| Invalid booking field types | To be investigated | Unconfirmed |
| Invalid date values | To be investigated | Unconfirmed |
| Invalid price values | To be investigated | Unconfirmed |

Unexpected behavior must be investigated against the documented contract and established business requirements before being classified as a confirmed defect.

## 9. Test Request Traceability

| Request ID | Related API | Test Objective | Latest Individual Result |
|---|---|---|---|
| RB-001 | API-01 | Valid credentials and token extraction | 3/3 Passed |
| RB-002 | API-01 | Invalid credentials and test isolation | 4/4 Passed |
| RB-003 | API-02 | Retrieve all booking IDs and validate structure and uniqueness | 5/5 Passed |
| RB-004 | API-02 | Filter bookings by name and validate response structure | 5/5 Passed |
| RB-005 | API-03 | Retrieve booking details and validate fields and types | 9/9 Passed |

Five requests and 26 retained automated test items have passed in their respective individual executions.

Temporary assertions for known matching records and empty filtering results were also executed successfully during exploratory testing.

These results do not represent a completed collection-level regression run.

## 10. Risks and Coverage Gaps

| Risk or Coverage Gap | Required Follow-up |
|---|---|
| Public environment resets | Prepare fresh test data and execute dependent operations together |
| Hardcoded booking IDs | Replace fixed IDs with dynamically generated IDs |
| Incomplete filtering correctness validation | Verify returned records against established filter criteria |
| Incomplete filtering completeness validation | Use controlled test data and confirm expected records are returned |
| Token validity | Verify the extracted token through protected operations |
| Booking field constraints | Confirm documented and business-level requirements |
| Date validity | Extend validation beyond string data types |
| Booking persistence | Verify observable data state using subsequent GET requests |
| Additional needs field requirement | Confirm required or optional behavior |
| Unexecuted CRUD operations | Complete the planned booking lifecycle |
| Collection-level regression | Execute and document the complete test workflow |

## 11. Test Environment Limitations

Restful Booker is a shared public demonstration environment.

Booking records may become unavailable or change between separate requests.

Previous successful responses do not guarantee that the same records remain available in future executions.

The tester does not have direct database access. Cross-request validation provides evidence of observable API behavior rather than direct proof of database integrity.

Environment-related failures must be distinguished from confirmed functional defects.

## 12. Document Maintenance

This contract matrix will be updated as further testing is completed.

Any changes to expected behavior, confirmed requirements, test coverage, and observed API responses must be reflected in the relevant test documentation and automated assertions.

Unverified assumptions must not be presented as confirmed API requirements or completed test results.