#!/bin/bash
# Script interactif pour Kubernetes sur PWK

while true; do
  echo "===================================="
  echo "   Menu Kubernetes - Play-with-K8s"
  echo "===================================="
  echo "1) Lister les nœuds du cluster"
  echo "2) Lister les pods dans tous les namespaces"
  echo "3) Lister les deployments dans tous les namespaces"
  echo "4) Créer un namespace de test"
  echo "5) Déployer un pod nginx dans le namespace test"
  echo "6) Lister les pods dans le namespace test"
  echo "7) Supprimer le namespace test"
  echo "8) Quitter"
  echo "===================================="
  
  read -p "Choisis une option (1-8) : " choix
  
  case $choix in
    1)
      echo "==> Liste des nœuds"
      kubectl get nodes
      ;;
    2)
      echo "==> Liste des pods"
      kubectl get pods --all-namespaces
      ;;
    3)
      echo "==> Liste des deployments"
      kubectl get deployments --all-namespaces
      ;;
    4)
      echo "==> Création du namespace 'test'"
      kubectl create namespace test
      ;;
    5)
      echo "==> Déploiement du pod nginx dans 'test'"
      kubectl run nginx --image=nginx --namespace=test
      ;;
    6)
      echo "==> Liste des pods dans 'test'"
      kubectl get pods -n test
      ;;
    7)
      echo "==> Suppression du namespace 'test'"
      kubectl delete namespace test
      ;;
    8)
      echo "Au revoir !"
      exit 0
      ;;
    *)
      echo "Option invalide, réessaie."
      ;;
  esac
  
  echo "Appuie sur Entrée pour revenir au menu..."
  read
done
