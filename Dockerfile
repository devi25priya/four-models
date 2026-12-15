
FROM rocker/r-ver:4.4.2

WORKDIR /app

# Install required Linux libraries
RUN apt-get update && apt-get install -y --no-install-recommends \
    libssl-dev \
    libcurl4-openssl-dev \
    libxml2-dev \
    pkg-config \
    && rm -rf /var/lib/apt/lists/*

# Install only required R dependencies
RUN Rscript -e "install.packages(c('plumber','jsonlite','randomForest','rpart'), repos='https://cloud.r-project.org', dependencies=NA)"

# Verify Plumber installation
RUN Rscript -e "stopifnot(requireNamespace('plumber', quietly=TRUE))"

COPY backend/ /app/backend/

WORKDIR /app/backend

ENV PORT=10000

EXPOSE 10000

CMD ["Rscript", "run_api.R"]
