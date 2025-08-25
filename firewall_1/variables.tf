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
            region = "KR-WEST-1"
        '''
    EOF
    type    = string
    default = "KR-WEST-1"
}

variable "vpc_id" {
    description = <<-EOF
        description: VPC ID to attach this firewall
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

variable "firewalls" {
    description = <<-EOF
        description: Firewall rule definition
        type: any
        required: no
        default: {}
        example:'''
            firewalls = {
                "igw"   = {
                    target_id       = "IGW-xxxxx"
                    description     = "internet gateway firewall rules"
                    enabled         = true
                    enable_logging  = false
                    ingresses       = [
                        {
                            src_ip_prefixes = ["0.0.0.0/0"]
                            dst_ip_prefixes = ["10.0.1.0/24"]
                            protocol        = "tcp"
                            dst_port_ranges = ["22","2202"]
                            description     = "allow ssh inbound traffic"
                        }
                    ],
                    egresses = [
                        {
                            src_ip_prefixes = ["10.0.1.0/24"]
                            dst_ip_prefixes = ["10.0.2.0/24"]
                            protocol        = "tcp"
                            dst_port_ranges = ["443"]
                            description     = "allow all outbound https traffic"
                        }
                    ]
                }
            }
    '''
    EOF
    type = any
    default = {}
}
