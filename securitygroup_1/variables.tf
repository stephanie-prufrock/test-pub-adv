variable "project" {
    description = <<-EOF
        description: Project name or service name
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
            stage = "dev" # stg, prd
        '''
    EOF
    type = string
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

variable "region" {
    description = <<-EOF
        description: Region name 
        type: string
        required: no
        default: KR-WEST-1
        example:'''
            region= "KR-WEST-1"
        '''
    EOF
    type    = string
    default = "KR-WEST-1"
}

variable "vpc_id" {
    description = <<-EOF
        description: VPC ID to attach this security group
        type: string
        required: yes
        default: null
        example:''' 
            vpc_id = "VPC-******"
        '''
    EOF
    type = string
    default = null
}

variable "security_groups" {
    description = <<-EOF
        description: Network security group rule definition
        type: any
        required: no
        default: {}
        example:'''
            security_groups  = {
                "common"     = {
                    enable_logging  = false
                    description     = "VM common security group"
                    ingresses       = [
                        {
                            dst_ip_prefixes = ["10.0.2.0/24"]
                            protocol        = "tcp"
                            dst_port_ranges = ["80"]
                            description     = "allow http(s) inbound traffic"
                        }
                    ],
                    egresses = [
                        {
                            dst_ip_prefixes = ["10.0.3.0/24"]
                            protocol        = "tcp"
                            dst_port_ranges = ["80"]
                            description     = "allow http(s) outbound traffic"
                        }
                    ]
                }
            }
        '''
    EOF
    type = any
    default = {}
}

variable "description" {
    description = <<-EOF
        description: description for Security Group
        type: string
        required: no
    EOF
    type        = string
    default     = ""
}

variable "tags" {
    description = <<-EOF
        description: Tags
        type: map(string)
        required: no
        example:'''
            tags = {"createdBy" = "gitops"}
        '''
    EOF
    type = map(string)
    default = {}
}
