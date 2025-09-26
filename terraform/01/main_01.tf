# 1차시: Terraform 기본 구조 이해

# 1. Terraform 블록 - 버전 및 Provider 설정
terraform {
  required_version = ">= 1.0"
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

# 2. Provider 블록 - AWS 연결 설정
provider "aws" {
  region = "ap-northeast-2"  # 서울 리전
}

# 3. Local Values - 로컬 변수 정의
locals {
  greeting = "Hello, Terraform!"
  current_time = timestamp()
}

# 4. Output 블록 - 값 출력
output "greeting_message" {
  description = "인사 메시지"
  value       = local.greeting
}

output "current_time" {
  description = "현재 시간"
  value       = local.current_time
}

output "terraform_version" {
  description = "Terraform 버전"
  value       = terraform.version
}
