#!/usr/bin/env bash
set -euo pipefail

DEPLOY_DIR="$(cd "$(dirname "$0")/.." && pwd)"
cd "$DEPLOY_DIR"

echo "=== wkout-deploy: 배포 시작 ==="
echo "작업 디렉토리: $DEPLOY_DIR"
echo ""

# 1) 최신 이미지 pull
echo ">> 이미지 pull..."
docker compose pull

# 2) 서비스 재시작 (다운타임 최소화)
echo ""
echo ">> 서비스 재시작..."
docker compose up -d --remove-orphans

# 3) 상태 확인
echo ""
echo ">> 서비스 상태:"
docker compose ps

# 4) 미사용 이미지 정리
echo ""
echo ">> 미사용 이미지 정리..."
docker image prune -f

echo ""
echo "=== 배포 완료 ==="
