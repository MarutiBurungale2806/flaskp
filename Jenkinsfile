pipeline {

    agent any

    stages {

        stage('Checkout') {
            steps {
                git branch: 'main',
                    url: 'https://github.com/MarutiBurungale2806/flaskp.git'
            }
        }


        stage('Build Flask Image') {
            steps {
                dir('backend') {
                    sh 'docker build -t flask-backend .'
                }
            }
        }


        stage('Build Express Image') {
            steps {
                dir('frontend') {
                    sh 'docker build -t express-frontend .'
                }
            }
        }


        stage('Deploy Flask') {
            steps {
                sh '''
                docker rm -f flask-backend || true

                docker run -d \
                --name flask-backend \
                -p 7000:7000 \
                flask-backend
                '''
            }
        }


        stage('Deploy Express') {
            steps {
                sh '''
                docker rm -f express-frontend || true

                docker run -d \
                --name express-frontend \
                -p 3000:3000 \
                express-frontend
                '''
            }
        }

    }


    post {
        success {
            echo "Deployment Successful"
        }

        failure {
            echo "Deployment Failed"
        }
    }
}