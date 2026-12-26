[//]: # (gcs_tutorial.md)
[//]: # (Copyright © 2026 Boxwrx. All rights reserved.)
[//]: #

# Setup Instructions

The CNX0020 course workspace has been loaded here into Google Cloud Shell, a Debian Linux virtual computer.
Cloud Shell keeps your home directory, including this workspace, between sessions,
but anything installed outside the home directory is erased when Cloud Shell restarts.
The setup script installs everything the course needs in your home directory, so you only run it once.
The home directory is limited to 5 GB, and the setup uses about 2.5 GB of it.

Cloud Shell does not run the setup automatically, so follow these steps:

1. Close the terminal window labeled *cloudshell* at the bottom of the browser window, below the IDE area.
1. Wait for all the steps in the spin-up dialog to finish, and wait for the IDE UI to appear.
1. Ignore (or close) two "toast" popup windows about *Gemini Code Assist*: one warns that it has been disabled,
    and the other that it failed to restart after five attempts.
    They do not affect the activities.
    It is not possible to use this from a personal account without establishing a paid cloud project.
1. From the Visual Studio Code menu at the top left of the IDE window (not the browser menu), click on <i>View &rarr; Terminal</i>.
    This opens the <i>Panel</i> at the bottom of the screen and leaves the <i>Terminal</i> tab with the focus.
1. In the terminal window run the command <code>scripts/gcs_setup.sh</code> and wait for it to complete.
    It takes a few minutes and ends with "Setup completed successfully." and a message about the storage usage in /home.
    If the script fails, look at the file <code>~/setup.log</code> for the details on what happened, then run it again.
1. Run the following command to verify the Python environment is installed; it shows the Python version:
    <code><br>
    .venv/bin/python --version<br>
    </code>
1. Reload the IDE so the Jupyter notebooks can find the new Python environment:
    press <i>F1</i> to open the <i>Command Palette</i>, type "reload window", and pick <i>Developer: Reload Window</i>.
    Wait for the IDE to finish loading.
1. Close the terminal panel.
1. Make sure the Explorer panel is visible:
    in the vertical IDE <i>Activity Bar</i> at the left click on the <i>pages</i> icon at the top to
    open the view in the <i>Side bar</i> to the right of the <i>Activity Bar</i>.
1. In the Explorer panel expand the <i>CDSP/00 Instructions</i> folder and double-click
    the file <i>Activity Instruction Updates.md</i>.
    This contains the instructions to adjust the activities in the book to this environment, and
    a link to a tutorial to use the Jupyter Notebooks.
1. If the Cloud Shell is paused and restarted, this script does not need to be re-executed.
    To completely remove this virtual machine after the course, delete the folder with the repository name from
    the ~/cloudshell_open folder and close the browser tab/window.
1. Close this window when these tasks are complete.