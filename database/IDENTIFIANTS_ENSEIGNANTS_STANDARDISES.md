# 👨‍🏫 IDENTIFIANTS DE CONNEXION - ENSEIGNANTS TARL

## 📋 FORMAT STANDARDISÉ

Tous les enseignants utilisent le même format d'identifiants :

- **Email** : `nom.prenom-enseignant@tarl.ma`
- **Mot de passe** : `nom2025!` (nom de famille en minuscules + "2025!")

---

## 📚 CE1 (3 enseignants)

### Français
- **Loubna Mansouri**
  - Email : `mansouri.loubna-enseignant@tarl.ma`
  - Mot de passe : `mansouri2025!`

### Arabe
- **Hanane Mani**
  - Email : `mani.hanane-enseignant@tarl.ma`
  - Mot de passe : `mani2025!`

### Mathématiques
- **Salima Bougar**
  - Email : `bougar.salima-enseignant@tarl.ma`
  - Mot de passe : `bougar2025!`

---

## 📚 CE2 (3 enseignants)

### Français
- **Imane Loghzal**
  - Email : `loghzal.imane-enseignant@tarl.ma`
  - Mot de passe : `loghzal2025!`

### Arabe
- **Nadia Hanim**
  - Email : `hanim.nadia-enseignant@tarl.ma`
  - Mot de passe : `hanim2025!`

### Mathématiques
- **Rachid Mamoun**
  - Email : `mamoun.rachid-enseignant@tarl.ma`
  - Mot de passe : `mamoun2025!`

---

## 📚 CE3 (3 enseignants)

### Français
- **Imane Mssili**
  - Email : `mssili.imane-enseignant@tarl.ma`
  - Mot de passe : `mssili2025!`

### Arabe
- **Hanae Bouzaid**
  - Email : `bouzaid.hanae-enseignant@tarl.ma`
  - Mot de passe : `bouzaid2025!`

### Mathématiques
- **Lamia Dreoua**
  - Email : `dreoua.lamia-enseignant@tarl.ma`
  - Mot de passe : `dreoua2025!`

---

## 📚 CE4 (3 enseignants)

### Français
- **Hajiba Meliani**
  - Email : `meliani.hajiba-enseignant@tarl.ma`
  - Mot de passe : `meliani2025!`

### Arabe
- **Mohammed Chahidi**
  - Email : `chahidi.mohammed-enseignant@tarl.ma`
  - Mot de passe : `chahidi2025!`

### Mathématiques
- **Rabia Belahcen**
  - Email : `belahcen.rabia-enseignant@tarl.ma`
  - Mot de passe : `belahcen2025!`

---

## 📚 CE5 (3 enseignants)

### Français
- **Hassan Mounir**
  - Email : `mounir.hassan-enseignant@tarl.ma`
  - Mot de passe : `mounir2025!`

### Arabe
- **Abdelali Affane**
  - Email : `affane.abdelali-enseignant@tarl.ma`
  - Mot de passe : `affane2025!`

### Mathématiques
- **Jalal Harouch**
  - Email : `harouch.jalal-enseignant@tarl.ma`
  - Mot de passe : `harouch2025!`

---

## 📚 CE6 (3 enseignants)

### Français
- **Jalila Dib**
  - Email : `dib.jalila-enseignant@tarl.ma`
  - Mot de passe : `dib2025!`

### Arabe
- **Hassan Errachidi**
  - Email : `errachidi.hassan-enseignant@tarl.ma`
  - Mot de passe : `errachidi2025!`

### Mathématiques
- **Salima Bougar** (partagée avec CE1)
  - Email : `bougar.salima-enseignant@tarl.ma`
  - Mot de passe : `bougar2025!`

---

## 📊 RÉCAPITULATIF

### Par matière
- **Français** : 6 enseignants (1 par niveau)
- **Arabe** : 6 enseignants (1 par niveau)
- **Mathématiques** : 6 enseignants (1 par niveau)

**Total : 18 enseignants**

### Par niveau
- **CE1** : 3 enseignants (Français, Arabe, Mathématiques)
- **CE2** : 3 enseignants (Français, Arabe, Mathématiques)
- **CE3** : 3 enseignants (Français, Arabe, Mathématiques)
- **CE4** : 3 enseignants (Français, Arabe, Mathématiques)
- **CE5** : 3 enseignants (Français, Arabe, Mathématiques)
- **CE6** : 3 enseignants (Français, Arabe, Mathématiques)

---

## 🔐 RÈGLES DE SÉCURITÉ

1. **Format Email** : Toujours `nom.prenom-enseignant@tarl.ma`
   - Nom et prénom en minuscules
   - Sans accents ni espaces
   - Suffixe `-enseignant` obligatoire

2. **Format Mot de passe** : Toujours `nom2025!`
   - Nom de famille en minuscules
   - Sans accents ni espaces
   - Suffixe `2025!` obligatoire

3. **Exemples valides** :
   ```
   dib.jalila-enseignant@tarl.ma / dib2025!
   bougar.salima-enseignant@tarl.ma / bougar2025!
   errachidi.hassan-enseignant@tarl.ma / errachidi2025!
   ```

---

## 🚀 SCRIPTS DISPONIBLES

### 1. Standardiser les emails existants
```powershell
.\EXECUTER-standardiser-enseignants.ps1
```
Met à jour tous les emails et mots de passe des enseignants existants.

### 2. Créer de nouveaux enseignants
```bash
psql -U postgres -d tarl_users -f creer-enseignants-standardises.sql
```
Crée tous les enseignants avec le format standardisé.

---

## ✅ VÉRIFICATION

Pour vérifier que tous les enseignants ont le bon format :

```sql
SELECT 
    t.first_name || ' ' || t.last_name as nom_complet,
    t.subject as matiere,
    t.grade_level as niveau,
    u.email as email,
    u.password as mot_de_passe
FROM teachers t
JOIN users u ON t.user_id = u.id
WHERE u.role = 'TEACHER'
  AND u.email LIKE '%-enseignant@tarl.ma'
ORDER BY t.grade_level, t.subject;
```

---

## 📝 NOTES

- **Tous les enseignants** doivent avoir le suffixe `-enseignant` dans leur email
- **Les mots de passe** sont stockés en texte clair pour l'environnement de développement
- **En production** : Utiliser BCrypt pour hasher les mots de passe
- **Gestion des doublons** : Un numéro est ajouté automatiquement en cas de doublon

---

*Document généré le : 15 octobre 2025*
*Format standardisé conforme aux spécifications TARL*


