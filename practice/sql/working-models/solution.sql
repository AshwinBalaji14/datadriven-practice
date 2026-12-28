SELECT
    COUNT(DISTINCT mdl_name) AS high_accuracy_deployed_models
FROM ml_models
WHERE lower(status) = 'deployed'
  AND accuracy >= 0.9;
