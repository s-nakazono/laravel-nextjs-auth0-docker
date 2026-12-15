init:
	docker-compose up -d --build

up:
	docker-compose up -d

down:
	docker-compose down

dev
  docker-compose exec front yarn dev
