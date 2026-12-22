# Data Consistency Checklist

## 1. Objective

Verify that UI, API responses, and database records are consistent with defined business requirements.

## 2. Validation Checklist

### User Information

- [ ] Verify the user ID.
- [ ] Compare username and email across all available layers.
- [ ] Verify account status.
- [ ] Confirm that updated information is correctly persisted.

### Order Information

- [ ] Verify the order ID and user ID.
- [ ] Compare order amounts.
- [ ] Compare order and payment statuses.
- [ ] Verify that expected order records exist.

### Roles and Permissions

- [ ] Verify the user's assigned role.
- [ ] Verify that authorized users can access permitted resources.
- [ ] Verify that unauthorized users are denied access.
- [ ] Confirm that restricted data is not exposed through API responses.

### Data Integrity

- [ ] Check for duplicate records.
- [ ] Check for missing records.
- [ ] Check for missing required fields.
- [ ] Verify relationships between users and orders.

## 3. Investigation Checklist

- [ ] Confirm the test environment and record ID.
- [ ] Confirm expected business rules.
- [ ] Check field mappings and allowed synchronization delays.
- [ ] Compare expected and actual results.
- [ ] Identify the layer that requires further investigation.
- [ ] Record evidence and potential business risks.

## 4. SQL Practice Coverage

| Test ID | Objective | Execution Result |
|---|---|---|
| SQL-016 | Verify user information | Passed |
| SQL-017 | Verify order information | Passed |
| SQL-018 | Verify simulated role mapping | Passed |
| SQL-019 | Detect duplicate email values | Passed |
| SQL-020 | Detect missing order records | Passed |

## 5. Testing Limitations

SQL queries were executed in a SQLite practice environment. UI and API responses were simulated for cross-layer analysis. User role assignments and selected abnormal records were simulated without modifying the original database records.

The SQL execution results do not establish that a live application's UI, API, or access controls are defect-free.

Final SQL sample rerun validation is pending.

## 6. Key Principles

- Data consistency does not guarantee data correctness.
- HTTP 200 does not guarantee business success.
- Correct role data does not guarantee correct authorization.
- A successful SQL query does not guarantee complete test coverage.
- Test results must be supported by evidence and business requirements.