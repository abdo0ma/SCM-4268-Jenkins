# SCM-4268 · Jenkins

Jenkins 2.580.3 · **SUCCESS** · 16 December 2026

[Successful run](https://github.com/abdo0ma/SCM-4268-Jenkins/actions/runs/49847336021) · [Jenkins console](evidence/jenkins.log) · [Archived deployment log](evidence/pipeline.log) · [Job result](evidence/result.txt)

All four integration tests passed. The Docker Compose probe and both Kubernetes probes passed, including the check after the booking pod was replaced.

The [Jenkinsfile](Jenkinsfile) checks out a pinned release of the [Events application](https://github.com/abdo0ma/SCM-4268), runs its integration tests, builds the two Docker images and tests them in Compose and Kubernetes. Jenkins archives the deployment log.

[Build history](https://github.com/abdo0ma/SCM-4268-Jenkins/actions/workflows/jenkins.yml) · [Application revision](https://github.com/abdo0ma/SCM-4268/commit/74d6ad42e6f52b916106c070b19e6c2fb8ca4e9c)

## Reproduce

Select Jenkins Events build under Actions and choose Run workflow on main. The hosted runner provides a fresh Linux machine. The bootstrap extracts Jenkins LTS and Pipeline plugins from the official image, runs a disposable controller with HTTP disabled and schedules the SCM-4268 job. Jenkins executes the stages. The wrapper checks both the Jenkins result and the archived log. The controller and cluster disappear with the runner.

For an existing Jenkins installation, create a Pipeline job from this repository with script path Jenkinsfile and branch main. Use an isolated Linux agent with Git, Python 3.12, Bash, curl, Docker Compose v2, kind and kubectl. The job resets the dedicated scm-4268 cluster workloads. Never run the bootstrap on a shared controller.
