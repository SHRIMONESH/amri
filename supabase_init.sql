-- Create 'complaints' table (optional)
create table complaints (
  id uuid primary key default gen_random_uuid(),
  title text,
  description text,
  location text,
  latitude double precision,
  longitude double precision,
  status text default 'Pending',
  created_at timestamp default now()
);

-- Create 'explore_posts' table for scraped social posts
create table explore_posts (
  id uuid primary key default gen_random_uuid(),
  source text,                       -- 'twitter' | 'facebook' | 'koo'
  external_id text unique,           -- original post id from source, ensure uniqueness
  content text,
  image_url text,
  geo_location jsonb,                -- { "lat": ..., "lng": ..., "address": "..."}
  language text,
  created_at timestamp,              -- original post timestamp
  fetched_at timestamp default now(),-- when scraped
  inserted_at timestamp default now()
);

-- Add an index for the external_id to speed up duplicate checks
create index on explore_posts (external_id);

-- Add indexes for geo queries if needed later
create index on explore_posts ((geo_location ->> 'lat'));
create index on explore_posts ((geo_location ->> 'lng'));

-- Enable Row Level Security (RLS) for public read access
alter table explore_posts enable row level security;

create policy "public_select_explore_posts" on explore_posts for select using (true);
