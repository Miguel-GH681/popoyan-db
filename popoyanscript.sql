CREATE DATABASE popoyandb;

--DROP TABLE PLANT;
CREATE TABLE plant(
	id_plant SERIAL PRIMARY KEY,
	name VARCHAR(200) NOT NULL,
	taxonomy_class VARCHAR(200) NOT NULL,
	genus VARCHAR(200) NOT NULL,
	taxonomy_order VARCHAR(200) NOT NULL,
	family VARCHAR(200) NOT NULL,
	phylum VARCHAR(200) NOT NULL,
	kingdom VARCHAR(200) NOT NULL,
	description TEXT,
	image TEXT,
	access_token text NOT NULL
);

--DROP TABLE CHAT
CREATE TABLE chat(
	id_chat SERIAL PRIMARY KEY,
	title VARCHAR(50) NOT NULL
);

--DROP TABLE MESSAGE
CREATE TABLE message(
	id_message SERIAL PRIMARY KEY,
	chat_role VARCHAR(30) NOT NULL,
	content TEXT NOT NULL,
	id_chat INT NOT NULL,
	
	CONSTRAINT fk_message_chat FOREIGN KEY(id_chat)
	REFERENCES chat(id_chat)
);

CREATE OR REPLACE FUNCTION get_families()
RETURNS TABLE(family VARCHAR, image TEXT)
LANGUAGE sql
AS $$
	SELECT DISTINCT ON (family) family, image
	FROM plant
	ORDER BY family;
$$

SELECT * FROM Plant;
SELECT * FROM Chat;
SELECT * FROM Message;
SELECT * FROM get_families();

