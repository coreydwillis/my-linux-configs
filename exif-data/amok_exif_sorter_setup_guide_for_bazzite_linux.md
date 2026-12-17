# Installing AmoK Exif Sorter on Bazzite Linux

**AmoK Exif Sorter** renames photos and videos using the actual date and time they were taken (from EXIF/media metadata) instead of the file's download or copy timestamp. File managers, DaVinci Resolve, and other media apps often sort imported files by when they were last downloaded or modified; embedding the real capture date and time into each filename makes chronological sorting reliable across apps.

AmoK Exif Sorter is available for **Windows, macOS, and Linux**. This guide covers installing and running it on **Bazzite Linux** using its native AppImage and **Gear Lever**.

## 1. Download the AppImage

1. Go to the official download page: [https://www.amok.am/en/freeware/amok_exif_sorter/download/](https://www.amok.am/en/freeware/amok_exif_sorter/download/)
2. Scroll down to **Linux Downloads** and download **AmoK Exif Sorter 3.31 AppImage**.
3. If the download is a `.zip` archive, extract it first so you have the `.AppImage` file.

## 2. Install and Configure Gear Lever

1. Open **Bazaar** (Bazzite's software store), search for **Gear Lever**, and install it.
2. Launch **Gear Lever**.
3. Drag and drop the downloaded `.AppImage` file into the Gear Lever window (or click the **+** button to browse for it).
4. Click **Move to the app menu**. Gear Lever will mark the file as executable, store it in `~/AppImages/` (e.g., `~/AppImages/exifsorter.appimage`), and create a desktop menu shortcut.

*(Optional)* Once it appears in your application menu, right-click the entry to pin it:
* **KDE Plasma:** Choose **Pin to Task Manager** or **Add to Desktop**.
* **GNOME:** Choose **Pin to Dash**.

## 3. Fix Silent Launch Failure (Cached ARM64 SWT Library)

No external Java setup or special Gear Lever flags are required because the AppImage bundles its own Java runtime. However, if launching from Gear Lever does nothing, check whether a mismatched **ARM `aarch64`** copy of `libswt-gtk-4967r8.so` is cached in your `~/.swt/` folder.

Because that file matches the exact name SWT expects, it prevents the AppImage from extracting its own `x86-64` copy on startup.

### Quick Fix

1. Open a terminal and check the cached library's architecture:
   ```bash
   file ~/.swt/lib/linux/x86_64/libswt-gtk-4967r8.so
   ```
2. If the output says `ARM aarch64`, remove the mismatched file:
   ```bash
   rm ~/.swt/lib/linux/x86_64/libswt-gtk-4967r8.so
   ```
3. Launch **AmoK Exif Sorter** once from the terminal or Gear Lever:
   ```bash
   ~/AppImages/exifsorter.appimage
   ```
   The AppImage will automatically extract the correct `x86-64` SWT libraries into `~/.swt/lib/linux/x86_64/`, and future launches from Gear Lever or your app menu will work normally.

## 4. Verify & Troubleshooting

* Confirm the cached library is now `x86-64`:
  ```bash
  file ~/.swt/lib/linux/x86_64/libswt-gtk-4967r8.so
  ```
* If the app ever fails to launch silently again, check its startup log:
  ```bash
  tail -n 40 ~/.amokexifsorter/logs/exifsorter.log
  ```
* If the log reports `UnsatisfiedLinkError` for `libswt-gtk-4967r8.so`, repeat **Step 3**.