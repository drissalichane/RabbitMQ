# TP-29: Start RabbitMQ Container

Write-Host "Pulling RabbitMQ image..."
docker pull rabbitmq:3.12.9-management

Write-Host "Starting RabbitMQ container..."
docker run -d --hostname rabbit --name rabbit-server -p 15672:15672 -p 5672:5672 rabbitmq:3.12.9-management

Write-Host "Done. Access UI at http://localhost:15672"
