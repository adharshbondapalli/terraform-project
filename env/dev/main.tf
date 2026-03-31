module "myec2"{
    source="../../modules/ec2"
server_name = var.instance_type
    
}
module "s3"{
    source="../../modules/s3"
}
output "myiphigigii"{
    value= module.myec2.naaistam
}
