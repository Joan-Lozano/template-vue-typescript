pipeline {
    agent any
    environment {
        MESSAGE_API = "${env.TELEGRAM_API}"
        MESSAGE_USER= "${env.TELEGRAM_USER_SEND}"
    }
    stages {
        stage ('Obtener el nombre de la imagen'){
            steps{
                script{
                    def imageName = readFile('DOCKER_NAME').trim()
                    def fullImage = "${env.DOCKER_USER_NAME}/${imageName}"
                    env.DOCKER_IMAGE = fullImage
                    echo "Nombre de la imagen:${env.DOCKER_IMAGE}"
                }
            }
        }

        stage('Obtener el tag para la imagen y la rama') {
            
             steps {
                script {
                    // Leemos el contenido del archivo
                    def version = ''
                    def tag = ''
                    if(fileExists('configVersion')){
                        tag = readFile('configVersion').trim()
                    }else{
                        if(!fileExists('VERSION')){
                            error("El archivo VERSION o configVersion no existe. Abortando el pipeline.")  
                        }
                        tag = readFile('VERSION').trim()
                    }
                    if(env.BRANCH_NAME == 'production'){
                        version = tag
                    }else if(env.BRANCH_NAME == 'pre-production'){
                        version = 'PP.' + tag
                    }else if(env.BRANCH_NAME == 'development'){
                        version = 'DEV.' + tag
                    }else{
                        error("rama no hecha para despliegue")
                    }
                    env.DEPLOY_VERSION = tag
                    env.IMAGE_TAG = version
                    echo "Versión obtenida desde configVersion: ${env.IMAGE_TAG}"
                }
            }
        }
        stage('Construir Imagen Docker') {
            steps {
                 script {
                    if(fileExists('DOCKER_DIR')){
                        def dirname = readFile('DOCKER_DIR').trim()
                        def image1 = docker.build("${env.DOCKER_IMAGE}:${env.IMAGE_TAG}","--build-arg DEPLOY_VERSION=${env.DEPLOY_VERSION} -f ${dirname} .")
                    }else{
                        def image = docker.build("${env.DOCKER_IMAGE}:${env.IMAGE_TAG}","--build-arg DEPLOY_VERSION=${env.DEPLOY_VERSION} .")
                    }
                    echo "Imagen construida: ${env.DOCKER_IMAGE}:${env.IMAGE_TAG}"

                }
            }
        }
        
        stage('Push a DockerHub') {
            steps {
                withCredentials([usernamePassword(credentialsId: 'docker_credential', usernameVariable: 'DOCKER_USER', passwordVariable: 'DOCKER_PASS')]) {
                    script {
                         sh "echo \$DOCKER_PASS | docker login -u \$DOCKER_USER --password-stdin"
                         sh "docker push ${env.DOCKER_IMAGE}:${env.IMAGE_TAG}"
                         sh "docker rmi ${env.DOCKER_IMAGE}:${env.IMAGE_TAG} || true"
                         sh "docker logout"
                    }
                }
            }
        }
    }
     post {
        success {
            script {
                    def mensaje = "La imagen fue subida exitosamente a Docker Hub: ${env.DOCKER_IMAGE}:${env.IMAGE_TAG}"
                    def contenido = mensaje.replace('"', '\\"') // Escapar comillas si es necesario
                     // Construir el JSON
                    def payload = """{
  "recipients": [$MESSAGE_USER],
  "content": "${contenido}"
}"""
                    // Guardar a un archivo temporal
                    writeFile file: 'payload.json', text: payload
                    echo "📦 Payload generado:"
                    sh "cat payload.json"
                    // Ejecutar curl enviando el JSON
                    sh """curl -X POST ""$MESSAGE_API"" -H "Content-Type: application/json" -d @payload.json"""
                }
        }
        failure {
           script {
                    def mensaje = "error al crear imagen ${env.DOCKER_IMAGE}:${env.IMAGE_TAG}  Descripcion de Error: ${currentBuild.description ?: 'sin descripcion'} revisa jenkins para mas informacion"
                    def contenido = mensaje.replace('"', '\\"') // Escapar comillas si es necesario
                       def payload = """{
  "recipients": [$MESSAGE_USER],
  "content": "${contenido}"
}"""
                    // Guardar a un archivo temporal
                    writeFile file: 'payload.json', text: payload
                    // Ejecutar curl enviando el JSON
                    sh """ curl -X POST "$MESSAGE_API" -H "Content-Type: application/json" -d @payload.json"""
                }
        }
    }
}