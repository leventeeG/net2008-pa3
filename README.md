# net2008-pa3: Containerized Infrastructure Pipeline

Turns data/access.log into summary.json and summary.xml and publishes with nginx.
Docker builds logsum image, Terraform creates pa3-net, pa3-out, pa3-app and pa3-report,
Ansible installs and configures nginx in pa3-report, check_report.py tests result.

Install: Docker, Terraform, Ansible (with community.docker), Python 3, curl, bash.

Run:
    ./run.sh destroy    # start from a clean state
    ./run.sh            # build, apply, configure, check
Open http://localhost:8800 (port set by report_port in infra/variables.tf).
Results are saved in evidence/. Student ID set in infra/terraform.tfvars.
