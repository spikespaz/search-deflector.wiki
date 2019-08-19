# ![Search Deflector](https://github.com/spikespaz/search-deflector/raw/release/assets/title.svg)

## Installer blocked by Windows

If Windows blocked you from installing, it is because I am not a verified developer and I didn't sign the installer with my certificate. I can't afford a certificate at this time.

 - To bypass this warning, there is colored text under "Windows protected your PC" that says `More info`. Click that, and at the bottom a button appears that says `Run anyway`.

The program is not malicious. You can look at the source code and see that for yourself. If you still don't trust it, drop the executable into [VirusTotal](https://www.virustotal.com). VirusTotal has [2/70 detections](https://www.virustotal.com/#/file/e440322f96440134560715a002660bc12e7002559d5007a8ae9e50f5afdfd2a6/detection). *One of them is McAffee.*

If you're really extra paranoid, build and compile the application yourself.

## Installer crashes with "Out of system resources" error

Some users are experiencing issues with the installer. There is a workaround for this until the root cause can be determined.

If you are affected by this bug, please leave a comment on [this issue](https://github.com/spikespaz/search-deflector/issues/48).

![Debugging Screenshot 0][10]

To get around this issue, download an older version's installer, 0.3.6 should work. Download that [here](https://github.com/spikespaz/search-deflector/releases/tag/0.3.6).

Complete the installation with that version as per normal, but when the setup terminal opens, close it and do not configure it. After installing, force an update.
You can do that by opening your start menu, clicking on a letter header, and selecting "S". There should be a folder named Search deflector in the list, expand it and open "Force Update".

Once the command prompt window closes, go to the same start menu folder as before and run the "Configure" shortcut this time. Make sure the first line reads with the latest version number.

Proceed with the setup normally.

## Blocked by antivirus

**See [the above section](#installer-blocked-by-windows) as well.**

Users have reported that this program is blocked or quarantined by their antivirus software. These are false-positives.

This program is completely safe. You can view the [source code](https://github.com/spikespaz/search-deflector/tree/master/source), and even compile it yourself. If you want to compile the program yourself, see the [Building & Compiling](https://github.com/spikespaz/search-deflector/wiki/Building-&-Compiling) page of the wiki for a guide.

Warnings like below are safe to be ignored, but you may want to go into your antivirus software and add the program's executables to your exclusion list.

![Debugging Screenshot 1][11]

Lastly, you should know that the only antivirus software you need is Windows Defender. It is very good at its job, and usually it won't register false-positives like this.

## Missing DLL files

Some users have experienced issues during the post-install setup of Search Deflector.

A dialog box titled "System Error" claims that it could not find `vcruntime140.dll` (or another file).

![Debugging Screenshot 2][12]

This error can usually be fixed by installing the latest supported Visual C++ Redistributable from Microsoft.

Before reporting any errors about missing DLL files, please try downloading and installing the latest 32-bit (x86) redistributable linked on [this page](https://support.microsoft.com/en-us/help/2977003/the-latest-supported-visual-c-downloads). Your system may need a reboot afterwards.

If you're using the free version from GitHub, find `Search Deflector` in your start menu apps list, expand the folder, and run `Configure`, or reinstall the program.
If using the store version, just press the Windows key, search for "Search Deflector", and run the first selected shortcut.

## Search results still open in Edge

If links are still opening in Edge and Bing after the setup process, try the following steps to fix it.

 - Update to the latest version. Open the start menu, find `Search Deflector` in the apps list, expand the folder, and run `Force Update`. This will download the latest installer with the latest bug fixes (if available) and run it.

 - Change the default protocol handler in Windows settings. Open `Settings` > `Apps` > `Default apps` > `Choose default apps by protocol`. Scroll down to `MICROSOFT-EDGE`, click the Edge (or plus icon) to the right of it. Select `launcher.exe`.

## Opening links in Internet Explorer

 - Open Microsoft Edge, click on the ellipses menu (`...`) in the upper right-hand corner. Go to `Settings` > `Advanced settings`. Scroll down and toggle off "Optimize taskbar web search results for screen readers".

## Still using Bing in the Search UI

**If it looks like the below screenshot, it is working fine.** I can't change the user interface for search results on Windows, it will still show Bing results in there. However, if you click one of the results, it will open in your browser, not Edge, as expected.

This is the best I can do because the use of Bing is hardcoded into the operating system.

![Search Screenshot 0](screenshots/search-0.png)

## Fresh & clean reinstall

 1. Uninstall and reinstall the latest update. Open `Settings` > `Apps` > `Apps & features`. Find `Search Deflector`, select it, and click `Uninstall`.

 2. Open [this link](SearchDeflector-Clean.bat) and save the text to your desktop. Right click it, and select "Run as administrator". A command prompt window should flash on screen for a split second.

 3. Go to the [releases page](https://github.com/spikespaz/search-deflector/releases) and download the latest installer, and reinstall the program.

## More support / contact

Please submit a GitHub [issue](https://github.com/spikespaz/search-deflector/issues) with as many details as possible. If the program crashed, you should get a message box with a button that will redirect you to the issues page with most of the important information filled out. Just add a title, and maybe include the text that you searched for or the URL that you selected.

**Remember to check for duplicates (open and closed issues) before submitting a bug report or support request!**

If you don't think a new issue would be very helpful, or if you need help setting it up, you can email me at support@spikespaz.com. I don't bite.

*Some of these tips were borrowed from [Edge Deflector](https://github.com/da2x/EdgeDeflector/wiki/Troubleshooting)'s Wiki.*

[10]: screenshots/debugging-0.png
[11]: screenshots/debugging-1.png
[12]: screenshots/debugging-2.png
