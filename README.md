# Installation docker

### Mettre à jour le host

>/etc/hosts

```
127.0.0.1 m2demo.fr
::1 localhost
```

### Etape 1

>make build
> 
>make start

### Etape 2.1 (Optionelle si magento déjà installé cad si src n'est pas vide)

NB : Pour Antoine ; pas optionnel la première fois :p

Pour reinstallation complète; supprimer la totalité du contenu du répertoire src 
puis lancer : 

> make first-install


### Etape 2.2 (Inutile si 2.1 réalisé avant)

> make install



### Etape 3


Pour se connecter au container

> make bash


Pour accéder au site

http://m2demo.fr/

http://m2demo.fr/admin_demo