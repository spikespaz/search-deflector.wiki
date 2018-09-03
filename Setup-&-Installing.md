### 0. Using the installer

* **Please remember to delete the old directory that contains files from previous versions if you are manually updating.**

1. Go to the [releases page](https://github.com/spikespaz/search-deflector/releases) and download the installer executable named `SearchDeflector-Installer.exe`.
   * Alternatively click [here](https://github.com/spikespaz/search-deflector/releases/download/0.2.0/SearchDeflector-Installer.exe) to download the installer
   *(note that this may not be the most recent build because I may forget to update this link).*

2. Run the installer executable.
   * I didn't sign the executable, so you will get a warning saying "Windows protected your PC".
   * Click the small text that says "More info", then the button "Run anyway".
   * If you are concerned about this warning, it is because I haven't verifiied the installer's "authenticity". IF you want to, you can see the source code yourself, it isn't malicious.

3. Follow the prompts that the installer gives you. Agree to the license, and read the information on the second page.

4. Once you get to the part where a command prompt window pops up, follow the detailed instructions below.

### 1. Choosing a browser

In the below screenshot, I have selected option 2 for Firefox. Search Deflector will scan your registry for programs that are capable of handling URL protocols, and list them for you to choose. Just enter the number in square brackets next to the browser you want. Press Enter, and then Y to confirm your choice or N to repeat the last question.

![Setup Screenshot 1](https://raw.githubusercontent.com/spikespaz/search-deflector/master/screenshots/setup-0.png)

### 2. Choosing a search engine

Same as the browser, select the search engine you would like to use. If the search engine you want is missing, please create a [new issue](https://github.com/spikespaz/search-deflector/issues/new) and request that it be added, or fork the repository and add it to [`engines.txt`](https://github.com/spikespaz/search-deflector/blob/master/engines.txt), then submit a pull request.

See [the next section](#3-using-a-custom-url) for details on the last option, "Custom URL".

![Setup Screenshot 2](https://raw.githubusercontent.com/spikespaz/search-deflector/master/screenshots/setup-1.png)

### 3. Using a custom URL

**If you chose the last option, "Custom URL", in the previous step, keep reading. Otherwise, skip to the next section.**

Here, you can enter a custom URL to use as a search engine. It must include the string `{{query}}`, which will be replaced with your search URI component. Please do not enter the `https://` protocol part of the URL, it will be ignored. See [`engines.txt`](https://github.com/spikespaz/search-deflector/blob/master/engines.txt) for examples on the format.

The program will then check the validity of your input by sending a GET request to the URL. If it succeeds and returns 200, you can move forward.

If you use this option, please create a [new issue](https://github.com/spikespaz/search-deflector/issues/new) and request that it be added, or fork the repository and add your search engine to [`engines.txt`](https://github.com/spikespaz/search-deflector/blob/master/engines.txt), then submit a pull request.

![Setup Screenshot 3](https://raw.githubusercontent.com/spikespaz/search-deflector/master/screenshots/setup-2.png)

### 4. Finishing the setup

The setup is complete. Just press Enter to close the window. Make sure that the information listed is what you expected it to be. If it isn't, select all of the console output and paste it into a [new issue](https://github.com/spikespaz/search-deflector/issues/new) on GitHub. That is unintentional. If there was a crash before you get to this point, do the same.

**As of version [0.1.0](https://github.com/spikespaz/releases/tag/0.1.0), if an error occurs you will recieve a message box that has two buttons. If you click "Yes", it will redirect you to the GitHub issues page with all of the crash information filled out for you. You just need to set a title.**

When reporting errors, include as much detail as you can. Tell me what happened before the crash, if you have any idea why the crash might have happened.