# Jenkins Controller with SSH and Docker plugins
FROM jenkins/jenkins:lts

USER root

# Install necessary tools
RUN apt-get update && apt-get install -y \
    openssh-client \
    && rm -rf /var/lib/apt/lists/*

# Switch back to jenkins user
USER jenkins

# Pre-install essential plugins
RUN jenkins-plugin-cli --plugins \
    ssh-slaves \
    ssh-agent \
    credentials-binding \
    docker-workflow \
    workflow-aggregator \
    git

# Skip initial setup wizard for demo purposes
ENV JAVA_OPTS="-Djenkins.install.runSetupWizard=false"
