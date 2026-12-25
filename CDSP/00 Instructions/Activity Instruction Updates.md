[//]: # (Activity Instruction Updates.md)
[//]: # (Copyright © 2026 Boxwrx. All rights reserved.)
[//]: #

![Logical Operations](../../.assets/images/logical-operations.png)
#### CNX0020: CertNexus Certified Data Science Practitioner

# Modified Activity Instructions

Refer back to these modifications to the activity instructions while you work through the activities.
This file is in the *CDSP/00 Instructions* folder in the sandbox.

## General Instructions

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
1. 2-c: The instructions to "select" mean expand the CDSP folder and the ETL folder under it.
1. 2-d: double-click on the *Extracting, Transforming, and Loading Data.ipynb* file to open it; single-clicking files
    will open them, but they will automatically close if you open another file.
    Double-click tells VS Code to keep the file open until you close it.
1. 2-e: Ignore these instructions. Click on the ellipsis (...) at the top of the Jupyter Notebook page in VS Code to expand the context menu.
    Click the *Line Numbers* option.
1. In step 3-b, running the cell will require you to select a Python kernel.
    In the popup choose <i>Python environments</i>:<br>
    ![Select Kernel Kernel](../../.assets/images/vscode-select-kernel.png)<br>
    then select the environment that begins with <i>.venv</i>:<br>
    ![Select Kernel Kernel](../../.assets/images/vscode-select-kernel-kernel.png)
1. Follow the remainder of the instructions in steps 2-d through 6 as they stand.
1. In the remainder of the activities in the book ignore any instructions to open Jupyter Notebook, search for a *.ipynb* file, and open it.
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

### Activity 3-9

In the current version of pandas, `fillna(..., inplace = True)` on a single column no longer changes the
DataFrame, so the missing values would not be replaced.
Assign the result of `fillna()` back to the column instead:

1. 6-e: Type the second statement as:
    ```python
    users_data_cleaned['total_amount_usd'] = \
    users_data_cleaned['total_amount_usd']. \
    fillna(round(users_data_cleaned['total_amount_usd'].mean(), 2))
    ```
1. 7-b: Type the code as:
    ```python
    users_data_cleaned['number_transactions'] = \
    users_data_cleaned['number_transactions'].fillna(0)
    ```
1. 9-b: Type the code as:
    ```python
    users_data_cleaned['device'] = \
    users_data_cleaned['device'].fillna('Unknown')
    users_data_cleaned['education'] = \
    users_data_cleaned['education'].fillna('Unknown')
    users_data_cleaned['contact'] = \
    users_data_cleaned['contact'].fillna('Unknown')
    users_data_cleaned['job'] = \
    users_data_cleaned['job'].fillna('Unknown')
    ```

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
1. The notebook has been updated for the current version of the Transformers library,
    so the code in steps 10 through 12 differs from the code shown in the book:
    1. Step 10: the training arguments use `eval_strategy` instead of `evaluation_strategy`,
        and add settings that reduce memory use (`gradient_checkpointing`, `fp16`, and the `adafactor` optimizer).
        Training runs for 5 steps instead of 10.
    1. Step 12: the summary is generated by loading the fine-tuned model and tokenizer and calling `generate()`,
        instead of using a summarization `pipeline()`.

## Lesson 5
### Activity 5-6

1. 1-b: Leave `penalty` out of the parameter grid; each solver uses its default (`'l2'`):
    ```python
    solvers = ['newton-cg', 'lbfgs', 'liblinear']
    c_values = [10, 1.0, 0.1, 0.01]

    param_grid = dict(solver = solvers, C = c_values)
    ```
1. 4-b: Create the model without the `eval_metric` argument:
    ```python
    model = XGBClassifier()
    ```
    Type the `param_grid` dictionary as shown in the book.

## Lesson 7

The Yellowbrick visualizers used in the book do not work with the current version of scikit-learn,
so Activity 7-4 draws the same plots with scikit-learn and Matplotlib instead.
The code is longer than the book's; copy it from *CDSP/Snippets/A07.txt*.

### Activity 7-2

1. 2-b: Use `metric` instead of `affinity`; the argument was renamed in scikit-learn:
    ```python
    agglom = AgglomerativeClustering(n_clusters = n_clusters,
                                     metric = 'euclidean',
                                     linkage = 'single')
    ```

### Activity 7-4

1. 1-b: Use the elbow-method code from *A07.txt* instead of `KElbowVisualizer`.
    It trains a k-means model for each number of clusters from 1 to 19 and marks the elbow, at k = 12 as in the book.
1. 2-b and 3-b: Use the silhouette-plot code from *A07.txt* instead of `SilhouetteVisualizer`.
1. 2-e and 3-e: Print the results with `kmeans_silhouette.n_clusters` and `silhouette_avg`:
    ```python
    print('Number of clusters: ', kmeans_silhouette.n_clusters)
    print('Silhouette score:   ', silhouette_avg)
    ```

## Lesson 8
### Activity 8-2

1. 1-a: Skip.
1. 1-b: Locate and open the file in the explorer window.
1. 1-c: Skip.
1. 1-d: Find the "Run All" button at the top of the notebook window in VS Code and click it.
1. 1-e: When the last cell executes the website is launched.
    Follow the instructions to scroll down to the last cell and click on the link to open the website.
<<<<<<< HEAD
    VS Code will also popup a "toast" dialog to prompt you that the application on port 5000 and give you a button to click.
    Additionally, the URL is to located with port 5000 in the *Ports* panel next to the terminal.
1. Step 6: scikit-plot does not work with the current libraries, so the web app draws the lift chart
    with NumPy and Matplotlib instead of `skplt.metrics.plot_lift_curve()`; it draws the same chart.
=======
    VS Code will also pop up a "toast" notification that the application is running on port 5000, with a button to open it.
    The URL is also listed with port 5000 in the *Ports* panel next to the terminal.
>>>>>>> main
1. Step 8: Ignore these instructions.
    The run cell option in the last cell has changed to a square stop button, and the *Run All* at the top of the window
    is now "*Interrupt*".
    Click on either one to stop the website.
