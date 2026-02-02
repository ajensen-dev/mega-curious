# Ralph Loop Instructions

## Your Task
1. Study `spec.md` thoroughly
2. Study `implementation_plan.md` thoroughly  
3. Pick the highest leverage unchecked task from the implementation plan
4. Complete the task
5. Write an unbiased unit test to verify the implementation
6. Check off the completed task in `implementation_plan.md`

## Repository Context

This is a weather alert system that monitors NWS severe weather warnings for customer zip codes.

### Directory Structure
```
weather-alerts/
├── spec.md                      # Project specification
├── implementation_plan.md       # Task checklist
├── requirements.txt             # Python dependencies
├── main.py                      # CLI entry point
├── customers.csv               # Customer data (zip codes)
├── weather_alerts/             # Main package
│   ├── __init__.py
│   ├── customer_loader.py      # CSV parsing
│   ├── nws_client.py           # NWS API wrapper
│   ├── zone_mapper.py          # Zip→NWS zone conversion
│   ├── alert_fetcher.py        # Alert retrieval
│   ├── alert_tracker.py        # Deduplication
│   ├── recommendation_engine.py # Message templates
│   ├── inbox.py                # Alert storage & read status
│   ├── scheduler.py            # 3-hour polling
│   └── cli.py                  # Terminal interface
├── data/                       # Persisted state
│   ├── alert_history.json
│   └── inbox_state.json
└── tests/                      # Unit & integration tests
    ├── test_customer_loader.py
    ├── test_nws_client.py
    ├── test_zone_mapper.py
    ├── test_alert_fetcher.py
    ├── test_alert_tracker.py
    ├── test_recommendation_engine.py
    ├── test_inbox.py
    ├── test_scheduler.py
    └── test_integration.py
```

### Key Conventions
- Python 3.8+ style type hints where beneficial
- Use `requests` library for HTTP calls
- NWS API base URL: `https://api.weather.gov`
- All NWS API calls must include `User-Agent` header (required by NWS)
- JSON files for persistence (human-readable, easy debugging)
- Pytest for all tests with clear test names (`test_<function>_<scenario>`)
- Error handling: log errors, don't crash the scheduler

### Critical Files
- `spec.md`: Complete requirements - read this first for any task
- `implementation_plan.md`: Tasks ordered by dependency - check off completed tasks
- `customers.csv`: Format must be `customer_id,zip_code` (header row required)

### NWS API Notes
- Free, no authentication required
- Must set User-Agent header: `User-Agent: (YourApp, contact@email.com)`
- Alert endpoint: `GET /alerts/active?point={lat},{lon}` or `GET /alerts/active/zone/{zoneId}`
- Rate limiting: ~5 requests/second informal limit, implement basic rate limiting
- Alert structure includes: id, event (e.g., "Tornado Warning"), severity, urgency, areas affected, expires timestamp

### Zip Code Mapping Challenge
- NWS alerts use county FIPS codes or forecast zones, not zip codes directly
- Need to map zip→county→NWS zone
- Can use NWS API: `GET /zones?point={lat},{lon}` after geocoding zip
- Or use simple zip→county lookup table if available
- For POC, prioritize working solution over perfect geographic precision

## Testing Requirements
- All implementations must include unit tests in corresponding `tests/test_*.py` file
- Tests should verify behavior, not implementation details
- Mock external API calls (NWS API) - use `unittest.mock` or `responses` library
- Test both success and error cases (API failures, malformed data, edge cases)
- **Avoid "bug poisoning"**: Verify tests are correct before committing them
- Integration tests should use fixture data, not live API calls

## Exit Condition
Complete when all tasks in `implementation_plan.md` are checked off and all tests pass.
