{ pkgs, ... }:

{
  home.packages = with pkgs; [
    # Images
    exiftool
    feh
    gimp
    imagemagick
    nsxiv # replaces the unmaintained sxiv

    # Audio and video
    cava
    ffmpeg
    ffmpegthumbnailer
    gallery-dl
    gifsicle
    mpv
    pavucontrol

    # Webcam (UVC): camera app, controls and v4l2 tools
    snapshot
    cameractrls-gtk4
    v4l-utils
    streamlink

    # Documents (also used by yazi previews)
    catdoc
    odt2txt
    pandoc
    xlsx2csv
  ];
}
