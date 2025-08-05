#!/usr/bin/env bash

CONFIG=${1-m}
PORT=${2-27017}

#mongosh --host ${CONFIG}/mongodb-local.computer --port ${PORT} --tls --tlsCAFile tls/root-ca-1.pem --tlsCertificateKeyFile tls/private/client-key-cert.pem --username admin --password tester --authenticationDatabase admin
mongosh --host ${CONFIG}/mongodb-local.computer --port ${PORT} --tls --tlsCAFile tls/root-ca-1.pem --tlsCertificateKeyFile tls/private/client-key-cert.pem --authenticationMechanism MONGODB-X509 --authenticationDatabase '$external'
#mongosh --host ${CONFIG}/mongodb-local.computer --port ${PORT} --tls --tlsCAFile tls/root-ca.pem --username admin --password tester 
