// Day 47 - TypeScript QA Exercises
// TS-004 to TS-010

// TS-004: Save Test Title
{
    // Input: "Verify user login"
    // Expected Output: "Verify user login"

    const testTitle: string = "Verify user login";

    console.log(testTitle);

    // Actual Output: "Verify user login"
    // Modified Output: "Verify user registration"
}

// TS-005: Save HTTP Status Code
{
    // Input: 200
    // Expected Output: 200, "number"

    const expectedStatusCode: number = 200;

    console.log(expectedStatusCode);
    console.log(typeof expectedStatusCode);

    // Actual Output: 200, "number"
    // Modified Output: 404, "number"
}

// TS-006: Verify HTTP Status Code
{
    // Input: Expected 200, Actual 200
    // Expected Output (corrected): true, "boolean"

    const expectedStatusCode: number = 200;
    const actualStatusCode: number = 200;

    const isPassed: boolean =
        actualStatusCode === expectedStatusCode;

    console.log(isPassed);
    console.log(typeof isPassed);

    // Actual Output: true, "boolean"
    // Modified Output: false, "boolean"
    // Initial prediction was incorrect.
}

// TS-007: Store Test Scenarios
{
    // Input: Four login test scenarios
    // Expected Output:
    // Valid login, Empty email, Locked account

    const testScenarios: string[] = [
        "Valid login",
        "Invalid password",
        "Empty email",
        "Locked account"
    ];

    console.log(testScenarios[0]);
    console.log(testScenarios[2]);
    console.log(testScenarios[3]);

    // Actual Output:
    // Valid login, Empty email, Locked account
    // Out-of-range index result: undefined
}

// TS-008: Read API Response Object
{
    // Input: Mock API response object
    // Expected Output: 200, "Amy", true

    const apiResponse = {
        statusCode: 200,
        body: {
            userId: 101,
            username: "Amy",
            isActive: true
        }
    };

    console.log(apiResponse.statusCode);
    console.log(apiResponse.body.username);
    console.log(apiResponse.body.isActive);

    // Actual Output: 200, "Amy", true
    // Modified Output: 200, "Amy", false
}

// TS-009: Filter Failed Test Scenarios
{
    // Input: Five test result objects
    // Expected Output: Register and Checkout

    const testResults = [
        { title: "Login", isPassed: true },
        { title: "Register", isPassed: false },
        { title: "Search", isPassed: true },
        { title: "Checkout", isPassed: false },
        { title: "Logout", isPassed: true }
    ];

    const failedTests = testResults.filter(
        test => test.isPassed === false
    );

    console.log(failedTests);

    // Actual Output:
    // Register: false
    // Checkout: false
    // Modified Output: Login, Search, Logout
}

// TS-010: Count Test Scenarios
{
    // Input: Five test result objects
    // Expected Output: 5, 3, 2

    const testResults = [
        { title: "Login", isPassed: true },
        { title: "Register", isPassed: false },
        { title: "Search", isPassed: true },
        { title: "Checkout", isPassed: false },
        { title: "Logout", isPassed: true }
    ];

    const totalTests = testResults.length;

    const passedTests = testResults.filter(
        test => test.isPassed === true
    ).length;

    const failedTests = testResults.filter(
        test => test.isPassed === false
    ).length;

    console.log(totalTests);
    console.log(passedTests);
    console.log(failedTests);

    // Actual Output: 5, 3, 2
    // Modified Output after re-run: 5, 4, 1
}