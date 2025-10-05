# Integration Test Suite
## Construction Equipment Reservation System

### Sprint 4 - T040 Integration Tests

This directory contains end-to-end integration tests for the Construction Equipment Reservation System, covering all critical user workflows and admin functions.

## 🎯 Test Coverage

### User Workflows
- ✅ User registration and authentication
- ✅ Equipment browsing and filtering
- ✅ Equipment detail viewing
- ✅ Reservation creation and management
- ✅ Reservation editing and cancellation

### Admin Workflows  
- ✅ Admin authentication
- ✅ Equipment CRUD operations
- ✅ Reservation status management
- ✅ Statistics and reporting
- ✅ User management oversight

### Error Handling
- ✅ Invalid authentication attempts
- ✅ Unauthorized access prevention
- ✅ Invalid input validation
- ✅ Network error handling

## 🚀 Quick Start

### Prerequisites
- Node.js 16+ installed
- Backend server running (default: http://localhost:5001)
- Frontend server running (default: http://localhost:3000)
- Admin account created in the system

### Installation
```bash
cd tests/
npm install
```

### Running Tests

#### Local Development
```bash
# Run tests against local development servers
npm run test:local

# Run with verbose output
npm run test:verbose

# Basic test run
npm test
```

#### Production Environment
```bash
# Set environment URLs and run
API_BASE_URL=https://your-api.com FRONTEND_BASE_URL=https://your-app.com npm test
```

## 📊 Test Results

The test suite provides detailed reporting including:
- ✅ Individual test pass/fail status
- 📈 Overall success rate percentage
- 🕐 Total execution time
- 📝 Detailed failure reasons
- 🧹 Automatic test data cleanup

### Sample Output
```
🚀 Starting Integration Test Suite...
📍 API Base URL: http://localhost:5001
🌐 Frontend Base URL: http://localhost:3000

🧪 Testing User Registration and Authentication Flow...
✅ PASS: User Registration - User registered successfully
✅ PASS: User Login - User logged in successfully
✅ PASS: User Profile Retrieval - User profile retrieved successfully

🧪 Testing Admin Equipment Management...
✅ PASS: Admin Login - Admin logged in successfully
✅ PASS: Equipment Creation - Equipment created successfully
✅ PASS: Equipment Listing - Equipment appears in listing
✅ PASS: Equipment Update - Equipment updated successfully

📊 INTEGRATION TEST REPORT
============================================================
🕐 Duration: 3.2s
📝 Total Tests: 15
✅ Passed: 15
❌ Failed: 0
📈 Success Rate: 100.0%

🎉 ALL TESTS PASSED!
============================================================
```

## 🔧 Configuration

### Environment Variables
- `API_BASE_URL` - Backend API URL (default: http://localhost:5001)
- `FRONTEND_BASE_URL` - Frontend URL (default: http://localhost:3000)
- `DEBUG` - Enable verbose output (set to 1)

### Test Data
The test suite creates temporary test data including:
- Test user account (automatically generated email)
- Test equipment item
- Test reservations

All test data is automatically cleaned up after tests complete.

## 📋 Test Scenarios

### 1. User Registration Flow
- Create new user account
- Verify registration response
- Test user login with created credentials
- Retrieve user profile information

### 2. Equipment Management
- Admin authentication
- Create new equipment item
- Verify equipment appears in listings
- Update equipment details
- Test equipment filtering and search

### 3. Reservation Workflow
- Browse available equipment
- View equipment details
- Create reservation with valid dates
- Verify reservation appears in user's list
- Test date conflict prevention

### 4. Reservation Management
- Edit existing reservation dates
- Update reservation notes
- Cancel reservation
- Admin reservation approval workflow

### 5. Error Handling
- Invalid login attempts
- Unauthorized API access
- Invalid equipment IDs
- Unauthenticated reservation attempts
- Input validation errors

## 🛠 Extending Tests

### Adding New Test Cases
1. Create a new test method in `IntegrationTestSuite` class
2. Follow the existing pattern with try/catch and `logTest()` calls
3. Add the test to the `runAllTests()` method
4. Update this README with the new test coverage

### Example New Test
```javascript
async testNewFeature() {
  console.log('\n🧪 Testing New Feature...');
  
  try {
    const response = await this.makeAuthenticatedRequest(
      'GET', 
      '/api/new-endpoint', 
      null, 
      this.userToken
    );
    
    assert.strictEqual(response.status, 200);
    this.logTest('New Feature Test', true, 'Feature works correctly');
    
  } catch (error) {
    this.logTest('New Feature Test', false, error.message);
  }
}
```

## 📝 Test Data Management

### Cleanup Strategy
- Tests create unique data using timestamps
- All created resources are tracked and cleaned up
- Failed tests don't leave orphaned data
- Database state is preserved across test runs

### Admin Account Setup
For admin tests to run, ensure an admin account exists:
```javascript
const testAdmin = {
  email: 'admin@example.com',
  password: 'admin123'
};
```

Update credentials in `integration-tests.js` to match your admin account.

## 🚨 Troubleshooting

### Common Issues

#### Tests Fail to Connect
- Ensure backend server is running on correct port
- Check API_BASE_URL environment variable
- Verify CORS settings allow test requests

#### Admin Tests Skip
- Admin account may not exist
- Check admin credentials in test file
- Verify admin has proper permissions

#### Reservation Tests Fail  
- Equipment may not be available
- Date conflicts with existing reservations
- User authentication may have expired

### Debug Mode
Run tests with debug output:
```bash
DEBUG=1 npm test
```

This provides additional logging for troubleshooting.

## 📈 Continuous Integration

### CI/CD Integration
Add to your CI pipeline:
```yaml
- name: Run Integration Tests
  run: |
    cd tests/
    npm install
    npm run test:local
```

### Test Automation
- Tests can be run automatically after deployments
- Include in pre-production validation
- Use as smoke tests for critical functionality

## 🎯 Sprint 4 Completion

This integration test suite completes **T040 - Integration Tests** for Sprint 4, providing:
- ✅ Comprehensive end-to-end testing
- ✅ Critical user workflow validation  
- ✅ Admin functionality verification
- ✅ Error handling confirmation
- ✅ Automated test reporting
- ✅ Easy CI/CD integration

The test suite ensures all Sprint 4 advanced features work correctly together and provides confidence for production deployment.