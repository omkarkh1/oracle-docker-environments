-- Connect as the new user
CONNECT basic_user/mypassword@//localhost:1521/ORCLPDB1;

-- Create a sample table
CREATE TABLE employees (
    id NUMBER PRIMARY KEY,
    name VARCHAR2(50),
    email VARCHAR2(50)
);

-- Insert some sample data
INSERT INTO employees (id, name, email) VALUES (1, 'John Doe', 'john.doe@example.com');
INSERT INTO employees (id, name, email) VALUES (2, 'Jane Smith', 'jane.smith@example.com');
COMMIT;