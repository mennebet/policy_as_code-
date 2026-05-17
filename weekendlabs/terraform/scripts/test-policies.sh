#!/bin/bash

set -e

RED='\033[0;31m'
GREEN='\033[0;32m'
NC='\033[0m'

echo "======================================="
echo " WeekendLabs Policy Validation"
echo "======================================="

run_fail_test() {
  FILE=$1

  echo ""
  echo "Testing SHOULD FAIL: $FILE"

  if kubectl apply -f manifests/should-fail/$FILE >/dev/null 2>&1; then
    echo -e "${RED}❌ FAILED${NC} - Resource was allowed"

    kubectl delete -f manifests/should-fail/$FILE --ignore-not-found >/dev/null 2>&1
  else
    echo -e "${GREEN}✅ PASSED${NC} - Resource correctly blocked"
  fi
}

run_pass_test() {
  FILE=$1

  echo ""
  echo "Testing SHOULD PASS: $FILE"

  if kubectl apply -f manifests/should-pass/$FILE >/dev/null 2>&1; then
    echo -e "${GREEN}✅ PASSED${NC} - Resource correctly allowed"

    kubectl delete -f manifests/should-pass/$FILE --ignore-not-found >/dev/null 2>&1
  else
    echo -e "${RED}❌ FAILED${NC} - Valid resource was blocked"
  fi
}

echo ""
echo "Running negative tests..."

run_fail_test "latest-tag.yaml"
run_fail_test "privileged.yaml"
run_fail_test "no-limits.yaml"
run_fail_test "root-user.yaml"
run_fail_test "hostpath.yaml"
run_fail_test "hostnetwork.yaml"
run_fail_test "privilege-escalation.yaml"

echo ""
echo "Running positive tests..."

run_pass_test "compliant-pod.yaml"

echo ""
echo "======================================="
echo " Validation Completed"
echo "======================================="