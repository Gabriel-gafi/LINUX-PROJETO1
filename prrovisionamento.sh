#!/bin/bash

# criar diretorios 
mkdir /publico /adm /ven /sec

# criar grupos 
groupadd GRP_ADM
groupadd GRP_VEN
groupadd GRP_SEC

# criar usuários com grupo primario e diretorio home , shell bash 
useradd joao  -m -s /bin/bash -G GRP_ADM -p $(openssl passwd -1 senha123)
useradd carlos  -m -s /bin/bash -G GRP_ADM -p $(openssl passwd -1 senha123)
useradd maria  -m -s /bin/bash -G GRP_ADM -p $(openssl passwd -1 senha123) 
useradd debora  -m -s /bin/bash -G GRP_VEN -p $(openssl passwd -1 senha123)
useradd sebastiana -m -s /bin/bash -G GRP_VEN -p $(openssl passwd -1 senha123)
useradd roberto -m -s /bin/bash -G GRP_VEN -p $(openssl passwd -1 senha123)
useradd josefina  -m -s /bin/bash -G GRP_SEC -p $(openssl passwd -1 senha123)
useradd amanda  -m -s /bin/bash -G GRP_SEC -p $(openssl passwd -1 senha123)
useradd rogerio  -m -s /bin/bash -G GRP_SEC -p $(openssl passwd -1 senha12)

#especificando diretorios e permissões . 

chown root:GRP_ADM /adm
chown root:GRP_VEN /ven
chown root:GRP_SEC /sec
chown root:root /publico

chmod 770 /adm
chmod 770 /ven
chmod 770 /sec
chmod 777 /publico

