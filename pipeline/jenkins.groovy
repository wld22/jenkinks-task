pipeline {
    agent any
    
    parameters {
        string(name: 'GIT_BRANCH', defaultValue: 'main', description: 'Git branch to build')
        choice(name: 'PLATFORM', choices: ['linux', 'windows', 'macos'], description: 'Target platform for build')
        booleanParam(name: 'RUN_TESTS', defaultValue: true, description: 'Run tests after build')
    }
    
    environment {
        REPO_URL = 'https://github.com/wld22/jenkinks-task.git'
    }
    
    stages {
        stage('Checkout') {
            steps {
                git branch: "${params.GIT_BRANCH}", url: "${env.REPO_URL}"
            }
        }
        
        stage('Build') {
            steps {
                script {
                    if (params.PLATFORM == 'linux') {
                        sh 'echo "Building for Linux"'
                        sh './build-linux.sh'  // Заміни на свої скрипти
                    } else if (params.PLATFORM == 'windows') {
                        bat 'echo Building for Windows'
                        bat 'build-windows.bat'
                    } else if (params.PLATFORM == 'macos') {
                        sh 'echo "Building for MacOS"'
                        sh './build-macos.sh'
                    } else {
                        error("Unsupported platform: ${params.PLATFORM}")
                    }
                }
            }
        }
        
        stage('Test') {
            when {
                expression { return params.RUN_TESTS }
            }
            steps {
                script {
                    if (params.PLATFORM == 'linux' || params.PLATFORM == 'macos') {
                        sh './run-tests.sh'
                    } else if (params.PLATFORM == 'windows') {
                        bat 'run-tests.bat'
                    }
                }
            }
        }
    }
    
    post {
        success {
            echo 'Build and tests completed successfully.'
        }
        failure {
            echo 'Build or tests failed.'
        }
    }
}
