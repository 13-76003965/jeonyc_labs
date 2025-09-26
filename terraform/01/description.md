# 1차시: Terraform 개요와 설치

## IaC(Infrastructure as Code)

### 정의
인프라를 코드로 정의하고 관리하는 방식

### 효과
- **형상 관리**: Git에 기록 → 변경 이력 추적 가능
- **재현성**: 동일 코드로 어디서든 동일 인프라 배포
- **자동화**: 운영자 실수는 ↓, 배포 속도는 ↑

## Declarative vs Imperative

### Imperative(명령형) - HOW
작업을 **어떻게** 할지를 순서대로 명령
- 예: bash 스크립트로 AWS CLI 호출

### Declarative(선언형)
**무슨** 결과가 나와야 하는지를 정의(== 선언)
Terraform, Ansible
- 예: Terraform은 사용자가 원하는 최종 상태를 보고, 그 차이를 좁히기 위해 plan을 짜고 실행

**Terraform은 선언형**

## Terraform 개요

- **HashiCorp**에서 만든 오픈소스 IaC 도구
- **HCL(HashiCorp Configuration Language)** 사용
  - YAML 쓸 줄 알면 따로 새로운 걸 배울 필요가 없는 Ansible과는 달리, 테라폼은 자체 언어 하나를 배워야 한다.
- **Provider**: 특정 플랫폼(AWS, Azure, GCP, VMware 등)을 연결하는 플러그인
  - 예:
    ```hcl
    provider "aws" {
    region = "ap-northeast-2"
    }
    ```
- **Resource**: 실제 생성되는 객체(EC2, S3, VPC 등)
  - 예:
    ```hcl
    resource "aws_vpc" "k8s_lab_vpc" {
    cidr_block           = "10.210.0.0/16"
    enable_dns_support   = true
    enable_dns_hostnames = true
    tags                 = merge(local.tags, { Name = "${local.name}-vpc" })
    }
    ```

## 기본 동작 사이클

1. **`terraform init`** → provider 플러그인 다운로드, 초기화
2. **`terraform plan`** → 현재 상태(tfstate)와 코드 비교 → 실행 계획 출력
3. **`terraform apply`** → 실제 리소스 생성
4. **`terraform destroy`** → 코드에 정의된 리소스 제거

## 상태 파일(tfstate)

- JSON 파일로, Terraform이 인프라 상태를 추적하는 DB 역할을 한다.
- **중요**: 동기화 안 되면 실제 인프라와 코드 불일치 발생함. 보관 잘 해야 한다.
- 보통 원격 저장소(S3+DynamoDB 락 등)에 보관
