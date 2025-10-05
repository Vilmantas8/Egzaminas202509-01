// TEST SETUP - Runs before all tests
// Configures environment for Jest testing
require('dotenv').config({ path: '.env.test' });

// Set test environment
process.env.NODE_ENV = 'test';

// Mock process.exit to prevent tests from killing the test runner
const originalExit = process.exit;
process.exit = jest.fn((code) => {
  console.log(`[MOCK] process.exit(${code}) called - prevented in test environment`);
  
  // Only actually exit if it's a critical error AND we're not in a test
  if (code !== 0 && process.env.NODE_ENV !== 'test') {
    originalExit(code);
  }
});

// Global test timeout
jest.setTimeout(30000);

// Suppress console logs during tests (optional, comment out for debugging)
// global.console = {
//   ...console,
//   log: jest.fn(),
//   error: jest.fn(),
//   warn: jest.fn(),
//   info: jest.fn(),
//   debug: jest.fn(),
// };

console.log('✅ Test environment configured');
console.log(`📊 MongoDB Test URI: ${process.env.MONGODB_TEST_URI}`);
console.log(`🔐 JWT Secret: ${process.env.JWT_SECRET ? 'Set' : 'NOT SET'}`);
