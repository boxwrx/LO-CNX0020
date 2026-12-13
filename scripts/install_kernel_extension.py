import argparse
import shutil
import subprocess
import tempfile
from pathlib import Path
from zipfile import ZIP_DEFLATED, ZipFile


CONTENT_TYPES = """<?xml version="1.0" encoding="utf-8"?>
<Types xmlns="http://schemas.openxmlformats.org/package/2006/content-types">
  <Default Extension="json" ContentType="application/json" />
  <Default Extension="js" ContentType="application/javascript" />
  <Default Extension="vsixmanifest" ContentType="text/xml" />
</Types>
"""

MANIFEST = """<?xml version="1.0" encoding="utf-8"?>
<PackageManifest
  Version="2.0.0"
  xmlns="http://schemas.microsoft.com/developer/vsx-schema/2011"
  xmlns:d="http://schemas.microsoft.com/developer/vsx-schema-design/2011">
  <Metadata>
    <Identity Language="en-US" Id="cnx0020-kernel" Version="1.0.0" Publisher="boxwrx" />
    <DisplayName>CNX0020 Kernel Selector</DisplayName>
    <Description xml:space="preserve">Selects the workspace virtual environment for CNX0020 notebooks.</Description>
    <Categories>Other</Categories>
    <Properties>
      <Property Id="Microsoft.VisualStudio.Code.Engine" Value="^1.80.0" />
      <Property Id="Microsoft.VisualStudio.Code.ExtensionDependencies" Value="ms-python.python,ms-toolsai.jupyter" />
    </Properties>
  </Metadata>
  <Installation>
    <InstallationTarget Id="Microsoft.VisualStudio.Code" />
  </Installation>
  <Dependencies />
  <Assets>
    <Asset Type="Microsoft.VisualStudio.Code.Manifest" Path="extension/package.json" Addressable="true" />
  </Assets>
</PackageManifest>
"""


def parse_args() -> argparse.Namespace:
    parser = argparse.ArgumentParser()
    parser.add_argument(
        "code_cli",
        nargs="?",
        help="VS Code CLI executable to use for installation",
    )
    return parser.parse_args()


def find_code_cli(explicit_path: str | None) -> str:
    candidates = [
        explicit_path,
        shutil.which("code"),
        shutil.which("code-oss"),
        "/google/devshell/editor/code-oss-for-cloud-shell/bin/remote-cli/codeoss",
    ]
    for candidate in candidates:
        if candidate and Path(candidate).exists():
            return candidate
    raise FileNotFoundError("Could not locate a VS Code CLI for extension installation.")


def build_vsix(destination: Path) -> None:
    source = Path(__file__).resolve().parents[1] / ".devcontainer/cnx0020-kernel"
    with ZipFile(destination, "w", ZIP_DEFLATED) as archive:
        archive.writestr("[Content_Types].xml", CONTENT_TYPES)
        archive.writestr("extension.vsixmanifest", MANIFEST)
        for path in source.iterdir():
            archive.write(path, f"extension/{path.name}")


def main() -> None:
    args = parse_args()
    code_cli = find_code_cli(args.code_cli)
    with tempfile.TemporaryDirectory() as directory:
        vsix = Path(directory) / "cnx0020-kernel.vsix"
        build_vsix(vsix)
        subprocess.run(
            [code_cli, "--install-extension", str(vsix), "--force"],
            check=True,
        )


if __name__ == "__main__":
    main()
