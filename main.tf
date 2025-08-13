module "dev-app" {
    source = "./modules"
    my_env = "dev"
    instance_type = "t2.micro"
    ami_id = "ami-020cba7c55df1f615"
}
module "Staging-app" {
    source = "./modules"
    my_env = "staging"
    instance_type = "t2.medium"
    ami_id = "ami-020cba7c55df1f615"
}
module "production" {
    source = "./modules"
    my_env = "prod"
    instance_type = "t2.medium"
    ami_id = "ami-020cba7c55df1f615"
}
