terraform {
  backend "s3" {
    bucket = "kunda-eks-terraform-state-2026"
    key    = "eks-cluster/terraform.tfstate"
    region = "ap-south-1"
  }
}