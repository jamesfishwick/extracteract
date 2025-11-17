#!/bin/bash

# test_extracteract.sh - Test suite for extracteract

set -euo pipefail

SCRIPT="../extracteract.sh"
TEST_DIR="test_output"

# Colors
GREEN='\033[0;32m'
RED='\033[0;31m'
NC='\033[0m'

# Create test directory
mkdir -p "${TEST_DIR}"

# Test counter
TESTS_RUN=0
TESTS_PASSED=0

# Test function
run_test() {
    local test_name="$1"
    local test_command="$2"
    local expected_result="${3:-0}"
    
    TESTS_RUN=$((TESTS_RUN + 1))
    
    echo -n "Testing $test_name... "
    
    if eval "$test_command" >/dev/null 2>&1; then
        if [ "$expected_result" -eq 0 ]; then
            echo -e "${GREEN}PASSED${NC}"
            TESTS_PASSED=$((TESTS_PASSED + 1))
        else
            echo -e "${RED}FAILED${NC} (expected failure but succeeded)"
        fi
    else
        if [ "$expected_result" -ne 0 ]; then
            echo -e "${GREEN}PASSED${NC} (expected failure)"
            TESTS_PASSED=$((TESTS_PASSED + 1))
        else
            echo -e "${RED}FAILED${NC}"
        fi
    fi
}

# Run tests
echo "Running extracteract tests..."
echo "=============================="

# Test 1: Script exists and is executable
run_test "script exists" "[ -f ${SCRIPT} ]"
run_test "script is executable" "[ -x ${SCRIPT} ]"

# Test 2: Help flag
run_test "help flag (-h)" "${SCRIPT} -h"

# Test 3: No arguments (should fail)
run_test "no arguments (should fail)" "${SCRIPT}" 1

# Test 4: Non-existent file (should fail)
run_test "non-existent file (should fail)" "${SCRIPT} nonexistent.pdf" 1

# Test 5: Create a simple test image
if command -v convert >/dev/null 2>&1 || command -v magick >/dev/null 2>&1; then
    # Create a test image with text
    if command -v magick >/dev/null 2>&1; then
        magick -size 200x50 xc:white -font Helvetica -pointsize 20 \
               -draw "text 10,30 'Test OCR'" "${TEST_DIR}/test_image.png" 2>/dev/null
    else
        convert -size 200x50 xc:white -font Helvetica -pointsize 20 \
                -draw "text 10,30 'Test OCR'" "${TEST_DIR}/test_image.png" 2>/dev/null
    fi
    
    if [ -f "${TEST_DIR}/test_image.png" ]; then
        # Test 6: Process test image
        run_test "process PNG image" "${SCRIPT} -o ${TEST_DIR}/test_output.pdf ${TEST_DIR}/test_image.png"
        
        # Test 7: Check output exists
        run_test "output PDF exists" "[ -f ${TEST_DIR}/test_output.pdf ]"
    else
        echo -e "${RED}Warning: Could not create test image${NC}"
    fi
else
    echo -e "${RED}Warning: ImageMagick not found, skipping image tests${NC}"
fi

# Summary
echo "========================"
echo "Tests run: ${TESTS_RUN}"
echo -e "Tests passed: ${GREEN}${TESTS_PASSED}${NC}"
echo -e "Tests failed: ${RED}$((TESTS_RUN - TESTS_PASSED))${NC}"

# Cleanup
rm -rf "${TEST_DIR}"

# Exit with appropriate code
if [ "${TESTS_PASSED}" -eq "${TESTS_RUN}" ]; then
    echo -e "\n${GREEN}All tests passed!${NC}"
    exit 0
else
    echo -e "\n${RED}Some tests failed!${NC}"
    exit 1
fi
