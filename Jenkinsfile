pipeline {
    agent any
    stages {
        stage('Initialize') {
            steps {
                echo 'Stage View should appear now!'
            }
        }
        stage('Check Tools') {
            steps {
                sh 'docker --version'
                sh 'node -v'
            }
        }
    }
}
