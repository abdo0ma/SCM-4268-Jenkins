# Jenkins for SCM-4268

This repository runs the [event booking project](https://github.com/abdo0ma/SCM-4268) through Jenkins.

The [Jenkinsfile](Jenkinsfile) downloads [the version tested](https://github.com/abdo0ma/SCM-4268/commit/74d6ad42e6f52b916106c070b19e6c2fb8ca4e9c), runs four tests and builds both Docker images. It checks that bookings work in Docker Compose and Kubernetes, then replaces the booking pod and checks again.

## Build result

**Passed on 16 December 2026** using Jenkins 2.580.3. All four tests passed, and bookings still worked after the pod replacement.

[Jenkins console](evidence/jenkins.log) · [Deployment log](evidence/pipeline.log) · [Full build](https://github.com/abdo0ma/SCM-4268-Jenkins/actions/runs/49847336021)

## Run it again

1. Open [Jenkins Events build](https://github.com/abdo0ma/SCM-4268-Jenkins/actions/workflows/jenkins.yml).
2. Click **Run workflow**, select **main** and start the run.
3. Open the completed run and download **jenkins-evidence** for the logs.

GitHub provides a temporary machine for each run. Jenkins runs the job, so you don't need to install it locally.
