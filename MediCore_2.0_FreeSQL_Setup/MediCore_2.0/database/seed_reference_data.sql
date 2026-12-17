-- Optional starter lab-test catalog. Run after schema.sql.
INSERT INTO LAB_TEST(test_name, description, cost) VALUES ('Complete Blood Count (CBC)', 'Basic blood cell analysis', 450);
INSERT INTO LAB_TEST(test_name, description, cost) VALUES ('Blood Glucose', 'Blood sugar test', 150);
INSERT INTO LAB_TEST(test_name, description, cost) VALUES ('Lipid Profile', 'Cholesterol and triglycerides', 700);
INSERT INTO LAB_TEST(test_name, description, cost) VALUES ('Liver Function Test', 'Liver enzyme and protein panel', 850);
INSERT INTO LAB_TEST(test_name, description, cost) VALUES ('Kidney Function Test', 'Renal function panel', 750);
COMMIT;
