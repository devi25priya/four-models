
FROM rocker/r-ver:4.4.2

WORKDIR /app

# Install required Linux system libraries
RUN apt-get update && apt-get install -y --no-install-recommends \
    libssl-dev \
    libcurl4-openssl-dev \
    libxml2-dev \
    zlib1g-dev \
    libsodium-dev \
    pkg-config \
    && rm -rf /var/lib/apt/lists/*

# Install R packages
RUN Rscript -e "options(repos=c(CRAN='https://cloud.r-project.org')); install.packages(c('plumber','jsonlite','randomForest','rpart'), dependencies=NA); stopifnot(requireNamespace('plumber', quietly=TRUE)); cat('PLUMBER INSTALLED SUCCESSFULLY\n')"

# Copy backend files
COPY backend/ /app/backend/

WORKDIR /app/backend

ENV PORT=10000

EXPOSE 10000

CMD ["Rscript", "run_api.R"]
