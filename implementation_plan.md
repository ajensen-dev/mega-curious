# Implementation Plan

## Phase 1: Foundation
- [ ] Project structure and dependencies
- [ ] Customer data model and CSV loader
- [ ] NWS API client with rate limiting

## Phase 2: Core Alert Logic
- [ ] Zip code to NWS zone mapping
- [ ] Alert fetching and parsing
- [ ] Alert deduplication and tracking

## Phase 3: Recommendations & Persistence
- [ ] Message recommendation generator
- [ ] Read/unread status tracking
- [ ] Alert inbox storage and retrieval

## Phase 4: Scheduler & CLI
- [ ] 3-hour polling scheduler
- [ ] CLI interface for viewing alerts
- [ ] Integration tests

---

## Task Details

### Task 1: Project structure and dependencies
**Goal**: Initialize Python project with proper structure and install necessary libraries
**Files**: 
- `requirements.txt` (requests, schedule, pytest)
- `weather_alerts/` directory structure
- `README.md` with setup instructions
**Dependencies**: None

### Task 2: Customer data model and CSV loader
**Goal**: Load and validate customer data from CSV file
**Files**: 
- `weather_alerts/customer_loader.py`
- `tests/test_customer_loader.py`
- Sample `customers.csv` with test data
**Dependencies**: Task 1

### Task 3: NWS API client with rate limiting
**Goal**: Create robust HTTP client for NWS API with error handling and rate limiting
**Files**: 
- `weather_alerts/nws_client.py`
- `tests/test_nws_client.py`
**Dependencies**: Task 1
**Notes**: NWS requires User-Agent header, has informal rate limits (~5 requests/second)

### Task 4: Zip code to NWS zone mapping
**Goal**: Convert zip codes to NWS alert zones (county-based system)
**Files**: 
- `weather_alerts/zone_mapper.py`
- `tests/test_zone_mapper.py`
**Dependencies**: Task 3
**Notes**: NWS alerts use county FIPS codes or zone IDs, need to map zip→county

### Task 5: Alert fetching and parsing
**Goal**: Fetch active alerts for given zones and parse into structured format
**Files**: 
- `weather_alerts/alert_fetcher.py`
- `tests/test_alert_fetcher.py`
**Dependencies**: Task 3, Task 4
**Notes**: Parse alert severity, event type, affected areas, expiration time

### Task 6: Alert deduplication and tracking
**Goal**: Track which alerts have been seen before to avoid duplicates
**Files**: 
- `weather_alerts/alert_tracker.py`
- `tests/test_alert_tracker.py`
- `data/alert_history.json` (persisted state)
**Dependencies**: Task 5
**Notes**: Use alert ID from NWS API as unique identifier

### Task 7: Message recommendation generator
**Goal**: Generate human-readable message recommendations based on alert type and severity
**Files**: 
- `weather_alerts/recommendation_engine.py`
- `tests/test_recommendation_engine.py`
**Dependencies**: Task 5
**Notes**: Different templates for tornado warnings vs winter storms, focus on transportation/operations impact

### Task 8: Read/unread status tracking
**Goal**: Mark alerts as read/unread and persist this state
**Files**: 
- `weather_alerts/inbox.py`
- `tests/test_inbox.py`
- `data/inbox_state.json` (persisted state)
**Dependencies**: Task 6
**Notes**: Each alert gets read timestamp when marked read

### Task 9: Alert inbox storage and retrieval
**Goal**: Store alerts with customer context and provide retrieval methods
**Files**: 
- Updates to `weather_alerts/inbox.py`
- Additional tests in `tests/test_inbox.py`
**Dependencies**: Task 8
**Notes**: Group alerts by customer, sort by severity and time

### Task 10: 3-hour polling scheduler
**Goal**: Implement scheduler that runs alert check every 3 hours
**Files**: 
- `weather_alerts/scheduler.py`
- `tests/test_scheduler.py`
**Dependencies**: Tasks 2-9
**Notes**: Use `schedule` library, run in background, log activity

### Task 11: CLI interface for viewing alerts
**Goal**: Terminal interface showing unread count, alert details, mark-as-read functionality
**Files**: 
- `weather_alerts/cli.py`
- `main.py` (entry point)
**Dependencies**: Task 9, Task 10
**Notes**: Commands: list, view, mark-read, run-once, start-scheduler

### Task 12: Integration tests
**Goal**: End-to-end tests covering full workflow from CSV→alerts→inbox
**Files**: 
- `tests/test_integration.py`
**Dependencies**: All previous tasks
**Notes**: Mock NWS API responses, verify complete flow works correctly
