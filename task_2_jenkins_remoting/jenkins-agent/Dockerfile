FROM ubuntu:22.04

# Install SSH server and Java
RUN apt-get update && \
    DEBIAN_FRONTEND=noninteractive apt-get install -y \
    openssh-server \
    openjdk-17-jdk \
    git \
    curl && \
    rm -rf /var/lib/apt/lists/*

# Create jenkins user with password
RUN useradd -m -d /home/jenkins -s /bin/bash jenkins && \
    echo "jenkins:jenkins123" | chpasswd && \
    mkdir -p /home/jenkins/agent /run/sshd && \
    chown -R jenkins:jenkins /home/jenkins

# Enable password auth for SSH
RUN sed -i 's/#PasswordAuthentication yes/PasswordAuthentication yes/' /etc/ssh/sshd_config && \
    sed -i 's/PasswordAuthentication no/PasswordAuthentication yes/' /etc/ssh/sshd_config

EXPOSE 22

CMD ["/usr/sbin/sshd", "-D"]
