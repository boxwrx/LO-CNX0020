## Instructor Notes

These notes describe how this version of the course differs from the original courseware,
how to keep it working, and what to cover when delivering it.

### Contents

* [Changes in This Version](#changes-in-this-version)
    * [Folder Names](#folder-names)
    * [Path Names](#path-names)
    * [Snippets](#snippets)
    * [Library Versions](#library-versions)
* [Maintaining the Course](#maintaining-the-course)
* [Open Items](#open-items)
* [Delivery Notes](#delivery-notes)
    * [General](#general)
    * [Activity 2-1](#activity-2-1)
    * [Code Changes from the Book](#code-changes-from-the-book)

## Changes in This Version

### Folder Names

* The activity sub-folders under CDSP were renamed with the lesson-activity number where each folder is
    first used, so they sort in course order and are easy to find based on where students are, e.g. "02-1 ETL".
    1. Lesson numbers have a leading zero (01-09) so that 10 sorts after 09, not after 1.
        The leading zero is used for consistency even though this course has fewer than ten lessons.
    1. Activity numbers do not have a leading zero; it makes them visually harder to follow.
    1. The original folder names already contained spaces, so there is a space after the lesson-activity.
* The activity instructions in the book still use the original names,
    e.g. "/home/student/CDSP/ETL" is "CDSP/02-1 ETL" in the workspace.
    Activity Instruction Updates.md tells students how to compensate.
* The activity instruction changes are in "CDSP/00 Instructions/Activity Instruction Updates.md",
    which sorts first in CDSP so students find it next to the activity folders; the README also links to it.
* These instructor notes are in the top-level Instructor folder, separate from the student folders.
* The images used by the Markdown files stay in .assets/images, out of the way.

### Path Names

* The activity notebooks use relative path names, e.g. "data/...".
* The solution notebooks are one folder down in Solutions/, so they use "../data/...".
* The snippets use the paths for the activity notebooks, "data/...".
* /home/student is a link to /home/vscode in the sandbox (set up in devcontainer.json and gcs_setup.sh),
    so absolute paths from the book that start with /home/student also resolve.
* The spaCy model is installed in ~/spacy_data and the NLTK data in ~/nltk_data when the sandbox is created.

### Snippets

* CDSP/Snippets has a file of the code to enter for each lesson (A02.txt, A03.txt, ...).
    This is a middle ground between typing all of the code and just running the solution notebook;
    copying and pasting the code still makes students look at it.
    The format can be reused in other courses:
    1. One file per lesson, with a header block for each activity.
    1. Each step heading uses the step number and title from the book, e.g. `Step 4: "Load a CSV file as a DataFrame"`.
    1. Code typed in a later sub-step has a marker with the book's sub-step letter, e.g. `Step 2d`.
        Sub-step letters track the book, not the cell sequence in the notebook.
    1. Code that is already filled in the activity notebook is not included.
    1. A note at the top of a file lists any code that differs from the book.
* The snippet code is taken verbatim from the verified solution notebooks,
    and every snippet was checked against the code shown in the book.
* A04.txt is empty: none of the Lesson 4 activities require typing code.
    Activity 8-2 has no snippets for the same reason, so A08.txt only covers Activity 8-3.

### Library Versions

* The Python library versions are pinned in pyproject.toml, and the sandbox uses Python 3.14.
    The libraries were updated to current versions (for example pandas 3, NumPy 2, scikit-learn 1.10,
    XGBoost 3, and Transformers 5) to replace deprecated packages.
* The book was written against much older versions, so several activities need code changes
    (see *Code Changes from the Book* below).
    The solution notebooks, snippets, and Activity Instruction Updates.md already include these changes.
* The solution notebooks were checked under the current versions:
    1. 02-1, 04-3, 05-1, 06-1, 07-1, 08-2, and 08-3 were run with the current versions, and their saved outputs show it.
    1. 02-7 and 03-1 were run separately with the current versions and produce the output shown in the book;
        03-1 needed the `fillna()` changes in Activity 3-9.
    1. 04-3 also runs on a CPU-only machine, such as a Codespace.

## Maintaining the Course

* If a solution notebook changes, update the matching CDSP/Snippets file by hand.
    The scripts used to generate the snippets and check them against the book were not saved;
    keep them (e.g. in .reference/ or scripts/) if this needs to be automated.
* If the library versions in pyproject.toml are changed, re-run the solution notebooks and re-check the activities
    against the book; all of the current code changes came from library version differences.
    The notebooks suppress warnings, so check the output against the book, not just for errors:
    the pandas 3 `fillna(inplace = True)` problem in Activity 3-9 ran without any error.
* The activity code in the book is all images, so it cannot be copied and can only be checked against the
    solutions with OCR. Ask the courseware vendor for the activity code as text (or snippet files) with the book.

## Open Items

* Activity Instruction Updates.md:
    1. The Activity 2-7 note says /home/student does not exist in the sandbox; it is now a link to /home/vscode.
    1. Typos: "buttn" (Activity 4-3) and "activites" (General Instructions).
    1. The header comment on the first line says "(README.md)".
* Activity 7-4, Step 1: the elbow-method code computes a silhouette score for every k from 2 to 20,
    which took about two minutes on a 14-core computer and will be much slower in a two-core Codespace.
    The book's KElbowVisualizer only computed the inertia; dropping the silhouette scores from this cell,
    or passing `sample_size` to `silhouette_score()`, would make it fast.
* Activity 8-2: the lift chart in the web app was replaced with `tpr / (fpr + 1e-10)` from `roc_curve()`
    when scikit-plot was removed. That is not a lift curve, and it spikes toward 1e10 where the false-positive rate is 0,
    so the chart will not resemble the lift chart the book describes in step 2-d.
* Activity 4-3: the training arguments still have the comments "Reduced from 2 to 1" and
    "Reduced from 10 to 5 for testing" from testing.

## Delivery Notes

### General

* Change the default timeout on the Codespaces from 30 minutes to 120 minutes before starting.

### Activity 2-1

* Refer back to the README.md instructions.
* Go over how Jupyter Notebooks work:
    1. Put Python code in a cell and run it.
    1. Everything executed up to the point of the current cell is available to the cell.
    1. Simply typing in a variable name prints it.
    1. Separate the notebook from the Python behind it; if the Python kernel stops, the variables are lost.
    1. You can run all the previous cells up to the current cell to recover your work.
* Explain the Solutions.
* Offer the Snippets:
    1. Paste the code into the cell named in the step heading.
    1. A sub-step marker like `Step 2d` means the code goes in the next code cell, at sub-step d in the book.
    1. Point out the note at the top of A02, A03, A05, and A07 that lists the code changed from the book.
    1. Lesson 4 has no snippets; none of its activities require typing code.

### Code Changes from the Book

Call these out when the class reaches them; typing the code exactly as the book shows it either fails
or produces output that does not match the book. The exceptions are 2-7, where the line is already filled in
the notebook and the book's path also works because of the /home/student link, and 5-6 step 4-b, where the
verified solution leaves out the `eval_metric` argument.
All of these are in the snippet notes and Activity Instruction Updates.md.
Activity 4-3 is not listed because students do not type its code, but its notebook differs from the book
in steps 10 and 12 (see Activity Instruction Updates.md).

| Activity | Step | Change |
|---|---|---|
| 2-7 | 8-b | spaCy model loaded from `~/spacy_data/` instead of `/home/student/spacy_data/` (book path also works) |
| 3-5 | 2-b | `sns.lineplot()` adds `errorbar = None` |
| 3-9 | 6-e, 7-b, 9-b | `fillna()` result is assigned back to the column instead of `inplace = True` (pandas 3) |
| 3-11 | 3-b | `pd.get_dummies()` adds `dtype = int` |
| 5-6 | 1-b | parameter grid leaves out `penalty` |
| 5-6 | 4-b | `XGBClassifier()` without `eval_metric = 'logloss'` |
| 7-2 | 2-b | `AgglomerativeClustering` uses `metric` instead of `affinity` |
| 7-4 | 1-b | elbow plot drawn with KMeans and Matplotlib instead of Yellowbrick `KElbowVisualizer` |
| 7-4 | 2-b, 3-b | silhouette plots drawn with `silhouette_samples()` instead of Yellowbrick `SilhouetteVisualizer` |
| 7-4 | 2-e, 3-e | results printed from `kmeans_silhouette.n_clusters` and `silhouette_avg` |
