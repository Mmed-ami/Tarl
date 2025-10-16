# Comment Vider le Cache du Navigateur

## Sur Chrome/Edge:
1. Appuyez sur **Ctrl + Shift + R** (Windows) pour un rechargement forcé
2. OU:
   - Ouvrez les outils de développement (F12)
   - Clic droit sur le bouton de rechargement
   - Sélectionnez "Vider le cache et effectuer un rechargement forcé"

## OU Vider complètement le cache:
1. **Ctrl + Shift + Delete**
2. Sélectionnez "Images et fichiers en cache"
3. Cliquez sur "Effacer les données"
4. Rechargez la page

## Vérifier que ça fonctionne:
- Après avoir vidé le cache, vous devriez voir `index-BES4LhyM.js` dans les erreurs (pas `index-Dv9VHuP6.js`)
- Les nouvelles URL devraient être `/api/teachers/54/dashboard` au lieu de `/api/teachers/dashboard`

