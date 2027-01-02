_: {
  # snipping tool
  flake.nixosModules.flameshot = {pkgs, ...}: {
    environment.systemPackages = with pkgs; [
      flameshot
      grim
    ];
  };
  flake.homeModules.flameshot = {pkgs, ...}: {
  services.flameshot = {
  enable = true;
  settings = {
    General = {
        
      # More settings may be found on the Flameshot Github

      # Save Path
      #savePath = "/home/user/Screenshots";
      # Tray
      disabledTrayIcon = true;
      # Greeting message   
      showStartupLaunchMessage = false;
      # Default file extension for screenshots (.png by default)
      saveAsFileExtension = ".png";
      # Desktop notifications
      showDesktopNotification = true;
      # Notification for cancelled screenshot
      showAbortNotification = false;
      # Whether to show the info panel in the center in GUI mode
      showHelp = true;
      # Whether to show the left side button in GUI mode
      showSidePanelButton = true;
      # Whether to enable legacy (pre-xdg-desktop-portal) screenshotting on X11
      useX11LegacyScreenshot = false;
      # Whether to skip display selection prompt (X11-only)
      captureActiveMonitor = true;


      # Color Customization
      uiColor = "#BC9869";
      contrastUiColor = "#18120E";
      drawColor = "#ff0000";

      # For Wayland (Install Grim seperately)
      #useGrimAdapter = true;
      # Stops warnings for using Grim
      #disabledGrimWarning = true;
    };
  };
};
  };
}
