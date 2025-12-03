FROM jupyter/base-notebook:python-3.11

USER root

RUN apt-get update && \
    apt-get install -y git && \
    rm -rf /var/lib/apt/lists/*

RUN pip install jupyterlab-git jupyterlab-lsp python-lsp-server

# USER $(NB_UID)