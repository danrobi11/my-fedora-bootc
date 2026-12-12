FROM quay.io/fedora/fedora-bootc:rawhide
# FROM quay.io/fedora/fedora-bootc:46

# Enable RPM Fusion free
# RUN dnf -y install https://mirrors.rpmfusion.org/free/fedora/rpmfusion-free-release-$(rpm -E %fedora).noarch.rpm && dnf clean all

RUN dnf -y remove \
    net-tools \
    xdg-desktop-portal \
    geoclue2 \
    localsearch \
    adcli \
    adcli-selinux \
    bluez-libs \
    wireplumber \
    wireplumber-libs \
    pulseaudio-libs \
    gstreamer1 \
    gstreamer1-plugins-base \
    flatpak-session-helper \
    libaribcaption \
    vim-data \
    vim-minimal \
    cloud-utils-growpart \
    libsmbclient \
    bind-utils \
    WALinuxAgent-udev \
    ModemManager-glib \
    libmbim \
    libqmi \
    libqrtr-glib \
    fstrm \
    
    tiwilink-firmware \
    atheros-firmware \
    nvidia-gpu-firmware \
    mt7xxx-firmware \
    brcmfmac-firmware \
    nxpwireless-firmware \
    qcom-wwan-firmware \
    cirrus-audio-firmware \

    'adobe-mappings*' \
    'intel*' \
    'pipewire*' \
    'samba*' \
    'libcanberra*' \
    'sssd*' \
    'qemu-user-static*' \
    'nfs*' \
    'clevis*' \
    'nss*' \
    'ntfs*' \
    'polkit*' \
    'sg3_utils*' \

    highway \
    hiredis \
    ima-evm-utils-libs \
    inih \
    irqbalance \
    jose \
    libluksmeta \
    luksmeta \
    glycin-loaders \
    libjxl \
    gdk-pixbuf2 \
    snappy \
    stalld \
    fwupd \
    fwupd-efi \
    fwupd-plugin-uefi-capsule-data \
    git \
    sos \
    userspace-rcu \
    NetworkManager \
    NetworkManager-libnm \
    console-login-helper-messages \
    console-login-helper-messages-profile \
    libsss_sudo \
    libsss_nss_idmap \
    libsss_idmap \
    libsss_certmap \
    libipa_hbac \
    libwbclient \
    libldb \
    libtalloc \
    libtdb \
    libtevent \
    rpcbind \
    libnfsidmap \
    gssproxy \
    cyrus-sasl-gssapi \
    libndp \
    passim \
    passim-libs \
    python3-boto3 \
    python3-botocore \
    python3-s3transfer \
    python3-jmespath \
    python3-html2text \
    python3-requests \
    python3-dateutil \
    python3-pexpect \
    python3-ptyprocess \
    python3-pyyaml \
    python3-file-magic \
    python3-urllib3 \
    python3-urllib3+socks \
    python3-idna \
    python3-charset-normalizer \
    python3-pysocks \
    quota \
    quota-nls \
    iptables-services \
    iptables-utils \
    iptables-nft \
    iproute-tc \
    criu \
    criu-libs \
    gawk-all-langpacks \
    elfutils-debuginfod-client \
    memstrack \
    socat \
    cpp \
    libmaxminddb \
    p11-kit-server \
    newt \
    slang \
    avahi \
    avahi-libs \
    libsoup3 \
    glib-networking \
    gsettings-desktop-schemas \
    && dnf clean all

# Install build dependencies and packages
RUN dnf -y install \
    --exclude=console-login-helper-messages \
    --exclude=console-login-helper-messages-profile \
    --exclude=NetworkManager-libnm \
    --exclude=NetworkManager \
    --exclude=libsss_sudo \
    --exclude=libsss_nss_idmap \
    --exclude=libsss_idmap \
    --exclude=libsss_certmap \
    --exclude=libipa_hbac \
    --exclude=libwbclient \
    --exclude=libldb \
    --exclude=libtalloc \
    --exclude=libtdb \
    --exclude=libtevent \
    --exclude=rpcbind \
    --exclude=libnfsidmap \
    --exclude=gssproxy \
    --exclude=cyrus-sasl-gssapi \
    --exclude=libndp \
    --exclude=passim \
    --exclude=passim-libs \
    --exclude=quota \
    --exclude=quota-nls \
    --exclude=iptables-services \
    --exclude=iptables-utils \
    --exclude=iptables-nft \
    --exclude=iproute-tc \
    --exclude=criu \
    --exclude=criu-libs \
    --exclude=gawk-all-langpacks \
    --exclude=elfutils-debuginfod-client \
    --exclude=memstrack \
    --exclude=socat \
    --exclude=cpp \
    --exclude=libmaxminddb \
    --exclude=p11-kit-server \
    --exclude=newt \
    --exclude=slang \
    --exclude=avahi \
    --exclude=avahi-libs \
    --exclude=libsoup3 \
    --exclude=glib-networking \
    --exclude=gsettings-desktop-schemas \
    --exclude=python3-urllib3 \
    --exclude=python3-urllib3+socks \
    --exclude=python3-idna \
    --exclude=python3-charset-normalizer \
    --exclude=python3-pysocks \
    --exclude=python3-boto3 \
    --exclude=python3-botocore \
    --exclude=python3-s3transfer \
    --exclude=python3-jmespath \
    --exclude=python3-html2text \
    --exclude=python3-requests \
    --exclude=python3-dateutil \
    --exclude=python3-pexpect \
    --exclude=python3-ptyprocess \
    --exclude=python3-pyyaml \
    --exclude=python3-file-magic \
    --exclude=userspace-rcu \
    --exclude=sos \
    --exclude='sg3_utils*' \
    --exclude='polkit*' \
    --exclude='ntfs*' \
    --exclude='nss*' \
    --exclude=git \
    --exclude=stalld \
    --exclude=fwupd \
    --exclude=fwupd-efi \
    --exclude=fwupd-plugin-uefi-capsule-data \
    --exclude=snappy \
    --exclude=gdk-pixbuf2 \
    --exclude=highway \
    --exclude=libjxl \
    --exclude=glycin-loaders \
    --exclude=libluksmeta \
    --exclude=luksmeta \
    --exclude='clevis*' \
    --exclude=jose \
    --exclude=irqbalance \
    --exclude=inih \
    --exclude=ima-evm-utils-libs \
    --exclude=hiredis \
    --exclude='adobe-mappings*' \
    --exclude='sssd*' \
    --exclude='libcanberra*' \
    --exclude='intel*' \
    --exclude='nfs*' \
    --exclude='qemu-user-static*' \
    --exclude='pipewire*' \
    --exclude='samba*' \
    --exclude=fstrm \
    --exclude=libqrtr-glib \
    --exclude=libqmi \
    --exclude=libmbim \
    --exclude=ModemManager-glib \
    --exclude=WALinuxAgent-udev \
    --exclude=bind-utils \
    --exclude=libsmbclient \
    --exclude=cloud-utils-growpart \
    --exclude=libaribcaption \
    --exclude=pulseaudio-libs \
    --exclude=flatpak-session-helper \
    --exclude=gstreamer1 \
    --exclude=gstreamer1-plugins-base \
    --exclude=bluez-libs \
    --exclude=wireplumber \
    --exclude=wireplumber-libs \

    # Personal packages:

    pkgconf \
    nftables \
    # feh \
    fuse \
    fuse-libs \
    # steam-devices \
    # flatpak \

    # for who?
    # libxcrypt-compat \
    # libnsl \

    # for the Wi-Fi chip
    realtek-firmware \

    # for the Ethernet chip
    linux-firmware \

    # for the license text that documents the blobs
    linux-firmware-whence \

    # for the CPU microcode
    amd-ucode-firmware \

    # for the GPU firmware. The Radeon HD 6480G Sumo chip
    amd-gpu-firmware \

    # for conky \
    fribidi \
    iw \

    # for cpak
    # xorg-x11-server-Xephyr \

    # for antimicrox
    # libglvnd-opengl \

    # lib for torrent digger
    # webkit2gtk4.1 \

    # internet
    tor \
    iwd \
    # for the CA channel list
    wireless-regdb \

    # android-tools \
    # libnotify \

    # for emacs
    git-core \
    # gh \
    words \
    glibc-langpack-en \
    xclip \

    # for neomacs
    # libxkbcommon-x11 \

    # For Browsers
    # gtk3 \
    # atk \
    # at-spi2-atk \
    # google-noto-emoji-color-fonts \

    7zip \
    pciutils \
    util-linux \
    wget \
    curl \
    sudo \
    which \
    jq \
    dmenu \

    # for ratpoison WM
    libXtst \

    xorg-x11-server-Xorg \
    xorg-x11-xinit \
    xterm \
    # rxvt-unicode \
    # xbanish \
    # alacritty \
    xset \
    xrandr \

    # audio
    alsa-utils \
    alsa-lib \

    # E425 blower. The fan_control=1 option below is what lets this write levels.
    thinkfan \

    # for q3rally and xonotic
    # sdl2-compat pulls 128 dependencies!
    # sdl2-compat \

    # for openarena
    # sdl12-compat \
    # libvorbis \

    # videos
    mesa-dri-drivers \
    # mesa-va-drivers \
    # libva \
    # libva-utils \
    # glx-utils \

    && dnf clean all

# # Install custom ratpoison binary
# RUN mkdir -p /usr/local/bin && \
#     curl -fsSL -o /usr/local/bin/ratpoison \
#     https://github.com/danrobi11/my-ratpoison/releases/latest/download/ratpoison && \
#     chmod +x /usr/local/bin/ratpoison
# 
# # Basic X11 / ratpoison setup
# RUN mkdir -p /etc/X11/xinit && \
#     echo 'exec ratpoison' > /etc/X11/xinit/xinitrc

# Allow X to start from console
RUN echo "allowed_users=anybody" > /etc/X11/Xwrapper.config

# Disable automatic bootc updates/reboots
RUN systemctl mask bootc-fetch-apply-updates.timer

# Enable wpa_supplicant
# RUN mkdir -p /etc/systemd/system/multi-user.target.wants && \
#     ln -sf /usr/lib/systemd/system/wpa_supplicant.service \
#     /etc/systemd/system/multi-user.target.wants/wpa_supplicant.service

# iwd owns the Wi-Fi link, DHCP, and DNS.
RUN mkdir -p /etc/iwd && \
    printf '[General]\nEnableNetworkConfiguration=true\nCountry=CA\n\n[Network]\nNameResolvingService=none\n' \
    > /etc/iwd/main.conf && \
    systemctl enable iwd.service

# Quad9 is the only upstream DNS. iwd does not pass the router address.
RUN mkdir -p /etc/systemd/resolved.conf.d && \
    printf '[Resolve]\nDNS=9.9.9.9#dns.quad9.net 149.112.112.112#dns.quad9.net 2620:fe::fe#dns.quad9.net 2620:fe::9#dns.quad9.net\nDNSOverTLS=yes\n' \
    > /etc/systemd/resolved.conf.d/quad9.conf && \
    systemctl enable systemd-resolved.service

# Ensure user is in the audio and input groups on boot
COPY ensure-audio-group.sh /usr/local/bin/ensure-audio-group.sh
COPY ensure-audio-group.service /etc/systemd/system/ensure-audio-group.service
RUN chmod +x /usr/local/bin/ensure-audio-group.sh && \
    systemctl enable ensure-audio-group.service

# Configure logind to ignore lid switch
RUN mkdir -p /etc/systemd/logind.conf.d && \
    printf '[Login]\nHandleLidSwitch=ignore\nHandleLidSwitchExternalPower=ignore\nHandleLidSwitchDocked=ignore\n' \
    > /etc/systemd/logind.conf.d/ignore-lid.conf && \
    systemctl enable systemd-logind.service

# The E425 EC leaves the blower off until the APU is already hot.
# fan_control is read-only after thinkpad_acpi loads, and that module
# is not in the initramfs, so this file is read from the real root.
# thinkfan needs this option. Without it, the kernel rejects fan writes.
RUN mkdir -p /etc/modprobe.d && \
    printf 'options thinkpad_acpi fan_control=1\n' \
    > /etc/modprobe.d/thinkpad_acpi.conf

# Curve uses the hotter of k10temp and radeon. Idle on this machine is
# about 59°C, so the blower stays off until 64°C and is already at a
# middle speed by the CPU sensor's 70°C max rating.
# The Fedora package ships an example /etc/thinkfan.conf. This replaces it.
# thinkfan reads /etc/thinkfan.yaml first, then /etc/thinkfan.conf.
RUN printf '%s\n' \
    'sensors:' \
    '  - hwmon: /sys/class/hwmon' \
    '    name: k10temp' \
    '    indices: [1]' \
    '  - hwmon: /sys/class/hwmon' \
    '    name: radeon' \
    '    indices: [1]' \
    'fans:' \
    '  - tpacpi: /proc/acpi/ibm/fan' \
    'levels:' \
    '  - [0, 0, 64]' \
    '  - [2, 60, 70]' \
    '  - [4, 66, 78]' \
    '  - [6, 74, 86]' \
    '  - [7, 80, 92]' \
    '  - ["level disengaged", 88, 255]' \
    > /etc/thinkfan.conf && \
    mkdir -p /etc/systemd/system/thinkfan.service.d && \
    printf '[Service]\nRestart=on-failure\nRestartSec=2\n' \
    > /etc/systemd/system/thinkfan.service.d/restart.conf && \
    systemctl enable thinkfan.service

# Configure nftables firewall
RUN systemctl enable nftables.service
COPY nftables.conf /etc/sysconfig/nftables.conf

# Stop systemd-journald from getting huge
# Limit journald size
RUN mkdir -p /etc/systemd/journald.conf.d && \
    printf '[Journal]\nSystemMaxUse=500M\nSystemKeepFree=1G\nMaxRetentionSec=1month\n' \
    > /etc/systemd/journald.conf.d/limits.conf

# Create bound-images
# RUN mkdir -p /usr/lib/bootc/bound-images.d

# # RSSHub as a logically-bound Quadlet
# COPY rsshub.container /usr/share/containers/systemd/rsshub.container
# RUN ln -s /usr/share/containers/systemd/rsshub.container \
    # /usr/lib/bootc/bound-images.d/rsshub.container

# # Cloudflared as a logically-bound Quadlet
# COPY cloudflared.container /usr/share/containers/systemd/cloudflared.container
# RUN ln -s /usr/share/containers/systemd/cloudflared.container \
    # /usr/lib/bootc/bound-images.d/cloudflared.container

# # Jackett as a logically-bound Quadlet
# COPY jackett.container /usr/share/containers/systemd/jackett.container
# RUN ln -s /usr/share/containers/systemd/jackett.container \
#     /usr/lib/bootc/bound-images.d/jackett.container
# 
# # Emacs as a logically-bound Quadlet
# COPY emacs.container /usr/share/containers/systemd/emacs.container
# RUN ln -s /usr/share/containers/systemd/emacs.container \
#     /usr/lib/bootc/bound-images.d/emacs.container

# Enable linger for danrobi so rootless user services start at boot
# RUN mkdir -p /var/lib/systemd/linger && \
#     touch /var/lib/systemd/linger/danrobi

# # Rootless Quadlets for UID 1000
# RUN mkdir -p /etc/containers/systemd/users/1000
# COPY emacs.container /etc/containers/systemd/users/1000/emacs.container
# COPY rsshub.container /etc/containers/systemd/users/1000/rsshub.container
# COPY cloudflared.container /etc/containers/systemd/users/1000/cloudflared.container
# COPY jackett.container /etc/containers/systemd/users/1000/jackett.container

# Lint the image
RUN bootc container lint