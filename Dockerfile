# ==========================================
# ベースイメージ
# ==========================================
FROM python:3.12-slim

# ==========================================
# ビルド変数設定
# ==========================================
ARG APP_VERSION=1.0.0
ARG VCS_REF=unknown

# ==========================================
# ラベル設定
# ==========================================
LABEL org.opencontainers.image.title="python-app" \
      org.opencontainers.image.description="Python development environment" \
      org.opencontainers.image.version="${APP_VERSION}" \
      org.opencontainers.image.authors="Developer" \
      org.opencontainers.image.revision="${VCS_REF}"

# ==========================================
# 環境変数設定
# ==========================================
ENV TZ=Asia/Tokyo \
    PYTHONUNBUFFERED=1 \
    PYTHONDONTWRITEBYTECODE=1

# ==========================================
# OSパッケージのインストール
# ==========================================
RUN apt-get update \
    && DEBIAN_FRONTEND=noninteractive apt-get install -y --no-install-recommends \
        ca-certificates \
        curl \
        git \
        vim-tiny \
        less \
        grep \
        tree \
        jq \
        iputils-ping \
        iproute2 \
        dnsutils \
        procps \
        lsof \
        tzdata \
    && rm -rf /var/lib/apt/lists/*

# ==========================================
# タイムゾーン設定
# ==========================================
RUN ln -snf /usr/share/zoneinfo/${TZ} /etc/localtime \
    && echo "${TZ}" > /etc/timezone

# ==========================================
# 作業ディレクトリの作成
# ==========================================
WORKDIR /work_dir

# ==========================================
# Pythonの依存関係をインストール
# ==========================================
COPY requirements.txt /work_dir/

RUN python -m pip install --no-cache-dir --upgrade pip \
    && python -m pip install --no-cache-dir -r requirements.txt

# ==========================================
# ツール本体をコンテナにコピー
# ==========================================
COPY . /work_dir/
