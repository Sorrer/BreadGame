#!/bin/bash

# Unity Test Runner Script
# This script runs Unity tests in batch mode and captures results
# Note: This process typically takes a few minutes to complete, so be patient

# Configuration
UNITY_EDITOR="$HOME/Unity/Hub/Editor/6000.2.0b11/Editor/Unity"
# Get the directory where this script is located
PROJECT_PATH="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"
TEST_RESULTS_FILE="$PROJECT_PATH/test-results-latest.xml"
LOG_FILE="$PROJECT_PATH/unity-test-log.txt"
PROJECT_PATH="$PROJECT_PATH/../BreadGame"

# Color codes for output
GREEN='\033[0;32m'
RED='\033[0;31m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

echo -e "${YELLOW}Unity Test Runner${NC}"
echo "===================="
echo "Project: $PROJECT_PATH"
echo "Test Results: $TEST_RESULTS_FILE"
echo "Log File: $LOG_FILE"
echo ""

# Clean up previous logs
echo "Cleaning up previous test artifacts..."
rm -f "$TEST_RESULTS_FILE"
rm -f "$LOG_FILE"

# Run Unity tests
echo -e "${YELLOW}Starting Unity tests...${NC}"
echo "This typically takes a few minutes. Please be patient."
echo ""

# Execute Unity with test parameters and capture output
"$UNITY_EDITOR" \
    -projectPath "$PROJECT_PATH" \
    -runTests \
    -batchmode \
    -nographics \
    -testResults "$TEST_RESULTS_FILE" \
    -silent-crashes \
    -logFile "$LOG_FILE" \
    2>&1 | tee "$PROJECT_PATH/unity-test-console.log"

# Capture exit code
EXIT_CODE=$?

echo ""
echo "===================="
echo "Test Execution Complete"
echo ""

# Check results
if [ $EXIT_CODE -eq 0 ]; then
    echo -e "${GREEN}Unity command executed successfully${NC}"
    
    # Check if test results file was generated
    if [ -f "$TEST_RESULTS_FILE" ]; then
        echo -e "${GREEN}✓ Test results generated successfully${NC}"
        echo "  Location: $TEST_RESULTS_FILE"
    else
        echo -e "${RED}✗ Test results file was not generated${NC}"
        echo "  This may indicate a build failure or compilation error"
    fi
    
    # Check if log file exists
    if [ -f "$LOG_FILE" ]; then
        echo -e "${GREEN}✓ Log file generated${NC}"
        echo "  Location: $LOG_FILE"
        
        # Check for compilation errors in log
        if grep -q "Compilation failed" "$LOG_FILE"; then
            echo -e "${RED}✗ Compilation errors detected in log file${NC}"
            echo "  Check $LOG_FILE for details"
        fi
    else
        echo -e "${YELLOW}⚠ Log file was not generated${NC}"
    fi
else
    echo -e "${RED}Unity command failed with exit code: $EXIT_CODE${NC}"
    echo "This likely indicates a build failure or other critical error"
    
    if [ -f "$LOG_FILE" ]; then
        echo ""
        echo "Last 20 lines of log file:"
        echo "------------------------"
        tail -20 "$LOG_FILE"
    fi
fi

# Summary
echo ""
echo "===================="
echo "Summary:"
echo "- Console output saved to: $PROJECT_PATH/unity-test-console.log"
if [ -f "$TEST_RESULTS_FILE" ]; then
    echo "- Test results saved to: $TEST_RESULTS_FILE"
fi
if [ -f "$LOG_FILE" ]; then
    echo "- Unity log saved to: $LOG_FILE"
fi

exit $EXIT_CODE