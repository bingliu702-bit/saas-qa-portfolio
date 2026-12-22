// Day 46: Basic TypeScript Expressions
// Environment: TypeScript Playground

// TS-001: Calculate total price
// Input: 100 * 3
// Expected output: 300
// Actual output: 300
// Result: PASS

console.log(100 * 3);


// TS-002: Compare HTTP status codes
// Input: 200 === 200
// Expected output: true
// Actual output: true
// Result: PASS

console.log(200 === 200);


// TS-003: Compare account status
// Input: "Active" === "Inactive"
// Expected output: false
// Actual output: false
// Result: PASS

const databaseStatus: string = "Active";
const apiStatus: string = "Inactive";

console.log(databaseStatus === apiStatus);