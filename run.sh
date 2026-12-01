#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"

if [[ "${1:-}" == "destroy" ]]; then
  terraform -chdir=infra init -input=false
  terraform -chdir=infra destroy -auto-approve
  exit 0
fi

mkdir -p evidence

echo "== 1. docker build =="
docker build -t net2008-pa3:1.0 app/

echo "== 2. terraform init and apply =="
terraform -chdir=infra init -input=false
terraform -chdir=infra apply -auto-approve -no-color | tee evidence/terraform_apply.txt

REPORT_URL=$(terraform -chdir=infra output -raw report_url)
STUDENT_ID_LAST4=$(terraform -chdir=infra output -raw student_id_last4)
export STUDENT_ID_LAST4

echo "== 3. ansible-playbook, run 1 and run 2 =="
(cd ansible && ansible-playbook -i inventory.ini site.yml)
(cd ansible && ansible-playbook -i inventory.ini site.yml) | tee evidence/ansible_run2.txt
grep -Eq 'pa3-report +: ok=[0-9]+ +changed=0 ' evidence/ansible_run2.txt \
  || { echo "FAIL: second Ansible run is not changed=0"; exit 1; }

echo "== 4. check_report.py =="
python3 tools/check_report.py "$REPORT_URL" | tee evidence/check_report.txt
curl -fsS "$REPORT_URL/summary.json" -o evidence/summary.json

echo "Pipeline OK: $REPORT_URL"
