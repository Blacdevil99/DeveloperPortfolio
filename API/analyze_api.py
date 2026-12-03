"""Summarize the saved GitHub profile and JSONPlaceholder posts."""

import json
from collections import Counter
from pathlib import Path

DATA_DIR = Path(__file__).resolve().parent


def main():
    try:
        profile = json.loads((DATA_DIR / "github_profile.json").read_text(encoding="utf-8"))
        posts = json.loads((DATA_DIR / "sample_posts.json").read_text(encoding="utf-8"))
        summary = {
            "name": profile["name"],
            "repos": profile["public_repos"],
            "followers": profile["followers"],
            "joined": profile["created_at"],
        }
        if not isinstance(posts, list):
            raise ValueError("sample_posts.json must contain a list of posts")
        posts_per_user = Counter(post["userId"] for post in posts)
    except (OSError, ValueError, KeyError, TypeError) as error:
        raise SystemExit(f"Could not analyze the saved API responses: {error}") from error

    print(json.dumps(summary, indent=2, ensure_ascii=False))
    print(f"\nTotal posts: {len(posts)}")
    print(f"Distinct authors: {len(posts_per_user)}")
    for user_id, count in sorted(posts_per_user.items()):
        print(f"User {user_id}: {count} posts")


if __name__ == "__main__":
    main()
