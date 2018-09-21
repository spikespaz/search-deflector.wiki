## Windows blocked me from installing!

If Windows blocked you from installing, it is because I am not a verified developer and I didn't sign the installer with my certificate. I can't afford a certificate at this time.

 - To bypass this warning, there is colored text under "Windows protected your PC" that says `More info`. Click that, and at the bottom a button appears that says `Run anyway`.

The program is not malicious. You can look at the source code and see that for yourself. If you still don't trust it, drop the executable into [VirusTotal](https://www.virustotal.com). VirusTotal has ~~0/66 detections~~. *Update: There are some false-positives on the newer versions.*

If you're really extra paranoid, build and compile the application yourself.

## Why does it still open Edge?

If links are still opening in Edge and Bing after the setup process, try the following steps to fix it.

 - Update to the latest version. Open the start menu, find `Search Deflector` in the apps list, expand the folder, and run `Force Update`. This will download the latest installer with the latest bug fixes (if available) and run it.

 - Change the default protocol handler in Windows settings. Open `Settings` > `Apps` > `Default apps` > `Choose default apps by protocol`. Scroll down to `MICROSOFT-EDGE`, click the Edge (or plus icon) to the right of it. Select `launcher.exe`.

## Opening links in Internet Explorer?

 - Open Microsoft Edge, click on the ellipses menu (`...`) in the upper right-hand corner. Go to `Settings` > `Advanced settings`. Scroll down and toggle off "Optimize taskbar web search results for screen readers".

## Still using Bing in the Search UI?

**If it looks like the below screenshot, it is working fine.** I can't change the user interface for search results on Windows, it will still show Bing results in there. However, if you click one of the results, it will open in your browser, not Edge, as expected.

This is the best I can do because the use of Bing is hardcoded into the operating system.

![Search Screenshot 0](screenshots/search-0.png)

## Try a fresh install.

 1. Uninstall and reinstall the latest update. Open `Settings` > `Apps` > `Apps & features`. Find `Search Deflector`, select it, and click `Uninstall`.

 2. Open [this link](https://raw.githubusercontent.com/wiki/spikespaz/search-deflector/SearchDeflector-Clean.reg) and save the text to your desktop as `SearchDeflector-Clean.reg`. Double click it to prompt UAC, and apply the changes to your registry. This will remove all residual registry entries left by the installer (if any).

 3. Go to the [releases page](https://github.com/spikespaz/search-deflector/releases) and download the latest installer, and reinstall the program.

## Help, it still doesn't work!

Please submit a GitHub [issue](https://github.com/spikespaz/search-deflector/issues) with as many details as possible. If the program crashed, you should get a message box with a button that will redirect you to the issues page with most of the important information filled out. Just add a title, and maybe include the text that you searched for or the URL that you selected.

**Remember to check for duplicates (open and closed issues) before submitting a bug report or support request!**

If you don't think a new issue would be very helpful, or if you need help setting it up, you can email me at support@spikespaz.com. I don't bite.

*Some of these tips were borrowed from [Edge Deflector](https://github.com/da2x/EdgeDeflector/wiki/Troubleshooting)'s Wiki.*
