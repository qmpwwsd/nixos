{ pkgs, ... }:

{
  home.packages = with pkgs; [
    croc # file transfer
    dig
    inetutils
    iperf3
    mtr
    nmap
    ots # encrypted secret sharing
    tcpdump
    traceroute
    whois
  ];
}
