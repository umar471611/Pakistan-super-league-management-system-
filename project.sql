create database project;
use  project;
/*Create queries*/
Create table Users (
    User_id Int Primary Key,
    User_Name Varchar(100),
    Email Varchar(255),
    Password Varchar(255),
    Role Varchar(50)
);
Create table Teams (
    Team_id Int Primary Key,
    Name Varchar(100),
    Color Varchar(50),
    Logo Varchar(255),
    Coach Varchar(100),
    Founded_year int,
    captain_id int
    
);
Create table Player (
    Player_id Int Primary Key,
    Player_name Varchar(100),
    Nationality Varchar(50),
    DOB Date,
    Bowling_style Varchar(50),
    Batting_style Varchar(50),
    Role Varchar(50),
    Team_id int,
     foreign key (Team_id) References Teams(Team_id)
);
Create table  Stadiums (
    Stadium_id Int Primary Key,
    Location Varchar(100),
    Capacity int,
    Stadium_Name Varchar(100),
    Home_team_id int,
     foreign key (Home_team_id) References Teams(Team_id)
);
Create table  Matches (
    Matches_id Int Primary Key,
    Match_type Varchar(50),
    Result Varchar(100),
    Status Varchar(50),
    Date DATE,
    Time TIME,
    Stadium_id int,
    Team1_id int,
    Team2_id int,
     foreign key (Stadium_id) References Stadiums(Stadium_id),
   foreign key (Team1_id) References Teams(Team_id),
     foreign key (Team2_id) References Teams(Team_id)
);
Create table  Match_details (
    Match_detail_id Int Primary Key,
    Runs_scored int,
    Balls_faced int,
    Overs_bowled Decimal(5,2),
    Wickets_taken int,
    Catches int,
    Match_result Varchar(100),
    Player_id int,
    Matches_id int,
    foreign key (Player_id) References Player(Player_id),
    foreign key (Matches_id) References Matches(Matches_id)
);
Create table Player_stats (
    Player_id int primary key,
    Matches int,
    Runs int,
    Strike_rate Decimal(5,2),
    Economy Decimal(5,2),
    Balls_faced int,
    Wickets int,
    Average Decimal(5,2),
     foreign key (Player_id) References Player(Player_id)
);
Create table  Sponsorship (
    Sponser_id Int Primary Key,
    Start_date DATE,
    End_date DATE,
    Amount Decimal(10,2),
    Name Varchar(100),
    Logo Varchar(255),
    Sponcer_type Varchar(100)
);
Create table  Match_sponsorship (
    Matches_id Int,
    Sponser_id Int,
    Primary Key (Matches_id, Sponser_id),
     foreign key (Matches_id) References Matches(Matches_id),
    foreign key(Sponser_id) References Sponsorship(Sponser_id)
);
Create table  Tickets_sale (
    Ticket_id Int Primary Key,
    Price Decimal(10,2),
    Quantity_sold int,
    Ticket_type Varchar(50),
    Sales_date DATE,
    Stadium_id int,
    Matches_id int,
    foreign key (Stadium_id) References Stadiums(Stadium_id),
    foreign key(Matches_id) References Matches(Matches_id)
);
/*alter theory*/
Alter table Teams
ADD CONSTRAINT fk_captain foreign key (captain_id) references Player(Player_id);
/*Insertion in tables*/
INSERT INTO Users  VALUES
(1, 'John Doe', 'john@example.com', 'password123', 'Admin'),
(2, 'Jane Smith', 'jane@example.com', 'securepass', 'User');

INSERT INTO Teams  VALUES
(1, 'Karachhi', 'Blue', 'kings.png', 'waseem akram', 2015, NULL),
(2, 'Islamabad', 'Red', 'united.png', 'Mike hessun', 2015, NULL);
INSERT INTO Teams  VALUES
(3, 'Lahore', 'green', 'qalandars.png', 'akif javed', 2015, NULL),
(4, 'quetta', 'purple', 'gladiators.png', 'sarfraz ahmed', 2015, NULL);
/*Update queury*/
UPDATE Teams SET captain_id = 56 WHERE Team_id = 1;
UPDATE Teams SET captain_id = 78 WHERE Team_id = 3;
UPDATE Teams SET captain_id = 10 WHERE Team_id = 4;
UPDATE Teams SET captain_id = 12 WHERE Team_id = 2;
INSERT INTO Player  VALUES
(56, 'Babar azam', 'pakistan', '1990-03-01', 'orthodox', 'Right-hand Bat', 'Captain', 1),
(78, 'Shaheen afridi', 'pakistan', '1996-11-15', 'fast Pace', 'left-hand Bat', 'Captain', 3),
(10, 'Steve Smith', 'Australian', '1989-06-02', 'Leg Spin', 'Right-hand Bat', 'Captain', 4),
(12, 'shadab khan', 'pakistan', '1988-11-05', 'leg spin', 'Right-hand Bat', 'Captain', 2);

INSERT INTO Stadiums VALUES 
(1, 'Karachi', 34000, 'National Stadium', 1),
(2, 'Lahore', 27000, 'Gaddafi Stadium', 2),
(3, 'Multan', 25000, 'Multan Cricket Stadium', 3),
(4, 'Rawalpindi', 15000, 'Rawalpindi Cricket Stadium', 4);
INSERT INTO Matches VALUES 
(1, 'T20', 'Team 1 won', 'Completed', '2025-02-01', '19:00:00', 1, 1, 2),
(2, 'T20', 'Team 3 won', 'Completed', '2025-02-02', '19:00:00', 2, 3, 4);
INSERT INTO Match_details VALUES 
(1, 50, 30, 0.0, 0, 1, 'Win',null,1),
(2, 70, 40, 0.0, 0, 2, 'Win', null, 2);
UPDATE  Match_details SET player_id = 56 WHERE matches_id = 1;
UPDATE  Match_details SET player_id = 12 WHERE matches_id = 2;
INSERT INTO Player_stats VALUES 
(56, 10, 500, 135.50, 6.5, 300, 15, 45.5),
(78, 12, 650, 140.20, 7.0, 350, 18, 50.5);

INSERT INTO Sponsorship VALUES 
(1, '2025-01-15', '2025-03-10', 500000.00, 'Pepsi', 'pepsi_logo.png', 'Beverage'),
(2, '2025-01-18', '2025-03-15', 600000.00, 'HBL', 'hbl_logo.png', 'Banking');
INSERT INTO Match_sponsorship VALUES 
(1, 1),
(2, 2);
INSERT INTO Tickets_sale VALUES 
(1, 1500.00, 10000, 'VIP', '2025-01-28', 1, 1),
(2, 1000.00, 8000, 'General', '2025-01-29', 2, 2);

/*alter queries*/
ALTER TABLE users
ADD COLUMN age INT;

UPDATE users  
SET age = 28  
WHERE user_id = 1;

ALTER TABLE users
MODIFY COLUMN user_id int NOT NULL;

ALTER TABLE users
CHANGE COLUMN age user_age INT;

DELETE FROM Player
WHERE player_id = 10;
/*SElect queries with where clause*/
SELECT * FROM Player_stats
WHERE runs > 1000 AND wickets < 50;

SELECT* FROM player
WHERE player_name = 'Babar azam';

SELECT player_name FROM Player
WHERE role = 'captain';
/*order query*/
SELECT * FROM Player
ORDER BY player_id ASC;

/*Join query*/
SELECT p.player_name, ps.Runs, ps.wickets, ps.average
FROM player_stats ps
JOIN player p ON  ps.player_id = p.player_id
WHERE p.Team_id = 1; 

SELECT m.match_type, s.Name, s.sponcer_type, s.amount
FROM match_sponsorship ms
JOIN matches m ON ms.matches_id = m.matches_id
JOIN sponsorship s ON ms.sponser_id = s.sponser_id
WHERE m.matches_id = 1; 

/* left Join query*/
SELECT p.player_name, t.name
FROM player p
LEFT JOIN teams t ON p.team_id = t.team_id;

/*right Join query*/
SELECT p.player_name, t.name
FROM player p
RIGHT JOIN teams t ON p.team_id = t.team_id;

/*inner Join query*/
SELECT p.player_name, t.name
FROM player p
INNER JOIN teams t ON p.team_id = t.team_id;

/*Like query with group by*/
SELECT Team1_id, COUNT(*) AS wins
FROM matches
WHERE result LIKE 'team 1 won'
GROUP BY team1_id
ORDER BY wins DESC;

/*Not Like query*/
SELECT player_name
FROM player
WHERE player_name NOT LIKE 'S%';

/*nested query*/
SELECT player_name FROM player 
WHERE team_id = (SELECT team1_id FROM matches 
WHERE match_type = 'T20' AND Date = '2025-02-01');

/*using in*/
SELECT player_name FROM player
WHERE team_id IN (SELECT team2_id FROM matches 
WHERE team1_id = 1);

/*Exist using*/
SELECT player_name
FROM player P
WHERE EXISTS (SELECT 1 FROM match_details md
WHERE md.player_id = p.player_id);

/*using not in*/
SELECT player_name FROM player
WHERE player_id NOT IN (SELECT DISTINCT player_id
FROM match_details);

SELECT player_name FROM player 
WHERE player_id IN(SELECT player_id FROM player_stats
WHERE runs > (SELECT runs FROM player_stats 
WHERE player_id = 56));

/*Corelated queries*/
SELECT t.Name FROM Teams t
WHERE EXISTS (SELECT 1 FROM player p JOIN player_stats ps ON p.player_id = ps.player_id
WHERE ps.runs > (SELECT ps2.runs FROM player_stats ps2
WHERE ps2.player_id = 10)AND p.team_id = t.team_id);

SELECT p.player_name
FROM player p join player_stats ps on p.player_id=ps.player_id
WHERE ps.runs > (SELECT ps.runs FROM player_stats ps
WHERE ps.player_id = 56 );

SELECT p.player_name,ps.runs,ps.matches,p.player_id FROM player p join player_stats ps
WHERE ps.runs > (SELECT md.runs_scored FROM match_details md
WHERE md.matches_id = 1 AND p.player_id = Ps.player_id);

/*Aggregate functions*/
SELECT t.Name AS team_name, COUNT(p.player_id) AS number_of_players
FROM teams t JOIN player p ON t.team_id = p.team_id
GROUP BY t.Name;

SELECT p.player_name, AVG(md.runs_scored) AS average_Runs,MAX(md.runs_scored) as max,
MIN(md.runs_scored) as min FROM player p JOIN match_details MD ON p.player_id = md.player_id
GROUP BY p.player_name;

