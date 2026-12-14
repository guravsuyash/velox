FROM python:3.12-slim

RUN apt-get update && apt upgrade -y

RUN pip install --upgrade pip

RUN apt-get install -y --no-install-recommends \
        python3-apt \
        openssh-client \
        sshpass \
        rsync \
        vim \
    && rm -rf /var/lib/apt/lists/*

RUN python -m pip install --no-cache-dir ansible

RUN ansible-galaxy collection install amazon.aws

# RUN pip install boto3 botocore

WORKDIR /workspace/ansible

ENV ANSIBLE_HOST_KEY_CHECKING=False

COPY entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh

ENTRYPOINT ["/entrypoint.sh"]