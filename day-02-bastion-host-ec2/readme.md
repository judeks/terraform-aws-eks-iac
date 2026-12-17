# Architecture VPC AWS 3-Tiers avec Terraform

Ce dépôt permet de déployer une architecture VPC 3-tiers évolutive et optimisée en coûts sur AWS (`us-east-1`) pour un environnement de **staging**, en utilisant le module officiel `terraform-aws-modules/vpc/aws`.

## Aperçu de l'architecture

![Architecture VPC](../images/aws-vpc-architecture-3-tier.png)

* **CIDR du VPC :** `10.0.0.0/16` réparti sur 2 zones de disponibilité (`us-east-1a`, `us-east-1b`).
* **Sous-réseaux publics (Public Subnets) :** `10.0.101.0/24`, `10.0.102.0/24` (Internet Gateway & NAT Gateway).
* **Sous-réseaux privés (Private Subnets) :** `10.0.121.0/24`, `10.0.122.0/24` (Couche applicative / instances EC2).
* **Sous-réseaux de base de données (Database Subnets) :** `10.0.131.0/24`, `10.0.132.0/24` (Table de routage isolée, aucun accès Internet).
* **Optimisation des coûts :** Utilisation d'une seule passerelle NAT (`single_nat_gateway = true`) afin de réduire les coûts hors-production.

## Prérequis

* [Terraform](https://hashicorp.com) >= 1.17.2
* [AWS CLI](https://amazon.com) configuré avec les identifiants appropriés
* creer un key pair et enregistrer dans un dossier provate-key
* cd private-key et chmod 400 nom-key.pem for using ssh connexion
* add security group

## Structure du projet

* `main.tf` : Configuration principale de l'infrastructure appelant le module officiel VPC d'AWS.
* `providers.tf` : Contraintes de version de Terraform et configuration du fournisseur AWS (`us-east-1`).
* `variables.tf` : Définition des variables d'entrée pour le module VPC.
* `locals.tf` : Valeurs locales et standardisation des tags de ressources (`Type`, `Environment`, `Owner`).
* `terraform.tfvars` : Valeurs par défaut des variables pour l'environnement de staging.
* `outputs.tf` : Attributs du VPC exportés (ID du VPC, IDs des sous-réseaux, IP de la NAT Gateway).

## Utilisation

1. **Initialiser le répertoire de travail :**
   ```bash
   terraform init
   ```

2. **Valider la configuration :**
   ```bash
   terraform validate
   ```

3. **Prévisualiser le plan d'exécution :**
   ```bash
   terraform plan
   ```

4. **Déployer l'infrastructure :**
   ```bash
   terraform apply
   ```

5. **Supprimer les ressources (pour éviter des frais AWS continus) :**
   ```bash
   terraform destroy
   ```
