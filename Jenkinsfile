pipeline {
    agent any

    environment {
        CONTAINER_NAME = "nestjs-app"
        IMAGE_NAME = "nestjs-image"
        EMAIL = "r36375762@gmail.com"
        PORT = "3000"
    }

    stages {
        stage('Clone Repo'){
            steps{
                git branch: 'main', url: 'https://github.com/r36375762-svg/Note-js'
            }
        }

        stage('Build Docker Image') {
            steps {
                sh 'docker build -t $IMAGE_NAME .'
            }
        }
        stage('Stop & Remove Previous Container') {
            steps {
                sh '''
                    docker stop $CONTAINER_NAME || true
                    docker rm $CONTAINER_NAME || true
                '''
            }
        }
        stage('Docker Container Run') {
            steps {
                sh '''
                    docker run -d -p ${PORT}:${PORT} --name $CONTAINER_NAME $IMAGE_NAME
                '''
            }
        }
        stage('Send Email Notification') {
            steps {
               emailext(
                subject: "NestJS App Deployed Successfully on EC2!",
                body: "Your Nest JS app is Deployed! http://http://54.145.244.138/:${PORT}/",
                to: "${EMAIL}"
               )
            }
        }

    }
}
// pipeline {
//     agent any

//     environment {
//         CONTAINER_NAME = "nestjs-app"
//         IMAGE_NAME     = "nesths-image"
//         EMAIL          = "r36375762@gmail.com"
//         PORT           = "3000"
//         EC2_IP         = "54.237.231.107"
//     }

//     stages {

//         stage('Clone Repo') {
//             steps {
//                 git branch: 'main', url: 'https://github.com/r36375762-svg/NoteJs-app'
//             }
//         }

//         stage('Build Docker Image') {
//             steps {
//                 sh 'docker build -t $IMAGE_NAME .'
//             }
//         }

//         stage('Stop & Remove Previous Container') {
//             steps {
//                 sh '''
//                     docker stop $CONTAINER_NAME || true
//                     docker rm $CONTAINER_NAME || true
//                 '''
//             }
//         }

//         stage('Free Port') {
//             steps {
//                 sh '''
//                     # Stop any other container still holding the port
//                     docker ps -q --filter "publish=${PORT}" | xargs -r docker stop
//                 '''
//             }
//         }

//         stage('Docker Container Run') {
//             steps {
//                 sh '''
//                     docker run -d -p ${PORT}:${PORT} --name $CONTAINER_NAME $IMAGE_NAME
//                 '''
//             }
//         }
//     }

//     post {
//         success {
//             emailext(
//                 subject: "NestJS App Deployed Successfully on EC2!",
//                 body: "Your Nest JS app is deployed! http://${EC2_IP}:${PORT}/\n\nBuild: ${BUILD_URL}",
//                 to: "${EMAIL}"
//             )
//         }
//         failure {
//             emailext(
//                 subject: "NestJS deployment FAILED",
//                 body: "The build failed. Check the console output: ${BUILD_URL}",
//                 to: "${EMAIL}"
//             )
//         }
//     }
// }


// pipeline {
//     agent any

//     environment {
//         APP_DIR       = "/var/www/nestjs-app"
//         APP_NAME      = "nestjs-app"
//         EMAIL         = "r36375762@gmail.com"
//         PORT          = "3000"
//         EC2_IP        = "54.237.231.107"
//     }

//     stages {

//         stage('Clone Repository') {
//             steps {
//                 git branch: 'main',
//                     url: 'https://github.com/r36375762-svg/NoteJs-app'
//             }
//         }

//         stage('Prepare Deployment Directory') {
//             steps {
//                 sh '''
//                     mkdir -p $APP_DIR
//                     rsync -av --delete \
//                         --exclude=node_modules \
//                         --exclude=.git \
//                         ./ $APP_DIR/
//                 '''
//             }
//         }

//         stage('Install Dependencies') {
//             steps {
//                 dir('/var/www/nestjs-app') {
//                     sh '''
//                         if [ -f package-lock.json ]; then
//                             npm ci
//                         else
//                             npm install
//                         fi
//                     '''
//                 }
//             }
//         }

//         stage('Build NestJS') {
//             steps {
//                 dir('/var/www/nestjs-app') {
//                     sh 'npm run build'
//                 }
//             }
//         }

//         stage('Start or Restart PM2') {
//             steps {
//                 dir('/var/www/nestjs-app') {
//                     sh '''
//                         if pm2 describe nestjs-app > /dev/null 2>&1; then
//                             pm2 restart nestjs-app --update-env
//                         else
//                             pm2 start dist/main.js --name nestjs-app
//                         fi

//                         pm2 save
//                     '''
//                 }
//             }
//         }

//         stage('Check Application') {
//             steps {
//                 sh '''
//                     pm2 list
//                     sleep 5
//                     curl -f http://127.0.0.1:${PORT}/ || exit 1
//                 '''
//             }
//         }
//     }

//     post {
//         success {
//             emailext(
//                 subject: "NestJS App Deployed Successfully!",
//                 body: """
//                 Your NestJS application is deployed successfully.

//                 Website: http://${EC2_IP}:${PORT}/

//                 Build: ${BUILD_URL}
//                 """,
//                 to: "${EMAIL}"
//             )
//         }

//         failure {
//             emailext(
//                 subject: "NestJS Deployment Failed",
//                 body: "Please check Jenkins build logs: ${BUILD_URL}",
//                 to: "${EMAIL}"
//             )
//         }
//     }
// }
