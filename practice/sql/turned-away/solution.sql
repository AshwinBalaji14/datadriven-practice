SELECT DISTINCT client
FROM rate_limits
WHERE (blocked * 100.0) / (allowed + blocked) > 25;
