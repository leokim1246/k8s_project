#!/bin/bash
# 노드 이름 목록을 작성하고, 각 노드에 사용자(kevin)를 변수 처리한다.
NODES=("k8s-master" "k8s-node1" "k8s-node2" "k8s-node3")
USER="kevin"  

# 1. SSH 키 생성 (ed25519)
KEY_PATH="$HOME/.ssh/id_ed25519"
if [ ! -f "$KEY_PATH" ]; then
    echo "SSH ed25519 키가 존재하지 않습니다. 새로 생성합니다..."
    ssh-keygen -t ed25519 -C "$USER@kubernetes" -N "" -f "$KEY_PATH"
else
    echo "SSH ed25519 키가 이미 존재합니다: $KEY_PATH"
fi

# 2. 각 노드에 공개 키 배포
echo "노드에 공개 키를 배포합니다..."
for NODE in "${NODES[@]}"; do
    echo "노드 $NODE에 키 복사 중..."
    ssh-copy-id -i "$KEY_PATH.pub" "$USER@$NODE"
    if [ $? -eq 0 ]; then
        echo "성공적으로 $NODE에 키 배포 완료!"
    else
        echo "키 배포 실패: $NODE"
    fi
done

# 3. SSH 접속 확인
echo "SSH 접속 확인 중..."
for NODE in "${NODES[@]}"; do
    echo "노드 $NODE로 SSH 접속 확인..."
    ssh -o BatchMode=yes "$USER@$NODE" "echo 'SSH 접속 성공: $NODE'"
    if [ $? -eq 0 ]; then
        echo "$NODE: SSH 접속 성공!"
    else
        echo "$NODE: SSH 접속 실패. 확인이 필요합니다."
    fi
done

echo "모든 작업이 완료되었습니다!"
