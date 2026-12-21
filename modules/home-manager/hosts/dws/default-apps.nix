{ lib, ... }:

# Default apps for xdg-open (yazi's "Open", links and files opened from other
# apps). Web links and HTML go to Zen (zen-browser.nix, setAsDefaultBrowser);
# xdg.mimeApps owns ~/.config/mimeapps.list.
let
  assign = app: types: lib.genAttrs types (_: app);
in
{
  xdg.mimeApps = {
    enable = true;
    defaultApplications = lib.mkMerge [
      (assign "nsxiv.desktop" (
        map (t: "image/${t}") [
          "png"
          "jpeg"
          "gif"
          "webp"
          "bmp"
          "tiff"
          "avif"
          "heic"
          "svg+xml"
          "x-icon"
        ]
      ))
      (assign "mpv.desktop" (
        map (t: "video/${t}") [
          "mp4"
          "x-matroska"
          "webm"
          "quicktime"
          "x-msvideo"
          "mpeg"
          "ogg"
          "x-flv"
          "3gpp"
        ]
        ++ map (t: "audio/${t}") [
          "mpeg"
          "flac"
          "ogg"
          "opus"
          "wav"
          "x-wav"
          "mp4"
          "aac"
          "x-m4a"
        ]
      ))
      (assign "org.kde.okular.desktop" [
        "application/pdf"
        "application/epub+zip"
        "image/vnd.djvu"
      ])
      {
        "x-scheme-handler/tg" = "org.telegram.desktop.desktop";
        "x-scheme-handler/tonsite" = "org.telegram.desktop.desktop";
        "x-scheme-handler/ton" = "org.telegram.desktop.desktop";
        "x-scheme-handler/claude-cli" = "claude-code-url-handler.desktop";
      }
    ];
  };
}
