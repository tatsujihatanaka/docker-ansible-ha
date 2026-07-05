FROM rockylinux/rockylinux:9

# systemd と SSH を導入
RUN dnf -y install systemd openssh-server passwd && \
    dnf clean all && \
    systemctl enable sshd

# root パスワード設定（練習用）
RUN echo "root:rootpass" | chpasswd

# systemd を起動
CMD ["/usr/sbin/init"]
