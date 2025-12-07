const scheduler = require('./scheduler');
const supabase = require('./supabaseClient');

const startScraping = (req, res) => {
  const { lat, lng, radius_km, keywords } = req.body;

  if (!lat || !lng || !radius_km || !keywords) {
    return res.status(400).json({ error: 'Missing required parameters: lat, lng, radius_km, keywords' });
  }

  const config = { lat, lng, radius_km, keywords };
  scheduler.start(config);
  res.json({ status: 'started' });
};

const stopScraping = (req, res) => {
  scheduler.stop();
  res.json({ status: 'stopped' });
};

const getPosts = async (req, res) => {
  const { limit = 50, since } = req.query;

  try {
    let query = supabase.from('explore_posts').select('*').order('created_at', { ascending: false }).limit(parseInt(limit, 10));

    if (since) {
      query = query.gt('created_at', since);
    }

    const { data, error } = await query;

    if (error) {
      throw error;
    }

    res.json({ success: true, data });
  } catch (error) {
    console.error('Error fetching posts:', error);
    res.status(500).json({ success: false, error: 'Failed to fetch posts' });
  }
};

module.exports = {
  startScraping,
  stopScraping,
  getPosts,
};
