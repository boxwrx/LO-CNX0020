const vscode = require("vscode");

async function selectWorkspaceKernel(notebook) {
    if (notebook.notebookType !== "jupyter-notebook") {
        return;
    }

    const workspaceFolder = vscode.workspace.getWorkspaceFolder(notebook.uri);
    if (!workspaceFolder) {
        return;
    }

    const pythonExtension = vscode.extensions.getExtension("ms-python.python");
    const jupyterExtension = vscode.extensions.getExtension("ms-toolsai.jupyter");
    if (!pythonExtension || !jupyterExtension) {
        throw new Error("The Python and Jupyter extensions are required.");
    }

    const python = await pythonExtension.activate();
    const jupyter = await jupyterExtension.activate();
    await jupyter.ready;

    const executableName = process.platform === "win32"
        ? "Scripts/python.exe"
        : "bin/python";
    const executable = vscode.Uri.joinPath(
        workspaceFolder.uri,
        ".venv",
        ...executableName.split("/")
    );
    const environment = await python.environments.resolveEnvironment(executable);
    if (!environment) {
        throw new Error(`Cannot resolve the notebook environment at ${executable.fsPath}.`);
    }

    await jupyter.openNotebook(notebook.uri, environment);
}

function activate(context) {
    const pending = new WeakMap();
    const configure = notebook => {
        if (notebook.notebookType !== "jupyter-notebook") {
            return;
        }

        const operation = pending.get(notebook)
            || selectWorkspaceKernel(notebook).catch(error => {
                vscode.window.showErrorMessage(
                    `Unable to select the CNX0020 Python kernel: ${error.message}`
                );
            });
        pending.set(notebook, operation);
        operation.finally(() => pending.delete(notebook));
    };

    context.subscriptions.push(
        vscode.workspace.onDidOpenNotebookDocument(configure)
    );
    vscode.workspace.notebookDocuments.forEach(configure);
}

function deactivate() {}

module.exports = { activate, deactivate };
