// pipeline {
//     agent any

//     parameters {
//         choice(
//             name: 'ACTION',
//             choices: ['apply', 'destroy'],
//             description: 'Select the action to perform'
//         )
//     }

//     stages {

//         stage('Checkout') {
//             steps {
//                 git branch: 'dev',
//                     url: 'https://github.com/kunda03/eks-cluster-deployment.git'
//             }
//         }

//         stage('Terraform Init') {
//             steps {
//                 sh 'terraform init -reconfigure'
//             }
//         }

//         stage('Terraform Validate') {
//             steps {
//                 sh 'terraform validate'
//             }
//         }

//         stage('Terraform Plan') {
//             steps {
//                 sh 'terraform plan'
//             }
//         }

//         stage('Action') {
//             steps {
//                 script {
//                     switch (params.ACTION) {

//                         case 'apply':
//                             echo 'Executing Apply...'
//                             sh 'terraform apply --auto-approve'
//                             break

//                         case 'destroy':
//                             echo 'Executing Destroy...'
//                             sh 'terraform destroy --auto-approve'
//                             break

//                         default:
//                             error 'Unknown action'
//                     }
//                 }
//             }
//         }
//     }

//     post {
//         success {
//             echo 'Terraform operation completed successfully!'
//         }

//         failure {
//             echo 'Terraform operation failed!'
//         }
//     }
// }


pipeline {
    agent any

    stages {

        stage('Checkout') {
            steps {
                git branch: 'dev',
                    url: 'https://github.com/kunda03/eks-cluster-deployment.git'
            }
        }

        stage('Terraform Init') {
            steps {
                sh 'terraform init -reconfigure'
            }
        }

        stage('Terraform Validate') {
            steps {
                sh 'terraform validate'
            }
        }

        stage('Terraform Plan') {
            steps {
                sh 'terraform plan'
            }
        }
    }

    post {
        success {
            echo 'Terraform Plan completed successfully!'
        }

        failure {
            echo 'Terraform operation failed!'
        }
    }
}