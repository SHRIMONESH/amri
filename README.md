# 📡 SocialPulse — Social Grievance Aggregation & Monitoring Platform

SocialPulse is a real-time social grievance aggregation and monitoring system that automatically scrapes social media platforms for complaints, enriches them with geographic metadata, stores them in Supabase, and makes them available through a Flutter mobile app for browsing, filtering, and analysis.

---

## 🚀 High-Level Concept

SocialPulse enables:

- 🔍 Automated scraping of grievance-related posts  
- 🗺️ Geo-tagging for location-based grievance analysis  
- 📱 Flutter mobile app for real-time browsing  
- 🗄️ Supabase backend for storage and APIs  
- ⏱️ Scheduled scraping to keep data updated  

---

## 🧠 Architecture Overview

### Data Flow

---

## 🖥️ Backend Architecture (Node.js + Express)

### 1. Express Server (`backend/src/index.js`)
- Runs on port **3000**
- Health check at `/`
- API routes under `/api/explore`

---

### 2. Scraper System

#### Twitter Scraper (`backend/src/explore/twitterScraper.js`)
- Uses **twitter-api-v2**
- Fetches posts via hashtags, keywords, location filters
- Extracts:
  - Text
  - Images
  - Geo-location metadata  

#### Social Scraper (`backend/src/explore/socialScraper.js`)
- Unified scraping interface  
- Extendable for Facebook, Koo, etc.  

#### Scheduler (`backend/src/explore/scheduler.js`)
- Uses **node-cron**
- Runs every 15 minutes (configurable)

---

### 3. Data Layer — Supabase (`backend/src/explore/supabaseClient.js`)
- Handles PostgreSQL operations  
- Writes to:
  - `explore_posts`
  - `complaints`

---

### 4. API Layer
- **Explore Controller** (`exploreController.js`) — filtering, pagination  
- **Explore Routes** (`exploreRoutes.js`) — maps endpoints  

---

## 📱 Frontend Architecture (Flutter)

### State Management — BLoC  
`frontend/lib/src/bloc/explore_bloc.dart`
- Events: `FetchPosts`
- States: Loading / Loaded / Error  

### UI Layer  
`explore_screen.dart`
- Displays posts  
- Supports images, timestamps, location metadata  

### Services Layer  
`api_service.dart`
- REST API client  
- Converts JSON into Dart models  

### Models  
`frontend/lib/src/models/`
- Post Model  
- Complaint Model  
- Location Model  

---

## 🗄️ Database Schema (Supabase)

### Table: `complaints`
| Column | Type | Description |
|--------|------|-------------|
| id | uuid | Primary key |
| title | text | Complaint title |
| description | text | Full description |
| location | text | City/Region |
| latitude | float | Latitude |
| longitude | float | Longitude |
| status | text | Pending / In Progress / Resolved |
| created_at | timestamptz | Auto timestamp |

---

### Table: `explore_posts`
| Column | Type | Description |
|--------|------|-------------|
| id | uuid | Primary key |
| source | text | twitter / facebook / koo |
| external_id | text | Post ID from platform |
| content | text | Post text |
| image_url | text | Attached image |
| geo_location | jsonb | lat, lng, address |
| created_at | timestamptz | Timestamp |

---

## 📌 Use Cases

### 1. Social Monitoring
- Automatic scraping  
- Keyword + location filters  
- Structured storage in Supabase  

### 2. Real-Time Aggregation
- Supabase realtime sync  
- Instant updates in app  

### 3. Mobile User Flow
- Browse posts  
- Filter by category/location  
- Load images + metadata  

### 4. Geographic Insights
- Geo-tagging  
- Grievance trend analysis  

### 5. Complaint Lifecycle
- Convert posts into complaints  
- Manage status changes  

---

## ⚙️ Technical Stack

### Backend
- Node.js  
- Express  
- twitter-api-v2  
- node-cron  
- supabase-js  
- dotenv  

### Frontend
- Flutter  
- flutter_bloc  
- supabase_flutter  
- http  
- flutter_dotenv  

---

## 🌍 Environment Configuration

### Backend `.env`


---

## 🔌 API Endpoints

| Method | Endpoint | Description |
|--------|----------|-------------|
| GET | `/` | Health check |
| GET | `/api/explore/posts` | Fetch scraped posts |
| GET | `/api/explore/complaints` | Fetch complaints |
| POST | `/api/explore/scrape` | Trigger manual scraping |

---

## 🚀 Deployment & Scaling

### Backend
- Deployable on Vercel / Heroku / AWS  
- Requires environment variables  
- Cron for scheduled scraping  

### Frontend
- Deployable as Android app / Web app  
- Uses Supabase realtime sync  
- Supports offline caching  

---

## 🧩 Key Features Implemented
- ✔ Automated social media scraping  
- ✔ Location-aware grievance tagging  
- ✔ Real-time Supabase sync  
- ✔ Flutter mobile UI  
- ✔ Complaint lifecycle support  
- ✔ Extensible scraper system  
- ✔ Secure environment-based configuration  

---

## 🏁 Final Summary

**SocialPulse** is a complete end-to-end social grievance intelligence platform that combines automated scraping, geographic insights, a Flutter mobile UI, and a real-time Supabase backend to help governments, NGOs, journalists, and civic-tech teams understand public issues at scale.

