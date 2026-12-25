[//]: # (Activity Instruction Updates.md)
[//]: # (Copyright © 2026 Boxwrx. All rights reserved.)
[//]: #

![Logical Operations](../../.assets/images/logical-operations.png)
#### CNX0020: CertNexus Certified Data Science Practitioner

# Modified Activity Instructions

Refer back to these modifications to the activity instructions while you work through the activities.
This file is in the *CDSP/00 Instructions* folder in the sandbox.

## General Instructions

1. Jupyter notebooks are used extensively for the activities in this course.
    If you are not familiar with them, review the instructions here:
    [./Jupyter Notebook Tutorial.ipynb](./Jupyter%20Notebook%20Tutorial.ipynb).

1. The lesson folder names in the sandbox have been modified from the original course data folder names
    with the lesson-activity name prepended, e.g. "ETL" is "02-1 ETL".
    This was done to organize the lesson folders in the order they will appear in the activities.
    In the activity instructions "/home/student/CDSP/ETL" becomes "CDSP/02-1 ETL" in this workspace.
    Compensate for this while performing the activities.

1. The activities refer to "/home/student/CDSP" throughout, but that folder has been moved to the
    "CDSP" folder at the root of this project.
    Ignore all references to "/home/student" and locate the "CDSP" folder in the VS Code *Explorer* panel.
    
1. Any lesson activities not addressed here should be completed as provided.

## Lesson 2
### Activity 2-1

1. Skip steps 1 through 2-a, these are to launch the virtual computer to begin.
    You are already using the virtual computer here in VS Code.
    The Jupyter Notebook does not need to be opened in step 2-a, the files will open in VS Code.
1. 2-c: The instructions to "select" mean expand the CDSP folder and the "02-1 ETL" folder under it.
1. 2-d: double-click on the *Extracting, Transforming, and Loading Data.ipynb* file to open it; single-clicking files
    will open them, but they will automatically close if you open another file.
    Double-click tells VS Code to keep the file open until you close it.
1. 2-e: Ignore these instructions. Instead, click on the ellipsis (...) at the top of the Jupyter Notebook page in VS Code to expand the context menu.
    Click the *Line Numbers* option.
1. In step 3-b, running the cell will require you to select a Python kernel.
    In the popup choose <i>Python environments</i>:<br>
    ![Select Kernel Kernel](../../.assets/images/vscode-select-kernel.png)<br>
    then select the environment that begins with <i>.venv</i>:<br>
    ![Select Kernel Kernel](../../.assets/images/vscode-select-kernel-kernel.png)
1. Follow the remainder of the instructions in steps 2-d through 6 as they stand.
1. For the remainder of the activities in the book ignore any instructions to open Jupyter Notebook, search for a *.ipynb* file, and open it.
    Instead, locate the indicated file in the *Explorer* panel and open it in VS Code.

### Activity 2-7
1. 8-b: The starter file has been modified to use `~/spacy_data/en_core_web_sm/en_core_web_sm-3.7.1/`
    instead of the `/home/student/spacy_data/...` path in the book; both paths work in the sandbox.
    No changes are required.

## Lesson 3
### Activity 3-5

1. 2-b: Add one more argument to the `sns.lineplot()` call, `errorbar = None`:
    ```python
    sns.lineplot(data = users_data, x = years,
                 y = 'total_amount_usd',
                 estimator = np.mean,
                 errorbar = None);
    ```
    The current version of Seaborn draws a shaded confidence band around the line by default;
    `errorbar = None` turns it off so the plot matches the output shown in the book.

### Activity 3-11

1. 3-b: Add one more argument to the `pd.get_dummies()` call, `dtype = int`:
    ```python
    marital_encoded = \
    pd.get_dummies(data = users_data_encoded['marital'],
                   drop_first = True,
                   dtype = int)

    marital_encoded
    ```
    The current version of pandas creates the dummy columns as `True`/`False` values by default;
    `dtype = int` makes them `1`/`0` as shown in the book.

## Lesson 4
### Activity 4-3

1. This activity reviews the code and output from a previous run.
    Feel free to use the *Clear All Outputs* button at the top of the window to reset the Notebook,
    and then run the cells yourself as you step through them.

## Lesson 5
### Activity 5-6

1. 4-b: Create the model without the `eval_metric` argument:
    ```python
    model = XGBClassifier()
    ```
    Type the `param_grid` dictionary as shown in the book.

## Lesson 8
### Activity 8-2

1. 1-a: Skip.
1. 1-b: Locate and open the file in the explorer window.
1. 1-c: Skip.
1. 1-d: Find the "Run All" button at the top of the notebook window in VS Code and click it.
1. 1-e: When the last cell executes the website is launched.
    Follow the instructions to scroll down to the last cell and click on the link to open the website.
    VS Code will also pop up a "toast" notification that the application is running on port 5000, with a button to open it.
    The URL is also listed with port 5000 in the *Ports* panel next to the terminal.
1. Step 8: Ignore these instructions.
    The run cell option in the last cell has changed to a square stop button, and the *Run All* at the top of the window
    is now "*Interrupt*".
    Click on either one to stop the website.
