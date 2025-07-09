check: .env
	docker version
	docker-compose version
	docker-compose config

help:
	@echo
	@echo "Available commands:"
	@echo
	@echo "  check      : Check and print final docker compose configuration. (default action)"
	@echo "  build      : (Re-)build containers."
	@echo "  up         : Start the stack in foreground (Ctrl+C to stop)."
	@echo "  start      : Start the stack in background."
	@echo "  stop       : Stop the stack."
	@echo "  install    : Do the magento install procedure."
	@echo "  bash       : Start a shell on the php container with the magento user."
	@echo "  grunt-watch: Start grunt watch."
	@echo "  xdebug-on  : Enable xdebug (requires restarting the stack for php web)."
	@echo "  xdebug-off : Disable xdebug (requires restarting the stack for php web)."
	@echo "  clear      : Clear containers and associated volumes."
	@echo "  help       : Display this help."
	@echo


.env:
	./initenv.sh

build: check
	docker-compose build
build-force: check
	docker-compose build --no-cache


up: check
	docker-compose up

start: check
	docker-compose up -d

stop:
	docker-compose stop

nginx-reload:
	docker-compose exec nginx nginx -s reload

bash:
	docker-compose exec -u magento php-fpm bash


first-install:
	docker-compose exec -u magento php-fpm m2-create.sh

install:
	docker-compose exec -u magento php-fpm m2-install.sh

# This file is an indicator that npm is fully installed
src/node_modules/phantomjs-prebuilt:
	docker-compose exec -u magento php-fpm m2-npm-install.sh
grunt-watch: src/node_modules/phantomjs-prebuilt
	docker-compose exec -u magento php-fpm m2-grunt-watch.sh


clear:
	docker-compose down --volumes