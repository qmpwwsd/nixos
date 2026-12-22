# keymap.toml: only additions; yazi's defaults apply to everything else.
{ isLinux }:

let
  key = on: run: desc: { inherit on run desc; };
in
{
  mgr.prepend_keymap = [
    # Navigation
    (key [ "<Up>" ] "arrow prev" "Previous file (wraps)")
    (key [ "<Down>" ] "arrow next" "Next file (wraps)")
    (key [ "<Enter>" ] "plugin smart-enter" "Enter directory or open file")
    (key [ "f" ] "plugin jump-to-char" "Jump to char")
    (key [ "F" ] "plugin smart-filter" "Filter as you type")

    # Bookmarks (persist across sessions, see init.lua)
    (key [ "b" ] "plugin bookmarks save" "Save bookmark")
    (key [ "'" ] "plugin bookmarks jump" "Jump to bookmark")
    (key [ "B" "d" ] "plugin bookmarks delete" "Delete bookmark")
    (key [ "B" "D" ] "plugin bookmarks delete_all" "Delete all bookmarks")

    # Panes
    (key [ "m" "m" ] "plugin toggle-pane max-preview" "Maximize preview")
    (key [ "m" "h" ] "plugin toggle-pane min-preview" "Hide preview")

    # File operations
    (key [ "p" ] "plugin smart-paste" "Paste into hovered dir or cwd")
    (key [ "P" ] "paste --force" "Paste, overwriting")
    (key [ "c" "m" ] "plugin chmod" "chmod selected")
    (key [ "c" "a" ] "plugin compress" "Compress selected into an archive")
    (key [ "C" ] "plugin ouch" "Compress with ouch (pick format)")
    (key [ "<C-d>" ] "plugin diff" "Diff selected with hovered")

    # Root operations
    (key [ "S" "p" ] "plugin sudo -- paste" "sudo paste")
    (key [ "S" "r" ] "plugin sudo -- rename" "sudo rename")
    (key [ "S" "d" ] "plugin sudo -- remove" "sudo delete")

    # Tools
    (key [ "g" "i" ] "plugin lazygit" "lazygit")
    (key [ "<C-s>" ] ''shell "$SHELL" --block'' "Shell here")
  ]
  ++ (
    if isLinux then
      [
        (key [ "<C-y>" ] "plugin wl-clipboard" "Copy file contents to clipboard")
        (key [ "<C-g>" ] "plugin drag" "Drag and drop selected")
        # Trash (freedesktop trash, shared with `gomi`/file pickers)
        (key [ "R" "b" ] "plugin recycle-bin" "Trash menu")
        (key [ "R" "o" ] "plugin recycle-bin -- open" "Open trash")
        (key [ "R" "r" ] "plugin recycle-bin -- restore" "Restore from trash")
        (key [ "R" "e" ] "plugin recycle-bin -- empty" "Empty trash")
        # Devices: USB drives, phones (MTP), SMB/SFTP shares via gvfs
        (key [ "M" "m" ] "plugin gvfs -- select-then-mount --jump" "Mount device and jump to it")
        (key [ "M" "u" ] "plugin gvfs -- select-then-unmount" "Unmount device")
        (key [ "M" "U" ] "plugin gvfs -- select-then-unmount --eject" "Eject device")
        (key [ "M" "a" ] "plugin gvfs -- add-mount" "Add network mount (smb://, sftp://)")
        (key [ "g" "m" ] "plugin gvfs -- jump-to-device" "Jump to mounted device")
      ]
    else
      [ ]
  );

  input.prepend_keymap = [ (key [ "<Esc>" ] "close" "Cancel input") ];
}
