import os
import time
import requests
import pandas as pd
from dotenv import load_dotenv

# ==============================
# Load GitHub Token
# ==============================
load_dotenv()

TOKEN = os.getenv("GITHUB_TOKEN")

headers = {
    "Authorization": f"Bearer {TOKEN}",
    "Accept": "application/vnd.github+json"
}

# ==============================
# Languages to search
# ==============================

languages = [
    "Python",
    "Java",
    "JavaScript",
    "TypeScript",
    "C++",
    "C#",
    "Go",
    "Rust",
    "PHP",
    "Swift"
]

all_repositories = []

# ==============================
# Loop through each language
# ==============================

for language in languages:

    print(f"\nSearching repositories for {language}...")

    # 10 pages × 100 records = 1000 repos per language (GitHub Search API limit)
    for page in range(1, 11):

        url = "https://api.github.com/search/repositories"

        params = {
            "q": f"language:{language} stars:>100",
            "sort": "stars",
            "order": "desc",
            "per_page": 100,
            "page": page
        }

        response = requests.get(url, headers=headers, params=params)

        if response.status_code != 200:
            print("Error:", response.status_code)
            print(response.text)
            break

        data = response.json()

        if "items" not in data:
            break

        for repo in data["items"]:

            all_repositories.append({

                "Repository": repo["name"],
                "Owner": repo["owner"]["login"],
                "Owner Type": repo["owner"]["type"],
                "Language": repo["language"],
                "Description": repo["description"],
                "Stars": repo["stargazers_count"],
                "Forks": repo["forks_count"],
                "Watchers": repo["watchers_count"],
                "Open Issues": repo["open_issues_count"],
                "Size(KB)": repo["size"],
                "Created At": repo["created_at"],
                "Updated At": repo["updated_at"],
                "Default Branch": repo["default_branch"],
                "License": repo["license"]["name"] if repo["license"] else None,
                "Visibility": repo["visibility"],
                "URL": repo["html_url"]
            })

        print(f"Page {page} completed.")

        # Avoid hitting API rate limits
        time.sleep(1)

# ==============================
# Create DataFrame
# ==============================

df = pd.DataFrame(all_repositories)

# Remove duplicate repositories
df.drop_duplicates(subset="URL", inplace=True)

# Create folder if it doesn't exist
os.makedirs("data/raw", exist_ok=True)

# Save CSV
df.to_csv("data/raw/github_repositories_large.csv", index=False)

print("\n====================================")
print("Scraping Completed Successfully!")
print("====================================")
print("Total Repositories:", len(df))
print("Saved File: data/raw/github_repositories_large.csv")