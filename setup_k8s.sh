#!/bin/bash

# 🔹 Script d'installation rapide d'un cluster Kubernetes (Master)

echo "==> Initialisation du master Kubernetes"

# Initialiser kubeadm
sudo kubeadm init --apiserver-advertise-address $(hostname -i) --pod-network-cidr=192.168.0.0/16

# Configurer kubectl pour l'utilisateur courant
mkdir -p $HOME/.kube
sudo cp -i /etc/kubernetes/admin.conf $HOME/.kube/config
sudo chown $(id -u):$(id -g) $HOME/.kube/config

echo "==> Installation du plugin réseau Calico"
kubectl apply -f https://docs.projectcalico.org/manifests/calico.yaml

echo "==> Cluster Kubernetes initialisé !"

# Afficher la commande kubeadm join pour les workers
echo "---------------------------------------------"
echo "Copiez cette commande pour les worker nodes :"
kubeadm token create --print-join-command
echo "---------------------------------------------"

echo "Vous pouvez vérifier l'état du cluster avec :"
echo "kubectl get nodes"