node {
    timeout(time: 35, unit: 'MINUTES') {
        stage('Fetch Events release') {
            deleteDir()
            sh '''
                git clone https://github.com/abdo0ma/SCM-4268.git .
                git checkout --detach 74d6ad42e6f52b916106c070b19e6c2fb8ca4e9c
                git log -1 --oneline
            '''
        }
        stage('Test APIs, build images and deploy to kind') {
            try {
                sh 'bash pipeline.sh'
            } finally {
                archiveArtifacts artifacts: 'evidence/pipeline.log', allowEmptyArchive: true
            }
        }
    }
}
