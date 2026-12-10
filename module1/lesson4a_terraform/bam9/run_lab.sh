#!/usr/bin/env bash

set -euo pipefail

# Stop the script whenever an unexpected error occurs.
stop() {
    echo "STOP: $*" >&2
    exit 1
}

# Always operate inside the separate automation workspace.
cd "$(dirname "${BASH_SOURCE[0]}")"

BASE="$HOME/TheoWAF/Cloud Fundamentals"
EVIDENCE="$BASE/seir-week9-submit/module1/lesson4a_terraform"
REGION="eu-west-1"

# Accept only the 21 assigned run numbers.
RUN_NUMBER="${1:-}"

[[ "$RUN_NUMBER" =~ ^(0[1-9]|1[0-9]|2[01])$ ]] ||
    stop "Enter a run number from 01 through 21."

# Calculate the second octet from my assigned Week 7 CIDR.
OCTET=$((173 + 10#$RUN_NUMBER))
RUN_NAME="run$RUN_NUMBER"
CIDR="10.$OCTET.0.0/16"

RUN_DIR="$EVIDENCE/runs/$RUN_NAME"
LOG_FILE="$EVIDENCE/runs/run_log.md"

# Require explicit human approval at important checkpoints.
confirm() {
    local answer
    read -r -p "$1 [type $2]: " answer
    [[ "$answer" == "$2" ]] ||
        stop "Human approval not provided."
}

whoami && date

echo "=== TERRAFORM AUTOMATION ==="
echo "Run: $RUN_NAME"
echo "Region: $REGION"
echo "CIDR: $CIDR"
echo "Evidence directory: $RUN_DIR"


# Always generate configuration from unchanged classroom templates.
# This prevents one run's CIDR from carrying into the next run.
prepare_configuration() {

    python - "$RUN_NAME" "$OCTET" <<'PY'
from pathlib import Path
import sys
import json

name, octet = sys.argv[1:]

files = [
    "0-Auth.tf",
    "1-VPC.tf",
    "2-Subnets.tf",
    "3-IGW.tf",
    "4-NAT.tf",
    "5-Route.tf"
]

if set(p.name for p in Path(".").glob("*.tf")) != set(files):
    raise SystemExit("STOP: Unexpected Terraform files.")

if list(Path(".").glob("*.tf.json")):
    raise SystemExit("STOP: Unexpected JSON configuration.")

state = Path("terraform.tfstate")

if state.exists():
    data = json.loads(state.read_text())
    if data.get("resources"):
        raise SystemExit("STOP: Previous resources remain in state.")

for filename in files:
    text = (Path("templates") / filename).read_text()
    text = text.replace("app1", name)
    text = text.replace("10.32.", f"10.{octet}.")
    Path(filename).write_text(text)

print("Configuration prepared for", name)
PY

    terraform fmt
}

# Initialize Terraform and verify the configuration.
initialize_network() {
    terraform init -input=false
    terraform validate

    [[ "$(terraform workspace show)" == "default" ]] ||
        stop "Unexpected Terraform workspace."
}

# Save the deployment plan before making any changes.
plan_network() {
    mkdir -p "$RUN_DIR"

    PLAN="tfplan-$(date +%s)"
    PLAN_TEXT="$RUN_DIR/$PLAN.txt"

    terraform plan -no-color -out="$PLAN.plan" 2>&1 |
        sed -u -E 's/[0-9]{12}/[ACCOUNT-REDACTED]/g'

    terraform show -no-color "$PLAN.plan" |
        sed -E 's/[0-9]{12}/[ACCOUNT-REDACTED]/g' > "$PLAN_TEXT"

    grep -Fxq \
        "Plan: 18 to add, 0 to change, 0 to destroy." \
        "$PLAN_TEXT" ||
        stop "Unexpected deployment plan."

    echo "=== VERIFIED PLAN SUMMARY ==="
    grep '^Plan:' "$PLAN_TEXT"

    echo "Readable plan saved: $PLAN_TEXT"
}

# Execute only the saved, reviewed deployment plan.
# The final workflow will require approval before calling this function.
apply_network() {
    terraform apply -no-color "$PLAN.plan" 2>&1 |
        sed -u -E 's/[0-9]{12}/[ACCOUNT-REDACTED]/g'

    COUNT=$(terraform state list | wc -l)

    [[ "$COUNT" -eq 18 ]] ||
        stop "Unexpected resource count. Inspect state before continuing."

    echo "Verified resource count: $COUNT"
}


# Record resource IDs before destruction so I can
# independently verify their removal through AWS.
capture_resource_ids() {
    IDS=$(terraform show -json | python -c '
import json
import sys

resources = json.load(sys.stdin)["values"]["root_module"]["resources"]
ids = {r["address"]: r["values"]["id"] for r in resources}

print(
    ids["aws_vpc." + sys.argv[1]],
    ids["aws_nat_gateway.nat"],
    ids["aws_eip.nat"]
)
' "$RUN_NAME")

    read -r VPC_ID NAT_ID EIP_ID <<< "$IDS"

    echo "VPC ID: $VPC_ID"
    echo "NAT gateway ID: $NAT_ID"
    echo "Elastic IP allocation: $EIP_ID"
}

# Pause so I can capture the required AWS resource map.
screenshot_checkpoint() {
    SCREENSHOT="$RUN_DIR/${RUN_NAME}_resource_map.jpg"

    whoami && date
    echo "=== SCREENSHOT CHECKPOINT ==="
    echo "VPC: $RUN_NAME"
    echo "VPC ID: $VPC_ID"
    echo "CIDR: $CIDR"
    echo "Region: $REGION"
    echo "Save screenshot directly to:"
    echo "$SCREENSHOT"

    echo "IMPORTANT: Turn ON Show all details in the resource map."
    echo "Verify that all six subnet CIDRs are visible."
    echo "Include the VPC name, CIDR and computer clock."
    echo "Redact account numbers in BOTH Owner ID and ARN."
    echo "Verify the screenshot before approving destruction."
    echo "Redact the AWS account number."

    echo "=== WINDOWS SAVE AS PATH ==="
    WINDOWS_SCREENSHOT=$(cygpath -w "$SCREENSHOT")
    WINDOWS_FOLDER=$(cygpath -w "$RUN_DIR")

    echo "$WINDOWS_SCREENSHOT"

    # Copy the complete screenshot destination to the clipboard.
    if printf '%s' "$WINDOWS_SCREENSHOT" | clip.exe; then
        echo "Screenshot destination copied to Windows clipboard."
    else
        echo "Copy the displayed path manually."
    fi

    # Open the correct evidence folder in Windows Explorer.
    explorer.exe "$WINDOWS_FOLDER" >/dev/null 2>&1 &

    echo "Correct screenshot folder opened in Explorer."
    echo "Do not press Ctrl+C in Bash."
    echo "Correct the file location in Explorer if necessary."
    echo "Return here and type SAVED when the file is ready."

    # Allow screenshot corrections without interrupting the run.
    while true; do
        read -r -p "Screenshot saved and reviewed? [type SAVED]: " answer ||
            stop "Screenshot checkpoint interrupted."

        if [[ "$answer" == "SAVED" ]]; then
            if [[ -f "$SCREENSHOT" && -s "$SCREENSHOT" ]]; then
                echo "Screenshot file verified successfully."
                break
            fi

            echo "WARNING: Screenshot missing or empty."
            echo "Move or save the screenshot to:"
            cygpath -w "$SCREENSHOT"
            echo "Please try again."
        else
            echo "Type SAVED after reviewing and saving the screenshot."
        fi
    done
}

# Student explanation: Dr. T. Hasan Johnson
# I destroy the network after every run to minimize AWS
# infrastructure costs, prevent unnecessary resource
# consumption, and maintain oversight of each deployment.
# This reinforces responsible cloud resource management
# and allows me to evaluate each Terraform run independently.
# Review a saved destruction plan before removing resources.
destroy_network() {
    DESTROY_PLAN="destroy-$PLAN.plan"

    terraform plan -destroy -no-color \
        -out="$DESTROY_PLAN" 2>&1 |
        sed -u -E 's/[0-9]{12}/[ACCOUNT-REDACTED]/g'

    REVIEW=$(terraform show -no-color "$DESTROY_PLAN" |
        sed -E 's/[0-9]{12}/[ACCOUNT-REDACTED]/g')

    printf '%s\n' "$REVIEW"

    grep -Fxq "Plan: 0 to add, 0 to change, 18 to destroy." \
        <<< "$REVIEW" ||
        stop "Unexpected destruction plan."

    confirm "Destroy the 18 reviewed network resources?" "DESTROY"

    terraform apply -no-color "$DESTROY_PLAN" 2>&1 |
        sed -u -E 's/[0-9]{12}/[ACCOUNT-REDACTED]/g'
}

# An empty state alone is not enough.
# Check AWS directly for the former VPC, NAT and EIP.
verify_cleanup() {
    REMAINING=$(terraform state list)

    [[ -z "$REMAINING" ]] ||
        stop "Terraform state is not empty."

    echo "Terraform remaining resources: 0"

    export AWS_PAGER=""

    VPC_CHECK=$(aws ec2 describe-vpcs \
        --region "$REGION" \
        --filters Name=vpc-id,Values="$VPC_ID" \
        --query 'Vpcs[].VpcId' \
        --output json)

    NAT_CHECK=$(aws ec2 describe-nat-gateways \
        --region "$REGION" \
        --filter Name=vpc-id,Values="$VPC_ID" \
        --query 'NatGateways[].State' \
        --output json)

    EIP_CHECK=$(aws ec2 describe-addresses \
        --region "$REGION" \
        --filters Name=allocation-id,Values="$EIP_ID" \
        --query 'Addresses[].AllocationId' \
        --output json)

    python - "$VPC_CHECK" "$NAT_CHECK" "$EIP_CHECK" <<'PY'
import json
import sys

vpc, nat, eip = map(json.loads, sys.argv[1:])

if vpc or eip or any(s != "deleted" for s in nat):
    raise SystemExit("STOP: AWS cleanup is not confirmed.")

print("VPC: Deleted")
print("NAT gateway: Deleted")
print("Elastic IP: Released")
print("AWS cleanup verified.")
PY
}

# Prevent another run from starting while this script is active.
LOCK_DIR="$PWD/.run_lab.lock"
STARTED=0
CLEANED=0

finish() {
    if [[ "$STARTED" -eq 1 && "$CLEANED" -eq 0 ]]; then
        echo "WARNING: Cleanup has not been confirmed."
        echo "Inspect Terraform state and AWS before another run."
    fi

    rmdir "$LOCK_DIR" 2>/dev/null || true
}

# Maintain a permanent record of deployment activity.
initialize_log() {
    mkdir -p "$EVIDENCE/runs"

    if [[ ! -e "$LOG_FILE" ]]; then
        printf '%s\n' \
            '# Terraform Deployment Run Log' \
            '' \
            '| Date | Time | Run | CIDR | Status |' \
            '|---|---|---|---|---|' > "$LOG_FILE"
    fi
}

log_event() {
    printf '| %s | %s | %s | %s |\n' \
        "$(date '+%F | %T')" \
        "$RUN_NAME" "$CIDR" "$1" >> "$LOG_FILE"
}

# Count attempted deployments conservatively, including failures.
check_daily_limit() {
    TODAY=$(date +%F)

    TODAY_COUNT=$(awk -F'|' -v day=" $TODAY " '
        $2 == day && $6 == " STARTED " { n++ }
        END { print n+0 }
    ' "$LOG_FILE")

    echo "Deployments started today: $TODAY_COUNT"
    echo "Remaining daily allowance: $((7-TODAY_COUNT))"

    [[ "$TODAY_COUNT" -lt 7 ]] ||
        stop "Daily limit of seven deployments reached."
}

# Do not repeat completed runs or proceed after interrupted runs.
check_run_limits() {
    PENDING=$(awk -F'|' '
        $6 == " STARTED " || $6 == " COMPLETE " {
            status[$4] = $6
        }
        END {
            for (r in status)
                if (status[r] == " STARTED ") print r
        }
    ' "$LOG_FILE")

    [[ -z "$PENDING" ]] ||
        stop "Previous run requires investigation: $PENDING"

    if grep -Fq "| $RUN_NAME | $CIDR | COMPLETE |" "$LOG_FILE"; then
        stop "$RUN_NAME has already been completed."
    fi

    if [[ -d "$RUN_DIR" ]] && [[ -n "$(ls -A "$RUN_DIR")" ]]; then
        stop "Run evidence already exists. Inspect before continuing."
    fi

    check_daily_limit
}

# Verify that this workspace cannot access the Class 5 S3 backend.
check_local_workspace() {
    EXPECTED="$BASE/SEIR_Foundations/module1/class5_21runs"

    [[ "$(pwd -P)" == "$(cd "$EXPECTED" && pwd -P)" ]] ||
        stop "Incorrect automation directory."

    [[ "$(git -C "$EVIDENCE" branch --show-current)" == "week9-homework" ]] ||
        stop "Incorrect submission branch."

    for VAR in $(compgen -e); do
        case "$VAR" in
            TF_CLI_ARGS*|TF_DATA_DIR|TF_WORKSPACE)
                [[ -z "${!VAR}" ]] ||
                    stop "Unexpected Terraform override: $VAR"
                ;;
        esac
    done

    python - <<'PY'
from pathlib import Path
import json
import re

files = list(Path(".").glob("*.tf"))
files += list(Path("templates").glob("*.tf"))

for p in files:
    if re.search(r'\b(backend\s+"|cloud\s*\{)', p.read_text()):
        raise SystemExit("STOP: Remote backend configuration detected.")

cache = Path(".terraform/terraform.tfstate")

if cache.exists():
    backend = json.loads(cache.read_text()).get("backend")
    if backend and backend.get("type") != "local":
        raise SystemExit("STOP: Nonlocal backend detected.")

if Path("terraform.tfstate.d").exists():
    raise SystemExit("STOP: Additional workspace state detected.")

state = Path("terraform.tfstate")

if state.exists() and json.loads(state.read_text()).get("resources"):
    raise SystemExit("STOP: Existing resources remain in local state.")

print("Local workspace safety checks passed.")
PY
}

# Offline check: no infrastructure changes.
if [[ "${2:-}" == "--check" ]]; then
    check_local_workspace
    echo "Offline safety check passed."
    echo "No AWS resources created."
    exit 0
fi

# Live deployment requires an explicit execution argument.
[[ "${2:-}" == "--execute" ]] ||
    stop "Use --check for testing or --execute for a live run."

mkdir "$LOCK_DIR" 2>/dev/null ||
    stop "Another run may be active. Inspect the workspace."

trap finish EXIT

check_local_workspace
initialize_log
check_run_limits

# Student explanation: Dr. T. Hasan Johnson
# I use human approval gates to ensure that automated
# operations follow the intended deployment plan.
# Human oversight allows me to troubleshoot unexpected
# results, exercise judgment, and respond creatively
# to unforeseen circumstances before proceeding.
# I retain control of every important Terraform operation.
confirm "Prepare configuration for $RUN_NAME?" "PREPARE"
prepare_configuration

confirm "Initialize and validate Terraform?" "INIT"
initialize_network

confirm "Generate the deployment plan?" "PLAN"
plan_network

confirm "Apply the reviewed plan for 18 resources?" "APPLY"

check_daily_limit
log_event "STARTED"
STARTED=1

apply_network
capture_resource_ids
screenshot_checkpoint

confirm "Generate the destruction plan?" "PLAN-DESTROY"
destroy_network

verify_cleanup
log_event "COMPLETE"
CLEANED=1

whoami && date

echo "=== RUN COMPLETE ==="
echo "Run: $RUN_NAME"
echo "CIDR: $CIDR"
echo "18 resources deployed and destroyed."
echo "Remaining resources: 0"
echo "Run log updated."

cat "$LOG_FILE"
