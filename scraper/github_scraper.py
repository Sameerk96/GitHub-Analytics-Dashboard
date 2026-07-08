import os
import requests
import pandas as pd
from dotenv import load_dotenv

# Load environment variables
load_dotenv()

TOKEN = os.getenv("GITHUB_TOKEN")

if not TOKEN:
    raise Exception("❌ GitHub token not found. Check your .env file.")

headers = {
    "Authorization": f"Bearer {TOKEN}",
    "Accept": "application/vnd.github+json"
}

url = "https://api.github.com/search/repositories"

params = {
    "q": "stars:>1000",
    "sort": "stars",
    "order": "desc",
    "per_page": 100,
    "page": 1
}

response = requests.get(url, headers=headers, params=params)

print("Status Code:", response.status_code)

# Check request success
if response.status_code != 200:
    print(response.text)
    raise Exception("GitHub API request failed.")

data = response.json()

# Check if 'items' exists
if "items" not in data:
    print(data)
    raise Exception("'items' key not found in API response.")

repositories = []

for repo in data["items"]:
    repositories.append({
        "Repository": repo["name"],
        "Owner": repo["owner"]["login"],
        "Language": repo["language"],
        "Stars": repo["stargazers_count"],
        "Forks": repo["forks_count"],
        "Open Issues": repo["open_issues_count"],
        "Watchers": repo["watchers_count"],
        "Size(KB)": repo["size"],
        "Created At": repo["created_at"],
        "Updated At": repo["updated_at"],
        "License": repo["license"]["name"] if repo["license"] else None,
        "URL": repo["html_url"]
    })

df = pd.DataFrame(repositories)

# Create output directory if it doesn't exist
output_dir = os.path.join("data", "raw")
os.makedirs(output_dir, exist_ok=True)

output_file = os.path.join(output_dir, "github_repositories.csv")

df.to_csv(output_file, index=False)

print(df.head())
print(f"\n✅ Total Records: {len(df)}")
print(f"✅ File saved at: {output_file}")