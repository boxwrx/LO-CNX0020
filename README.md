[//]: # (README.md)
[//]: # (Copyright © 2026 nTier Training. All rights reserved.)
[//]: #

![Logical Operations](./.assets/images/logical-operations.png)
<div align="right">
    <img alt="Box Works" src="./.assets/images/box-small.png" />
    This lab environment has been built by <a href="https://github.com/boxwrx">Box Works</a> for Logical Operations.
</div>

# CNX0020: CertNexus Certified Data Science Practioner

This Python-based course environment is derived from the Box Works Python sandbox and configured to support the 
Logical Operations *Certified Data Science Practitioner* course.
It is a sandbox for playing with Python in Linux.
The lesson activities are performed in Jupyter Notebooks.
The data files for the activities are loaded in the project directory under the CDSP folder.

The CNX0020 course book assumes the student will launch an [Oracle VirtualBox](https://www.virtualbox.org/) virtual computer on their local computer and
launch the Jupyter notebooks in that environment.
Using the supplied VirtualBox image may not work in several situations:

* Administrative access to the local computer is restricted and VirtualBox may not be installed.

* The local computer does not have sufficient CPU or memory resources to run VirtualBox.
* The local computer may be an ARM64 platform and the Intel-based course image is not supported.

Running the Python environment supplied here in a GitHub Codespace or Google Cloud Shell only requires a browser
and no requirement to install software on your local computer, and uses Visual Studio Code as the IDE.

## Modified Activity Instructions

Refer back to these modifications to the activity instructions after launching the sandbox below.
This README file will be displayed again in the virtual sandbox:

### General Instructions

1. The lesson folder names in the sandbox have been modified from the original course data folder names
    with the lesson-activity name prepended, e.g. "ETL" is "02-1 ETL".
    This was done to organize the lesson folders in the order they will appear in the activities.
    In the activity instructions "/home/student/CDSP/ETL" becomes "/home/student/02-1 ETL" in this workspace.
    Compensate for this while performing the activites.

1. The activities refer to "/home/student/CDSP" throughout, but that folder has been moved to the
    "CDSP" folder at the root of this project.
    Ignore "/home/student" and locate the "CDSP" folder in the VS Code *Explorer* panel.

### Lesson 1

1. Follow the instructions for Activity 1-1, 1-2, and 1-3 as they stand.

### Lesson 2

#### Activity 2-1
1. Skip steps 1 through 2-a, these are to launch the virtual computer to begin.
    You are already using the virtual computer here in VS Code.
    The Jupyter Notebook does not need to be opened in step 2-a, the files will open in VS Code.
1. 2-c: The instructions to "select" mean expand the CSDP folder and the ETL folder under it.
1. 2-d: double-click on the *Extracting, Transforming, and Loading Data.ipynb* file to open it; single-clicking files
    will open them, but they will automatically close if you open another file.
    Double-click tells VS Code to keep the file open until you close it.
1. 2-e: Ignore these instructions. Click on the three ellipses at the top of the Jupyter Notebook page in VS Code to expand the context menu.
    Click the *Line Numbers* option.
1. In step 3-b, running the cell will require you to select a Python kernel.
    In the popup choose <i>Python environments</i>:<br>
    ![Select Kernel Kernel](./.assets/images//vscode-select-kernel.png)<br>
    then select the environment that begins with </i>.venv</i>:<br>
    ![Select Kernel Kernel](./.assets/images//vscode-select-kernel-kernel.png)
1. Follow the remainder of the instructions in steps 2-d through 6 as they stand.
1. In the remainder of the activities in the book ignore any instructions to open Jupyter Notebook, search for a *.ipynb* file, and open it.
    Instead, locate the indicated file in the *Explorer* panel and open it in VS Code.

#### Activity 2-7
1. 7-b: `/home/student` does not exist in the sandbox; use `~/spacy_data/en_core_web_sm/en_core_web_sm-3.7.1/` instead.

### Lesson 4
### Activity 4-3

1. 

### Lesson 8
#### Activity 8-2
1. Step 7: The instructions forget to tell you to click the run button for the cell and launch the website.
    Launch it now.
    VS Code will prompt you that the port has been opened and to visit the website:<br>
    You can also get to the website via the link in the terminal window, or the URL for port 5000 in the *Ports* window.
1. Step 8: Ignore these instructions.
    The run cell option has changed to a square stop button, click on it to stop the website.

## Sandbox Instantiation

The environment is designed to be cloud-hosted or started in a local docker container.
A virtual Python environment will be established at launch in the *.venv* folder.
The VS Code configuration file *settings.json* uses *.venv* as the default Python interpreter for the sandbox.

There are three ways to initialize and use the development environment.
Pick the one which best serves your needs:

### <sup>&#9312;</sup> Run in a virtual GitHub Codespace:
<blockquote>
    A Codespace is a Docker cotnainer running in a Debian Linux virtual computer at GitHub.
    You must be signed onto a personal GitHub account to launch the Codespace.
    Do not use an enterprise account, it may be restricted for running Codespace, or GitHub may charge the account for the Codespace.<br><br>
    If you are looking at this repository open in GitHub follow these steps:<br><br>
    <ol>
        <li>Scroll up and click the <i>code</i> button at the top of the repository.</li>
        <li>Select the <i>Cloud</i> tab, and underneath that the <i>Codespaces</i> section.</li>
        <li>If it shows the green button to <i>Create codespace on main</i> click it, or click the "+" on the Codespace bar.</li>
        <li>In the new browser tab wait for the Codespace to be built.
            It will take a minimum of three to five minutes.
            A popup will appear poup asking if you trust the authors:<br>
            <img alt="VS Code Trust Authors" src="./.assets/images/vscode-trust-authors.png" /><br>
            Click the "Trust Folder & Continue" button.</li>
        <li>You may see a "toast" window (a popup at the lower right) complaining about the selected python:<br>
            <img alt="VS Code Invalid Python" src="./.assets/images/vscode-invalid-python.png" /><br>
            Ignore it, this is fixed next.</br>
        <li>The post-installation commands will start in an embedded terminal at the bottom of the VS Code window.
                Wait for the post-installation command to complete running before proceeding:<br><br>
                    &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;Use Cmd/Ctrl + Shift + P -> View Creation Log to see full logs<br>
                    &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;✔ Finishing up...<br>
                    &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;⠼ Running postCreateCommand...<br>
                    &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;› project_dir="$PWD" && python3 -m venv --clear .venv && .venv/bin/python -m pip install --upgrade pip && .venv/bin/python -m pip install -e . && cd "$HOME" && mkdir -p spacy_data nltk_data && wget -q -O en_core_web_sm-3.7.1-py3-none-any.whl https://github.com/explosion/spacy-models/releases/download/en_core_web_sm-3.7.1/en_core_web_sm-3.7.1-py3-none-any.whl && unzip -q -o en_core_web_sm-3.7.1-py3-none-any.whl -d spacy_data && "$project_dir/.venv/bin/python" -c "import os,nltk;nltk.download('punkt', download_dir=os.environ['HOME']+'/nltk_data')"<br><br>
        <li>Watch the spinner at the left of the command line, when it is spinning the command is still running.
            There may be a prompt saying the post-installation command is finished, asking you to press any key.
            Or it may simply reset the terminal window resets to an empty command prompt that begins with <code>((.venv) )</code>,
            indicating the Python virtual environment is enabled and selected.</li>
    </ol>
    Work performed in the Codespace will persist until Codespace is deleted.<br><br>
    If you are interested in learning more about GitHub Codespaces the documentation begins here: <a href="https://docs.github.com/en/codespaces">https://docs.github.com/en/codespaces</a>.
</blockquote><br>

### <sup>&#9313;</sup> Run in a virtual Google Cloud Shell:
<blockquote>
    A Cloud Shell is a Debian Linux virtual computer hosted at Google.
    You must be signed onto Google with a personal account to launch the virtual computer.
    Do not use an enterprise account, it may be restricted for running a Cloud Shell, or Google may charge the account for the Cloud Shell usage.<br><br>
    After clicking on the link below, once the cloud shell starts in a new browser tab follow these instructions:<br><br>
    <ol>
        <li>In the <i>Open in Cloud Shell</i> dialog check "Trust repo" and click <i>Continue</i>.</li>
        <li>If an <i>Authorize Cloud Shell</i> dialog appears click <i>Authorize</i>.</li>
        <li>A <i>Cloud Shell Tutorial</i> will appear on the right side of the brower window.
        Continue with the instructions provided there.</li>
    </ol>
    The workspace will persist in your Google Cloud Shell until it is deleted.<br><br>
    <a href="https://shell.cloud.google.com/cloudshell/editor?cloudshell_git_repo=https://github.com/boxwrx/java-devbox&cloudshell_workspace=.&&cloudshell_tutorial=.assets/resources/gcs_tutorial.md">Click this link to launch this repository in Google Cloud Shell in the browser</a> (right-click if you want to open it in a new tab).<br>
    <h4>Restarting Google Cloud Shell</h4>
    If your environment times out and you cannot reconnect in the browser tab, or if you shut down the browser and want to get back to your work,
    use <a href="https://ide.cloud.google.com">https://ide.cloud.google.com</a> to launch the environment with the IDE.
    This should reopen the workspace that was last open.
    If it does not, or you want to change to a different workspace,
    in the IDE use the menu <code>File &rarr; Open Recent</code> and pick the recent workspace you want to open.
    Or, use <code>File &rarr; Open Folder...</code> and browse to the workspace folder under <i>$HOME/cloudshell.open</i>.
    By the way, if you delete a workspace folder from $HOME/cloudshell_open and then relaunch cloud shell, you will get a "Workspace not found" error.
    Delete workspaces when you are finished to conserve storage space.<br><br>
    The documentation for Google Cloud Shell begins here: <a href="https://docs.cloud.google.com/shell/docs">https://docs.cloud.google.com/shell/docs</a>.
</blockquote>

### <sup>&#9314;</sup> Run in a local Docker container:
<blockquote>
    The interface to the environment running in a local container is the Visual Studio Code application.
        <a target="_blank" href="./.assets/resources/local_install.md">This page</a> will provide instructions for installing the applications for a local environment.
        Follow these steps to launch the sandbox:<br><br>
    <ol>
        <li>Clone this project from GitHub onto a local computer with Docker available.</li>
        <li>Open the folder in VS Code.</li>
        <li>Wait for VS Code to notice the <i>devcontainer.json</i> configuration file and ask if you want to launch the workspace in Docker,</li>
        <li>or use the menu item <code>View &rarr; Command Palette...</code> and select the <code>Dev Containers: Reopen in Container</code>
            command to manually launch the project in a local Docker container.</li>
    </ol>
    Wait for the post-installation command in the embedded terminal window at the bottom of VS Code to complete running before proceeding:<br><br>
    &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;Use Cmd/Ctrl + Shift + P -> View Creation Log to see full logs<br>
    &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;✔ Finishing up...<br>
    &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;⠼ Running postCreateCommand...<br>
    &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;› project_dir="$PWD" && python3 -m venv --clear .venv && .venv/bin/python -m pip install --upgrade pip && .venv/bin/python -m pip install -e . && cd "$HOME" && mkdir -p spacy_data nltk_data && wget -q -O en_core_web_sm-3.7.1-py3-none-any.whl https://github.com/explosion/spacy-models/releases/download/en_core_web_sm-3.7.1/en_core_web_sm-3.7.1-py3-none-any.whl && unzip -q -o en_core_web_sm-3.7.1-py3-none-any.whl -d spacy_data && "$project_dir/.venv/bin/python" -c "import os,nltk;nltk.download('punkt', download_dir=os.environ['HOME']+'/nltk_data')"<br><br>
    When that finishes the terminal prompts will disappear.
    You will be left with a terminal command prompt that begins with *((.venv) )*, indicating the Python virtual
    environment is enabled and selected.<br><br>
    The repository is linked to the Docker container.
        Any work performed in the container will persist in the repository.<br><br>
    If more details are desired there are several documentation paths to understanding this setup; Docker, Docker Desktop, and integrating a dev container with VS Code:<br>
    <ol type="a">
        <li>Docker Documentation (start with "Docker Basics"): <a href="https://docs.docker.com">https://docs.docker.com</a></li>
        <li>Docker Desktop: <a href="https://docs.docker.com/desktop/">https://docs.docker.com/desktop/</a></li>
        <li>VS Code and dev containers: <a href="https://code.visualstudio.com/docs/devcontainers/containers">https://code.visualstudio.com/docs/devcontainers/containers</a></li>
    </ol>
</blockquote><br>