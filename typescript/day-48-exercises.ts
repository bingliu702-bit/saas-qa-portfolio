
export {};

// Day 48 - TypeScript Conditions, Loops and Functions
// SaaS QA Portfolio

// TS-011: HTTP Status Code Classification

function classifyStatus(status: number): string {
    if (status >= 100 && status < 200) {
        return "Informational";
    } else if (status >= 200 && status < 300) {
        return "Success";
    } else if (status >= 300 && status < 400) {
        return "Redirection";
    } else if (status >= 400 && status < 500) {
        return "Client Error";
    } else if (status >= 500 && status < 600) {
        return "Server Error";
    } else {
        return "Unknown";
    }
}

console.log("TS-011: HTTP Status Code Classification");
console.log(classifyStatus(404));
console.log(classifyStatus(500));
console.log(classifyStatus(299));
console.log(classifyStatus(600));


// TS-012: Bug Severity Classification

function classifySeverity(score: number): string {
    if (score >= 80 && score <= 100) {
        return "Critical";
    } else if (score >= 60 && score < 80) {
        return "High";
    } else if (score >= 30 && score < 60) {
        return "Medium";
    } else if (score >= 0 && score < 30) {
        return "Low";
    } else {
        return "Invalid Score";
    }
}

console.log("\nTS-012: Bug Severity Classification");
console.log(classifySeverity(85));
console.log(classifySeverity(45));
console.log(classifySeverity(80));
console.log(classifySeverity(-1));


// TS-013: Loop Through Test Scenarios

console.log("\nTS-013: Loop Through Test Scenarios");

const scenarios = [
    "Login",
    "Register",
    "Search",
    "Add to Cart",
    "Checkout",
    "Payment",
    "Logout"
];

for (const scenario of scenarios) {
    console.log(scenario);
}


// TS-014: Count Passed and Failed Tests

console.log("\nTS-014: Count Passed and Failed Tests");

const testResults = [
    { title: "Login", isPassed: true },
    { title: "Register", isPassed: false },
    { title: "Search", isPassed: true },
    { title: "Add to Cart", isPassed: true },
    { title: "Payment", isPassed: false },
    { title: "Logout", isPassed: true }
];

let passedCount = 0;
let failedCount = 0;

for (const test of testResults) {
    if (test.isPassed === true) {
        passedCount++;
    } else {
        failedCount++;
    }
}

console.log("Total:", testResults.length);
console.log("Passed:", passedCount);
console.log("Failed:", failedCount);


// TS-015: Generate Bug Title

function generateBugTitle(
    moduleName: string,
    issue: string
): string {
    return `[${moduleName}] ${issue}`;
}

console.log("\nTS-015: Generate Bug Title");

const loginBugTitle = generateBugTitle(
    "Login",
    "Invalid password message is missing"
);

const paymentBugTitle = generateBugTitle(
    "Payment",
    "Duplicate payment occurs"
);

console.log(loginBugTitle);
console.log(paymentBugTitle);


// TS-016: Check Required Fields

function checkRequiredFields(
    username: string,
    email: string
): boolean {
    if (username !== "" && email !== "") {
        return true;
    } else {
        return false;
    }
}

console.log("\nTS-016: Check Required Fields");

console.log(checkRequiredFields(
    "Amy",
    "amy@example.com"
));

console.log(checkRequiredFields(
    "Amy",
    ""
));
