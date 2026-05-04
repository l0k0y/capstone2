#!/bin/bash
 
echo "=== 패키지 및 디렉토리 설정 시작 ==="
 
# 1. 나머지 패키지 설치
echo "[1/2] 패키지 설치 중..."
pip install -r requirements.txt
 
# 2. 디렉토리 생성
echo "[2/2] 디렉토리 생성 중..."
mkdir -p ~/inference/models/isp
mkdir -p ~/inference/models/denoiser
mkdir -p ~/inference/data/input
mkdir -p ~/inference/data/output
mkdir -p ~/inference/data/rgb_output
 
echo ""
echo "=== 완료! ==="
echo "모델 파일 업로드 경로:"
echo "  ISP 모델      -> ~/inference/models/isp/model_epoch770.pth"
echo "  디노이저 모델 -> ~/inference/models/denoiser/model_epoch500.pth"
echo "입력 데이터 경로:"
echo "  RAW 파일      -> ~/inference/data/input/"
 
