########## Project Definition ########## {
variable "project" {
    description = <<-EOF
        description: Project Name
        type: string
        required: yes
    EOF
    type = string
}

variable "stage" {
    description = <<-EOF
        description: Service stage of project
        type: string
        required: no
        example:'''
            stage = "dev" # dev, stg, prd
        '''
    EOF
    type = string
    default     = "dev"
}

variable "region" {
    description = <<-EOF
        description: Region name 
        type: string
        required: no
        default: KR-WEST-1
        example:'''
            region = "KR-WEST-1"
        '''
    EOF
    type    = string
    default = "KR-WEST-1"
}

variable "region_code" {
    description = <<-EOF
        description: Country code for region
        type: string
        required: no
        default: kr
        example:'''
            region_code = "kr" 
        '''
    EOF
    type = string
    default = "kr"
}
########## Project Definition ########## }

########## Network Definition ########## {
variable "vpc_id" {
    description = <<-EOF
        description: VPC id of this virtual server
        type: string
        required: yes
        example:'''
            vpc_id = "VPC-******"
        '''
    EOF
    type        = string
}

variable "subnet_id" {
    description = <<-EOF
        description: Subnet id to create instance
        type: string
        required: yes
        example:'''
            subnet = "SUBNET-******"
        '''
    EOF
    type = string
}

variable "availabilty_zone" {
    description = <<-EOF
        description: Availability zone name to create instance
        type: string
        required: no
        example:'''
            availability_zone = "AZ1" # AZ1, AZ2
        '''
    EOF
    type = string
    default = ""
}

variable "static_ipv4" {
    description = <<-EOF
        description: User specific private ip address for instance
        type: string
        required: no
        example:'''
            static_ipv4 = "10.0.0.21/32"
        '''
    EOF
    type = string
    default = ""
}

variable "public_ip_enable" {
    description = <<-EOF
        description: Enable Public IP for this vitual server
        type: object(string)
        required: no
        example:'''
        public_ip_enable = {
            public_ip_id = "PUBLIC_IP-******"
            enabled      = true
        }
        '''
    EOF
    type = object({
    	public_ip_id = optional(string, "")
    	enabled      = optional(bool, false)
        uplink_type  = optional(string, "INTERNET")
    })
    default = {}
}

variable "use_dns" {
    description = <<-EOF
        description: Enable DNS feature for this virtual server
        type: bool
        required: no
        example:'''
            use_dns = true
        '''
    EOF
    type        = bool
    default     = true
}

variable "local_subnets" {
    description = <<-EOT
        description: Local subnet id of this virtual server. Local subnet must be a valid local subnet resource which is attached to the Subnet.
        type : list(object)
        required: no
        example:'''
        local_subnets = [{
            subnet_id = "SUBNET-******"
            ipv4 = "10.10.1.3"
        }]
        '''
    EOT
    type = list(object({
        subnet_id   = string
        ipv4		= optional(string, "")
    }))
    default = []
}

variable "security_groups_id" {
    description = <<-EOF
        description: Security group or firewall ID for instance access
        type: list(string)
        required: yes
        example:'''
            security_groups_id = ["FIREWALL_SECURITY_GROUP-****", "FIREWALL_SECURITY_GROUP-****"]
        '''
    EOF
    type = list(string)
    default = []
}
########## Network Definition ########## }

########## Compute Definition ########## {
variable "description" {
    description = <<-EOF
        description: description of instance (VM)
        type: string
        required: no
    EOF
    type        = string
    default     = ""
}

variable "name" {
    description = <<-EOF
        description: name of instance (VM)
        type: string
        required: yes
        input_validate_rule: ^[a-z][a-z0-9-]{2,23}$
        input_validate_mesg: Start with a lowercase letter and enter a string of 3 to 24 characters using lowercase letters, numbers, and the special character (-)
        example:'''
            name = "bastion"
        '''
    EOF
    type = string
}

variable "image_id" {
    description = <<-EOF
        description: Image ID to create instance OS
        type: string
        required: false
        example:'''
            image_id = "IMAGE-******"
        '''
    EOF
    default = ""
    type = string
}

variable "os" {
    description = <<EOT
        description: If you do not know the image ID to use when deploying a virtual server, use the settings below.
        type: object(string)
        required: false
        example:'''
        os = {
                type = "RHEL"
                version = "8.3"
             }
        '''
    EOT
    type = object({
      type    = optional(string, "UBUNTU")
      version = optional(string, "20.04")
    })
    default = {}
}

variable "server_type" {
    description = <<-EOF
        description: Server type (s1v1m2, s1v2m4 ..)
        type: string
        required: yes
        example:'''
            server_type = "s1v1m2"
        '''
    EOF
    type = string
    default = "s1v1m2"
}

variable "contract_discount" {
    description = <<-EOF
        description:  contract (None, 1 Year, 3 Year)
        type: string
        required: no
        example:'''
            contract_discount = "None"
        '''
    EOF
    type        = string
    default     = "None"
}

variable "anti_affinity" {
    description = <<-EOF
        description: Enable anti-affinity feature for this virtual server
        type: bool
        required: no
        example:'''
            anti_affinity = false
        '''
    EOF
    type        = bool
    default     = false
}

variable "server_group_id" {
    description = <<-EOF
        description:  Server group id for anti-affinity
        type: string
        required: no
        example:'''
            server_group_id = "SERVICE-*******"
        '''
    EOF
    type        = string
    default     = ""
}

variable "delete_protection" {
    description = <<-EOF
        description: Enable delete protection for this virtual server
        type: bool
        required: no
        example:'''
            delete_protection = false
        '''
    EOF
    type        = bool
    default     = false
}

variable "tags" {
    description = <<-EOF
        description: Instance tags
        type: map(string)
        required: no
        example:'''
            tags = {"createdBy" = "gitops"}
        '''
    EOF
    type = map(string)
    default = {}
}
########## Compute Definition ########## }

########## OS Definition ########## {
variable "key_pair_id" {
    description = <<-EOF
        description: key pair id
        type: string
        required: no
        example:'''
            key_pair_id = "KEY_PAIR-******"
        '''
    EOF
    type = string
    default = null
}

variable "admin_account" {
    description = <<-EOF
        description: Admin account for this virtual server OS. For linux, this must be 'root'. For Windows, this must not be 'administrator'.
        type: string
        required: no
        example:'''
            admin_account = "root"
        '''
    EOF
    type        = string
    default     = "root"
    sensitive   = false
}

variable "admin_password" {
    description = <<-EOF
        description: The password for the administrator account of this virtual server OS
        type: string
        required: no
    EOF
    type        = string
    default     = ""
    sensitive   = true
}

variable "userdata" {
    description = <<-EOF
        description: cloud init script (bash or cloud_init)
        input_type: string(textarea)
        required: no
        example:'''
        #!/bin/bash
        set -e
        NEWUSER=demouser
        useradd -m -s /bin/bash $NEWUSER
        usermod -aG sudo $NEWUSER
        echo​​​​​​​ ​​​​​​​$NEWUSER​​​​​​​:​​​​​​​'​​​​​​​xxxxxxxxx'​​​​​​​ ​​​​​​​|​​​​​​​ chpasswd
        '''
    EOF
    type = string
    sensitive = true
    default = null
}
########## OS Definition ########## }

########## Storage Definition ########## {
variable "os_storage" {
    description = <<EOT
        description: os storage definition
        required: no
        type:
            object({
              name = string #(optional) name of os disk
              encrypted = bool #(optional) enable encryption feature
              storage_size_gb = number #(optional) size in gb
            })
        example:'''
        os_storage = {
            name = ""
            encrypted = true
            size = 100
        }
        '''
    EOT
    type = object({
        name            = optional(string, "")
        encrypted       = optional(bool, true)
        storage_size_gb = optional(number, 100)
    })
    default = {}
}
########## Storage Definition ########## }

