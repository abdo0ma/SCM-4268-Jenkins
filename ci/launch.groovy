// Only installed in an empty, temporary JENKINS_HOME with HTTP disabled.
import jenkins.model.Jenkins
import org.jenkinsci.plugins.workflow.job.WorkflowJob
import org.jenkinsci.plugins.workflow.cps.CpsFlowDefinition
import hudson.model.Cause

def instance = Jenkins.get()
def job = instance.createProject(WorkflowJob, 'SCM-4268')
def source = new File(System.getenv('SOURCE_DIR'), 'Jenkinsfile').getText('UTF-8')
job.definition = new CpsFlowDefinition(source, true)
job.save()
def task = job.scheduleBuild2(0, new hudson.model.CauseAction(new Cause.UserIdCause()))
Thread.start {
    def out = new File(System.getenv('SOURCE_DIR'), 'results')
    try {
        def build = task.get()
        new File(out, 'jenkins.log').text = build.getLog(20000).join('\n') + '\n'
        new File(out, 'result.txt').text = "Jenkins ${Jenkins.VERSION}\n${build.fullDisplayName}\n${build.result}\n"
    } catch (Exception ex) {
        new File(out, 'result.txt').text = "ERROR: ${ex}\n"
    }
}
