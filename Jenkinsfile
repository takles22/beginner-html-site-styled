pipeline {
    agent { label 'slave2' }

    stages {
        stage('Checkout') {
            steps {
                checkout scm
            }
        }

        stage('Build Docker Image') {
            steps {
                sh 'docker build -t beginner-html-site:latest .'
            }
        }

        stage('Deploy Container on Port 99') {
            steps {
                sh '''
                    docker rm -f html-site-container || true
                    docker run -d --name html-site-container -p 99:80 beginner-html-site:latest
                '''
            }
        }
    }
}
