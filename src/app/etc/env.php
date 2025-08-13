<?php
return [
    'remote_storage' => [
        'driver' => 'file'
    ],
    'backend' => [
        'frontName' => 'admin_demo'
    ],
    'cache' => [
        'graphql' => [
            'id_salt' => 'm2frRBlGWiSBHUxyHTgUKpnUJ3DvHYXO'
        ],
        'frontend' => [
            'default' => [
                'id_prefix' => 'd19_'
            ],
            'page_cache' => [
                'id_prefix' => 'd19_'
            ]
        ],
        'allow_parallel_generation' => false
    ],
    'config' => [
        'async' => 0
    ],
    'queue' => [
        'consumers_wait_for_messages' => 1
    ],
    'crypt' => [
        'key' => 'base64ClvGwaX8sOXjVnGak/fgTHfACBu7g9PX45Wi1VB3D1U='
    ],
    'db' => [
        'table_prefix' => '',
        'connection' => [
            'default' => [
                'host' => 'mariadb',
                'dbname' => 'm2demo_db',
                'username' => 'm2demo',
                'password' => 'magento',
                'model' => 'mysql4',
                'engine' => 'innodb',
                'initStatements' => 'SET NAMES utf8;',
                'active' => '1',
                'driver_options' => [
                    1014 => false
                ]
            ]
        ]
    ],
    'resource' => [
        'default_setup' => [
            'connection' => 'default'
        ]
    ],
    'x-frame-options' => 'SAMEORIGIN',
    'MAGE_MODE' => 'default',
    'session' => [
        'save' => 'files'
    ],
    'lock' => [
        'provider' => 'db'
    ],
    'directories' => [
        'document_root_is_pub' => true
    ],
    'cache_types' => [
        'config' => 1,
        'layout' => 1,
        'block_html' => 1,
        'collections' => 1,
        'reflection' => 1,
        'db_ddl' => 1,
        'compiled_config' => 1,
        'eav' => 1,
        'customer_notification' => 1,
        'config_integration' => 1,
        'config_integration_api' => 1,
        'graphql_query_resolver_result' => 1,
        'full_page' => 1,
        'config_webservice' => 1,
        'translate' => 1
    ],
    'downloadable_domains' => [
        'm2demo.fr'
    ],
    'install' => [
        'date' => 'Wed, 13 Aug 2025 08:19:44 +0000'
    ],
    'system' => [
        'default' => [
            'web' => [
                'unsecure' => [
                    'base_url' => 'http://m2demo.fr/'
                ]
            ],
            'admin' => [
                'security' => [
                    'session_lifetime' => '604800'
                ]
            ],
            'dev' => [
                'static' => [
                    'sign' => '0'
                ]
            ]
        ]
    ]
];
