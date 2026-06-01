terraform {
  backend "s3" {
    bucket       = "haabne-ecs-terraform-state"
    key          = "ecs-fargate-flask-app/terraform.tfstate"
    region       = "us-east-1"
    use_lockfile = true
    encrypt      = true
  }
}