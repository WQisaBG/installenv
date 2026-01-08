#!/bin/bash

# =================================================================
# Ubuntu 终极完整开发环境安装脚本 v2.0
# 包含所有可能的开发工具和系统工具
# =================================================================

set -e

# 颜色定义
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
MAGENTA='\033[0;35m'
CYAN='\033[0;36m'
NC='\033[0m'

print_banner() {
    echo -e "${CYAN}"
    echo "================================================================"
    echo "       Ubuntu 开发环境安装脚本 "
    echo "================================================================"
    echo -e "${NC}"
}

print_info() {
    echo -e "${BLUE}ℹ️  $1${NC}"
}

print_success() {
    echo -e "${GREEN}✅ $1${NC}"
}

print_warning() {
    echo -e "${YELLOW}⚠️  $1${NC}"
}

print_section() {
    echo ""
    echo -e "${MAGENTA}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
    echo -e "${MAGENTA}  $1${NC}"
    echo -e "${MAGENTA}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
}

# 检查是否为 root
check_root() {
    if [ "$EUID" -eq 0 ]; then
        print_warning "不建议使用 root 用户运行此脚本"
        exit 1
    fi
}

# 更新系统
update_system() {
    print_section "更新系统"
    sudo apt update
    sudo apt upgrade -y
    sudo apt autoremove -y
    sudo apt autoclean
    print_success "系统更新完成"
}

# =================================================================
# 1. 网络工具（完整版）
# =================================================================
install_network_tools() {
    print_section "安装网络工具"

    # 基础网络工具
    sudo apt install -y net-tools
    sudo apt install -y iproute2
    sudo apt install -y iputils-ping
    sudo apt install -y ipcalc
    sudo apt install -y netstat-nat
    sudo apt install -y ethtool
    sudo apt install -y ifupdown
    sudo apt install -y ifplugd
    sudo apt install -y network-manager
    sudo apt install -y wpa_supplicant
    sudo apt install -y iw

    # 路由和接口
    sudo apt install -y route
    sudo apt install -y ifconfig
    sudo apt install -y netstat
    sudo apt install -y arp
    sudo apt install -y rarp
    sudo apt install -y bridge-utils

    # SSH 相关
    sudo apt install -y ssh
    sudo apt install -y openssh-server
    sudo apt install -y openssh-client
    sudo apt install -y openssh-sftp-server
    sudo apt install -y sshpass
    sudo apt install -y sshfs

    # 文件传输
    sudo apt install -y scp
    sudo apt install -y sftp
    sudo apt install -y rsync
    sudo apt install -y grsync
    sudo apt install -y lftp
    sudo apt install -y ncftp
    sudo apt install -y curlftpfs
    sudo apt install -y ftp

    # 远程连接
    sudo apt install -y telnet
    sudo apt install -y rsh
    sudo apt install -y rlogin

    # 端口扫描
    sudo apt install -y nmap
    sudo apt install -y zenmap
    sudo apt install -y netcat-openbsd
    sudo apt install -y socat

    # 下载工具
    sudo apt install -y curl
    sudo apt install -y wget
    sudo apt install -y axel
    sudo apt install -y aria2

    # DNS 工具
    sudo apt install -y dnsutils
    sudo apt install -y bind9utils
    sudo apt install -y host
    sudo apt install -y dig
    sudo apt install -y nslookup
    sudo apt install -y whois

    # 网络监控和调试
    sudo apt install -y traceroute
    sudo apt install -y mtr
    sudo apt install -y tcpdump
    sudo apt install -y wireshark
    sudo apt install -y tshark
    sudo apt install -y nethogs
    sudo apt install -y iftop
    sudo apt install -y iptraf-ng
    sudo apt install -y ngrep

    # 代理和 VPN
    sudo apt install -y proxychains
    sudo apt install -y tsocks
    sudo apt install -y openvpn
    sudo apt install -y strongswan

    # HTTP 工具
    sudo apt install -y httpie
    sudo apt install -y postman

    # 其他网络工具
    sudo apt install -y bmon
    sudo apt install -y ifstat
    sudo apt install -y slurm
        
    print_success "网络工具安装完成"
}

# =================================================================
# 2. 系统基础工具（完整版）
# =================================================================
install_system_tools() {
    print_section "安装系统基础工具"
    
    # 系统信息
    sudo apt install -y neofetch
    sudo apt install -y screenfetch
    sudo apt install -y lsb-release
    sudo apt install -y dmidecode
    sudo apt install -y hwinfo
    sudo apt install -y lshw

    # 系统监控
    sudo apt install -y top
    sudo apt install -y iotop
    sudo apt install -y btop
    sudo apt install -y atop
    sudo apt install -y nethogs
    sudo apt install -y iftop
    sudo apt install -y glances
    sudo apt install -y sysstat
    sudo apt install -y procps
    sudo apt install -y vmstat
    sudo apt install -y mpstat
    sudo apt install -y iostat

    # 终端复用
    sudo apt install -y tmux
    sudo apt install -y screen
    sudo apt install -y byobu

    # 任务调度
    sudo apt install -y cron
    sudo apt install -y anacron
    sudo apt install -y at
    sudo apt install -y batch

    # 系统日志
    sudo apt install -y rsyslog
    sudo apt install -y syslog-ng

    # 进程管理
    sudo apt install -y psmisc

    # 其他系统工具
    sudo apt install -y dstat
    sudo apt install -y systat
    sudo apt install -y saidar
    sudo apt install -y nload
    sudo apt install -y bmon
    sudo apt install -y speedometer-cli
        
    print_success "系统工具安装完成"
}

# =================================================================
# 3. 文件和磁盘工具（完整版）
# =================================================================
install_file_disk_tools() {
    print_section "安装文件和磁盘工具"
    
    # 文件查看
    sudo apt install -y tree
    sudo apt install -y ncdu
    sudo apt install -y ranger
    sudo apt install -y mc
    sudo apt install -y fd-find

    # 磁盘管理
    sudo apt install -y fdisk
    sudo apt install -y cfdisk
    sudo apt install -y sfdisk
    sudo apt install -y parted
    sudo apt install -y gdisk
    sudo apt install -y gparted

    # 文件系统
    sudo apt install -y e2fsprogs
    sudo apt install -y xfsprogs
    sudo apt install -y btrfs-progs
    sudo apt install -y reiserfsprogs
    sudo apt install -y jfsutils
    sudo apt install -y ntfs-3g

    # 挂载工具
    sudo apt install -y nfs-common
    sudo apt install -y cifs-utils
    sudo apt install -y curlftpfs
    sudo apt install -y sshfs
    sudo apt install -y fuse

    # 磁盘使用
    sudo apt install -y df
    sudo apt install -y du
    sudo apt install -y ncdu

    # 磁盘克隆和备份
    sudo apt install -y partclone
    sudo apt install -y clonezilla
    sudo apt install -y dd
    sudo apt install -y dcfldd
    sudo apt install -y partimage

    # RAID
    sudo apt install -y mdadm

    # LVM
    sudo apt install -y lvm2
        
    print_success "文件和磁盘工具安装完成"
}

# =================================================================
# 4. 文本编辑和处理工具（完整版）
# =================================================================
install_text_tools() {
    print_section "安装文本编辑和处理工具"
    
    # 编辑器
    sudo apt install -y vim
    sudo apt install -y vim-gtk3
    sudo apt install -y neovim
    sudo apt install -y nano
    sudo apt install -y emacs
    sudo apt install -y micro
    sudo apt install -y joe
    sudo apt install -y zile

    # 文本处理
    sudo apt install -y sed
    sudo apt install -y awk
    sudo apt install -y gawk
    sudo apt install -y grep
    sudo apt install -y ripgrep
    sudo apt install -y ag
    sudo apt install -y ugrep

    # 搜索工具
    sudo apt install -y fzf
    sudo apt install -y fd-find
    sudo apt install -y mlocate
    sudo apt install -y plocate
    sudo apt install -y findutils

    # 差异对比
    sudo apt install -y meld
    sudo apt install -y kdiff3
    sudo apt install -y diffutils
    sudo apt install -y colordiff
    sudo apt install -y git-delta
    sudo apt install -y icdiff

    # 文本查看
    sudo apt install -y less
    sudo apt install -y most
    sudo apt install -y bat
    sudo apt install -y catbat

    # 文本转换
    sudo apt install -y dos2unix
    sudo apt install -y unix2dos
    sudo apt install -y fromdos
    sudo apt install -y todos
    sudo apt install -y recode
    sudo apt install -y iconv
    sudo apt install -y base64
    sudo apt install -y uuencode
    sudo apt install -y uudecode

    # 文本统计
    sudo apt install -y wc
    sudo apt install -y cat
    sudo apt install -y head
    sudo apt install -y tail
    sudo apt install -y split
    sudo apt install -y csplit

    # 文本格式化
    sudo apt install -y fmt
    sudo apt install -y fold
    sudo apt install -y pr

    # 排序和去重
    sudo apt install -y sort
    sudo apt install -y shuf
    sudo apt install -y uniq

    # 字符统计
    sudo apt install -y cksum
    sudo apt install -y md5sum
    sudo apt install -y sha1sum
    sudo apt install -y sha256sum
        
    print_success "文本工具安装完成"
}

# =================================================================
# 5. 解压缩工具（完整版）
# =================================================================
install_archive_tools() {
    print_section "安装解压缩工具"
    
    sudo apt install -y zip
    sudo apt install -y unzip
    sudo apt install -y p7zip
    sudo apt install -y p7zip-full
    sudo apt install -y p7zip-rar
    sudo apt install -y rar
    sudo apt install -y unrar
    sudo apt install -y unrar-free
    sudo apt install -y tar
    sudo apt install -y gzip
    sudo apt install -y bzip2
    sudo apt install -y lbzip2
    sudo apt install -y pbzip2
    sudo apt install -y pigz
    sudo apt install -y xz-utils
    sudo apt install -y lzma
    sudo apt install -y xz
    sudo apt install -y zstd
    sudo apt install -y lz4
    sudo apt install -y cpio
    sudo apt install -y arj
    sudo apt install -y zoo
    sudo apt install -y lha
    sudo apt install -y ar
    sudo apt install -y binutils
    sudo apt install -y cpio
    sudo apt install -y sharutils
    sudo apt install -y squashfs-tools
    sudo apt install -y cabextract
    sudo apt install -y unace
    sudo apt install -y alpine
        
    print_success "解压工具安装完成"
}



# =================================================================
# 7. 硬件信息工具
# =================================================================
install_hardware_tools() {
    print_section "安装硬件信息工具"
    
    sudo apt install -y lspci
    sudo apt install -y lsusb
    sudo apt install -y lsof
    sudo apt install -y lsblk
    sudo apt install -y lsscsi
    sudo apt install -y hwinfo
    sudo apt install -y dmidecode
    sudo apt install -y read-edid
    sudo apt install -y smartmontools
    sudo apt install -y hddtemp
    sudo apt install -y fancontrol
    sudo apt install -y sensors
    sudo apt install -y lm-sensors
    sudo apt install -y acpi
    sudo apt install -y acpitool
    sudo apt install -y powertop
        
    print_success "硬件工具安装完成"
}

# =================================================================
# 8. 系统信息和时间工具
# =================================================================
install_system_info_tools() {
    print_section "安装系统信息和时间工具"
    
    # 系统信息
    sudo apt install -y uname
    sudo apt install -y hostname
    sudo apt install -y domainname
    sudo apt install -y dnsdomainname
    sudo apt install -y ypdomainname
    sudo apt install -y nisdomainname

    # 用户信息
    sudo apt install -y uptime
    sudo apt install -y last
    sudo apt install -y lastb
    sudo apt install -y w
    sudo apt install -y who
    sudo apt install -y whoami
    sudo apt install -y id
    sudo apt install -y groups
    sudo apt install -y finger
    sudo apt install -y pinky

    # 时间和日期
    sudo apt install -y date
    sudo apt install -y timedatectl
    sudo apt install -y ntp
    sudo apt install -y ntpdate
    sudo apt install -y chrony
    sudo apt install -y rdate
    sudo apt install -y hwclock

    # 时区
    sudo apt install -y tzdata

    # 日历
    sudo apt install -y cal
    sudo apt install -y ncal

    # 其他
    sudo apt install -y printenv
    sudo apt install -y env
    sudo apt install -y export
    sudo apt install -y unset
        
    print_success "系统信息工具安装完成"
}

# =================================================================
# 9. 进程管理工具
# =================================================================
install_process_tools() {
    print_section "安装进程管理工具"
    
    sudo apt install -y ps
    sudo apt install -y kill
    sudo apt install -y killall
    sudo apt install -y pkill
    sudo apt install -y pgrep
    sudo apt install -y pidof
    sudo apt install -y skill
    sudo apt install -y snice
    sudo apt install -y service
    sudo apt install -y systemctl
    sudo apt install -y init
    sudo apt install -y upstart
    sudo apt install -y sysvinit
    sudo apt install -y openrc
    sudo apt install -y runit
    sudo apt install -y s6
    sudo apt install -y supervisor
        
    print_success "进程管理工具安装完成"
}

# =================================================================
# 10. 开发编译工具链（C/C++）
# =================================================================
install_cpp_environment() {
    print_section "安装 C/C++ 开发环境"
    
    # 编译器
    sudo apt install -y build-essential
    sudo apt install -y gcc
    sudo apt install -y g++
    sudo apt install -y g++-multilib
    sudo apt install -y gcc-multilib
    sudo apt install -y clang
    sudo apt install -y clang++
    sudo apt install -y libc++-dev
    sudo apt install -y libc++abi-dev
    sudo apt install -y gfortran
    sudo apt install -y gdc
    sudo apt install -y gobjc

    # 构建工具
    sudo apt install -y make
    sudo apt install -y cmake
    sudo apt install -y cmake-curses-gui
    sudo apt install -y ninja-build
    sudo apt install -y extra-cmake-modules
    sudo apt install -y ccache
    sudo apt install -y distcc
    sudo apt install -y bear

    # 调试工具
    sudo apt install -y gdb
    sudo apt install -y gdbserver
    sudo apt install -y cgdb
    sudo apt install -y lldb
    sudo apt install -y valgrind
    sudo apt install -y perf
    sudo apt install -y linux-perf

    # 代码分析
    sudo apt install -y clang-format
    sudo apt install -y clang-tidy
    sudo apt install -y clang-clangd
    sudo apt install -y clang-tools
    sudo apt install -y cppcheck
    sudo apt install -y flawfinder

    # 文档工具
    sudo apt install -y doxygen
    sudo apt install -y doxygen-gui
    sudo apt install -y graphviz

    # C++ 库（完整版）
    sudo apt install -y libstdc++-dev
    sudo apt install -y libboost-all-dev
    sudo apt install -y libboost-dev
    sudo apt install -y libeigen3-dev
    sudo apt install -y libcurl4-openssl-dev
    sudo apt install -y libssl-dev
    sudo apt install -y libjsoncpp-dev
    sudo apt install -y libxml2-dev
    sudo apt install -y libxerces-c-dev
    sudo apt install -y libpq-dev
    sudo apt install -y libmysqlcppconn-dev
    sudo apt install -y libsqlite3-dev
    sudo apt install -y libopencv-dev
    sudo apt install -y libgmp-dev
    sudo apt install -y libmpfr-dev
    sudo apt install -y libfmt-dev
    sudo apt install -y libgtest-dev
    sudo apt install -y libtbb-dev
    sudo apt install -y libzip-dev
    sudo apt install -y zlib1g-dev
    sudo apt install -y libbz2-dev
    sudo apt install -y liblzma-dev
    sudo apt install -y liblog4cpp5-dev
    sudo apt install -y libwebsocketpp-dev
    sudo apt install -y libcairo2-dev
    sudo apt install -y libpango1.0-dev
    sudo apt install -y libgtk-3-dev
    sudo apt install -y libqt5-dev
    sudo apt install -y libwxgtk3.0-gtk3-dev
    sudo apt install -y libglib2.0-dev
    sudo apt install -y libglibmm-2.4-dev
    sudo apt install -y libsigc++-2.0-dev
    sudo apt install -y libnotify-dev
    sudo apt install -y libappindicator3-dev
    sudo apt install -y libunity-dev
    sudo apt install -y libsqlite3-dev
    sudo apt install -y libmongo-client-dev
    sudo apt install -y libhiredis-dev
    sudo apt install -y libevent-dev
    sudo apt install -y libcurl4-openssl-dev
    sudo apt install -y libpng-dev
    sudo apt install -y libjpeg-dev
    sudo apt install -y libtiff-dev
    sudo apt install -y libwebp-dev
    sudo apt install -y libgif-dev
    sudo apt install -y libsdl2-dev
    sudo apt install -y libglew-dev
    sudo apt install -y libglfw3-dev
    sudo apt install -y libgl1-mesa-dev
    sudo apt install -y libglu1-mesa-dev
    sudo apt install -y libassimp-dev
    sudo apt install -y libbullet-dev
    sudo apt install -y libode-dev
    sudo apt install -y libphysfs-dev
    sudo apt install -y libfreetype6-dev
    sudo apt install -y libfontconfig1-dev
    
    # 包管理器
    pip3 install --user conan
    
    # 安装 vcpkg
    if [ ! -d "$HOME/vcpkg" ]; then
        print_info "安装 vcpkg..."
        git clone https://github.com/Microsoft/vcpkg.git ~/vcpkg
        cd ~/vcpkg
        ./bootstrap-vcpkg.sh
        cd ~
    fi
    
    print_success "C++ 开发环境安装完成"
}

# =================================================================
# 11. Python 开发环境（完整版）
# =================================================================
install_python_environment() {
    print_section "安装 Python 开发环境"
    
    # Python 解释器
    sudo apt install -y python3
    sudo apt install -y python3-dev
    sudo apt install -y python3-full
    sudo apt install -y python3-pip
    sudo apt install -y python3-venv
    sudo apt install -y python3-virtualenv
    sudo apt install -y python3-setuptools
    sudo apt install -y python3-wheel
    sudo apt install -y python3-distutils
    sudo apt install -y python3-build
    sudo apt install -y python2
    sudo apt install -y python2-dev
    
    # 升级 pip
    pip3 install --upgrade pip setuptools wheel
    
    # 包管理器
    if ! command -v poetry &> /dev/null; then
        print_info "安装 Poetry..."
        curl -sSL https://install.python-poetry.org | python3 -
    fi
    pip3 install --user pipenv
    pip3 install --user pdm
    

    # 科学计算
    sudo apt install -y python3-numpy
    sudo apt install -y python3-scipy
    sudo apt install -y python3-matplotlib
    sudo apt install -y python3-pandas
    sudo apt install -y python3-sklearn
    sudo apt install -y python3-sklearn-lib







    

    
    print_success "Python 开发环境安装完成"
}



# =================================================================
# 主函数
# =================================================================
main() {
    print_banner
    
    check_root
    update_system
    install_network_tools
    install_system_tools
    install_file_disk_tools
    install_text_tools
    install_archive_tools
    install_hardware_tools
    install_system_info_tools
    install_process_tools
    install_cpp_environment
    install_python_environment
    
    
    
    print_success "所有安装已完成！"
}



# 运行主函数
main
