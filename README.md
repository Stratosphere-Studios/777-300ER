# **Stratosphere Studios 777-300ER**

Freeware Boeing 777-300ER & ERSF for the X-Plane 12 flight simulator by Stratosphere Studios.

<a rel="license" href="http://creativecommons.org/licenses/by-nc-sa/4.0/"><img alt="Creative Commons License" style="border-width:0" src="https://i.creativecommons.org/l/by-nc-sa/4.0/88x31.png" /></a><br />This work is licensed under a <a rel="license" href="http://creativecommons.org/licenses/by-nc-sa/4.0/">Creative Commons Attribution-NonCommercial-ShareAlike 4.0 International License</a>

[![Discord](https://img.shields.io/discord/806746926854176789.svg?label=&logo=discord&logoColor=ffffff&color=7389D8&labelColor=6A7EC2)](https://discord.gg/eU2vWCtmFX)

For screenshots, see our [forum page.](https://forums.x-plane.org/files/file/77356-wip-stratosphere-studios-777-300erersf-for-x-plane-12/)

## Installation

**IMPORTANT: read the FAQ and the OS-specific instructions!**

Go to our [GitHub repository](https://github.com/Stratosphere-Studios/777-300ER), click the green "Сode" button, then click "Download Zip". This version gets updated frequently.
Then extract the aircraft and move it to your X-Plane aircraft folder as with any other aircraft.

If the GitHub download doesn't finish or gives you an error when trying to extract, you can use the [alternate Google Drive download.](https://bit.ly/Strato777_alt_download_GDrive) This version lags behind the GitHub one.

We suggest using GitHub Desktop to keep the aircraft updated without needing to re-download it every time.

### Windows

- You'll need to install [C++ Support](https://aka.ms/vs/16/release/vc_redist.x64.exe) to use this aircraft if your computer doesn't have it. (It probably already does!)

- Some Windows antivirus software (eg. Bitdefender) may flag [this line of code](https://GitHub.com/Stratosphere-Studios/777-300ER/blob/c9f135bee93d9ad0f5cbca2f85f58aaca06fbb03/plugins/xtlua_fms/scripts/B777.30.xt.simconfig/B777.30.xt.simconfig.lua#L205C11-L205C11) as malware. This is a false positive and you should add it to your antivirus's exceptions. This 777 uses a built-into-Windows program called mshta.exe to display a popup notification when first loading the aircraft and when aircraft configurations are reset. Some antiviruses block any use of mshta.exe since it _can_ be used maliciously. However, in our case, it simply triggers pop-up notifications. This project is fully open source and anyone may check the source code if he/she wishes. We are working on a workaround for this.

### MacOS

MacOS blocks the plugins if they haven't been whitelisted since we don't pay their $100/year developer fee. The plugins will be need to be whitelisted each time the plane is installed or updated. Whitelisting instructions:

**With terminal:**
After putting the 777 in the X-Plane's aircraft folder and before running X-Plane, right-click the 777 folder and choose "Open New Terminal at Folder". Paste `sudo xattr -dr com.apple.quarantine *` in the terminal and press enter. Then type your computer password since it needs admin priveleges and hit enter again. Now you can close the terminal and launch X-Plane.

**Without terminal:**
Open macOS System Settings, go to Privacy & Security, and scroll all the way down. Then run the 777 in X-Plane. Each time a "Not Opened" popup appears, click "Done" (**not** move to trash!) and switch to the settings window. You will see a message show up right under the "Allow application from" setting with an "Open Anyway" button. Click "Open Anyway", then repeat the process for the remaining two popups that will appear. Then restart X-Plane.
Although for an older version of macOS, [this video](https://youtu.be/FPdd7IPFoNk?si=8Nd5lZ3H67rvcAnN) demonstrates the general process.

### Linux

No further steps are required.

## Contributing

Please feel free to fork, modify, and make a pull request if you want to make any changes, fixes, or new features to the aircraft, as well as filing issues and feature requests.

Anyone can also help by reporting issues, bugs, improvements, and any other feedback in the issues tab or on Discord. Please use the respective issue templates and make sure to include the information requested.

If you are a livery painter and want to add your livery to the repository, please create a pull request to the [livery repo](https://GitHub.com/Stratosphere-Studios/Stratosphere-Liveries). If you aren't familiar with GitHub, just send it to us on Discord and we can add it. The paintkit is located in that repo. If you'd like livery ideas, please take a look at the `livery-requests` channel in our Discord server, where you can see what liveries people have been requesting. Note that while the exterior modeling is mostly complete, it's still subject to some changes.

We have a Git hook that automatically updates the version.txt file when you commit if you're on Linux. To enable it, please run `git config core.hooksPath .githooks` in the repo folder after cloning.

If you want to continue contributing on a longer term or are working on a bigger task, please contact us to collaborate, and even join our Discord server for easier communication. We're especially looking for flightmodel developers, but we'd appreciate any help!

We cannot guarantee we will merge your changes, especially if you rewrite large parts of the aircraft, it's low effort/ai slop, have too many changes in one pull request, or have too many edit conflicts. Therefore, please let us know if you plan to do anything major so we can collaborate. A full contributing guideline document will be made soon.

The 777_systems plugin source code is available [here.](https://github.com/Stratosphere-Studios/FMC-backend-plugin)

## Current development status (as of December 2026)

The systems we're currently focusing are FMC routing and navigation, autopilot, and bleed air/pressurization systems (which means engine start coming soon). Modeling, textures, and animations are mostly complete but are still being improved, and lighting is progess. The hydraulic and fly-by-wire systems are fully simulated, and we have a custom autopilot although it can't do VNAV, LNAV, or VOR/ILS yet. Electrical and fuel systems are also simulated but will be improved in the future. The FMC is also partially implemented but is still in progress. **THE AIRCRAFT IS NOT YET IFR READY AND YOU CANNOT FLY A ROUTE!!! Please don't download if you're expecting that. This GitHub repository is intended for people to contribute to the project and for anybody feeling curious to try out and is not intended for actual flying yet.**

## FAQ

**Q: When is the release date?**

A: We have no release date at this time, however, you can still download the aircraft whenever you'd like. Remember that it is currently incomplete.

If you want to help out and you have some dev skills, feel free to fork, modify, and make a pull request! Please see the **Contributing** section below.

**Q: Why is the aircraft not showing up in the aircraft menu?**

A: If you're using X-Plane 11, please read the "Sim Compatibility" section below. If you are on X-Plane 12, please check the "Installation" section and send us a message if it still doesn't work.

**Does it work on X-Plane 11?**

A: We have removed X-Plane 11 support to make it easier for us to focus on X-Plane 12 development and utilize v12-only features. By the time the aircraft is decently flyable, X-Plane 12 will have been out for a while and we expect more people to have switched by then and for the sim to be more polished. We may publish an X-Plane 11 backport once we release version 1 depending on demand.

**Q: Why are my liveries broken?**

A: You are using a freighter livery with a passenger aircraft or vice versa. Make sure the livery you are using is correct for the type of aircraft you're flying. You can toggle the aircraft type on the EFB.

**Q: Why does the CDU say "KEY/FUNCTION INOP" which I try to do stuff on it?**

A: That notification means that key doesn't do anything. If it's supposed to, then we just haven't written the code for that functionality yet.

**Q: Where can I download liveries?**

A: You can download liveries from us and various third parties from our [livery repository](https://GitHub.com/Stratosphere-Studios/Stratosphere-Liveries)

**Q: Where can I follow progress and announcements for this aircraft?**

A: Keep up with the project on our [Discord Server!](https://discord.gg/s25sxgwMRt) You can also see a detailed changelog in the [commit history](https://GitHub.com/Stratosphere-Studios/777/commits/main).

**Q: What is the black console window that appears when I load the aircraft?**

A: Don't close it. It helps the developers find bugs and fix them. Closing this window WILL crash X-Plane. Along with the log.txt, this is one of the primary tools for investigating issues. This can be disabled by deleting the "xtlua_debugging.txt" file from the aircraft's `plugins/xtlua/64/` and `plugins/xtlua_fms/64/` folders.

**Q: How do I start the aircraft?**

A: Currently, you can't start from cold and dark because not all required systems have been implemented yet. Enable "Start with engines running" in X-Plane's aircraft menu for now.

**Q: Is there a cargo version available?**

A: Yes! Enable the freighter option on the EFB and the plane will become a 300ERSF. Note that not all cockpit changes are modeled yet.

**Q: Even after following the above instructions, why is my aircraft still broken?**

A: Please remember this aircraft is still in the works. By downloading from GitHub, you are downloading our experimental development version, so there will be plenty of bugs and things that don't work. Please be patient as we continue working on the aircraft, and don't forget you can help out too!

#### СDU Сode

Thanks for reading! The соde to unlоck the flight instruments is "BOEING".

## Credits

[**Nathroxer (Founder)**](https://GitHub.com/nathroxer): Modeling, animations, textures, lights

[**BRUHegg**](https://GitHub.com/BRUHegg): SASL systems (HYD, FBW, gear, autopilot), C++ systems (WIP FMC and navigation plugin), flight model improvements, cockpit instruments

[**remenkemi**](https://GitHub.com/crazytimtimtim): XTLua systems (cockpit instruments, displays, and buttons, CDU, Air systems, and EFB), flight model + other aircraft data, readme, GitHub management

[**Matt726**](https://GitHub.com/Matt726-S): Sounds, display textures

[**Ker**](https://GitHub.com/Ker1010): MFD Checklists and CPDLC

[**zeta976**](https://GitHub.com/zeta976): Modeling, animation, airfoils, flight model, documentation.

**[mSparks43](https://GitHub.com/msparks43/), the [Sparky744 Project](https://GitHub.com/mSparks43/747-400), and its contributors**: [XTLua](https://GitHub.com/mSparks43/XTLua), help, and some borrowed code

**Laminar Research**: Default 737 display textures

[**IASXP**](https://GitHub.com/IASXP): MFD Checklists, EFB (not yet implemented)

[**VII (Aleks)**](https://GitHub.com/certifiedGitHubhater): EFB design and textures (not yet implemented)

**Phil Paysse**: Old (previous) fuselage

**Potatohead123**: Cockpit help

[**Spherrrical**](https://GitHub.com/Spherrrical/): Logo design

**y4nn**: Mac installation video

**kudosi**: references, testing

Thank you to all our contributors! If you are interested in helping out, please let us know!
