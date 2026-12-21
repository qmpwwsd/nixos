# yazi.toml
{
  mgr = {
    ratio = [
      2
      3
      6
    ];
    sort_by = "alphabetical";
    sort_sensitive = false;
    sort_dir_first = true;
    linemode = "mtime";
    show_hidden = false;
    show_symlink = true;
    scrolloff = 5;
  };

  preview = {
    tab_size = 2;
    max_width = 1200;
    max_height = 1800;
    image_quality = 80;
  };

  # Openers: %s = all selected files, %s1 = the first (yazi 26 placeholders;
  # shell "$@"/"$1" are empty now). Shift+O lists every opener for a file.
  opener = {
    edit = [
      {
        run = "nvim %s";
        desc = "nvim";
        block = true;
      }
      {
        run = "meld %s";
        desc = "meld (diff)";
        orphan = true;
      }
    ];
    open = [
      {
        run = "xdg-open %s1";
        desc = "Open";
        orphan = true;
      }
    ];
    image = [
      {
        run = "nsxiv -a %s";
        desc = "nsxiv";
        orphan = true;
      }
      {
        run = "gimp %s";
        desc = "GIMP";
        orphan = true;
      }
    ];
    play = [
      {
        run = "mpv --force-window %s";
        desc = "mpv";
        orphan = true;
      }
      {
        run = ''mediainfo %s1; echo "Press enter to exit"; read _'';
        desc = "Media info";
        block = true;
      }
    ];
    document = [
      {
        run = "okular %s";
        desc = "Okular";
        orphan = true;
      }
      {
        run = "libreoffice %s";
        desc = "LibreOffice";
        orphan = true;
      }
    ];
    extract = [
      {
        run = "ouch decompress -y %s";
        desc = "Extract here";
      }
      {
        run = "file-roller %s1";
        desc = "Archive manager";
        orphan = true;
      }
    ];
    reveal = [
      {
        run = ''xdg-open "$(dirname %s1)"'';
        desc = "Open folder";
        orphan = true;
      }
      {
        run = ''exiftool %s1; echo "Press enter to exit"; read _'';
        desc = "Show EXIF";
        block = true;
      }
    ];
  };

  open.rules = [
    {
      url = "*/";
      use = [
        "edit"
        "open"
        "reveal"
      ];
    }
    {
      mime = "text/*";
      use = [
        "edit"
        "reveal"
      ];
    }
    {
      mime = "application/{json,javascript,x-ndjson,toml,yaml,xml}";
      use = [
        "edit"
        "reveal"
      ];
    }
    {
      mime = "inode/empty";
      use = [
        "edit"
        "reveal"
      ];
    }
    {
      mime = "image/*";
      use = [
        "image"
        "open"
        "reveal"
      ];
    }
    {
      mime = "{audio,video}/*";
      use = [
        "play"
        "reveal"
      ];
    }
    {
      mime = "application/pdf";
      use = [
        "document"
        "reveal"
      ];
    }
    {
      mime = "application/{msword,ms-*,vnd.openxmlformats-officedocument.*,vnd.oasis.opendocument.*}";
      use = [
        "document"
        "reveal"
      ];
    }
    {
      mime = "application/{zip,gzip,x-tar,x-bzip*,x-7z-compressed,x-rar,xz,zstd,java-archive}";
      use = [
        "extract"
        "reveal"
      ];
    }
    {
      url = "*";
      use = [
        "open"
        "reveal"
      ];
    }
  ];

  plugin = {
    prepend_fetchers = [
      {
        url = "*";
        run = "git";
        group = "git";
      }
      {
        url = "*/";
        run = "git";
        group = "git";
      }
    ];

    prepend_previewers = [
      {
        url = "*.md";
        run = "glow";
      }
      {
        mime = "text/csv";
        run = "miller";
      }
      {
        mime = "application/{*zip,tar,bzip2,7z*,rar,xz,zstd,java-archive}";
        run = "ouch";
      }
      {
        mime = "application/{msword,ms-*,openxmlformats-officedocument.*,oasis.opendocument.*}";
        run = "office";
      }
      {
        mime = "{audio,video,image}/*";
        run = "mediainfo";
      }
    ];
    prepend_preloaders = [
      {
        mime = "application/{msword,ms-*,openxmlformats-officedocument.*,oasis.opendocument.*}";
        run = "office";
      }
      {
        mime = "{audio,video,image}/*";
        run = "mediainfo";
      }
    ];
  };
}
