# 🏦 Démarrage Rapide - BP Cards

## ⚡ En 3 Étapes

### 1️⃣ Lancer l'Application
```bash
.\test-bp-cards.ps1
```

### 2️⃣ Ouvrir le Navigateur
```
http://localhost:3000/bp-cards
```

### 3️⃣ Utiliser dans Votre Code
```jsx
import { BPCard } from '@/components/ui';

<BPCard
  title="Mon Titre"
  icon="📊"
  variant="primary"
>
  Mon contenu
</BPCard>
```

---

## 🎨 Les 4 Types

### BPCard - Générique
```jsx
<BPCard title="Titre" icon="📊" variant="primary">
  Contenu
</BPCard>
```

### BPStatCard - Statistique
```jsx
<BPStatCard 
  label="Élèves" 
  value="1,247" 
  icon="👥" 
  trend="up" 
  trendValue="+12%" 
/>
```

### BPFeatureCard - Fonctionnalité
```jsx
<BPFeatureCard
  title="Dashboard"
  icon="📊"
  features={["Feature 1", "Feature 2"]}
  buttonText="Voir"
  onButtonClick={handleClick}
/>
```

### BPActionCard - Action
```jsx
<BPActionCard
  title="Commencer"
  icon="🚀"
  buttonText="Start"
  onClick={handleStart}
/>
```

---

## 🎨 5 Variantes

| Variante | Couleur | Usage |
|----------|---------|-------|
| `primary` | Bleu #006699 | Actions principales |
| `success` | Vert #00a65a | Succès |
| `info` | Bleu clair #00b4d8 | Information |
| `warning` | Orange #ff9500 | Avertissement |
| `elegant` | Gris #2c3e50 | Neutre |

---

## 📚 Documentation Complète

- **[START_HERE_BP_CARDS.md](./START_HERE_BP_CARDS.md)** - Guide de démarrage
- **[INDEX_BP_CARDS.md](./INDEX_BP_CARDS.md)** - Navigation complète
- **[DESIGN_BP_CARDS_README.md](./DESIGN_BP_CARDS_README.md)** - Guide d'utilisation
- **[GUIDE_VISUEL_BP_CARDS.md](./GUIDE_VISUEL_BP_CARDS.md)** - Référence visuelle
- **[BP_CARDS_VISUAL_SUMMARY.txt](./BP_CARDS_VISUAL_SUMMARY.txt)** - Résumé ASCII

---

## 🌐 Pages Démo

- **http://localhost:3000/bp-cards** - Showcase complet
- **http://localhost:3000/student-home-bp** - Exemple réel

---

## ✨ Exemple Complet

```jsx
import { BPStatCard, BPActionCard } from '@/components/ui';

function Dashboard() {
  return (
    <div className="p-8">
      {/* Stats */}
      <div className="grid grid-cols-4 gap-6 mb-8">
        <BPStatCard 
          label="Users" 
          value="1,247" 
          icon="👥" 
          variant="primary" 
        />
        <BPStatCard 
          label="Tests" 
          value="8,562" 
          icon="✅" 
          variant="success" 
        />
      </div>
      
      {/* Actions */}
      <div className="grid grid-cols-2 gap-6">
        <BPActionCard
          title="Nouveau Test"
          icon="📝"
          buttonText="Créer"
          onClick={() => navigate('/test')}
          variant="primary"
        />
      </div>
    </div>
  );
}
```

---

**🏦 Bon développement!**

