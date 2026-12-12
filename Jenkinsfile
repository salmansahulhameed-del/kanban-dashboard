
pipeline {
    agent any

    environment {
        IMAGE_NAME = 'salmansahul26/kanban-dashboard'
        IMAGE_TAG = "${BUILD_NUMBER}"
        CONTAINER_NAME = 'kanban-dashboard'
        APP_PORT = '8082'
    }

    stages {

        stage('Checkout Code') {
            steps {
                echo 'Checking out source code from GitHub'
                checkout scm
            }
        }

        stage('Build Docker Image') {
            steps {
                echo 'Building Docker Image'
                sh '''
                    docker build -t "$IMAGE_NAME:$IMAGE_TAG" .
                '''
            }
        }

        stage('Test Docker Image') {
            steps {
                echo 'Testing Docker Image'
                sh '''
                    docker image inspect "$IMAGE_NAME:$IMAGE_TAG"
                '''
            }
        }

        stage('Push to Docker Hub') {
            steps {
                withCredentials([usernamePassword(
                    credentialsId: 'dockerhub-creds',
                    usernameVariable: 'DOCKERHUB_USERNAME',
                    passwordVariable: 'DOCKERHUB_TOKEN'
                )]) {
                    sh '''
                        set +x
                        printf '%s' "$DOCKERHUB_TOKEN" | docker login \
                            -u "$DOCKERHUB_USERNAME" \
                            --password-stdin

                        docker push "$IMAGE_NAME:$IMAGE_TAG"

                        docker logout
                    '''
                }
            }
        }

        stage('Deploy to EC2') {
            steps {
                echo 'Deploying application on EC2'

                sh '''
                    docker pull "$IMAGE_NAME:$IMAGE_TAG"

                    docker rm -f "$CONTAINER_NAME" || true

                    docker run -d \
                        --name "$CONTAINER_NAME" \
                        -p "$APP_PORT:8080" \
                        --restart unless-stopped \
                        "$IMAGE_NAME:$IMAGE_TAG"

                    sleep 5

                    docker ps --filter "name=$CONTAINER_NAME"
                '''
            }
        }

        stage('Health Check') {
            steps {
                echo 'Checking application HTTP health'

                sh '''
                    for attempt in $(seq 1 12); do
                        if curl --fail --silent --show-error "http://127.0.0.1:$APP_PORT/" >/dev/null; then
                            echo "Health check PASSED"
                            exit 0
                        fi

                        echo "Waiting for application... attempt $attempt/12"
                        sleep 5
                    done

                    echo "Health check FAILED"
                    docker logs "$CONTAINER_NAME" || true
                    exit 1
                '''
            }
        }
    }

    post {

        success {
            echo 'SUCCESS: Build, Test, Push, Deployment and Health Check completed!'
            echo 'Application URL: http://13.234.217.242:8082'
        }

        failure {
            echo 'FAILED: Pipeline execution failed. Check Console Output.'
        }

        always {
            echo 'Pipeline execution completed.'
        }
    }
}
