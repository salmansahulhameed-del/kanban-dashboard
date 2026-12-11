\# Docker Security Scan Report



\## Project

Kanban Dashboard



\## Security Scanning Tool

\- Tool: Trivy

\- Scanner Image: aquasec/trivy:latest

\- Target Image: kanban-dashboard:security-test

\- Base OS: Alpine Linux 3.24.2



\## Security Measures Implemented



\- Multi-stage Docker build to separate build and runtime environments.

\- Unprivileged Nginx runtime image.

\- Alpine package updates using `apk upgrade --no-cache`.

\- Application runs as non-root user (UID 101).

\- Docker HEALTHCHECK configured.

\- Production build copied into the Nginx runtime image.



\## Vulnerability Scan



Scan command:



```powershell

docker run --rm -v /var/run/docker.sock:/var/run/docker.sock aquasec/trivy:latest image --severity HIGH,CRITICAL kanban-dashboard:security-test

```



Result:

\- HIGH vulnerabilities: 0 detected

\- CRITICAL vulnerabilities: 0 detected



\## JSON Security Report



A detailed Trivy JSON report was generated as:



`trivy-report.json`



The report showed:

\- OS package scan completed.

\- No vulnerability entries returned.

\- No secret entries returned.

\- Language-specific dependency files detected: 0.



\## Conclusion



The Docker image passed the HIGH and CRITICAL vulnerability scan with no findings reported.



This scan is a point-in-time assessment and does not guarantee complete application security.



