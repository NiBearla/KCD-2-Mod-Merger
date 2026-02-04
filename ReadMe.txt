What this tool does

Takes several KCD2 mods that use .pak files.
Merges their Data paks and their English localization into one combined mod so it’s easier to manage.

Puts the combined mod in a folder on your Desktop called:

Desktop\KCD2 Mod Bundles\mergedmods

You can then rename mergedmods and zip it for Vortex, or drop that folder into your KCD2 mods folder.

Step 1 – Make the mods folder

For the easiest setup, create this folder:

C:\kcd mod drop

Unzip all the mods you want to combine into that folder.
Each mod should have its own subfolder inside C:\kcd mod drop.
Just make sure they extracted to that folder and look like:

C:\kcd mod drop\SomeMod...

Step 2 – Run the tools (one-click)

After you unzip this download, you’ll see:

Localization Merger.exe
Mod Bundler.exe
RunMerge.bat

To merge your mods:

Make sure your mods are set up in C:\kcd mod drop as described above.
Double‑click RunMerge.bat.

The script will:

Run Localization Merger.exe to scan all the localization XMLs from your mods and build one merged English_xml.pak in:

C:\kcd mod drop\Merged Localization\English_xml.pak
​

Run Mod Bundler.exe to:

Read mods from C:\kcd mod drop.

Copy/merge all their .pak files from each mod’s Data folder.

Copy the merged English_xml.pak from the Merged Localization folder.

Create this folder on your Desktop:

Desktop\KCD2 Mod Bundles\mergedmods

Optional – Where to place the tools

You can put this tools folder anywhere (for example C:\KCD2 Tools, D:\Games\KCD2Tools, or even your Desktop).
The batch file always runs the exe files from the same folder it’s in, so the location of the tools folder does not matter.

The only fixed requirement is the mods folder path: the tools expect your mods to be in:

C:\kcd mod drop

(Advanced users can edit RunMerge.bat and change "C:\kcd mod drop" to another path if they want to use a different mods folder.)

Step 3 – Use the merged mod

Go to your Desktop.
Open KCD2 Mod Bundles, then open mergedmods.
Inside you’ll see:

mod.manifest (with modid set to mergedmods).

Data\ folder with merged .pak files.

localization\English_xml.pak with merged English text.

You can now:

Rename the mergedmods folder to whatever you like (for example my_merged_pack).
Zip that folder and install it with Vortex.
Or copy the folder directly into your KCD2 Mods directory (next to your other mods).

SmartScreen / safety note

Windows might pop up a blue box saying something like “Windows protected your PC” when you run one of the exe files.

That doesn’t mean the tool is malicious; it just means it’s a small, unsigned program that Microsoft hasn’t seen before, so SmartScreen flags it as “unknown publisher”.
​

If you don’t feel comfortable running a downloaded exe, no problem:

The zip includes all the source code so you can build it yourself in Visual Studio.
There’s also a separate file (named SourceCode_README.txt) that shows just the code, so you can:

Open Visual Studio.

Create a new C++ console project.

Paste in the code.

Build your own copy of the program.