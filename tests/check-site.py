"""Exercise the installed generator and compare it with the packaged site."""

import argparse
from pathlib import Path
import subprocess
import tempfile
import xml.etree.ElementTree as ET


def snapshot(directory):
    return {
        str(path.relative_to(directory)): path.read_bytes()
        for path in directory.rglob("*") if path.is_file()
    }


def check_site(site, source):
    expected = {
        "index.html", "about.html", "403.html", "404.html",
        "blog/index.html", "blog/feed.atom", "projects/index.html",
        "projects/subtube.html", "files/subtube.html.txt",
    }
    expected.update(f"blog/{path.stem}.html" for path in (source / "blog").glob("*.md"))
    expected.update(f"projects/{name}.html" for name in (
        "color_picker", "egret", "foodlog", "lifx_remote", "minisweeper",
        "nightlight", "snapclone",
    ))
    files = snapshot(site)
    assert files.keys() == expected, files.keys() ^ expected
    for name, data in files.items():
        assert data, name
        if name.endswith(".html") and name != "projects/subtube.html":
            assert data.startswith(b"<!DOCTYPE html>"), name
            assert b"<title>" in data and b"</html>" in data, name
            assert b"FIXME:" not in data, name
    subtube = (source / "projects/subtube.html").read_bytes()
    assert files["projects/subtube.html"] == subtube
    assert files["files/subtube.html.txt"] == subtube
    assert (source / "js/falling.js").read_bytes() in files["index.html"]
    assert (source / "css/base.css").read_bytes() in files["about.html"]
    ns = {"atom": "http://www.w3.org/2005/Atom"}
    feed = ET.fromstring(files["blog/feed.atom"])
    entries = feed.findall("atom:entry", ns)
    assert len(entries) == 5
    assert entries[0].findtext("atom:title", namespaces=ns) == "Static Site Generation with Swift"
    assert feed.findtext("atom:updated", namespaces=ns) == "2019-01-19T02:00:00Z"
    return files


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--builder", type=Path, required=True)
    parser.add_argument("--source", type=Path, required=True)
    parser.add_argument("--site", type=Path, required=True)
    args = parser.parse_args()
    builder = args.builder.resolve()
    source = args.source.resolve()
    packaged = check_site(args.site, source)
    with tempfile.TemporaryDirectory(prefix="gofake1 ") as temporary:
        work = Path(temporary)
        (work / "source with spaces").symlink_to(source, target_is_directory=True)

        def run(*arguments, success=True):
            result = subprocess.run(
                [str(builder), *map(str, arguments)], cwd=work,
                capture_output=True, text=True,
            )
            assert (result.returncode == 0) == success, result.stderr
            return result

        assert "Usage:" in run("--help").stdout
        for arguments in [(), ("source",), ("--verbose",), ("src", "dst", "--unknown")]:
            assert "Usage:" in run(*arguments, success=False).stderr

        relative = Path("nested/relative output")
        assert run("source with spaces", relative).stdout == ""
        assert check_site(work / relative, source) == packaged
        homepage = work / relative / "index.html"
        before = homepage.stat().st_mtime_ns
        run("source with spaces", relative)
        assert homepage.stat().st_mtime_ns == before

        absolute = work / "absolute output"
        assert "index.html" in run(work / "source with spaces", absolute, "--verbose").stdout
        assert check_site(absolute, source) == packaged
    print(f"Verified {len(packaged)} artifacts, CLI usage, paths with spaces, and repeat builds.")


if __name__ == "__main__":
    main()
