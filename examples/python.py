"""NIH Research Grants - Python example.

pip install apify-client
export APIFY_TOKEN=your_token
"""
import os

from apify_client import ApifyClient

client = ApifyClient(os.environ["APIFY_TOKEN"])

# New awards in the last 30 days
run = client.actor("Turboextract/nih-research-grants").call(run_input={
    "noticeWithinDays": 30,
    "awardTypes": [
        "new"
    ],
    "maxResults": 200
})

# Stream every item
for item in client.dataset(run["defaultDatasetId"]).iterate_items():
    print(item.get("organization"), item.get("awardAmount"), item.get("title"))

# Or fetch one page of items
page = client.dataset(run["defaultDatasetId"]).list_items(limit=100)
print(f"{page.total} items in dataset")
