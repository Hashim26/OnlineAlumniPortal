
USE alumni_portal;

ALTER TABLE opportunities
ADD COLUMN location VARCHAR(120),
ADD COLUMN salary VARCHAR(80),
ADD COLUMN job_type VARCHAR(50),
ADD COLUMN skills TEXT,
ADD COLUMN qualification VARCHAR(150),
ADD COLUMN experience VARCHAR(80),
ADD COLUMN deadline DATE,
ADD COLUMN apply_url VARCHAR(500);


USE alumni_portal;

INSERT INTO opportunities
(company, position, description, location, salary, job_type,
 skills, qualification, experience, deadline, apply_url)
VALUES

('TCS', 'Graduate Trainee',
 'Work on software development and enterprise technology projects.',
 'Chennai', '3.5 LPA', 'Full-time',
 'Java, SQL, Problem Solving',
 'BCA, MCA, BSc or BE',
 'Fresher', '2027-01-31',
 'https://www.tcs.com/careers'),

('Infosys', 'Systems Engineer',
 'Develop and maintain enterprise applications.',
 'Bangalore', '3.6 LPA', 'Full-time',
 'Java, Python, SQL',
 'BCA, MCA, BE or BTech',
 'Fresher', '2027-02-15',
 'https://www.infosys.com/careers'),

('Wipro', 'Project Engineer',
 'Support software engineering and IT delivery projects.',
 'Chennai', '3.5 LPA', 'Full-time',
 'C, Java, SQL, Communication',
 'BCA, MCA, BE or BTech',
 'Fresher', '2027-02-20',
 'https://careers.wipro.com'),

('Zoho', 'Software Developer',
 'Build and maintain business software applications.',
 'Chennai', '4.5 LPA', 'Full-time',
 'Java, C++, Data Structures',
 'BCA, MCA or relevant degree',
 '0-1 Years', '2027-02-28',
 'https://www.zoho.com/careers'),

('Accenture', 'Associate Software Engineer',
 'Work with teams to develop and support technology solutions.',
 'Bangalore', '4.5 LPA', 'Full-time',
 'Java, SQL, Python',
 'BCA, MCA, BE or BTech',
 'Fresher', '2027-03-10',
 'https://www.accenture.com/careers'),

('HCLTech', 'Graduate Engineer Trainee',
 'Participate in software development and technical support.',
 'Chennai', '3.8 LPA', 'Full-time',
 'Java, SQL, Networking',
 'BCA, MCA or Engineering',
 'Fresher', '2027-03-15',
 'https://www.hcltech.com/careers'),

('IBM', 'Data Analyst Intern',
 'Assist with data analysis, reporting and visualization.',
 'Bangalore', '25,000/month', 'Internship',
 'Python, Excel, SQL, Power BI',
 'BCA, MCA, BSc or relevant degree',
 'Fresher', '2027-03-20',
 'https://www.ibm.com/careers'),

('Capgemini', 'Junior Java Developer',
 'Develop and test Java-based business applications.',
 'Mumbai', '4 LPA', 'Full-time',
 'Java, Spring Boot, MySQL',
 'BCA, MCA or Engineering',
 '0-1 Years', '2027-03-25',
 'https://www.capgemini.com/careers'),

('Freshworks', 'Software Engineer Intern',
 'Contribute to product development and software testing.',
 'Chennai', '30,000/month', 'Internship',
 'JavaScript, Java, SQL',
 'BCA, MCA or relevant degree',
 'Fresher', '2027-04-01',
 'https://www.freshworks.com/careers'),

('Cognizant', 'Programmer Analyst Trainee',
 'Work on application development and enterprise solutions.',
 'Chennai', '4 LPA', 'Full-time',
 'Java, Python, SQL',
 'BCA, MCA, BE or BTech',
 'Fresher', '2027-04-10',
 'https://careers.cognizant.com');

SELECT * FROM opportunities;
