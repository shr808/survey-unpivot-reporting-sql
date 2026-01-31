CREATE VIEW survey_answer_summary AS
WITH unpivoted_answers AS (
    SELECT
        response_id,
        field_name,
        field_value
    FROM survey_responses
    UNPIVOT (
        field_value FOR field_name IN (
            gender,
            q1,
            q2_option1, q2_option2, q2_option3,
            q3_option1, q3_option2, q3_option3
        )
    ) u
)
SELECT
    qm.question_label,
    qm.option_value AS answer_option,
    COUNT(*) AS answer_count
FROM unpivoted_answers ua
JOIN question_mapping qm
    ON qm.field_name = ua.field_name
   AND qm.option_value = ua.field_value
GROUP BY
    qm.question_label,
    qm.option_value
ORDER BY
    qm.question_label;
