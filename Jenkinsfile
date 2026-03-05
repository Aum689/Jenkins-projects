pipeline {
    agent any 

    environment {
        DOCKER_USER = 'aumpradhan116'
        IMAGE_NAME  = 'node-dynamic-app'
        IMAGE_TAG   = "${env.BUILD_NUMBER}" 
        REGISTRY_ID = 'aumpradhan116' 
    }

    stages {
        stage('Pull Code') {
            steps {
                // This is the command to explicitly pull code during the stage
                checkout scm
                echo "Successfully pulled code from GitHub"
            }
        }

        stage('Install & Test') {
            steps {
                echo "Testing the environment..."
                //sh 'node -v'
                //sh 'docker --version'
            }
        }

        stage('Build Docker Image') {
            steps {
                script {
                    echo "Building image: ${DOCKER_USER}/${IMAGE_NAME}:${IMAGE_TAG}"
                    dockerImage = docker.build("${DOCKER_USER}/${IMAGE_NAME}:${IMAGE_TAG}")
                }
            }
        }

        stage('Push to Docker Hub') {
            steps {
                script {
                    docker.withRegistry('', REGISTRY_ID) {
                        dockerImage.push()
                        dockerImage.push("latest")
                    }
                }
            }
        }
    }
    
    post {
        always {
            echo 'I am finished!'
        }
    }
}
