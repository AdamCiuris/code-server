# Use code-server as the base
FROM codercom/code-server:latest

# Set environment variables (optional)
ENV DEBIAN_FRONTEND=noninteractive

# Install additional packages
USER root

RUN  apt-get update &&  apt-get install -y \
sudo \
git \
curl \
wget \
vim \
nano \
zsh \
htop \
unzip \
tar \
direnv \
build-essential \
python3 \
python3-pip \
locales \
man \
less \
&& apt-get clean \
&& rm -rf /var/lib/apt/lists/*

# Add custom scripts or configs
# COPY ./scripts /home/coder/scripts
# RUN chmod +x /home/coder/scripts/*

# Optionally install VS Code extensions
# RUN code-server --install-extension ms-python.python \
RUN code-server --install-extension ms-python.python \
&& code-server --install-extension ms-python.debugpy  \
&& code-server --install-extension ms-python.vscode-python-envs \
&& code-server --install-extension mkhl.direnv \
&& code-server --install-extension esbenp.prettier-vscode 

# Set working directory
WORKDIR /home/coder/project
# Expose the port (code-server default)
EXPOSE 8080 