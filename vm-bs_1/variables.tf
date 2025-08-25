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

########## Block Storage Definition ########## {
variable "name" {
    description = <<-EOF
        description: The block storage name to create. (3 to 28 characters with -)
        type: string
        required: yes
        input_validate_rule: ^[a-zA-Z][a-zA-Z0-9-]{2,27}$
        input_validate_mesg: Start with an English letter and enter a string of 3 to 28 characters using English letters, numbers, and the special character (-)
    EOF
    type    = string
}

variable "size" {
    description = <<-EOF
        description: The storage size(GB) of the block storage to create. (4 to 12288 GB)
        type: number
        required: no
        example:'''
            size = 50
        '''
    EOF
    type    = number
    default = 50
}

variable "encrypt_enable" {
    description = <<-EOF
        description: The block storage whether to use encryption. This can be enabled when the virtual server is encryption enabled
        type: bool
        required: no
        example:'''
            encrypt_enable = true
        '''
    EOF
    type    = bool
    default = false
}

variable "product_name" {
    description = <<-EOF
        description: You can use by selecting SSD or HDD based storage
        type: string
        required: no
        example:'''
            product_name = "SSD"
        '''
    EOF
    type    = string
    default = "SSD"
}

variable "shared_type" {
    description = <<-EOF
        description: You can use by selecting DEDICATED or SHARED
        type: string
        required: no
        example:'''
            shared_type = "DEDICATED"
        '''
    EOF
    type    = string
    default = "DEDICATED"
}

variable "vms_id" {
    description = <<-EOF
        description: Virtual server IDs to which you want to assign the block storage
        type: list(string)
        required: no
        example:'''
            vms_id = ["INSTANCE-******"]
        '''
    EOF
    type        = list(string)
    default     = []
}

variable "tags" {
    description = <<-EOF
        description: Tags for block storage
        type: map(string)
        required: no
        example:'''
            tags = {"createdBy" = "gitops"}
        '''
    EOF
    type        = map(string)
    default     = {}
}
########## Block Storage Definition ########## }
