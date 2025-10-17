-- Create a new user
CREATE USER basic_user IDENTIFIED BY mypassword;

-- Grant privileges to the new user
GRANT CONNECT, RESOURCE, DBA TO basic_user;