FROM jenkins/jenkins
ARG JENKINS_USER="jenkins-admin"
ARG JENKINS_PASS="JenkinsPasswordShouldBeASuperSecretValueDoNotStoreItHere"
ARG JENKINS_HOME="/var/lib/jenkins"
ENV JENKINS_USER="${JENKINS_USER}"
ENV JENKINS_PASS="${JENKINS_PASS}"
ENV JENKINS_HOME="${JENKINS_HOME}"
USER root
RUN \
    apt-get update > /dev/null && \
    apt-get install --yes --quiet apt-transport-https ca-certificates gnupg rsync zip unzip && \
    echo "deb [signed-by=/usr/share/keyrings/cloud.google.gpg] https://packages.cloud.google.com/apt cloud-sdk main" > /etc/apt/sources.list.d/google-cloud-sdk.list && \
    curl https://packages.cloud.google.com/apt/doc/apt-key.gpg > /usr/share/keyrings/cloud.google.gpg && \
    apt-get update > /dev/null && \
    apt-get install --yes --quiet google-cloud-sdk && \
    rm -rf /var/lib/apt/lists/*
COPY --chown=jenkins:jenkins default-admin-user.groovy /usr/share/jenkins/ref/init.groovy.d/
COPY --chown=jenkins:jenkins plugins.txt /usr/share/jenkins/ref/plugins.txt
RUN jenkins-plugin-cli --plugin-file /usr/share/jenkins/ref/plugins.txt
ENV JENKINS_JAVA_OPTS="-Djenkins.install.runSetupWizard=false"
USER jenkins
