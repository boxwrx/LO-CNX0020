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

1. Close the big *Cloud Shell* terminal window at the bottom of the browser window, below the IDE area.
1. Wait for all the steps in the spin-up dialog to finish, and wait for the IDE UI to appear.
1. If the <i>Secondary Sidebar Panel</i> opens at the right of the IDE to offer AI chat, close it
    (it is to the left of these instructions).
    Gemini Code Assist is not available for a personal account, so the panel never connects.
1. From the Visual Studio Code menu at the top left of the IDE window (not the browser menu), click on <i>Terminal &rarr; New Terminal</i>.
    This opens the <i>Panel</i> at the bottom of the screen and leaves the <i>Terminal</i> tab with the focus.
1. In the new terminal window run the command <code>scripts/gcs_setup.sh</code> and wait for it to complete.
    It takes a few minutes and ends with "Setup completed successfully."
    If the script fails, look at the file <code>~/setup.log</code> for the details on what happened, then run it again.
1. Run the following command to verify the Python environment is installed; it shows the Python version:
    <code><br>
    .venv/bin/python --version<br>
    </code>
1. Make sure the Explorer panel is visible:
    in the vertical IDE <i>Activity Bar</i> at the left click on the <i>pages</i> icon at the top to
    open the view in the <i>Side bar</i> to the right of the <i>Activity Bar</i>.
1. The activities are in the <i>CDSP</i> folder.
    When you open a notebook, click <i>Select Kernel</i> at the top right of the notebook if it does not show <i>.venv</i>,
    and pick the <i>.venv</i> Python environment.
1. In the Explorer panel open the file <i>Activity Instruction Updates.md</i> in the <i>CDSP/00 Instructions</i> folder.
    It has the changes to the activity instructions in the book, so keep it open while you work on the activities.
1. Close this window when these tasks are complete.

You do not need to run the setup again after Cloud Shell restarts.
The book's paths that start with <code>/home/student</code> are linked to your home directory,
and the link is recreated each time Cloud Shell starts.
If the link is ever missing, run <code>scripts/gcs_setup.sh</code> again; it only repeats the steps that are not done.
