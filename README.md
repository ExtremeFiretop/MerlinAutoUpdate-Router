# MerlinAU - AsusWRT-Merlin Firmware Auto Updater

## v1.7.7
## 2026-Dec-22

## WebUI:
<img width="775" height="1640" alt="image" src="https://github.com/user-attachments/assets/846f889b-b39f-4ffe-a37a-8892ad9b2f7f" />

## CLI Shell Script:
![image](https://github.com/user-attachments/assets/3af75fda-ecda-419c-86b9-628e255abba0)
![image](https://github.com/user-attachments/assets/caff3af3-5404-4b4c-92dd-f225df1431b8)
![image](https://github.com/user-attachments/assets/62767ed5-f9a3-4343-890f-b151b9c2f318)
![image](https://github.com/user-attachments/assets/35607f78-bd02-49ca-af10-b1ea77412d2d)

## Update Process (Triggered Manually):
![image](https://github.com/user-attachments/assets/62d60c39-9bb0-40db-bb80-dda3de08c508)
![image](https://github.com/user-attachments/assets/5661b0eb-0305-46c3-a474-0674719f41c0)

## SUPPORTED MERLIN MODELS (Multi-image models) - i.e. Any model that uses a .w or a .pkgtb file

 - GT-BE19000AI
 - GT-BE98_PRO
 - GT-AX6000
 - GT-AXE16000
 - GT-AXE11000
 - GT-AX11000_PRO
 - GT-AX11000
 - GT-AC2900
 - RT-BE92U
 - RT-BE96U
 - RT-BE88U
 - RT-BE86U
 - RT-BE58_GO​
 - RT-AX88U_PRO 
 - RT-AX88U 
 - RT-AC86U
 - RT-AC2900
 - RT-AX86U
 - RT-AX86U_PRO
 - RT-AX86S
 - RT-AX68U
 - RT-AX58U V1
 - RT-AX56U
 - RT-AX3000 V1
 - XT12

## SUPPORTED GNUTON MODELS (Multi-image models) - i.e. Any model that uses a .w or a .pkgtb file
 - GT-BE98
 - DSL-AX82U
 - TUF-AX3000 V1
 - TUF-AX3000 V2
 - TUF-AX5400
 - RT-AX5400
 - RT-AX82U V1
 - RT-AX82U V2
 - RT-AX58U V2
 - RT-AX92U
 - RT-AX95Q
 - RT-AXE95Q

## UNSUPPORTED MERLIN MODELS: (Single image models) - i.e. Any model that uses a .trx file
Blocked due to being single image models.
   
 - RT-AC87U (Blocked)
 - RT-AC56U (Blocked)
 - RT-AC66U (Blocked)
 - RT-AC3200 (Blocked)
 - RT-AC88U (Blocked)
 - RT-AC5300 (Blocked)
 - RT-AC3100 (Blocked)
 - RT-AC68U (Blocked)
 - RT-AC66U_B1 (Blocked)
 - RT-AC68UF (Blocked)
 - RT-AC68P (Blocked)
 - RT-AC1900 (Blocked)
 - RT-AC1900P (Blocked)
 - RT-N66U (Blocked)
 - RT-N16 (Blocked)

## UNSUPPORTED GNUTON MODELS: (Single image models) - i.e. Any model that uses a .trx file
Blocked due to being single image models.
   
 - DSL-AC68U (Blocked)

## Merlin(A)uto(U)pdate

MerlinAU.sh is a versatile shell script designed to automate the firmware update process for ASUS routers running Asuswrt-Merlin firmware. 
It streamlines the firmware update procedure, automatically detects your router model, fetches the latest firmware, and offers options for installation.

## License, Official Project, and Trademarks

MerlinAU is free and open-source software licensed under the
[GNU General Public License version 3.0](LICENSE).

Official MerlinAU releases are maintained through this repository:

**https://github.com/ExtremeFiretop/MerlinAutoUpdate-Router**

### Project Authors

- **Project Creator:** @ExtremeFiretop — October 1, 2023
- **Official Co-Author:** @Martinski W. — since November 1, 2023

### GPLv3 Additional Terms

Certain MerlinAU material is also subject to additional terms permitted
under Section 7 of GPLv3, including requirements concerning attribution,
identification of modified versions, misrepresentation of origin, and
the absence of any grant of trademark rights.

See:

**[ADDITIONAL_TERMS.md](ADDITIONAL_TERMS.md)**

### MerlinAU Trademarks

**MerlinAU™** and **MerlinAutoUpdate™** identify the official MerlinAU
project.

The GPLv3 license grants rights to copy, modify, and redistribute the
software. It does not grant ownership of the MerlinAU trademarks or an
unrestricted right to use MerlinAU branding for an independently
maintained derivative project.

Forks and modified versions are permitted under the terms of GPLv3, but
they must not misrepresent themselves as official MerlinAU releases.

A derivative project may truthfully identify itself as:

> "Based on MerlinAU"

or:

> "An unofficial fork of MerlinAU"

Use of names such as **MerlinAU Zero**, **MerlinAU Pro**,
**MerlinAutoUpdate Zero**, or similar names for an independently
branded derivative is not authorized under the MerlinAU trademark
policy without permission.

See:

**[TRADEMARKS.md](TRADEMARKS.md)**

## NOTE: It is highly recommended to configure backups using BACKUPMON
- https://github.com/ViktorJp/BACKUPMON/tree/main

## Features

- Automatic router model detection and Automatic update detection.
- Automatically install updates to your router with the latest firmware from the Asuswrt-Merlin repository.
- Logic to customize scheduled cron jobs for automated firmware update checks.
- Notifications for new script updates and download the latest version of MerlinAU
- User configurable wait periods. Wait for a set duration after a new firmware release.
- Menu switch to enable or disable automatic update checking within MerlinAU.
- A routine to cleanly uninstall the script, removing all related files and settings.
- Maintains logs for its update checks and flash operations which can be viewed from the logs menu
- Includes functions for cleanup tasks pre-flash and post-flash.
- A visual indicator before starting the firmware update.
- Checks the changelogs for very obvious red flags and prompts for approval.
- Menu option and notifications to pre-approve the changelog verification if enabled with risks before the flash.
- Ability to download the latest changelog notes for manual review from the logs menu.
- Functions to check and manage available memory for firmware update operations.
- Compatible with ROG and non-ROG routers; select ROG or Pure Build for ROG routers.
- Backup the new firmware version to the USB drive. (If USB is selected for storage)
- [Email notifications](#email-notifications) via native SMTP or existing amtm settings.
- Automatic backup with BACKUPMON if installed.
- Allow or Block Alpha/Beta upgrades to Production versions of the same cycle.
  (388.6.alpha1 or 388.6.beta1 --> 388.6.0)
- Automatically stops all Entware services, if installed, before the flash.
- Automatically stops diversion, if installed, before the flash.
- Unmounts any physically attached storage via USB as the last step before the flash.
- AiMesh Node Update Check from Primary Router. (No Flashing from Primary, MerlinAU needs to be on each node for flashing)
- Automatically remove any loaded cron jobs from third party scripts before flashing.
- Menu switch to keep Tailscale or ZeroTier VPN access active while flashing over SSH in the advanced menu.

## Installation

> [!IMPORTANT]
> On December 26, 2026, [TLC announced the discontinuation of amtm](https://www.snbforums.com/threads/amtm-and-diversion-are-permanently-offline-fresh-installs-are-no-longer-possible.98501/).
>
> MerlinAU remains independently maintained and can be installed directly from GitHub without amtm.
>
> Existing MerlinAU installations do not require reinstallation.
> If you use amtm for email, keep its settings until you have saved and tested
> a [MerlinAU email profile](#email-notifications).

### Prerequisites

- A supported ASUS router running Asuswrt-Merlin or GNUton firmware.
- SSH access to the router.
- A working internet connection on the router.

### Manual Installation

Connect to your router via SSH and run the following commands to
download and install the latest stable release of MerlinAU.

```sh
curl -fL --retry 3 "https://github.com/ExtremeFiretop/MerlinAutoUpdate-Router/releases/latest/download/MerlinAU-install.sh" -o "/jffs/scripts/MerlinAU.sh" && chmod +x "/jffs/scripts/MerlinAU.sh" && sh /jffs/scripts/MerlinAU.sh install
```

The MerlinAU menu will open once installation is complete.

On **v1.7.7 or later**, reconnect via SSH and use this shortcut to reopen the menu.

```sh
merlinau
```

> [!NOTE]
> The `merlinau` shortcut takes effect in a new SSH session.
> You do not need to reboot the router.

You can also run the script directly in any SSH session. This works on
earlier versions and when the shortcut is unavailable.

```sh
/jffs/scripts/MerlinAU.sh
```

### Aggregate Download Counts and Privacy
Stable MerlinAU releases use separate GitHub Release assets for fresh installs and script updates. This way, GitHub's native download counter can provide aggregate install/update activity without adding a third-party gateway, cookies, installation ID, or telemetry.
The counters represent **download events, not unique users or routers**. Reinstalls, forced updates, retries, or manual downloads can increment them more than once.
  
## Usage

The script can be run using the below options:

- On v1.7.7 or later, open the MerlinAU menu to update the firmware.
  ```sh
  merlinau
  ```

- Check desired cru (cron) schedule has been created:
  ```bash
  cru l

- Result should look something like: 
  ```bash
  0 0 * * 0 sh /jffs/scripts/MerlinAU.sh run_now

- (Cron calculator here: https://crontab.guru/)

### Email notifications

1. Connect via SSH and run `merlinau` or `sh /jffs/scripts/MerlinAU.sh`.
   Select `ad` (Advanced Options), then `es` (Configure Email Settings).
2. Select `1` to create or edit a MerlinAU profile. Enter your provider's SMTP
   hostname, protocol, port and username. Use `smtp` for STARTTLS (usually
   port 587) or `smtps` for implicit TLS (usually port 465). Option `3` lists
   common server settings.
3. Enter the sender and recipient details, an optional router name and the
   account or app password. Confirm the settings to save the profile.

After making changes over SSH, reload the WebUI. In **Configuration**,
look beside the email checkbox for the source (`native`, `amtm` or `none`).
**Ready** means MerlinAU loaded the settings. Use option `2` to confirm
delivery. The WebUI lets you enable notifications, choose HTML or plain text
and set a secondary address. Change the SMTP account over SSH.

**Existing amtm users** can continue using their settings or select `4` in
Email Settings to import a copy, including the password. Confirm the import
and send a test email with `2`. MerlinAU keeps its own notification, format
and CC preferences. A saved `native` profile takes priority. If it shows
**Not ready**, use `1` to correct the settings. Option `5` removes only the
MerlinAU profile and restores `amtm` if its settings are still valid.

## Contribution
- Before contributing, please review the [Contributing Guidelines](CONTRIBUTING.md).
- Please also review the [Code of Conduct](CODE_OF_CONDUCT.md).
- Feel free to contribute by submitting issues or pull requests. Your feedback and contributions are greatly appreciated!

## Use this Automatic F/W Update script at your own discretion. By using this script you assume all risks associated with updating a router to a new firmware version.

## Star History
<a href="https://www.star-history.com/?repos=ExtremeFiretop%2FMerlinAutoUpdate-Router&type=date&legend=bottom-right">
 <picture>
   <source media="(prefers-color-scheme: dark)" srcset="https://api.star-history.com/chart?repos=ExtremeFiretop/MerlinAutoUpdate-Router&type=date&theme=dark&legend=bottom-right&sealed_token=D_Q2Fw266xY4x4aXW58nikdwO4KETwObM4kq4bYECTuVgLhDXEr-fDzt6kL7jjTKb8PWgHlJgT5KRk9FF2DYvWmtVYiSoE0E67jkeR7oGV2MzU9abVuq7A" />
   <source media="(prefers-color-scheme: light)" srcset="https://api.star-history.com/chart?repos=ExtremeFiretop/MerlinAutoUpdate-Router&type=date&legend=bottom-right&sealed_token=D_Q2Fw266xY4x4aXW58nikdwO4KETwObM4kq4bYECTuVgLhDXEr-fDzt6kL7jjTKb8PWgHlJgT5KRk9FF2DYvWmtVYiSoE0E67jkeR7oGV2MzU9abVuq7A" />
   <img alt="Star History Chart" src="https://api.star-history.com/chart?repos=ExtremeFiretop/MerlinAutoUpdate-Router&type=date&legend=bottom-right&sealed_token=D_Q2Fw266xY4x4aXW58nikdwO4KETwObM4kq4bYECTuVgLhDXEr-fDzt6kL7jjTKb8PWgHlJgT5KRk9FF2DYvWmtVYiSoE0E67jkeR7oGV2MzU9abVuq7A" />
 </picture>
</a>
