
pipeline {
    agent any

    environment {
        IMAGE_NAME = 'salmansahul26/kanban-dashboard'
        IMAGE_TAG = "${BUILD_NUMBER}"
    }

    stages {
        stage('Checkout') {
            steps {
                git branch: 'main',
                    url: 'https://github.com/Vennilavanguvi/kanban-dashboard.git'
            }
        }

        stage('Build Docker Image') {
            steps {
                sh 'docker build -t $IMAGE_NAME:$IMAGE_TAG .'
            }
        }

        stage('Test Docker Image') {
            steps {
                sh 'docker image inspect $IMAGE_NAME:$IMAGE_TAG'
            }
        }
    }
}
