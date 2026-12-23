#!/usr/bin/env bash

# drift-check.sh: does the real wing still match the blueprint?

terraform plan -detailed-exitcode -input=false -no-color > drift-report.txt

code=$?

case $code in
  0)
    echo "✅  No drift: Azure matches the blueprint"
    ;;
  2)
    echo "⚠️  Changes found:"
    grep -E '^\s+# ' drift-report.txt
    ;;
  *)
    echo "❌  The check itself failed: read drift-report.txt"
    ;;
esac

exit $code
