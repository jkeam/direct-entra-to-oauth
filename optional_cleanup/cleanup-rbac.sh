#!/bin/bash
set -euo pipefail  # Exit on error, undefined variables, or pipe failures

echo "Checking for old ClusterRoleBindings..."
OLD_BINDINGS=$(oc get clusterrolebinding -o json | jq -r '.items[] | select(.subjects[]?.name | tostring | startswith("entra:")) | .metadata.name')

if [ -n "$OLD_BINDINGS" ]; then
    echo "   Found old bindings:"
    echo "$OLD_BINDINGS" | while read binding; do
        echo "     - $binding"
    done
    echo ""

    # confirm
    read -p "   Delete all? (yes/no): " response

    if [ "$response" = "yes" ]; then
        echo "$OLD_BINDINGS" | while read binding; do
            oc delete clusterrolebinding "$binding"
            echo "   Deleted $binding"
        done
    fi
else
    echo "   No old bindings found (already clean)"
fi

echo ""
echo "=== Cleanup Complete ==="
