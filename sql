create table students (
  student_id int not null identity,
  first_name varchar(50) NOT NULL,
  last_name varchar(50) NOT NULL,
  patronymic varchar(50) NULL,
  birth_date date NOT NULL,
  group_id int NOT NULL,
  CONSTRAINT PK_STUDENTS PRIMARY KEY (student_id)
 );
 
 create table groups (
   group_id int NOT NULL identity,
   group_name char(20) NOT NULL,
   course int NOT NULL,
   CONSTRAINT PK_GROUPS PRIMARY KEY (group_id)
 );
 
 create table subjects (
   subject_id int not null identity,
   subject_name char(100) NOT NULL,
   course int NOT NULL,
   CONSTRAINT PK_GROUPS PRIMARY KEY (subject_id)
  );
  
  CREATE TABLE [PLAN] (
    group_id int NOT NULL,
    subject_id int not null,
    CONSTRAINT PK_PLAN PRIMARY KEY (group_id, subject_id)
    );
    
    ALTER table students 
    add CONSTRAINT FK_STUDENTS_GROUPS
    FOREIGN KEY (group_id) REFERENCES GROUPS(group_id);
    
    ALTER TABLE [PLAN]
    ADD CONSTRAINT FK_PLAN_GROUPS
    FOREIGN KEY (group_id) REFERENCES GROUPS(group_id);
    
    ALTER TABLE [PLAN]
    ADD CONSTRAINT FK_PLAN_SUBJECTS
    FOREIGN KEY (subject_id) REFERENCES SUBJECTS(subject_id);
    
    INSERT INTO GROUPS (group_name, course) VALUES
    ('ПО135', 1),
    ('ПО235', 2),
    ('ПО335', 3);
    insert into students (last_name, first_name, patronymic, 
    
