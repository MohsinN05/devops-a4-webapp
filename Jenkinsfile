pipeline {
    agent any

    environment {
        IMAGE      = 'mohsinn05/devops-a4-web'
        TAG        = "${env.BUILD_NUMBER}"
        KUBECONFIG = '/var/lib/jenkins/.kube/config'
    }

    triggers {
        // Triggered by a push to the GitHub repository (webhook)
        githubPush()
    }

    stages {
        stage('Checkout') {
            steps {
                checkout scm
                sh 'echo "RESPONSE_DELAY = $(cat RESPONSE_DELAY) second(s)"'
            }
        }

        stage('Build Image') {
            steps {
                sh 'docker build -t $IMAGE:$TAG -t $IMAGE:latest .'
            }
        }

        stage('Push to Docker Hub') {
            steps {
                withCredentials([usernamePassword(credentialsId: 'dockerhub',
                                                  usernameVariable: 'DOCKER_USER',
                                                  passwordVariable: 'DOCKER_PASS')]) {
                    sh '''
                        echo "$DOCKER_PASS" | docker login -u "$DOCKER_USER" --password-stdin
                        docker push $IMAGE:$TAG
                        docker push $IMAGE:latest
                    '''
                }
            }
        }

        stage('Deploy to K3s') {
            steps {
                sh '''
                    kubectl set image deployment/webapp-deployment php-apache=$IMAGE:$TAG
                    kubectl rollout status deployment/webapp-deployment --timeout=180s
                    kubectl get pods -o wide
                '''
            }
        }
    }

    post {
        always {
            sh 'docker logout || true'
        }
    }
}
