provider "aws" {
    region = "us-east-1"
}
module "vpc"{
    source = "./vpc"

    private_subnet_ids = [
        "subnet-026cd5c8bb3c3b222",
        "subnet-0a67a01673c33cef6",
        "subnet-0c0dd0866ec20bf86"
    ]
}



   