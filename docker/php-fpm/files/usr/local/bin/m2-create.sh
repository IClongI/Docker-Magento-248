#!/bin/bash

set -e

test -n "$MAGENTO_BASE_DIR"
cd "$MAGENTO_BASE_DIR"

pwd
ls


composer create-project --repository-url=https://repo.magento.com/ magento/project-community-edition=2.4.8-p1 .


echo " Link Nginx host  "
cp nginx.conf.sample nginx.conf

echo
echo
echo "  Installing PHP dependencies (composer)"
echo
composer install

echo
echo
echo "  Clearing env.php"
echo
if [ -e app/etc/env.php ]
then
  mv -fv app/etc/env.php ~/env.php
fi




#echo
#echo
#echo "  Clearing indices"
#echo
#curl -X DELETE 'http://opensearch:9200/_all'


echo "Current directory: $(pwd)"
ls -la
echo
echo "  Installing Magento"
echo
bin/magento setup:install \
    --base-url=http://m2demo.fr/ \
    --db-host=mariadb --db-name=m2demo_db --db-user=m2demo --db-password=magento \
    --admin-firstname=Magento --admin-lastname=User --admin-email=user@example.com \
    --admin-user=admin --admin-password=admin123 \
    --backend-frontname=admin_demo \
    --language=fr_FR --currency=EUR --timezone=Europe/Paris \
    --use-rewrites=1 \
    --search-engine=opensearch --opensearch-host=opensearch --opensearch-port=9200 -vvv


bin/magento app:config:import --no-interaction
bin/magento setup:upgrade

echo
echo
echo "  Post installation config 2"
echo
bin/magento config:set --lock-env web/unsecure/base_url 'http://m2demo.fr/'

bin/magento config:set --lock-env admin/security/session_lifetime 604800

bin/magento config:set --lock-env dev/static/sign 0

bin/magento module:disable Magento_TwoFactorAuth Magento_AdminAdobeImsTwoFactorAuth


echo " INSTALL SAMPLE DATA "
bin/magento sampledata:deploy
bin/magento setup:upgrade

echo
echo
echo "  Reindexing"
echo
bin/magento indexer:reindex
