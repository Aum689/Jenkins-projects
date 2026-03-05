pipeline {
    agent any

    environment {
        DOCKER_USER = 'aumpradhan116'
        IMAGE_NAME  = 'node-dynamic-app'
        // FIX: Using BUILD_NUMBER correctly here
        IMAGE_TAG   = "${env.BUILD_NUMBER}" 
        REGISTRY_ID = 'aumpradhan116' 
    }

    stages {
        stage('Pull Code') {
            steps {
                checkout scm
                echo "Dynamic App Code Pulled."
            }
        }

        stage('Install & Test') {
            steps {
                echo "Simulating environment checks..."
                // In a real setup, you'd run 'npm install' and 'npm test' here
                sh 'node -v'
            }
        }

        stage('Build Docker Image') {
            steps {
                script {
                    // This builds the image using the new Dockerfile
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
}
