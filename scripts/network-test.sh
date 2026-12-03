#!/bin/bash

echo "======================================"
echo " Docker Networking Project Test Suite"
echo "======================================"

PASS=0
FAIL=0

check_result() {
    if [ "$1" -eq 0 ]; then
        echo "[PASS] $2"
        PASS=$((PASS + 1))
    else
        echo "[FAIL] $2"
        FAIL=$((FAIL + 1))
    fi
}

echo ""
echo "1. Checking Frontend..."

curl -fsS http://localhost:8080 > /dev/null
check_result $? "Frontend is accessible"

echo ""
echo "2. Checking Backend API..."

curl -fsS http://localhost:5000/health > /dev/null
check_result $? "Backend health endpoint"

echo ""
echo "3. Checking Database..."

docker compose exec -T db \
    pg_isready -U taskuser -d taskmanager > /dev/null 2>&1

check_result $? "PostgreSQL is ready"

echo ""
echo "4. Checking Database Records..."

docker compose exec -T db \
    psql -U taskuser -d taskmanager \
    -c "SELECT COUNT(*) FROM tasks;" > /dev/null 2>&1

check_result $? "Tasks table is accessible"

echo ""
echo "5. Checking Network Isolation..."

docker exec frontend-app \
    sh -c "wget -T 3 -qO- http://taskmanager-db:5432" \
    > /dev/null 2>&1

if [ $? -ne 0 ]; then
    check_result 0 "Frontend cannot directly access database"
else
    check_result 1 "Frontend can access database unexpectedly"
fi

echo ""
echo "======================================"
echo " Test Summary"
echo "======================================"

echo "Passed: $PASS"
echo "Failed: $FAIL"

if [ "$FAIL" -eq 0 ]; then
    echo "All tests passed successfully!"
    exit 0
else
    echo "Some tests failed. Check application logs."
    exit 1
fi
