pipeline {
    agent any
    stages {
        stage('Testing Jenkins') {
            steps {
                echo 'If you can see this, the pipeline is finally running!'
                sh 'node -v'
                sh 'docker --version'
            }
        }
    }
}
