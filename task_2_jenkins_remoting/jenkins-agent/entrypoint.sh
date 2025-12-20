#!/bin/bash
set -e

# Add SSH public key from environment variable
if [ -n "$JENKINS_AGENT_SSH_PUBKEY" ]; then
    mkdir -p /home/jenkins/.ssh
    echo "$JENKINS_AGENT_SSH_PUBKEY" > /home/jenkins/.ssh/authorized_keys
    chown -R jenkins:jenkins /home/jenkins/.ssh
    chmod 700 /home/jenkins/.ssh
    chmod 600 /home/jenkins/.ssh/authorized_keys
fi

# Start SSH service
/usr/sbin/sshd -D
