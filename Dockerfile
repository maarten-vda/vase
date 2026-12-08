FROM python:3.9.20-slim

# procps is required by Nextflow (CloudOS) for task metrics
RUN apt-get update && apt-get install -y --no-install-recommends procps \
    && rm -rf /var/lib/apt/lists/*

# Same dependency versions as your working installation
RUN pip install --no-cache-dir \
        numpy==2.0.2 \
        pysam==0.22.1 \
        natsort==8.4.0 \
        xlsxwriter \
        requests

# Optional extras for vase_reporter / bgzip output. Uncomment if needed:
# RUN pip install --no-cache-dir biopython mygene

# Install VASE from the checked-out source
COPY . /tmp/vase
RUN pip install --no-cache-dir --no-deps /tmp/vase \
    && rm -rf /tmp/vase

# Build-time sanity check
RUN vase --help > /dev/null \
    && python -c "import vase, pysam, numpy, natsort, xlsxwriter; print(vase.__file__)"
