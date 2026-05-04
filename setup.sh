#!/bin/bash

echo "=== ELRVD 환경 설정 시작 ==="

# 1. conda 환경 생성
echo "[1/4] conda 환경 생성 중..."
conda create -n ELRVD python=3.7.12 -y

# 2. conda 환경 활성화
echo "[2/4] 환경 활성화 중..."
source activate ELRVD

# 3. PyTorch + CUDA 설치
echo "[3/4] PyTorch + CUDA 11.3 설치 중..."
conda install pytorch==1.12.0 torchvision==0.13.0 torchaudio==0.12.0 cudatoolkit=11.3 -c pytorch -y

# 4. 나머지 패키지 설치
echo "[4/4] 나머지 패키지 설치 중..."
pip install -r requirements.txt

# 5. 디렉토리 생성
echo "=== 디렉토리 생성 중 ==="
mkdir -p ~/ELRVD/models/isp
mkdir -p ~/ELRVD/models/denoiser
mkdir -p ~/ELRVD/data/input
mkdir -p ~/ELRVD/data/output
mkdir -p ~/ELRVD/data/rgb_output

echo ""
echo "=== 완료! ==="
echo "모델 파일 업로드 경로:"
echo "  ISP 모델      -> ~/ELRVD/models/isp/model_epoch770.pth"
echo "  디노이저 모델 -> ~/ELRVD/models/denoiser/model_epoch500.pth"
echo "입력 데이터 경로:"
echo "  RAW 파일      -> ~/ELRVD/data/input/"
