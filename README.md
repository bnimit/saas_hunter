# 🕵️‍♂️ SaaS Hunter

> Discover your next big startup idea — curated from Reddit, categorized, and enriched with sentiment analysis & market signals.

![Ruby on Rails](https://img.shields.io/badge/Ruby%20on%20Rails-7.0-red?style=flat-square&logo=rubyonrails)
![PostgreSQL](https://img.shields.io/badge/PostgreSQL-%23336791.svg?style=flat-square&logo=postgresql&logoColor=white)
![Sidekiq](https://img.shields.io/badge/Sidekiq-Background%20Jobs-red?style=flat-square)
![Redis](https://img.shields.io/badge/Redis-InMemory%20Store-red?style=flat-square&logo=redis&logoColor=white)

---

## 📖 Overview

**SaaS Hunter** is a Ruby on Rails app that crawls Reddit’s [r/SomebodyMakeThis](https://www.reddit.com/r/SomebodyMakeThis/) subreddit in real-time to surface potentially lucrative SaaS ideas. It:

- Fetches user-submitted startup ideas from Reddit
- Performs sentiment analysis to gauge demand
- Categorizes ideas using NLP and tags
- Tracks popularity metrics (upvotes, comments)
- Allows bookmarking and filtering
- Offers a dashboard to analyze trends and idea scores

Whether you're a solo founder, VC scout, or hacker building side projects — SaaS Hunter can be your source of inspiration.

---

## 🧱 Tech Stack

- **Ruby on Rails 7**
- **PostgreSQL** (for relational data)
- **Redis** + **Sidekiq** (for background jobs)
- **Hotwire (Turbo + Stimulus)** (for reactive UI)
- **NLP / Sentiment Analysis** with Ruby gems or Python microservice (planned)
- **Tailwind CSS** for a sleek UI

---

## ⚙️ Features

| Feature                   | Status         |
| ------------------------- | -------------- |
| Reddit API integration    | ⏳ Coming soon |
| Background fetch jobs     | ✅ Done        |
| Idea categorization model | ✅ Done        |
| User bookmarks            | ✅ Done        |
| Category filtering        | ✅ Done        |
| Simple dashboard          | ⏳ In Progress |
| Authentication (Devise)   | ⏳ Planned     |
| Sentiment Analysis        | ⏳ Planned     |

---

## 🚀 Getting Started

### 1. Clone the Repo

```bash
git clone https://github.com/your-username/saas-hunter.git
cd saas-hunter
```
