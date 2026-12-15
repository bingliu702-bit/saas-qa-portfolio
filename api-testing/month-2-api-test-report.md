# Restful Booker API Test Execution Report

## 1. Scope

This report summarizes the API testing activities performed on the Restful Booker API.

The tested areas include authentication, booking creation, booking retrieval, and selected negative API scenarios.

## 2. Environment

- API: Restful Booker
- Tool: Postman
- Execution: Manual API testing and Collection Runner
- Environment: Public shared test API

**Limitation:** The public test environment may reset its data periodically. This can affect test stability and data consistency.

## 3. Execution Summary

One recorded Collection Runner execution included two requests:

- RB-006 Create Booking — Passed
- RB-007 Get Created Booking — Passed

**Runner results:**
- Total automated test blocks: 2
- Passed: 2
- Failed: 0
- Errors: 0

Separately, nine negative requests were executed manually. One additional authorization scenario was designed but not executed.

The runner results do not represent the outcome of the entire API test suite.

## 4. Findings

### Finding 01: Internal Server Error with an Empty Request Body

**Test Case:** RB-NEG-008

**Endpoint:** POST /booking

**Test Input:** Empty request body

**Actual Result:**
- HTTP Status: 500 Internal Server Error
- Response Body: Internal Server Error

**Observation:**
The API returned an internal server error when the request body was empty.

**Potential Risk:**
Unexpected server errors may make it difficult for API clients to identify and correct invalid requests.

**Status:** Pending investigation

**Recommendation:**
Review the expected behavior in the API contract and investigate input validation and error handling. Reproduce the issue in a controlled environment.

### Finding 02: Invalid Date Accepted in Booking Creation

**Test Case:** RB-NEG-009

**Endpoint:** POST /booking

**Test Input:**
- checkin: "not-a-date"
- checkout: "2026-12-25"

**Actual Result:**
- HTTP Status: 200 OK
- Booking ID: 6485
- Returned checkin: "0NaN-aN-aN"

**Observation:**
The API accepted an invalid date input and returned a malformed date string.

**Potential Risk:**
Malformed dates may affect booking displays, date calculations, and downstream processing.

**Status:** Pending investigation

**Recommendation:**
Confirm the expected date validation rules, reproduce the behavior in a controlled environment, and verify whether the invalid date is persisted.

## 5. Risks and Limitations

The Restful Booker public API is a shared testing environment.

Test data may be reset or modified during execution. This can affect booking IDs, data consistency, and the reliability of multi-request CRUD tests.

PUT, PATCH, and DELETE operations were not completed as a verified end-to-end CRUD workflow.

The findings documented above are observations requiring further investigation. They have not been confirmed as product defects.

## 6. Recommendations

Based on the observed test results, the following actions are recommended:

1. **Review input validation.** Confirm the expected API behavior when required booking data is missing or invalid.

2. **Investigate unexpected server errors.** Review the internal server error observed when creating a booking with an empty request body.

3. **Verify date handling.** Investigate the malformed date returned when an invalid check-in date was submitted.

4. **Use a controlled test environment.** Execute dependent CRUD operations in an environment where test data can be managed reliably.

5. **Complete the remaining test coverage.** Perform the pending PUT, PATCH, DELETE, and authorization scenarios before making conclusions about the full CRUD workflow.

## 7. Overall Assessment

The recorded POST-to-GET automated workflow completed successfully in one Collection Runner execution.

The executed negative API tests provided evidence of authentication rejection behavior, resource-not-found handling, and two observations requiring further investigation.

However, full CRUD functionality has not been verified. The public shared environment also limits the reliability of tests that depend on persistent booking data.

**Conclusion:** The completed tests provide useful evidence for the tested scenarios, but the available results are insufficient to confirm the reliability of the entire API.