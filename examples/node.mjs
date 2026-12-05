// NIH Research Grants - Node.js example
// npm install apify-client
// APIFY_TOKEN=your_token node node.mjs
import { ApifyClient } from 'apify-client';

const client = new ApifyClient({ token: process.env.APIFY_TOKEN });

// SBIR awards in the last 90 days
const run = await client.actor('Turboextract/nih-research-grants').call({
    "noticeWithinDays": 90,
    "activityCodes": [
        "R43",
        "R44"
    ],
    "maxResults": 200
});

const { items } = await client.dataset(run.defaultDatasetId).listItems();
for (const item of items) {
    console.log(item.organization, item.awardAmount, item.title);
}
