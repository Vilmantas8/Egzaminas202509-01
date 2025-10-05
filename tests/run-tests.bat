@echo off
echo Starting Construction Equipment Rental System Tests...
echo.

REM Set environment variables for testing
set NODE_ENV=test
set API_BASE_URL=http://localhost:5003
set FRONTEND_BASE_URL=http://localhost:3000
set MONGODB_TEST_URI=mongodb://localhost:27017/test_construction_equipment
set JWT_SECRET=eqqXLaEV%%AmERhP8i9HKS56TySyKJJC5E3_&_j2gpRZVUOLu1DEJ@%%O9OYJjwjYCUkEBYPSLnVncCdybILN5HIFlH_rI@uTaM5n4Zorx53oUtTwDC_VPj-OoafoPdp*s
set PORT=5003

echo Environment Variables Set:
echo NODE_ENV=%NODE_ENV%
echo API_BASE_URL=%API_BASE_URL%
echo FRONTEND_BASE_URL=%FRONTEND_BASE_URL%
echo PORT=%PORT%
echo.

echo Running all tests...
npm test

echo.
echo Tests completed!
pause
