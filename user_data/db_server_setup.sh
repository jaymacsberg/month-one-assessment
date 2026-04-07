#!/bin/bash
set -xe

yum update -y
amazon-linux-extras enable postgresql14
yum clean metadata
yum install -y postgresql postgresql-server postgresql-contrib

postgresql-setup initdb
systemctl enable postgresql
systemctl start postgresql

sed -i "s/^#listen_addresses = 'localhost'/listen_addresses = '*'/" /var/lib/pgsql/data/postgresql.conf
echo "host    all             all             10.0.0.0/16            md5" >> /var/lib/pgsql/data/pg_hba.conf

systemctl restart postgresql

sudo -u postgres psql <<EOF
ALTER USER postgres WITH PASSWORD '${db_password}';
CREATE USER ${db_user} WITH PASSWORD '${db_password}';
CREATE DATABASE ${db_name};
GRANT ALL PRIVILEGES ON DATABASE ${db_name} TO ${db_user};
EOF
