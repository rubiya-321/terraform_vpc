locals {
  common_tags = {
   project = "roboshop"
   environment ="dev"
   terraform = true
  }

  vpc_final_tags = merge (
   local.common_tags, {
   
   Name = "${var.project}-${var.environment}"

   },
   var.vpc_tags   
  )


  igw_final_tags = merge (
   local.common_tags, {
   
   Name = "${var.project}-${var.environment}"

   },
   var.igw_tags   
  )

   public_subnet_final_tags = merge (
   local.common_tags, {
   
   Name = "${var.project}-${var.environment}"

   },
   var.subnet_tags
  )
}

