CREATE DATABASE evenementbde;
USE evenementbde;

CREATE TABLE BDE (
    idBde INT AUTO_INCREMENT PRIMARY KEY,
    nomBde VARCHAR(50) NOT NULL,
    prenomBde VARCHAR(50) NOT NULL,
    emailBde VARCHAR(100),
    roleBde VARCHAR(50),
    dateAdhesionBde DATE
);

CREATE TABLE evenement (
    idEvent INT AUTO_INCREMENT PRIMARY KEY,
    nomEvent VARCHAR(50) NOT NULL,
    descriptionEvent TEXT,
    dateEvent DATE,
    lieuEvent VARCHAR(50),
    budgetEvent FLOAT,
    idBdeEvent INT,
    FOREIGN KEY (idBdeEvent) REFERENCES BDE(idBde)
);

CREATE TABLE etudiant (
    idEtudiant INT AUTO_INCREMENT PRIMARY KEY,
    nomEtudiant VARCHAR(50) NOT NULL,
    prenomEtudiant VARCHAR(50) NOT NULL,
    emailEtudiant VARCHAR(100),
    statut VARCHAR(50),
    idEtudiantEvent INT,
    FOREIGN KEY (idEtudiantEvent) REFERENCES evenement(idEvent)
);

CREATE TABLE sponsor (
    idSponsor INT AUTO_INCREMENT PRIMARY KEY,
    nomSponsor VARCHAR(50) NOT NULL,
    prenomSponsor VARCHAR(50) NOT NULL,
    emailSponsor VARCHAR(100),
    numeroTelSponsor VARCHAR(50),
    idSponsorEvent INT,
    FOREIGN KEY (idSponsorEvent) REFERENCES evenement(idEvent)
    );

INSERT INTO BDE (nomBde, prenomBde, emailBde, roleBde, dateAdhesionBde) VALUES
('Elz','Adnan','adnan.elz@bde.com','Président','2023-01-01'),
('Oghlan','Mohammed','mohammed.oghlan@bde.com','Vice-président','2023-01-05'),
('Hamza','Sami','sami.hamza@bde.com','Trésorier','2023-01-10'),
('Omala','Ayman','ayman.omala@bde.com','Secrétaire','2023-01-15'),
('Bahou','Abdelah','abdelah.bahou@bde.com','Communication','2023-01-20'),
('Karouich','Lina','lina.karouich@bde.com','Logistique','2023-01-25'),
('Galma','Samad','samad.galma@bde.com','Événementiel','2023-02-01'),
('Malik','Aicha','aicha.malik@bde.com','Communication adj.','2023-02-05'),
('Lois','Fadwa','fadwa.lois@bde.com','Partenariats','2023-02-10'),
('Dalama','Jawhar','jawhar.dalami@bde.com','Graphiste','2023-02-15'),
('Rahmani','Yanis','yanis.rahmani@bde.com','Support','2023-02-20'),
('Moubarak','Khaled','khaled.moubarak@bde.com','Matériel','2023-02-22'),
('Elhaz','Tarek','tarek.elhaz@bde.com','Sécurité','2023-02-25'),
('Benomar','Rayan','rayan.benomar@bde.com','Chef équipe','2023-03-01'),
('Saroui','Nassim','nassim.saroui@bde.com','Assistant logistique','2023-03-05'),
('Lahmidi','Selma','selma.lahmidi@bde.com','Coordination','2023-03-10'),
('Ghazali','Imran','imran.ghazali@bde.com','Sonorisation','2023-03-12'),
('Mansouri','Dounia','dounia.mansouri@bde.com','Photographe','2023-03-15'),
('Choukri','Meryem','meryem.choukri@bde.com','Animation','2023-03-20'),
('Belhaj','Youssef','youssef.belhaj@bde.com','Gestion matériel','2023-03-25');




INSERT INTO evenement (nomEvent, descriptionEvent, dateEvent, lieuEvent, budgetEvent, idBdeEvent) VALUES
('Soirée 1','Événement organisé','2024-01-10','Salle A',500,1),
('Soirée 2','Événement organisé','2024-01-15','Salle B',600,2),
('Soirée 3','Événement organisé','2024-01-20','Salle C',700,3),
('Soirée 4','Événement organisé','2024-01-25','Salle D',800,4),
('Soirée 5','Événement organisé','2024-02-01','Salle E',900,5),
('Soirée 6','Événement organisé','2024-02-05','Salle F',1000,6),
('Soirée 7','Événement organisé','2024-02-10','Salle G',1100,7),
('Soirée 8','Événement organisé','2024-02-15','Salle H',1200,8),
('Soirée 9','Événement organisé','2024-02-20','Salle I',1300,9),
('Soirée 10','Événement organisé','2024-02-25','Salle J',1400,10),
('Soirée 11','Événement organisé','2024-03-01','Salle K',1500,11),
('Soirée 12','Événement organisé','2024-03-05','Salle L',1600,12),
('Soirée 13','Événement organisé','2024-03-10','Salle M',1700,13),
('Soirée 14','Événement organisé','2024-03-15','Salle N',1800,14),
('Soirée 15','Événement organisé','2024-03-20','Salle O',1900,15),
('Soirée 16','Événement organisé','2024-03-25','Salle P',2000,16),
('Soirée 17','Événement organisé','2024-04-01','Salle Q',2100,17),
('Soirée 18','Événement organisé','2024-04-05','Salle R',2200,18),
('Soirée 19','Événement organisé','2024-04-10','Salle S',2300,19),
('Soirée 20','Événement organisé','2024-04-15','Salle T',2400,20);


INSERT INTO sponsor (nomSponsor, prenomSponsor, emailSponsor, numeroTelSponsor, idSponsorEvent) VALUES
('Masson','Paul','paul.masson@sponsor.com','0611223344',1),
('Carre','Julie','julie.carre@sponsor.com','0678123498',2),
('Pires','Hugo','hugo.pires@sponsor.com','0659784210',3),
('Blanc','Emma','emma.blanc@sponsor.com','0621458796',4),
('Gomez','Louis','louis.gomez@sponsor.com','0698745123',5),
('Martinez','Clara','clara.martinez@sponsor.com','0674521896',6),
('Renard','Leo','leo.renard@sponsor.com','0669874521',7),
('Meunier','Sarah','sarah.meunier@sponsor.com','0645789632',8),
('Baron','Tom','tom.baron@sponsor.com','0612345987',9),
('Henry','Mila','mila.henry@sponsor.com','0625478963',10),
('Leclerc','Eden','eden.leclerc@sponsor.com','0654789631',11),
('Gillet','Lina','lina.gillet@sponsor.com','0696325874',12),
('Poulain','Noah','noah.poulain@sponsor.com','0678541236',13);

INSERT INTO etudiant (nomEtudiant, prenomEtudiant, emailEtudiant, statut, idEtudiantEvent) VALUES
('Rahmani','Yanis','yanis.rahmani@etu.com','Actif',1),
('Moubarak','Khaled','khaled.moubarak@etu.com','Actif',2),
('Elhaz','Tarek','tarek.elhaz@etu.com','Actif',3),
('Benomar','Rayan','rayan.benomar@etu.com','Passif',4),
('Saroui','Nassim','nassim.saroui@etu.com','Actif',5),
('Lahmidi','Selma','selma.lahmidi@etu.com','Actif',6),
('Ghazali','Imran','imran.ghazali@etu.com','Actif',7),
('Mansouri','Dounia','dounia.mansouri@etu.com','Passif',8),
('Choukri','Meryem','meryem.choukri@etu.com','Actif',9),
('Belhaj','Youssef','youssef.belhaj@etu.com','Actif',10);
