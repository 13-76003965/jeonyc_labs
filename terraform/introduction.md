# Terraform

## 개요

| 차시 | 제목 | 학습목표 | 등장하는 주요 개념 |
|------|------|----------|-------------------|
| 1 | Terraform 개요와 설치 | • IaC 개념 이해<br>• Terraform 설치 및 기본 명령 실행 | IaC, HCL, init/plan/apply |
| 2 | Provider와 Resource | • Provider 구조 이해<br>• AWS Provider 설정<br>• 단일 리소스 배포 | provider, resource 블록 |
| 3 | Variables와 Outputs | • 변수 정의/사용<br>• 출력 값 선언 및 참조 | variable, output |
| 4 | Data Source 활용 | • 외부 리소스 참조 방법 학습<br>• Data Source 실습 | data 블록 |
| 5 | tfstate와 상태 관리 | • tfstate 구조 분석<br>• 상태 파일의 역할 이해 | tfstate, refresh, state rm/mv |
| 6 | 기본 네트워크 구성 | • VPC, Subnet 생성<br>• Internet Gateway 연결 | aws_vpc, aws_subnet, aws_internet_gateway |
| 7 | 라우팅과 보안 그룹 | • Route Table 작성<br>• Security Group 규칙 구성 | aws_route_table, aws_security_group |
| 8 | EC2 인스턴스 관리 | • EC2 생성/접속<br>• User Data 스크립트 활용 | aws_instance, user_data |
| 9 | IAM 기초 | • IAM User/Group/Role 생성<br>• Policy 연결 | aws_iam_user, aws_iam_role, policy attachment |
| 10 | S3 스토리지 관리 | • S3 버킷 생성<br>• Lifecycle Rule 설정 | aws_s3_bucket, lifecycle_rule |
| 11 | 모듈 개념 | • Module 구조 이해<br>• 로컬 모듈 작성 | module, variables.tf, outputs.tf |
| 12 | 공개 모듈 활용 | • Terraform Registry 탐색<br>• 외부 모듈 적용 | terraform registry, source |
| 13 | Remote Backend | • S3/DynamoDB 백엔드 구성<br>• 팀 협업 시 충돌 방지 | backend "s3", state locking |
| 14 | Workspace 관리 | • dev/stage/prod 환경 분리<br>• workspace 전환 실습 | terraform workspace |
| 15 | 고급 변수 처리 | • map, list, object 변수 사용<br>• count/for_each 반복 | complex variable types, count, for_each |
| 16 | 조건문과 표현식 | • 조건부 리소스 생성<br>• 동적 블록 활용 | ternary, dynamic block |
| 17 | EKS 클러스터 생성 (1) | • terraform-aws-eks 모듈 개요<br>• EKS Cluster 배포 | eks module, cluster control plane |
| 18 | EKS 클러스터 생성 (2) | • Node Group 추가<br>• IAM OIDC Provider 설정 | managed node group, iam_oidc_provider |
| 19 | Helm Provider 기초 | • Helm Provider 설정<br>• Helm Chart 배포 | helm_release, kubernetes provider |
| 20 | 모니터링 리소스 관리 | • CloudWatch 지표 관리<br>• 경보 리소스 작성 | aws_cloudwatch_metric_alarm |
| 21 | 코드 품질 관리 | • terraform fmt, validate 활용<br>• linting 규칙 적용 | fmt, validate, tflint |
| 22 | CI/CD 파이프라인 연동 | • GitHub Actions/Jenkins로 plan/apply 자동화<br>• PR 기반 리뷰 절차 도입 | terraform plan PR, CI pipeline |
| 23 | 실전 프로젝트 (AWS) | • VPC + EC2 + S3 + IAM 통합 배포<br>• 모듈 기반 설계 적용 | end-to-end AWS infra |
| 24 | 실전 프로젝트 (EKS) | • EKS 클러스터 + Helm 기반 배포<br>• 전체 학습 내용 종합 | - |
