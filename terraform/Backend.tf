terraform {
  backend "s3" {
    bucket       = "jean-devops-eks-tfstate-2026"
    key          = "dev/terraform.tfstate"
    region       = "us-east-1"
    encrypt      = true
    use_lockfile = true

    # For state locking
    #    dynamo_table = "eks-dynamo-prod"

  }
}
