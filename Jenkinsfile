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
                checkout scm
                echo "Successfully pulled code from GitHub"
            }
        }
        stage('Install & Test') {
            steps {
                echo "Testing the environment..."
                sh 'node -v'
                sh 'docker --version'
            }
        }
        stage('Build Docker Image') {
            steps {
                script {
                    echo "Building image: ${DOCKER_USER}/${IMAGE_NAME}:${IMAGE_TAG}"
                    sh "docker build -t ${DOCKER_USER}/${IMAGE_NAME}:${IMAGE_TAG} ."
                }
            }
        }
        stage('Push to Docker Hub') {
            steps {
                // Use Jenkins credentials (add your DockerHub credentials with ID 'dockerhub-creds')
                withCredentials([usernamePassword(
                    credentialsId: 'dockerhub-creds',
                    usernameVariable: 'DOCKER_USERNAME',
                    passwordVariable: 'DOCKER_PASSWORD'
                )]) {
                    sh """
                        echo "$DOCKER_PASSWORD" | docker login -u "$DOCKER_USERNAME" --password-stdin
                        docker push ${DOCKER_USER}/${IMAGE_NAME}:${IMAGE_TAG}
                        docker tag  ${DOCKER_USER}/${IMAGE_NAME}:${IMAGE_TAG} ${DOCKER_USER}/${IMAGE_NAME}:latest
                        docker push ${DOCKER_USER}/${IMAGE_NAME}:latest
                    """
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
