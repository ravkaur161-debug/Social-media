-- Sample Data

INSERT INTO Users VALUES (1,'john_doe','John Doe','john@example.com',SYSDATE);
INSERT INTO Users VALUES (2,'jane_smith','Jane Smith','jane@example.com',SYSDATE);
INSERT INTO Users VALUES (3,'alex99','Alex Ray','alex@example.com',SYSDATE);

INSERT INTO Posts VALUES (101,1,'Hello World!',SYSDATE);
INSERT INTO Posts VALUES (102,2,'Good Morning!',SYSDATE);

INSERT INTO Comments VALUES (201,101,2,'Nice post!',SYSDATE);
INSERT INTO Comments VALUES (202,102,1,'Good morning to you too!',SYSDATE);

INSERT INTO Likes VALUES (301,101,2,SYSDATE);
INSERT INTO Likes VALUES (302,101,3,SYSDATE);

INSERT INTO Followers VALUES (2,1);
INSERT INTO Followers VALUES (3,1);

INSERT INTO Hashtags VALUES (1,'#morning');
INSERT INTO Hashtags VALUES (2,'#hello');

INSERT INTO Post_Hashtags VALUES (101,2);
INSERT INTO Post_Hashtags VALUES (102,1);
