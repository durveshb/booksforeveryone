pipeline {
    agent any // The build can run on any available agent

    environment {
        // Define common variables for the build
        // Adjust YOUR_APP_NAME and DOCKER_IMAGE_NAME
        DOCKER_IMAGE_NAME = "booksforeveryone-app"
        APP_NAME = "books-for-everyone"
        APP_JAR_PATH = "target/*.jar" // Assuming standard Maven/Gradle build output
    }

    stages {
        // --- STAGE 1: Checkout Code ---
        stage('Checkout') {
            steps {
                // Assuming you've configured SCM (Git) in the Jenkins job settings
                // This step is often implicit or configured in the job UI.
                script {
                    echo "Checking out code..."
                }
            }
        }

        // --- STAGE 2: Build Application JAR ---
        stage('Build Spring Boot App') {
            steps {
                // Use a temporary Maven/Gradle container to build the app
                // This avoids installing build tools on the Jenkins agent
                sh 'docker run --rm -v $(pwd):/app -v ~/.m2:/root/.m2 maven:3.8-openjdk-17-slim sh -c "cd /app && mvn clean package -DskipTests"'
                // OR for Gradle:
                // sh 'docker run --rm -v $(pwd):/app -v ~/.gradle:/home/gradle/.gradle gradle:7.5-jdk17 sh -c "cd /app && gradle build -x test"'
            }
        }

        // --- STAGE 3: Build Docker Image ---
        stage('Build Docker Image') {
            steps {
                // Build the Docker image using the Dockerfile in the repository root
                sh "docker build -t ${DOCKER_IMAGE_NAME}:latest ."
            }
        }

        // --- STAGE 4: Deploy (Update Docker Compose Stack) ---
        stage('Deploy to Local Stack') {
            steps {
                script {
                    echo "Stopping and removing existing application container..."
                    // Shut down only the application container to preserve the DB state
                    sh "docker-compose stop ${APP_NAME}"
                    sh "docker-compose rm -f ${APP_NAME}"

                    echo "Starting the application with the new image..."
                    // This command uses the image we just built and tagged as 'latest'
                    sh "docker-compose up -d ${APP_NAME}"
                }
            }
        }

        // --- STAGE 5: Clean Up ---
        stage('Clean Up') {
            steps {
                // Remove the locally built JAR file and temporary images if needed
                sh "rm -rf target/"
            }
        }
    }

    post {
        always {
            // Send email/Slack notifications, or perform general cleanup
            echo 'Pipeline finished!'
        }
        success {
            echo 'Build and Deployment Succeeded! 🎉'
        }
        failure {
            echo 'Build Failed! 💔'
        }
    }
}