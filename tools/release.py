# Packages the addon and publishes it on CurseForge.
# Usage: python tools/release.py version | notes | zip | check | upload
#   version  print the version in the .toc
#   notes    print that version's part of CHANGELOG.md
#   zip      write GotQuests.zip
#   check    make sure the CurseForge token and game version work, without uploading
#   upload   upload GotQuests.zip to CurseForge
# The token comes from CF_API_KEY and the project number from the .toc (X-Curse-Project-ID).
import json, os, re, sys, urllib.error, urllib.request, uuid, zipfile

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
ADDON = os.path.join(ROOT, "GotQuests")
ZIP = os.path.join(ROOT, "GotQuests.zip")
SITE = os.environ.get("CF_SITE", "https://wow.curseforge.com")
FOREVER = 88568  # CurseForge's number for the WoW: Forever game


def toc(field):
    text = open(os.path.join(ADDON, "GotQuests.toc"), encoding="utf-8").read()
    found = re.search(r"^## %s:[ \t]*(.+?)[ \t]*$" % re.escape(field), text, re.M)
    return found and found[1]


def notes():
    text = open(os.path.join(ROOT, "CHANGELOG.md"), encoding="utf-8").read()
    found = re.search(r"^## %s[ \t]*\n(.*?)(?=^## |\Z)" % re.escape(toc("Version")), text, re.M | re.S)
    if not found or not found[1].strip():
        sys.exit("CHANGELOG.md has nothing about version " + toc("Version"))
    return found[1].strip()


def pack():
    # Every file the .toc loads has to be there.
    for line in open(os.path.join(ADDON, "GotQuests.toc"), encoding="utf-8"):
        line = line.strip()
        if line and not line.startswith("#") and not os.path.exists(os.path.join(ADDON, line)):
            sys.exit("Missing from the addon folder: " + line)
    with zipfile.ZipFile(ZIP, "w", zipfile.ZIP_DEFLATED) as z:
        for folder, folders, files in os.walk(ADDON):
            folders.sort()
            for name in sorted(files):
                path = os.path.join(folder, name)
                z.write(path, os.path.relpath(path, ROOT).replace(os.sep, "/"))


class NoRedirect(urllib.request.HTTPRedirectHandler):
    def redirect_request(self, *args):  # never carry the token to another address
        return None


def call(path, body=None, kind=None):
    token = os.environ.get("CF_API_KEY")
    if not token:
        sys.exit("CF_API_KEY is not set")
    headers = {"X-Api-Token": token, "User-Agent": "got-quests-release"}
    if kind:
        headers["Content-Type"] = kind
    try:
        opener = urllib.request.build_opener(NoRedirect)
        return json.load(opener.open(urllib.request.Request(SITE + path, body, headers), timeout=120))
    except urllib.error.HTTPError as e:
        sys.exit("CurseForge said %d: %s" % (e.code, e.read().decode("utf-8", "replace")[:500]))


def game_versions():
    """CurseForge's name and number for every game version in the .toc's Interface line."""
    names = ["%d.%d.%d" % (n // 10000, n // 100 % 100, n % 100) for n in map(int, toc("Interface").split(","))]
    listed = {v["name"]: v["id"] for v in call("/api/game/wow/versions") if v.get("gameVersionTypeID") == FOREVER}
    for name in names:
        if name not in listed:
            sys.exit("CurseForge doesn't list Forever %s. It has: %s" % (name, ", ".join(sorted(listed)) or "none"))
    return ", ".join(names), [listed[name] for name in names]


def upload():
    project = toc("X-Curse-Project-ID")
    if not project or not project.isdigit():
        sys.exit("The .toc has no X-Curse-Project-ID")
    names, numbers = game_versions()
    details = {"changelog": notes(), "changelogType": "markdown", "gameVersions": numbers,
               "displayName": "Got Quests? " + toc("Version"), "releaseType": "release"}
    mark = uuid.uuid4().hex
    body = (('--%s\r\nContent-Disposition: form-data; name="metadata"\r\nContent-Type: application/json\r\n\r\n%s\r\n'
             '--%s\r\nContent-Disposition: form-data; name="file"; filename="GotQuests-%s.zip"\r\n'
             'Content-Type: application/zip\r\n\r\n') % (mark, json.dumps(details), mark, toc("Version"))).encode()
    body += open(ZIP, "rb").read() + ("\r\n--%s--\r\n" % mark).encode()
    answer = call("/api/projects/%s/upload-file" % project, body, "multipart/form-data; boundary=" + mark)
    if not answer.get("id"):
        sys.exit("CurseForge gave an unexpected answer: " + json.dumps(answer)[:500])
    print("Uploaded %s for Forever %s, file number %s" % (toc("Version"), names, answer["id"]))


what = sys.argv[1] if len(sys.argv) > 1 else ""
if what == "version": print(toc("Version"))
elif what == "notes": print(notes())
elif what == "zip": pack()
elif what == "check": print("The token works. Uploads will be marked for Forever %s." % game_versions()[0])
elif what == "upload": upload()
else: sys.exit("usage: python tools/release.py version | notes | zip | check | upload")
