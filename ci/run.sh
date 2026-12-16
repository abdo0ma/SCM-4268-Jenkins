#!/usr/bin/env bash
set -euo pipefail
export SOURCE_DIR="$PWD"
export JENKINS_HOME="$(mktemp -d)"
mkdir -p results "$JENKINS_HOME/init.groovy.d"
cp ci/launch.groovy "$JENKINS_HOME/init.groovy.d/"
image=jenkins/jenkins:lts-jdk21
container=$(docker create "$image" jenkins-plugin-cli --plugins pipeline-stage-step workflow-job workflow-cps workflow-basic-steps workflow-durable-task-step)
cleanup() {
  if [[ -n ${server:-} ]]; then kill "$server" || true; fi
  docker rm -f "$container" >/dev/null
}
trap cleanup EXIT
docker start -a "$container"
test "$(docker inspect -f '{{.State.ExitCode}}' "$container")" = 0
docker cp "$container:/usr/share/jenkins/jenkins.war" "$JENKINS_HOME/jenkins.war"
docker cp "$container:/usr/share/jenkins/ref/plugins" "$JENKINS_HOME/plugins"
java -Djenkins.install.runSetupWizard=false -jar "$JENKINS_HOME/jenkins.war" --httpPort=-1 >results/controller.log 2>&1 &
server=$!
for i in {1..480}; do
  if grep -q "Failed to run script" results/controller.log; then tail -100 results/controller.log; exit 1; fi
  if [[ -s results/result.txt ]]; then break; fi
  if ! kill -0 "$server"; then break; fi
  if (( i == 15 )) && [[ ! -e "$JENKINS_HOME/jobs/SCM-4268/builds/1" ]]; then tail -150 results/controller.log; exit 1; fi
  if (( i % 6 == 0 )); then tail -5 "$JENKINS_HOME/jobs/SCM-4268/builds/1/log" || true; fi
  sleep 5
done
if [[ ! -s results/result.txt ]]; then tail -100 results/controller.log; exit 1; fi
cat results/result.txt
cat results/jenkins.log
cp "$JENKINS_HOME/jobs/SCM-4268/builds/1/archive/evidence/pipeline.log" results/pipeline.log
grep -qx SUCCESS results/result.txt
grep -qx 'Pipeline passed' results/pipeline.log
