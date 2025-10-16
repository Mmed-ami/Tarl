# 🔐 Nouveau Format de Mot de Passe - TARL

## 📋 Vue d'ensemble

Les mots de passe des étudiants suivent maintenant le format : **`nom2025!`**

## ✨ Format

### Structure
```
nom de famille (minuscules, sans espaces) + "2025!"
```

### Exemples

| Nom Complet | Email | Mot de Passe |
|-------------|---------------------------------------|------------------|
| Ahmed Alami | alami-ahmed.student@tarl.ma | **alami2025!** |
| Fatima Bennani | bennani-fatima.student@tarl.ma | **bennani2025!** |
| Hassan El Amrani | elamrani-hassan.student@tarl.ma | **elamrani2025!** |
| Mohammed Idrissi | idrissi-mohammed.student@tarl.ma | **idrissi2025!** |
| Aicha Fassi | fassi-aicha.student@tarl.ma | **fassi2025!** |
| Khadija El Fassi | elfassi-khadija.student@tarl.ma | **elfassi2025!** |

## 🔧 Règles de Transformation

### 1. Normalisation du Nom
- Convertir en **minuscules**
- Supprimer les **espaces**
- Traiter "El " correctement (El Amrani → elamrani)
- Supprimer les accents (é → e, à → a, etc.)

### 2. Ajouter le Suffixe
- Ajouter **"2025!"** à la fin

### Exemples de Transformation

```
Alami       → alami2025!
El Amrani   → elamrani2025!
Ben Khalid  → benkhalid2025!
El Fassi    → elfassi2025!
```

## 🛡️ Stockage

**IMPORTANT :** Les mots de passe sont maintenant stockés **en texte clair** dans la base de données.

- ✅ Pas de hashage BCrypt
- ✅ Comparaison directe
- ✅ Format visible pour faciliter le support

## 💻 Implémentation Technique

### Backend (Java Spring Boot)

Le système utilise un `PlainTextPasswordEncoder` personnalisé :

```java
public class PlainTextPasswordEncoder implements PasswordEncoder {
    @Override
    public String encode(CharSequence rawPassword) {
        return rawPassword.toString();
    }

    @Override
    public boolean matches(CharSequence rawPassword, String encodedPassword) {
        return rawPassword.toString().equals(encodedPassword);
    }
}
```

### Base de Données (PostgreSQL)

Les scripts SQL génèrent automatiquement le mot de passe :

```sql
LOWER(REPLACE(REPLACE(nom, ' ', ''), 'El ', 'el')) || '2025!'
```

## 📝 Exemples de Connexion

### Étudiant 1
- **Nom :** Ahmed Alami
- **Email :** alami-ahmed.student@tarl.ma
- **Mot de passe :** alami2025!

### Étudiant 2
- **Nom :** Fatima El Amrani
- **Email :** elamrani-fatima.student@tarl.ma
- **Mot de passe :** elamrani2025!

### Étudiant 3
- **Nom :** Hassan Ben Khalid
- **Email :** benkhalid-hassan.student@tarl.ma
- **Mot de passe :** benkhalid2025!

## 🔄 Migration des Données Existantes

Si vous avez déjà des étudiants avec l'ancien format (`password123`), voici comment mettre à jour :

### SQL de Migration

```sql
-- Mettre à jour tous les mots de passe au nouveau format
UPDATE users u
SET password = LOWER(REPLACE(REPLACE(s.last_name, ' ', ''), 'El ', 'el')) || '2025!'
FROM students s
WHERE u.id = s.user_id
AND u.role = 'STUDENT';
```

### Vérification

```sql
-- Vérifier les mots de passe mis à jour
SELECT 
    s.first_name || ' ' || s.last_name as "Nom complet",
    u.email as "Email",
    u.password as "Mot de passe"
FROM users u
JOIN students s ON u.id = s.user_id
WHERE u.role = 'STUDENT'
LIMIT 10;
```

## ⚠️ Note de Sécurité

**Ce format est destiné à un environnement de développement/éducation.**

Pour un environnement de production, il est fortement recommandé de :
- ✅ Hasher les mots de passe (BCrypt, Argon2, etc.)
- ✅ Implémenter des politiques de mots de passe forts
- ✅ Forcer le changement de mot de passe à la première connexion
- ✅ Ajouter l'authentification à deux facteurs (2FA)

---

**Version :** 2.0.0  
**Date :** 1er octobre 2025  
**Compatibilité :** Plateforme TARL v1.3.0+

