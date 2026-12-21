{
  # PipeWire handles audio and, through WirePlumber, the webcam (v4l2) for
  # portal-aware apps such as Firefox and Snapshot.
  services = {
    pulseaudio.enable = false;
    pipewire = {
      enable = true;
      alsa.enable = true;
      alsa.support32Bit = true;
      pulse.enable = true;
      wireplumber.enable = true;
    };
  };
  security.rtkit.enable = true;
}
