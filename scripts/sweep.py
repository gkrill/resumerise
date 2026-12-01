#!/usr/bin/env python3
"""
Weekly job sweep for ResumeRise.

Reads a list of employers from scripts/config.json, asks each one's job board
for the roles it has open *right now*, keeps the ones that match, and writes
docs/matches.json for the site to render.

Why it asks the boards rather than a search engine: a search engine indexes a
job page when it is posted and is slow to notice when it comes down, so its
links are mostly dead. Greenhouse and Lever both publish the current list of
open roles as JSON, which is the same thing their own careers pages render
from. No scraping, no credentials, no accounts.

Runs on the standard library alone so GitHub Actions needs no install step.
"""

import json, re, sys, urllib.request, urllib.error
from datetime import datetime, timezone
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
CONFIG = ROOT / "scripts" / "config.json"
OUT = ROOT / "docs" / "matches.json"
UA = "ResumeRise-sweep/1.0 (student project; contact via repository issues)"
TIMEOUT = 20


def get_json(url):
    req = urllib.request.Request(url, headers={"User-Agent": UA, "Accept": "application/json"})
    with urllib.request.urlopen(req, timeout=TIMEOUT) as r:
        return json.loads(r.read().decode("utf-8", "replace"))


def from_greenhouse(token):
    """Greenhouse's public board API: the roles the employer has open now."""
    data = get_json(f"https://boards-api.greenhouse.io/v1/boards/{token}/jobs")
    out = []
    for j in data.get("jobs", []):
        out.append({
            "title": j.get("title", ""),
            "location": (j.get("location") or {}).get("name", ""),
            "url": j.get("absolute_url", ""),
            "updated": j.get("updated_at", ""),
        })
    return out


def from_lever(token):
    data = get_json(f"https://api.lever.co/v0/postings/{token}?mode=json")
    out = []
    for j in data:
        cat = j.get("categories") or {}
        out.append({
            "title": j.get("text", ""),
            "location": cat.get("location", ""),
            "url": j.get("hostedUrl", ""),
            "updated": "",
        })
    return out


FETCHERS = {"greenhouse": from_greenhouse, "lever": from_lever}

# Titles that read as entry level on paper but are not. Checked before the
# wanted-words test, because "Senior Marketing Analyst" contains "marketing
# analyst" and would otherwise match.
SENIORITY_OUT = re.compile(
    r"\b(senior|sr\.?|staff|principal|lead|head|director|manager|vp|vice president|"
    r"chief|architect|ii+|iii|\biv\b)\b", re.I)


def matches(job, cfg):
    title = job["title"] or ""
    loc = (job["location"] or "")
    if SENIORITY_OUT.search(title):
        return None
    if not any(w.lower() in title.lower() for w in cfg["title_any"]):
        return None
    if cfg.get("location_any"):
        hay = (loc + " " + title).lower()
        if not any(w.lower() in hay for w in cfg["location_any"]):
            return None
    return job


def main():
    cfg = json.loads(CONFIG.read_text())
    found, errors = [], []

    for emp in cfg["employers"]:
        fetch = FETCHERS.get(emp["board"])
        if not fetch:
            errors.append({"employer": emp["name"], "error": f"unknown board type {emp['board']!r}"})
            continue
        try:
            jobs = fetch(emp["token"])
        except urllib.error.HTTPError as e:
            errors.append({"employer": emp["name"], "error": f"HTTP {e.code}"})
            continue
        except Exception as e:                      # noqa: BLE001 - report, never crash the run
            errors.append({"employer": emp["name"], "error": type(e).__name__})
            continue

        kept = [m for m in (matches(j, cfg) for j in jobs) if m]
        for k in kept:
            k["employer"] = emp["name"]
        found.extend(kept)
        print(f"{emp['name']}: {len(jobs)} open, {len(kept)} match", file=sys.stderr)

    found.sort(key=lambda j: (j["employer"], j["title"]))
    OUT.write_text(json.dumps({
        "generated": datetime.now(timezone.utc).strftime("%Y-%m-%d %H:%M UTC"),
        "criteria": {"titles": cfg["title_any"], "locations": cfg.get("location_any", [])},
        "employers_checked": len(cfg["employers"]),
        "matches": found,
        "errors": errors,
    }, indent=2) + "\n")

    print(f"\n{len(found)} matches from {len(cfg['employers'])} employers "
          f"({len(errors)} could not be read) -> {OUT.relative_to(ROOT)}", file=sys.stderr)


if __name__ == "__main__":
    main()
