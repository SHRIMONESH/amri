const { TwitterApi } = require('twitter-api-v2');

const client = new TwitterApi(process.env.TWITTER_BEARER_TOKEN);

const searchTweets = async ({ keywords, lat, lng, radius_km }) => {
  try {
    const query = `(${keywords.join(' OR ')}) point_radius:[${lng} ${lat} ${radius_km}km] -is:retweet`;

    const response = await client.v2.search(query, {
      'tweet.fields': ['created_at', 'geo', 'lang'],
      'expansions': ['attachments.media_keys'],
      'media.fields': ['url', 'preview_image_url'],
      'max_results': process.env.SCRAPE_POSTS_PER_RUN || 5,
    });

    const tweets = response.data?.data || [];
    const media = response.data?.includes?.media || [];

    return normalizeTweets(tweets, media);
  } catch (error) {
    console.error('Error fetching from Twitter:', error);
    return [];
  }
};

const normalizeTweets = (tweets, media) => {
  return tweets.map(tweet => {
    const mediaData = tweet.attachments?.media_keys?.map(key => media.find(m => m.media_key === key)) || [];
    return {
      source: 'twitter',
      external_id: tweet.id,
      content: tweet.text,
      image_url: mediaData.find(m => m.type === 'photo')?.url || null,
      geo_location: tweet.geo?.coordinates ? { lat: tweet.geo.coordinates.coordinates[1], lng: tweet.geo.coordinates.coordinates[0] } : null,
      language: tweet.lang,
      created_at: tweet.created_at,
    };
  });
};

module.exports = { searchTweets };
