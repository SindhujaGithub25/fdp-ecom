pipeline {
    agent any

    environment {
        IMAGE_NAME = 'fdp-ecom:v1'
    }

    stages {
        stage('1. Checkout Code') {
            steps {
                git branch: 'main', url: 'https://github.com/nbms12/fdp-ecom.git'
            }
        }

        stage('2. Build Docker Image') {
            steps {
                sh 'docker build -t ${IMAGE_NAME} .'
            }
        }

        stage('3. Load Image into Minikube') {
            steps {
                sh 'minikube image load ${IMAGE_NAME}'
            }
        }

        stage('4. Deploy to Minikube') {
            steps {
                sh '''
                kubectl delete pod ecom-pod
                kubectl apply -f ecom-k8s.yaml
                kubectl wait --for=condition=Ready pod/ecom-pod --timeout=120s
                kubectl port-forward --address 0.0.0.0 svc/ecom-service 30090:80 &
                '''
            }
        }
    }

    post {
        success {
            echo 'CI/CD Pipeline succeeded! App built and deployed to Minikube.'
        }
        failure {
            echo 'Pipeline failed. Check the Jenkins console logs.'
        }
    }
}
