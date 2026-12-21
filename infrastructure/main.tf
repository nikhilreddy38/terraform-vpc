
module "vpc" {
  source   = "./modules/vpc"
  vpc_cidr = "10.0.0.0/16"
}

module "internet_gateway" {
  source = "./modules/internet_gateway"
  vpc_id = module.vpc.vpc_id
}

module "public_subnet" {
  source      = "./modules/public_subnet"
  vpc_id      = module.vpc.vpc_id
  subnet_cidr = "10.0.1.0/24"
  az          = "ap-south-1a"
}

module "private_subnet" {
  source      = "./modules/private_subnet"
  vpc_id      = module.vpc.vpc_id
  subnet_cidr = "10.0.2.0/24"
  az          = "ap-south-1b"
}

module "public_route_table" {
  source = "./modules/public_route_table"
  vpc_id = module.vpc.vpc_id
  igw_id = module.internet_gateway.igw_id
}

module "private_route_table" {
  source = "./modules/private_route_table"
  vpc_id = module.vpc.vpc_id
}

module "route_association" {
  source = "./modules/route_association"

  public_subnet_id       = module.public_subnet.public_subnet_id
  private_subnet_id      = module.private_subnet.private_subnet_id
  public_route_table_id  = module.public_route_table.public_route_table_id
  private_route_table_id = module.private_route_table.private_route_table_id
}

