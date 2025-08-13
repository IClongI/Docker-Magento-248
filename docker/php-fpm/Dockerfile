FROM debian:trixie
ARG MAGENTO_USER_ID
ARG MAGENTO_USER_GROUP_ID
ARG PHP_VER=8.3

# Base packages + UTF-8 locale
RUN \
    apt update && \
    apt install -y locales wget curl xz-utils apt-transport-https lsb-release ca-certificates && \
    locale-gen C.UTF-8 && \
    locale-gen en_US.UTF-8

# Using Sury PHP repo to have a specific PHP version
#  > Actually not, sticking to the distrib
RUN \
    wget -O /etc/apt/trusted.gpg.d/php.gpg https://packages.sury.org/php/apt.gpg && \
	sh -c 'echo "deb https://packages.sury.org/php/ $(lsb_release -sc) main" | tee /etc/apt/sources.list.d/php.list' && \
	apt update && \
	apt -y install php8.3


# Npm & grunt
# Using downloaded node binaries since debian's version outdated (warning when running npm)
ENV NODEJS_VER v16.17.0
ENV NODEJS_URL "https://nodejs.org/dist/$NODEJS_VER/node-$NODEJS_VER-linux-x64.tar.xz"
ENV NODEJS_DIR "node-$NODEJS_VER-linux-x64"
ENV NODEJS_PATH "/usr/local/$NODEJS_DIR"
ENV PATH "$NODEJS_PATH/bin:$PATH"
RUN \
    cd /root && \
    wget "$NODEJS_URL" -O nodejs.tar.xz && \
    tar xJf nodejs.tar.xz && \
    mv -v "$NODEJS_DIR" "$NODEJS_PATH" && \
    npm install -g grunt-cli && \
    cd -

# Install php/php-fpm and extensions
# Requirements: https://devdocs.magento.com/guides/v2.4/install-gde/system-requirements-tech.html#required-php-extensions
# Additional: xdebug
RUN \
    apt install --no-install-recommends -y \
        php${PHP_VER}-fpm \
        php${PHP_VER}-cli \
        php${PHP_VER}-bcmath \
        php${PHP_VER}-curl \
        php${PHP_VER}-gd \
        php${PHP_VER}-intl \
        php${PHP_VER}-mbstring \
        php${PHP_VER}-mysql \
        php${PHP_VER}-soap \
        php${PHP_VER}-xml \
        php${PHP_VER}-zip \
        php${PHP_VER}-xdebug



# Other packages (utils)
# openssh: for deploying on magento-deploy vhost
# git/unzip: for some composer dependencies
RUN \
    apt install -y \
        openssh-server \
        default-mysql-client \
        msmtp \
        less nano \
        unzip \
        git \
        net-tools procps

# Disable xdebug by default
RUN phpdismod xdebug

# Télécharger et installer Composer 2.7
RUN php -r "copy('https://getcomposer.org/installer', 'composer-setup.php');" \
    && php composer-setup.php --install-dir=/usr/local/bin --filename=composer --version=2.8.0 \
    && rm composer-setup.php


ENV MAGENTO_USER magento
ENV MAGENTO_USER_HOME /home/$MAGENTO_USER
ENV MAGENTO_BASE_DIR /var/www/magento
ENV MAGENTO_DEPLOY_BASE_DIR /var/www/magento-deploy


# Create magento user
RUN \
	# Removes any existing user/group with host ids before creating the new one (macOS cases with ids < 1000)
	existing_user_name="$(getent passwd $MAGENTO_USER_ID | cut -d: -f1)" && \
	([ -z "$existing_user_name" ] || userdel "$MAGENTO_USER") && \
	existing_group_name="$(getent group $MAGENTO_USER_GROUP_ID | cut -d: -f1)" && \
	([ -z "$existing_group_name" ] || groupdel "$MAGENTO_USER") && \
	groupadd --gid $MAGENTO_USER_GROUP_ID $MAGENTO_USER && \
	useradd --uid $MAGENTO_USER_ID --gid $MAGENTO_USER_GROUP_ID --create-home $MAGENTO_USER && \
	# Create composer home to allow using volume
	mkdir $MAGENTO_USER_HOME/.composer && chown $MAGENTO_USER: $MAGENTO_USER_HOME/.composer && \
	# Project home
	mkdir -p "$MAGENTO_BASE_DIR" && chown $MAGENTO_USER: "$MAGENTO_BASE_DIR" && \
	# Magento deploy root dir
	mkdir -p "$MAGENTO_DEPLOY_BASE_DIR" && chown $MAGENTO_USER: "$MAGENTO_DEPLOY_BASE_DIR" && \
	# User bashrc
	echo "export LC_ALL=C.UTF-8" >> $MAGENTO_USER_HOME/.bashrc && \
	echo "cd $MAGENTO_BASE_DIR" >> $MAGENTO_USER_HOME/.bashrc

# Add/overwrite files
COPY files /

# Actions after overwriting files
RUN \
    # Common php config
    ln -s /etc/php/common/*.ini /etc/php/$PHP_VER/fpm/conf.d/ && \
	ln -s /etc/php/common/*.ini /etc/php/$PHP_VER/cli/conf.d/ && \
	# Some files may have been addedd by COPY above
	chown -R $MAGENTO_USER: $MAGENTO_USER_HOME && \
	# Required for ssh deploy
    echo "$MAGENTO_USER:$MAGENTO_USER" | chpasswd && \
	echo "root:root" | chpasswd && \
    mkdir -p /var/run/sshd && \
    echo "AllowAgentForwarding yes" >> /etc/ssh/sshd_config && \
    echo "PermitRootLogin yes" >> /etc/ssh/sshd_config && \
	# Required to allow fpm to run
	mkdir -pv /run/php

CMD [ "php-fpm8.3", "--fpm-config", "/etc/php/8.3/fpm/php-fpm.conf", "--nodaemonize", "--force-stderr" ]
