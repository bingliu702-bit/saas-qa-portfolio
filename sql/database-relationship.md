# E-commerce Database Relationship Diagram

## Database Relationships

```mermaid
erDiagram
    USERS ||--o{ ORDERS : places
    ROLES o|..o{ USERS : "has (simulated)"

    USERS {
        int user_id PK
        string username
        string email
        string status
    }

    ORDERS {
        int order_id PK
        int user_id
        decimal price
        string status
        string created_at
    }

    ROLES {
        int role_id PK
        string role_name
    }
```

## Implementation Notes

- The original users and orders tables are preserved.
- The roles table was created using controlled test data.
- User role assignments are simulated using a derived table
  and CASE WHEN.
- Physical foreign key constraints have not been verified.
- The role relationship represents a simplified test model.

## QA Validation Scenarios

1. Verify that orders are associated with the correct users.
2. Identify users without orders.
3. Detect users without valid role assignments.
4. Identify orphan orders without matching users.
5. Detect missing required fields, empty strings, and
   whitespace-only values.