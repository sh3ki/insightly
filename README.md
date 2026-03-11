# Insightly

> A mobile analytics dashboard that surfaces business KPIs, trends, and actionable insights — all in one place.

---

## Overview

Insightly is a Flutter-based analytics dashboard app for tracking key business metrics. It provides real-time KPI summaries, revenue trend charts, goal tracking, and AI-style insight cards — giving users a 360° view of their data from a clean, modern mobile interface.

---

## Problem

Business data is scattered across tools — spreadsheets, BI platforms, CRMs, and ad dashboards. Decision-makers need a single mobile surface that aggregates the numbers that matter, visualises trends, and flags anomalies requiring attention.

---

## Solution

Insightly aggregates metrics into an intuitive dashboard with interactive charts, goal-progress tracking, and a curated insights feed. Users can review performance at a glance, drill into weekly/monthly reports, set measurable goals, and receive AI-generated insight cards that explain *why* numbers moved.

---

## Tech Stack

| Layer | Technology |
|---|---|
| Framework | Flutter 3 (Dart) |
| Charts | fl_chart ^0.68 |
| Localisation / Formatting | intl ^0.19 |
| Animations | flutter_staggered_animations ^1.1 |
| State management | Flutter built-in (StatelessWidget / StatefulWidget) |
| Platforms | Android · iOS · Web · macOS · Linux · Windows |

---

## Features

**Dashboard**
- KPI metric cards (revenue, users, conversion, session time, churn, NPS)
- Weekly revenue line chart with formatted axis labels
- Date-stamped greeting header

**Reports**
- Monthly revenue bar chart
- Traffic source breakdown (pie chart)
- Period-over-period comparison with trend indicators

**Goals**
- Measurable goals with progress bars and deadline tracking
- Status badges: On Track, At Risk, Completed

**Insights**
- Curated insight cards categorised as Positive, Warning, or Neutral
- Each insight links to the relevant metric with a short explanation

**Profile**
- User avatar (network image) with name and role
- Stats summary: reports generated, goals set, insights viewed
- App settings: notifications, dark mode, language, privacy

---

## Screens

| Screen | Description |
|---|---|
| Splash | Animated branded entry with logo |
| Dashboard | KPI metric grid + revenue chart |
| Reports | Bar & pie charts with period selector |
| Goals | Goal list with progress tracking |
| Insights | Insight card feed with category filter |
| Profile | User info, stats, and settings |

---

## Design

- **Palette**: Midnight Teal (`#0D7377`) primary, Warm Gold (`#FDCB6E`) secondary, Mint Green (`#00B894`) accent
- **Typography**: Rounded weight hierarchy (w900 → w500)
- **Cards**: Elevated white cards with subtle shadow on a cool-gray surface
- **Logo**: White-background rounded-corner icon used across splash, navigation, and footers

---

## Screenshots

_Splash · Dashboard · Reports · Goals · Insights · Profile_
