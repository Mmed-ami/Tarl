# ================= Configuration =================
$containerName = "postgres-container"
$dbName = "tarl_users"
$dbPassword = "admin"
$backendPath = "C:\Users\Toshiba\Desktop\PFE\Plateforme_Tarl\backend"

# ================= Vérification du conteneur =================
$container = docker ps -a --filter "name=$containerName" --format "{{.Names}}"

if ($container -eq $containerName) {
    Write-Host "Le conteneur $containerName existe."

    $status = docker inspect -f '{{.State.Running}}' $containerName
    if ($status -ne "true") {
        Write-Host "Le conteneur n'est pas en marche. Démarrage..."
        docker start $containerName
    } else {
        Write-Host "Le conteneur est déjà en marche."
    }
} else {
    Write-Host "Le conteneur n'existe pas. Création et démarrage..."
    docker run -d -p 5432:5432 --name $containerName -e POSTGRES_PASSWORD=$dbPassword -e POSTGRES_DB=$dbName postgres:15
}

# ================= Lancement du backend =================
Write-Host "Démarrage du backend Spring Boot..."
cd $backendPath

# Rediriger stdout et stderr vers un fichier log sur le bureau
$mavenLog = "$env:USERPROFILE\Desktop\backend-maven.log"
Write-Host "Toutes les sorties Maven seront enregistrées dans $mavenLog"

# Lancer Spring Boot et rediriger les logs
mvn spring-boot:run *> $mavenLog
