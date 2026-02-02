# Weather Alert System Specification

## Overview
A local proof-of-concept system that polls NWS weather data every 3 hours, identifies severe weather alerts for customer zip codes, and generates human-readable message campaign recommendations.

## Core Requirements
1. **Data Ingestion**: Read customer zip codes from CSV file (`customers.csv`)
2. **Weather Polling**: Query NWS API every 3 hours for active alerts in customer areas
3. **Alert Detection**: Identify all NWS warnings/watches affecting customer zip codes
4. **Recommendation Generation**: Create human-readable message suggestions for affected customers
5. **Notification Inbox**: Track which alerts have been "read" by user, display unread count
6. **Local Execution**: Run as a standalone process on local device (no cloud infrastructure)

## Technical Constraints
- Use NWS API (weather.gov) - free, no API key required
- CSV format for customer data: minimum columns `customer_id,zip_code`
- Python implementation (good library support for NWS API)
- Simple file-based persistence for alert read/unread status
- Run via cron job or simple scheduler (every 3 hours)
- Terminal-based interface for viewing alerts (no web UI required)

## Success Criteria
- Successfully queries NWS API for multiple zip codes
- Correctly identifies active severe weather alerts
- Generates contextual message recommendations (transportation/travel/operations impact)
- Maintains read/unread status across runs
- Runs reliably on 3-hour schedule without manual intervention
- Provides clear CLI output showing: unread count, affected customers, recommended actions
- All core functionality covered by unit tests

## Non-Goals
- Real-time push notifications to customers (just recommendations)
- Web dashboard or GUI
- Historical weather data analysis
- Integration with actual messaging platforms
- Multi-user support or authentication
- Database infrastructure (files are fine for POC)
- Geographic boundary precision (zip code level is sufficient)
