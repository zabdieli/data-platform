# Makefile pour le TP Data Platform

# Initialiser Docker Swarm et secrets
init:
	docker swarm init || true
	echo "airflow_pwd" | docker secret create airflow_db_pwd - || true
	echo "mlflow_pwd" | docker secret create mlflow_db_pwd - || true
	echo "minio_pwd" | docker secret create minio_root_pwd - || true

# Lancer le projet
up: init
	docker stack deploy -c docker-compose.yml data_stack

# Arrêter le projet
down:
	docker stack rm data_stack
