
#!/bin/bash

# DevOps Local Environment - Tool Verification Script

set +e

echo "=============================================="
echo " DEVOPS LOCAL ENVIRONMENT TOOLING REPORT"
echo "=============================================="
echo "Date: $(date)"
echo "Hostname: $(hostname)"
echo "Operating System:"
lsb_release -d 2>/dev/null
echo

check_tool() {
    TOOL_NAME="$1"
    shift

    echo "----------------------------------------------"
    echo "Checking: $TOOL_NAME"
    echo "----------------------------------------------"

    if command -v "$1" >/dev/null 2>&1; then
        "$@" 2>&1
    else
        echo "$TOOL_NAME is NOT installed."
    fi

    echo
}

check_tool "Git" git --version
check_tool "Docker" docker --version
check_tool "Docker Compose" docker compose version
check_tool "kubectl" kubectl version --client
check_tool "Minikube" minikube version
check_tool "Helm" helm version --short
check_tool "Terraform" terraform --version
check_tool "Ansible" ansible --version
check_tool "AWS CLI" aws --version
check_tool "Azure CLI" az version --output table
check_tool "Node.js" node --version
check_tool "npm" npm --version
check_tool "jq" jq --version
check_tool "Vagrant" vagrant --version

echo "=============================================="
echo " SYSTEM RESOURCE INFORMATION"
echo "=============================================="

echo
echo "Memory:"
free -h

echo
echo "Disk:"
df -h /

echo
echo "Docker Service:"
if command -v systemctl >/dev/null 2>&1; then
    systemctl is-active docker 2>&1
fi

echo
echo "=============================================="
echo " VERIFICATION COMPLETE"
echo "=============================================="

