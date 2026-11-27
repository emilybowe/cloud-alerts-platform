resource "aws_db_instance" "db" {
  allocated_storage    = 20
  db_name              = "cloudalert"
  engine               = "postgres"
  engine_version       = "18"
  instance_class       = "db.t4g.micro"
  username             = "cloudalert"
  skip_final_snapshot  = true
  backup_retention_period = 0
  db_subnet_group_name = aws_db_subnet_group.db.name
  vpc_security_group_ids = [aws_security_group.db.id]
  manage_master_user_password = true
  multi_az = false
  publicly_accessible = false
  identifier = var.project_name
}

resource "aws_security_group" "db" {
  name = var.project_name + "-db"
  description = "Postgres"
  vpc_id = module.vpc.vpc_id
  tags = {
    Project = var.project_name
    Environment = "dev"
  }
}

resource "aws_db_subnet_group" "db" {
  name       = var.project_name + "-db"
  subnet_ids = module.vpc.private_subnets

  tags = {
    Project = var.project_name
    Environment = "dev"
  }
}



