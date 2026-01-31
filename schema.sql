CREATE TABLE survey_responses (
    response_id INT,
    gender VARCHAR(10),
    q1 VARCHAR(10),
    q2_option1 VARCHAR(10),
    q2_option2 VARCHAR(10),
    q2_option3 VARCHAR(10),
    q3_option1 VARCHAR(10),
    q3_option2 VARCHAR(10),
    q3_option3 VARCHAR(10)
    -- simplified for demonstration
);

CREATE TABLE question_mapping (
    field_name VARCHAR(50),
    question_label VARCHAR(200),
    option_value VARCHAR(50)
);
