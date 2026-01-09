#!/bin/bash

# Find all directories containing mvnw and run tests in parallel

# Color output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Function to run tests in a directory
run_tests() {
    local dir="$1"
    local project_name=$(basename "$dir")
    
    echo -e "${YELLOW}[${project_name}]${NC} Starting tests..."
    
    cd "$dir"
    if ./mvnw test 2>&1; then
        echo -e "${GREEN}[${project_name}]${NC} Tests passed ✓"
    else
        echo -e "${RED}[${project_name}]${NC} Tests failed ✗"
    fi
}

export -f run_tests
export RED GREEN YELLOW NC

# Find all mvnw files and get their directories, then run in parallel
find . -name "mvnw" -type f -print0 | xargs -0 -I {} dirname {} | sort -u | xargs -P 0 -I {} bash -c 'run_tests "$@"' _ {}

echo -e "${GREEN}All tests completed!${NC}"

