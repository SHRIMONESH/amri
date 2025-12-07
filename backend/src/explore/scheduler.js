// This will manage the cron job for the scraping tasks.
const cron = require('node-cron');
const { scrape } = require('./socialScraper');

let task;

const start = (config) => {
  const interval = process.env.SCRAPE_INTERVAL_MINUTES || 10;
  console.log(`Scheduler starting... will run every ${interval} minutes.`);

  // Run once immediately
  scrape(config);

  // Then schedule subsequent runs
  task = cron.schedule(`*/${interval} * * * *`, () => {
    console.log('Running scheduled scrape...');
    scrape(config);
  });

  task.start();
};

const stop = () => {
  if (task) {
    task.stop();
    console.log('Scheduler stopped.');
  }
};

module.exports = { start, stop };
