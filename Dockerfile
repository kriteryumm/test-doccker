# Langflow'un GitHub üzerindeki en güncel ve stabil versiyonu baz alınmıştır
FROM langflowai/langflow:latest

# Kurulum ve sistem yapılandırması için Root yetkisi
USER root

# Sistem bağımlılıkları: 
# libpq-dev (PostgreSQL), freetds-dev (MSSQL) ve build araçları
RUN apt-get update && apt-get install -y --no-install-recommends \
    build-essential \
    libpq-dev \
    freetds-dev \
    && pip install --no-cache-dir \
    # Veritabanı ve Protokol Sürücüleri
    psycopg2-binary \
    pymssql \
    paho-mqtt \
    # Görselleştirme Paketleri
    matplotlib \
    seaborn \
    plotnine \
    plotly \
    kaleido \
    bokeh \
    altair \
    holoviews \
    hvplot \
    pygal \
    pyqtgraph \
    # Veri Analizi ve Yardımcılar
    pandas \
    numpy \
    && apt-get clean && rm -rf /var/lib/apt/lists/*

# Verilerin saklanacağı kalıcı dizin ve yetkilendirme
RUN mkdir -p /data/langflow
WORKDIR /data/langflow
RUN chmod -R 777 /data/langflow

# Uygulama çalışma ortamı değişkenleri
ENV LANGFLOW_HOME=/data/langflow
ENV LANGFLOW_DATABASE_URL=postgresql://<user>:<password>@<host>:5432/<db_name>

# Uygulamayı başlat (Varsayılan Port: 7860)
CMD ["python", "-m", "langflow", "run", "--host", "0.0.0.0", "--port", "7860"]