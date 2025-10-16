-- Script pour diversifier les noms de famille des étudiants
-- Pour que chaque nom apparaisse au maximum 2 fois

BEGIN;

-- Liste étendue de noms de famille marocains
CREATE TEMPORARY TABLE IF NOT EXISTS moroccan_lastnames (
    id SERIAL PRIMARY KEY,
    lastname VARCHAR(100) UNIQUE NOT NULL,
    used_count INTEGER DEFAULT 0
);

-- Insérer une large variété de noms de famille marocains
INSERT INTO moroccan_lastnames (lastname) VALUES
-- Noms commençant par A
('Alami'), ('Amrani'), ('Azzouzi'), ('Amzil'), ('Aouad'), ('Alaoui'), ('Asmae'), ('Abid'), ('Aatiki'), ('Azhari'),
('Ahriz'), ('Ait'), ('Akram'), ('Andaloussi'), ('Aissaoui'), ('Atmani'), ('Aziz'), ('Amine'), ('Adnane'), ('Ayoub'),
-- Noms commençant par B
('Benjelloun'), ('Berrada'), ('Bennis'), ('Bouzid'), ('Bekkali'), ('Belhaj'), ('Bennani'), ('Bouchikhi'), ('Bouazza'), ('Bakri'),
('Bouhali'), ('Bensouda'), ('Belkhadir'), ('Boudlal'), ('Boutaleb'), ('Badre'), ('Benchekroun'), ('Belfkih'), ('Belkhayat'), ('Benabdallah'),
-- Noms commençant par C
('Chaoui'), ('Chraibi'), ('Chamsi'), ('Cherkaoui'), ('Chafik'), ('Chakir'), ('Chokairi'), ('Chadli'), ('Chihab'), ('Charaf'),
-- Noms commençant par D
('Drissi'), ('Daoudi'), ('Driouch'), ('Douiri'), ('Dahbi'), ('Demnati'), ('Dendane'), ('Diouri'), ('Derkaoui'), ('Dadsi'),
-- Noms commençant par E
('El Amrani'), ('El Fassi'), ('El Idrissi'), ('El Alaoui'), ('El Ouazzani'), ('El Kadiri'), ('El Mernissi'), ('El Yazidi'), ('El Maroufi'), ('El Khatib'),
('El Hajjami'), ('El Ferdaous'), ('El Mansouri'), ('El Harrak'), ('El Berkani'), ('El Moussaoui'), ('El Andaloussi'), ('El Mahjoubi'), ('El Guerrouj'), ('El Bouhali'),
-- Noms commençant par F
('Fassi'), ('Filali'), ('Fathi'), ('Fennane'), ('Farih'), ('Farouk'), ('Ferdaous'), ('Fehmi'), ('Fikri'), ('Fouad'),
-- Noms commençant par G
('Guessous'), ('Ghazi'), ('Ghazali'), ('Guerraoui'), ('Ghallab'), ('Gharnati'), ('Gueddari'), ('Ghannam'), ('Ghaouti'), ('Gmira'),
-- Noms commençant par H
('Hammoudi'), ('Hakim'), ('Hassani'), ('Hilali'), ('Harakat'), ('Hafid'), ('Hachimi'), ('Hamdouni'), ('Hajjaj'), ('Hamza'),
('Haloui'), ('Harizi'), ('Haouari'), ('Haddad'), ('Hamdane'), ('Hamidi'), ('Hanafi'), ('Harraz'), ('Hatim'), ('Hayani'),
-- Noms commençant par I
('Idrissi'), ('Ibrahimi'), ('Ismaili'), ('Imrani'), ('Ittou'), ('Ihsane'), ('Idriss'), ('Imane'), ('Ilham'), ('Ikram'),
-- Noms commençant par J
('Jaouhari'), ('Jamali'), ('Jilali'), ('Jabrane'), ('Jaafari'), ('Jalal'), ('Jamil'), ('Jawad'), ('Jermouni'), ('Jouhri'),
-- Noms commençant par K
('Kadiri'), ('Kettani'), ('Khaldi'), ('Kabbaj'), ('Karimi'), ('Karam'), ('Karim'), ('Khaled'), ('Khalil'), ('Khoury'),
('Khattabi'), ('Khalfi'), ('Khenifra'), ('Khomsi'), ('Koraichi'), ('Ksikes'), ('Kaddouri'), ('Kandoussi'), ('Kaoutar'), ('Kenza'),
-- Noms commençant par L
('Lahlou'), ('Lamrani'), ('Lazrak'), ('Laaroussi'), ('Laaraj'), ('Lahrizi'), ('Lahbabi'), ('Lakhal'), ('Lamari'), ('Laraki'),
('Lasfar'), ('Lazaar'), ('Lekbir'), ('Lemghari'), ('Loubna'), ('Lyazidi'), ('Lmouden'), ('Lhaj'), ('Lhoucine'), ('Lmrabet'),
-- Noms commençant par M
('Mansouri'), ('Mekouar'), ('Mrani'), ('Moussaoui'), ('Moufid'), ('Mesfioui'), ('Mediouri'), ('Madani'), ('Mahdi'), ('Majid'),
('Makoudi'), ('Malainine'), ('Malki'), ('Mamoun'), ('Marouane'), ('Marrakchi'), ('Masmoudi'), ('Mazouzi'), ('Mekki'), ('Merabet'),
('Merzouki'), ('Mesnaoui'), ('Meziane'), ('Mimouni'), ('Misbah'), ('Mohammedi'), ('Mokhtari'), ('Mountassir'), ('Mounim'), ('Mourabit'),
-- Noms commençant par N
('Naciri'), ('Nafidi'), ('Najib'), ('Naji'), ('Nassiri'), ('Nawal'), ('Nejjar'), ('Nour'), ('Nouicer'), ('Noureddine'),
-- Noms commençant par O
('Ouazzani'), ('Ouahabi'), ('Oudghiri'), ('Oukacha'), ('Oumari'), ('Ousaid'), ('Oueld'), ('Ouaadi'), ('Oudrhiri'), ('Ouriagli'),
-- Noms commençant par R
('Radi'), ('Rafik'), ('Rahal'), ('Raiss'), ('Rajae'), ('Rami'), ('Raouf'), ('Raounak'), ('Rbati'), ('Regragui'),
('Rhazouani'), ('Rida'), ('Rifi'), ('Rihani'), ('Rochdi'), ('Roukbi'), ('Rouissi'), ('Ryad'), ('Rguibi'), ('Rhalib'),
-- Noms commençant par S
('Sadiki'), ('Safaa'), ('Saidi'), ('Salhi'), ('Samadi'), ('Samira'), ('Sanae'), ('Sbai'), ('Sefrioui'), ('Sekkat'),
('Senhaji'), ('Serghini'), ('Serhane'), ('Sibari'), ('Slaoui'), ('Skalli'), ('Souissi'), ('Sqalli'), ('Soussi'), ('Saber'),
-- Noms commençant par T
('Taarji'), ('Tabet'), ('Tahiri'), ('Talbi'), ('Tanane'), ('Tazi'), ('Tawfik'), ('Tijani'), ('Touimi'), ('Toufik'),
-- Noms commençant par Y
('Yacoubi'), ('Yassine'), ('Yazidi'), ('Yousfi'), ('Youssef'), ('Yaakoubi'), ('Yahyaoui'), ('Yamani'), ('Younes'), ('Yacine'),
-- Noms commençant par Z
('Zaari'), ('Zahidi'), ('Zahraoui'), ('Zaki'), ('Zanouzi'), ('Zekriti'), ('Zemmouri'), ('Zerhouni'), ('Ziani'), ('Zineb'),
('Zouaoui'), ('Zouggari'), ('Zouheir'), ('Zouhir'), ('Zyad'), ('Zaim'), ('Zarrouk'), ('Zemrani'), ('Zeroual'), ('Zineddine'),
-- NOMS SUPPLEMENTAIRES POUR DIVERSITE (200+ noms additionnels)
-- A additionnels
('Achraf'), ('Achbal'), ('Addou'), ('Affad'), ('Agadir'), ('Agouram'), ('Agounane'), ('Agrad'), ('Aguerd'), ('Ahbari'),
('Ahlam'), ('Aich'), ('Aichane'), ('Ainani'), ('Aissati'), ('Ajana'), ('Ajlani'), ('Akil'), ('Alaoudi'), ('Albazzaz'),
-- B additionnels
('Bachir'), ('Bahri'), ('Bakkali'), ('Balaghmi'), ('Ballouk'), ('Bamouh'), ('Banani'), ('Bangoura'), ('Barakat'), ('Barhdadi'),
('Basma'), ('Batoul'), ('Baz'), ('Bazzi'), ('Bechari'), ('Beladel'), ('Belhajjam'), ('Belhouari'), ('Bellafkih'), ('Belrhiti'),
-- C additionnels
('Chadi'), ('Chahbi'), ('Chahid'), ('Chaib'), ('Chajaa'), ('Chalh'), ('Chama'), ('Chamlal'), ('Chana'), ('Charafi'),
-- D additionnels
('Damani'), ('Daoui'), ('Darif'), ('Darwish'), ('Daoud'), ('Daya'), ('Debbarh'), ('Dellagi'), ('Dghoughi'), ('Dinia'),
-- E additionnels
('El Abbadi'), ('El Azhar'), ('El Badaoui'), ('El Bouazzaoui'), ('El Brouzi'), ('El Dahbi'), ('El Fathi'), ('El Ghali'), ('El Gueddari'), ('El Hamdi'),
('El Hiani'), ('El Houda'), ('El Iraki'), ('El Jaidi'), ('El Kaissi'), ('El Khalifi'), ('El Korchi'), ('El Majdoubi'), ('El Malki'), ('El Ouadi'),
-- F additionnels
('Fadel'), ('Fadili'), ('Faez'), ('Faik'), ('Fajri'), ('Fakhar'), ('Falah'), ('Fares'), ('Fasili'), ('Fatihi'),
-- G additionnels
('Gaaliche'), ('Gacem'), ('Gadiri'), ('Galloul'), ('Gammoudi'), ('Gardoud'), ('Ghailane'), ('Ghanimi'), ('Gharbaoui'), ('Gharbi'),
-- H additionnels
('Habibi'), ('Hachadi'), ('Haddaj'), ('Haddani'), ('Haddioui'), ('Hadfi'), ('Haggar'), ('Haida'), ('Haitam'), ('Hajjaji'),
('Hakam'), ('Hakimi'), ('Halal'), ('Hamami'), ('Hamamouchi'), ('Hambli'), ('Hammani'), ('Hannaoui'), ('Harouri'), ('Hdidane'),
-- I additionnels
('Ibaaz'), ('Ibnou'), ('Ichou'), ('Idder'), ('Ifassiouen'), ('Igamane'), ('Ihab'), ('Ijjou'), ('Iken'), ('Ilyas'),
-- J additionnels
('Jaadane'), ('Jaafar'), ('Jabar'), ('Jabi'), ('Jabiri'), ('Jadid'), ('Jahid'), ('Jait'), ('Jamal'), ('Jarmouni'),
-- K additionnels
('Kaab'), ('Kabbouri'), ('Kabiri'), ('Kachani'), ('Kacimi'), ('Kaddari'), ('Kader'), ('Kadir'), ('Kahouli'), ('Kaidi'),
('Kairouani'), ('Kamal'), ('Kamali'), ('Kamili'), ('Kandil'), ('Kanouni'), ('Kanzi'), ('Karmouni'), ('Kassab'), ('Kassi'),
-- L additionnels
('Laabid'), ('Laabidi'), ('Laachach'), ('Laachir'), ('Laanaya'), ('Laasri'), ('Labbadi'), ('Labbas'), ('Labidi'), ('Lachhab'),
('Lachkar'), ('Ladib'), ('Laghmam'), ('Laghmari'), ('Lahlimi'), ('Laidouni'), ('Lairini'), ('Lakbir'), ('Laknizi'), ('Lamnaouer'),
-- M additionnels
('Maachou'), ('Maanan'), ('Maaroufi'), ('Maataoui'), ('Mabchour'), ('Machrafi'), ('Maftouh'), ('Maghraoui'), ('Mahjoud'), ('Mahmoud'),
('Mahroug'), ('Maissane'), ('Majbar'), ('Majdoubi'), ('Makdad'), ('Makkoudi'), ('Maktari'), ('Maliani'), ('Mallal'), ('Mammar'),
-- N additionnels
('Naami'), ('Nabaoui'), ('Nabil'), ('Nabloussi'), ('Nadir'), ('Nadiri'), ('Nafia'), ('Nahal'), ('Nahhal'), ('Naib'),
-- O additionnels
('Obbad'), ('Obeid'), ('Ockba'), ('Oddi'), ('Okacha'), ('Okbani'), ('Okka'), ('Ola'), ('Omari'), ('Omrane'),
-- R additionnels
('Raadi'), ('Rabhi'), ('Rabii'), ('Rachad'), ('Rachdani'), ('Rachdi'), ('Radouani'), ('Rafi'), ('Raghib'),
('Rahaoui'), ('Rahimi'), ('Rahmaoui'), ('Raji'), ('Rajraji'), ('Raki'), ('Ramadani'), ('Ramli'), ('Randani'), ('Raoufi'), ('Raquib'),
-- S additionnels
('Saad'), ('Saadani'), ('Saadaoui'), ('Saadi'), ('Saadoune'), ('Saafi'), ('Saalaoui'), ('Sabar'), ('Sabbar'), ('Sabbir'),
('Sabiri'), ('Sabri'), ('Sadak'), ('Saddik'), ('Sadik'), ('Sadraoui'), ('Safieddine'), ('Safi'), ('Sahnoun'), ('Saibari'),
-- T additionnels
('Tabit'), ('Tachfine'), ('Tachrifet'), ('Taddist'), ('Tadili'), ('Tafnout'), ('Taguelmam'), ('Tahani'), ('Taher'), ('Tahir'),
('Taib'), ('Taibi'), ('Taji'), ('Takhi'), ('Tala'), ('Talal'), ('Talhaoui'), ('Tamim'), ('Taoudi'), ('Taqqi'),
-- Y additionnels
('Yaaqoubi'), ('Yacout'), ('Yafat'), ('Yaghmour'), ('Yahia'), ('Yakhlef'), ('Yakine'), ('Yakouti'), ('Yalaoui'), ('Yamal'),
-- Z additionnels
('Zabadi'), ('Zaaboub'), ('Zaanoun'), ('Zabari'), ('Zacharia'), ('Zaghbib'), ('Zaghloul'), ('Zahar'), ('Zakrani'), ('Zekhnini');

-- Afficher le nombre de noms disponibles
SELECT COUNT(*) as "Nombre de noms disponibles" FROM moroccan_lastnames;

-- Identifier les étudiants avec des noms qui apparaissent plus de 2 fois
CREATE TEMPORARY TABLE students_to_update AS
SELECT s.id, s.last_name, s.first_name, s.class_level,
       ROW_NUMBER() OVER (PARTITION BY s.last_name ORDER BY s.id) as occurrence_num
FROM students s
WHERE s.last_name IN (
    SELECT last_name 
    FROM students 
    GROUP BY last_name 
    HAVING COUNT(*) > 2
);

-- Afficher combien d'étudiants seront mis à jour
SELECT 
    'Étudiants à mettre à jour (occurrence > 2)' as description,
    COUNT(*) as nombre
FROM students_to_update
WHERE occurrence_num > 2;

-- Mettre à jour les noms pour les occurrences au-delà de 2
DO $$
DECLARE
    student_record RECORD;
    new_lastname VARCHAR(100);
    attempts INTEGER;
    max_attempts INTEGER := 5;
BEGIN
    FOR student_record IN 
        SELECT id, last_name, first_name, occurrence_num
        FROM students_to_update
        WHERE occurrence_num > 2
        ORDER BY id
    LOOP
        attempts := 0;
        -- Trouver un nouveau nom qui n'est pas trop utilisé
        LOOP
            SELECT lastname INTO new_lastname
            FROM moroccan_lastnames
            WHERE used_count < 2
            ORDER BY RANDOM()
            LIMIT 1;
            
            -- Vérifier si ce nom est déjà utilisé moins de 2 fois dans students
            IF (SELECT COUNT(*) FROM students WHERE last_name = new_lastname) < 2 THEN
                EXIT;
            END IF;
            
            attempts := attempts + 1;
            IF attempts >= max_attempts THEN
                -- Si on ne trouve pas après plusieurs tentatives, utiliser un nom au hasard
                SELECT lastname INTO new_lastname
                FROM moroccan_lastnames
                ORDER BY used_count, RANDOM()
                LIMIT 1;
                EXIT;
            END IF;
        END LOOP;
        
        -- Mettre à jour l'étudiant avec le nouveau nom
        UPDATE students
        SET last_name = new_lastname,
            updated_at = CURRENT_TIMESTAMP
        WHERE id = student_record.id;
        
        -- Mettre à jour le compteur d'utilisation
        UPDATE moroccan_lastnames
        SET used_count = used_count + 1
        WHERE lastname = new_lastname;
        
        RAISE NOTICE 'Mise à jour: % % (ID: %) - ancien nom: % -> nouveau nom: %',
            student_record.first_name, student_record.last_name, student_record.id,
            student_record.last_name, new_lastname;
    END LOOP;
END $$;

-- Vérifier les résultats
SELECT 
    'Après mise à jour' as statut,
    COUNT(*) as "Total étudiants"
FROM students
UNION ALL
SELECT 
    'Noms uniques' as statut,
    COUNT(DISTINCT last_name) as valeur
FROM students
UNION ALL
SELECT 
    'Noms avec plus de 2 occurrences' as statut,
    COUNT(*) as valeur
FROM (
    SELECT last_name, COUNT(*) as cnt
    FROM students
    GROUP BY last_name
    HAVING COUNT(*) > 2
) sub;

-- Afficher la distribution finale
SELECT 
    last_name,
    COUNT(*) as nombre_occurrences
FROM students
GROUP BY last_name
HAVING COUNT(*) > 2
ORDER BY nombre_occurrences DESC;

COMMIT;

-- Message de confirmation
SELECT 'Diversification des noms terminée avec succès!' as message;

