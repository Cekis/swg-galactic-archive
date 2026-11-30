FROM python:3.11-slim-bookworm

LABEL org.opencontainers.image.title="swg-galactic-archive" \
      org.opencontainers.image.description="Star Wars Galaxies Galactic Archive" \
      org.opencontainers.image.source="https://github.com/Cekis/swg-galactic-archive"

WORKDIR /app
RUN python -m pip install --no-cache-dir Pillow==12.3.0

COPY *.py upstream_source_index.json.gz ./
COPY archive_quests/ ./archive_quests/
COPY static/ ./static/

USER 65534:65534
EXPOSE 8768
CMD ["python", "-B", "-u", "serve.py", "--host", "0.0.0.0", "--database", "/catalog/catalog.sqlite3", "--runtime-assets", "/assets"]
