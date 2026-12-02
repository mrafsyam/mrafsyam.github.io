"""Download the latest Instagram posts into site/assets/instagram/.

Runs in the deploy workflow before `flutter build`. Writes feed.json (a list
of {file, permalink, caption}) plus one image per post. If the token is
missing or the API call fails, it leaves feed.json as [] so the site simply
hides the Instagram section instead of failing the deploy.

Env:
  INSTAGRAM_TOKEN    access token (GitHub secret). Never printed.
  INSTAGRAM_USER_ID  Instagram professional account id.
  INSTAGRAM_COUNT    how many posts to show (default 6).
"""

import json
import os
import pathlib
import sys
import urllib.parse
import urllib.request

OUT = pathlib.Path(__file__).resolve().parents[2] / "site" / "assets" / "instagram"
FIELDS = "id,caption,media_type,media_url,thumbnail_url,permalink,timestamp"


def get_json(url: str) -> dict:
    req = urllib.request.Request(url, headers={"User-Agent": "site-build"})
    with urllib.request.urlopen(req, timeout=30) as r:
        return json.load(r)


def fetch_media(token: str, user_id: str, count: int) -> list:
    query = urllib.parse.urlencode(
        {"fields": FIELDS, "limit": count * 2, "access_token": token}
    )
    endpoints = []
    if user_id:
        endpoints.append(("graph.facebook.com", f"https://graph.facebook.com/{user_id}/media?{query}"))
    endpoints.append(("graph.instagram.com", f"https://graph.instagram.com/me/media?{query}"))
    for host, url in endpoints:
        try:
            data = get_json(url).get("data", [])
            print(f"Got {len(data)} posts from {host}")
            return data
        except urllib.error.HTTPError as e:
            body = e.read().decode("utf-8", "replace")[:300]
            print(f"{host} failed: HTTP {e.code} {body}")
        except Exception as e:  # network errors etc.
            print(f"{host} failed: {type(e).__name__}")
    return []


def main() -> int:
    OUT.mkdir(parents=True, exist_ok=True)
    feed_path = OUT / "feed.json"
    token = os.environ.get("INSTAGRAM_TOKEN", "").strip()
    if not token:
        print("INSTAGRAM_TOKEN not set; Instagram section stays hidden.")
        feed_path.write_text("[]\n")
        return 0

    count = int(os.environ.get("INSTAGRAM_COUNT", "6"))
    media = fetch_media(token, os.environ.get("INSTAGRAM_USER_ID", "").strip(), count)

    feed = []
    for item in media:
        if len(feed) >= count:
            break
        kind = item.get("media_type")
        src = item.get("thumbnail_url") if kind == "VIDEO" else item.get("media_url")
        if not src:
            continue
        name = f"post_{len(feed)}.jpg"
        try:
            req = urllib.request.Request(src, headers={"User-Agent": "site-build"})
            with urllib.request.urlopen(req, timeout=30) as r:
                (OUT / name).write_bytes(r.read())
        except Exception as e:
            print(f"Skipping a post, image download failed: {type(e).__name__}")
            continue
        caption = (item.get("caption") or "").strip().split("\n")[0][:140]
        feed.append(
            {
                "file": f"assets/instagram/{name}",
                "permalink": item.get("permalink", ""),
                "caption": caption,
                "video": kind == "VIDEO",
            }
        )

    feed_path.write_text(json.dumps(feed, indent=2) + "\n")
    print(f"Wrote {len(feed)} posts to {feed_path}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
