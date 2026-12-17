

module "vpc" {
  source  = "terraform-aws-modules/vpc/aws"
  version = "6.9.0"

  name   = var.vpc_name
  region = var.region
  cidr   = var.cidr_block

  # Définit les zones de disponibilité et les sous-réseaux privés et publics pour l'architecture à 3 niveaux
  azs             = data.aws_availability_zones.available_zones.names
  private_subnets = var.private_subnets
  public_subnets  = var.public_subnets


  # 1. Regroupe les sous-réseaux pour que AWS puisse y installer une base de données (RDS)
  create_database_subnet_group = true

  # 2. Crée une table de routage dédiée pour isoler la base de données d'Internet (sécurité)
  create_database_subnet_route_table = true

  # 3. Définit les deux plages d'adresses IP privées (dans 2 zones différentes pour la haute disponibilité)
  database_subnets = var.database_subnets

  # 4. Crée une passerelle NAT pour permettre aux instances dans les sous-réseaux privés d'accéder à Internet (Outbound Traffic)
  enable_nat_gateway = var.vpc_enable_nat_gateway

  # 5. Active la résolution DNS pour que les instances puissent résoudre les noms de domaine
  enable_dns_hostnames = var.vpc_enable_dns_hostnames

  # 6. Active le support DNS pour que les instances puissent utiliser les noms de domaine internes
  enable_dns_support = var.vpc_enable_dns_support

  # 7. Définit les balises pour les sous-réseaux privés et publics
  public_subnet_tags = {
    Type = "Public Subnets"
    "kubernetes.io/role/elb" = 1    
    "kubernetes.io/cluster/${local.cluster_name}" = "shared"        
  }
  # 8. Définit les balises pour les sous-réseaux privés
   private_subnet_tags = {
    Type = "private-subnets"
    "kubernetes.io/role/internal-elb" = 1    
    "kubernetes.io/cluster/${local.cluster_name}" = "shared"    
  }

  database_subnet_tags = {
    Type = "database-subnet"
  }

  tags = local.tags

  vpc_tags = local.tags

  # 9. Définit si une seule passerelle NAT doit être créée pour tous les sous-réseaux privés (True) ou si une passerelle NAT doit être créée pour chaque sous-réseau privé (False)  
  single_nat_gateway = var.vpc_single_nat_gateway

  # # 10. Définit si les instances dans les sous-réseaux publics doivent recevoir une adresse IP publique automatiquement (True) ou non (False)
  map_public_ip_on_launch = true



}
