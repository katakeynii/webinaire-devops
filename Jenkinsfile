pipeline {
  agent any

  options {
    timestamps()
  }

  environment {
    APP_NAME = 'superapp'
    APP_PORT = '3003'
    IMAGE_TAG = "${env.BUILD_NUMBER}"
  }

  stages {
    stage('Checkout') {
      steps {
        checkout scm
      }
    }

    stage('Build Docker image') {
      steps {
        script {
          dockerImage = docker.build("${APP_NAME}:${IMAGE_TAG}")
        }
      }
    }

    stage('Deploy (Docker run)') {
      steps {
        sh '''
          set -e
          docker rm -f ${APP_NAME} || true
          docker run -d --name ${APP_NAME} -p ${APP_PORT}:${APP_PORT} ${APP_NAME}:${IMAGE_TAG}
        '''
      }
    }
  }

  post {
    success {
      sh 'docker tag ${APP_NAME}:${IMAGE_TAG} ${APP_NAME}:latest || true'
      echo "Deployed ${APP_NAME} on port ${APP_PORT}"
    }
    cleanup {
      sh 'docker image prune -f || true'
    }
  }
}


