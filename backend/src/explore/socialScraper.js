const { searchTweets } = require('./twitterScraper');
const supabase = require('./supabaseClient');

const scrape = async (config) => {
  console.log('Starting scraping run with config:', config);

  // 1. Fetch from Twitter
  const twitterPosts = await searchTweets(config);
  console.log(`Found ${twitterPosts.length} new posts from Twitter.`);

  // In the future, you would add Facebook and Koo scrapers here and combine the results.
  const allPosts = [...twitterPosts];

  if (allPosts.length === 0) {
    console.log('No new posts found in this run.');
    return;
  }

  // 2. Insert into Supabase, ignoring duplicates
  const { data, error } = await supabase
    .from('explore_posts')
    .insert(allPosts, { onConflict: 'external_id' });

  if (error) {
    console.error('Error inserting posts into Supabase:', error);
  } else {
    console.log(`Successfully inserted ${data ? data.length : 0} new posts into the database.`);
  }

  console.log('Scraping run finished.');
};

module.exports = { scrape };
