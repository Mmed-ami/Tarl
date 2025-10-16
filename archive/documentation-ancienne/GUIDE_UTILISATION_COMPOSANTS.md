# 🎨 Guide d'Utilisation des Composants Modernes

## 📦 Composants Disponibles

J'ai créé **6 composants réutilisables** prêts à l'emploi pour moderniser vos pages existantes !

---

## 1. 🎴 ModernCard

**Carte moderne polyvalente** pour tout type de contenu.

### Utilisation de Base

```jsx
import ModernCard from '@/components/ui/ModernCard'

<ModernCard>
  <h3>Titre</h3>
  <p>Contenu...</p>
</ModernCard>
```

### Avec Icône et Badge

```jsx
import ModernCard from '@/components/ui/ModernCard'
import { TrophyIcon } from '@/components/icons/MinimalIcons'

<ModernCard
  icon={TrophyIcon}
  title="Mes Réalisations"
  subtitle="Trophées gagnés ce mois-ci"
  badge="Nouveau"
  gradient={true}
>
  {/* Contenu */}
</ModernCard>
```

### Interactive (avec clic)

```jsx
<ModernCard
  hover={true}
  onClick={() => console.log('Cliqué!')}
>
  <p>Cliquez-moi !</p>
</ModernCard>
```

### Props

| Prop | Type | Défaut | Description |
|------|------|--------|-------------|
| `children` | node | - | Contenu de la carte |
| `icon` | Component | - | Icône à afficher |
| `title` | string | - | Titre de la carte |
| `subtitle` | string | - | Sous-titre |
| `badge` | string | - | Badge à afficher |
| `gradient` | boolean | false | Fond en gradient |
| `hover` | boolean | true | Effet hover |
| `onClick` | function | - | Fonction au clic |

---

## 2. 📊 StatCard

**Carte de statistique** avec KPI, tendance et animation.

### Utilisation

```jsx
import StatCard from '@/components/ui/StatCard'
import { UsersIcon } from '@/components/icons/MinimalIcons'

<StatCard
  label="Élèves actifs"
  value="248"
  change="+12%"
  trend="up"
  icon={UsersIcon}
  color="blue"
  gradient={true}
  index={0}
/>
```

### Exemples de Couleurs

```jsx
// Bleu
<StatCard color="blue" ... />

// Vert (succès)
<StatCard color="green" ... />

// Violet
<StatCard color="purple" ... />

// Ambre (warning)
<StatCard color="amber" ... />
```

### Exemples de Tendances

```jsx
// Hausse
<StatCard trend="up" change="+15%" ... />

// Baisse
<StatCard trend="down" change="-5%" ... />

// Stable
<StatCard trend="neutral" change="0%" ... />
```

### Props

| Prop | Type | Défaut | Description |
|------|------|--------|-------------|
| `label` | string | - | Label du KPI |
| `value` | string/number | - | Valeur à afficher |
| `change` | string | - | Changement (ex: "+12%") |
| `trend` | string | 'neutral' | 'up', 'down', 'neutral' |
| `icon` | Component | - | Icône |
| `color` | string | 'blue' | 'blue', 'green', 'purple', 'amber' |
| `gradient` | boolean | false | Mini sparkline |
| `index` | number | 0 | Délai d'animation |

---

## 3. 📈 ProgressBar

**Barre de progression** animée et personnalisable.

### Utilisation Basique

```jsx
import ProgressBar from '@/components/ui/ProgressBar'

<ProgressBar
  label="Progression du test"
  value={75}
  max={100}
/>
```

### Avec Gradient Personnalisé

```jsx
<ProgressBar
  label="Mathématiques"
  value={60}
  gradient="from-blue-500 to-cyan-500"
  size="lg"
/>
```

### Sans Animation

```jsx
<ProgressBar
  value={50}
  animated={false}
  showPercentage={false}
/>
```

### Exemples de Gradients

```jsx
// Bleu → Cyan
<ProgressBar gradient="from-blue-500 to-cyan-500" ... />

// Violet → Rose
<ProgressBar gradient="from-purple-500 to-pink-500" ... />

// Vert → Turquoise
<ProgressBar gradient="from-emerald-500 to-teal-500" ... />

// Ambre → Orange
<ProgressBar gradient="from-amber-500 to-orange-500" ... />
```

### Props

| Prop | Type | Défaut | Description |
|------|------|--------|-------------|
| `label` | string | - | Label de la barre |
| `value` | number | - | Valeur actuelle |
| `max` | number | 100 | Valeur maximale |
| `showPercentage` | boolean | true | Afficher le pourcentage |
| `gradient` | string | - | Classes Tailwind pour gradient |
| `size` | string | 'md' | 'sm', 'md', 'lg' |
| `animated` | boolean | true | Animation au chargement |

---

## 4. ⏳ LoadingSpinner

**Spinner de chargement** moderne avec plusieurs variantes.

### Spinner Classique

```jsx
import LoadingSpinner from '@/components/ui/LoadingSpinner'

<LoadingSpinner
  size="md"
  variant="spinner"
  color="primary"
  text="Chargement..."
/>
```

### Points Animés

```jsx
<LoadingSpinner
  variant="dots"
  size="lg"
/>
```

### Pulse

```jsx
<LoadingSpinner
  variant="pulse"
  size="md"
/>
```

### Plein Écran

```jsx
<LoadingSpinner
  fullScreen={true}
  text="Chargement des données..."
/>
```

### Props

| Prop | Type | Défaut | Description |
|------|------|--------|-------------|
| `size` | string | 'md' | 'sm', 'md', 'lg', 'xl' |
| `variant` | string | 'spinner' | 'spinner', 'dots', 'pulse' |
| `color` | string | 'primary' | 'primary', 'secondary', 'white' |
| `text` | string | - | Texte sous le spinner |
| `fullScreen` | boolean | false | Couvre tout l'écran |

---

## 5. 📭 EmptyState

**État vide** élégant pour afficher quand il n'y a pas de données.

### Utilisation Basique

```jsx
import EmptyState from '@/components/ui/EmptyState'
import { TestIcon } from '@/components/icons/MinimalIcons'

<EmptyState
  icon={TestIcon}
  title="Aucun test disponible"
  description="Vous n'avez pas encore de tests. Commencez par en créer un !"
/>
```

### Avec Action

```jsx
<EmptyState
  icon={TestIcon}
  title="Aucun test"
  description="Créez votre premier test pour commencer."
  action={true}
  actionText="Créer un test"
  onAction={() => navigate('/create-test')}
/>
```

### Props

| Prop | Type | Défaut | Description |
|------|------|--------|-------------|
| `icon` | Component | - | Icône à afficher |
| `title` | string | 'Aucune donnée' | Titre |
| `description` | string | - | Description |
| `action` | boolean | false | Afficher le bouton d'action |
| `actionText` | string | 'Ajouter' | Texte du bouton |
| `onAction` | function | - | Fonction au clic |

---

## 6. 🚨 Alert

**Alerte moderne** pour afficher des messages importants.

### Alerte Succès

```jsx
import Alert from '@/components/ui/Alert'

<Alert
  type="success"
  title="Succès !"
  message="L'opération a été effectuée avec succès."
  closable={true}
  onClose={() => console.log('Fermé')}
/>
```

### Alerte Erreur

```jsx
<Alert
  type="error"
  title="Erreur"
  message="Une erreur s'est produite. Veuillez réessayer."
/>
```

### Alerte Warning

```jsx
<Alert
  type="warning"
  title="Attention"
  message="Cette action est irréversible."
/>
```

### Alerte Info

```jsx
<Alert
  type="info"
  message="Nouvelle version disponible !"
/>
```

### Props

| Prop | Type | Défaut | Description |
|------|------|--------|-------------|
| `type` | string | 'info' | 'success', 'error', 'warning', 'info' |
| `title` | string | - | Titre de l'alerte |
| `message` | string | - | Message |
| `closable` | boolean | true | Afficher le bouton fermer |
| `onClose` | function | - | Fonction au clic sur fermer |

---

## 📋 Exemples Pratiques

### Exemple 1 : Dashboard avec StatCards

```jsx
import { StatCard } from '@/components/ui'
import { UsersIcon, CheckIcon, TrophyIcon, ClockIcon } from '@/components/icons/MinimalIcons'

function Dashboard() {
  const stats = [
    { label: 'Élèves', value: '248', change: '+12%', trend: 'up', icon: UsersIcon, color: 'blue' },
    { label: 'Tests', value: '1,453', change: '+8%', trend: 'up', icon: CheckIcon, color: 'green' },
    { label: 'Réussite', value: '84%', change: '+3%', trend: 'up', icon: TrophyIcon, color: 'amber' },
    { label: 'Temps', value: '24m', change: '-5m', trend: 'down', icon: ClockIcon, color: 'purple' },
  ];

  return (
    <div className="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-4 gap-4">
      {stats.map((stat, index) => (
        <StatCard key={index} {...stat} index={index} gradient={true} />
      ))}
    </div>
  );
}
```

### Exemple 2 : Liste de Tests avec Progress

```jsx
import { ModernCard, ProgressBar } from '@/components/ui'
import { TestIcon, PlayIcon } from '@/components/icons/MinimalIcons'

function TestsList() {
  const tests = [
    { name: 'Maths CE4', progress: 60, gradient: 'from-blue-500 to-cyan-500' },
    { name: 'Français CE4', progress: 40, gradient: 'from-purple-500 to-pink-500' },
    { name: 'Arabe CE3', progress: 80, gradient: 'from-emerald-500 to-teal-500' },
  ];

  return (
    <div className="space-y-4">
      {tests.map((test, index) => (
        <ModernCard key={index} hover={true}>
          <div className="flex items-center justify-between mb-3">
            <h3 className="text-lg font-semibold">{test.name}</h3>
            <button className="btn btn-primary px-3">
              <PlayIcon size={18} />
            </button>
          </div>
          <ProgressBar
            value={test.progress}
            gradient={test.gradient}
            animated={true}
          />
        </ModernCard>
      ))}
    </div>
  );
}
```

### Exemple 3 : Chargement avec Spinner

```jsx
import { LoadingSpinner } from '@/components/ui'

function MyPage() {
  const [loading, setLoading] = useState(true);

  if (loading) {
    return (
      <LoadingSpinner
        fullScreen={true}
        text="Chargement des données..."
        variant="spinner"
        size="lg"
      />
    );
  }

  return <div>{/* Contenu */}</div>;
}
```

### Exemple 4 : État Vide

```jsx
import { EmptyState } from '@/components/ui'
import { TestIcon } from '@/components/icons/MinimalIcons'

function TestsPage() {
  const tests = [];

  if (tests.length === 0) {
    return (
      <EmptyState
        icon={TestIcon}
        title="Aucun test disponible"
        description="Vous n'avez pas encore créé de tests. Commencez maintenant !"
        action={true}
        actionText="Créer mon premier test"
        onAction={() => navigate('/create-test')}
      />
    );
  }

  return <div>{/* Liste des tests */}</div>;
}
```

### Exemple 5 : Alertes de Feedback

```jsx
import { Alert } from '@/components/ui'
import { useState } from 'react'

function MyForm() {
  const [alert, setAlert] = useState(null);

  const handleSubmit = async () => {
    try {
      // ... logique
      setAlert({ type: 'success', message: 'Enregistré avec succès !' });
    } catch (error) {
      setAlert({ type: 'error', message: 'Erreur lors de l\'enregistrement.' });
    }
  };

  return (
    <div>
      {alert && (
        <Alert
          type={alert.type}
          message={alert.message}
          onClose={() => setAlert(null)}
        />
      )}
      {/* Formulaire */}
    </div>
  );
}
```

---

## 🎯 Import Simplifié

Utilisez l'export centralisé :

```jsx
// Au lieu de :
import ModernCard from '@/components/ui/ModernCard'
import StatCard from '@/components/ui/StatCard'
import ProgressBar from '@/components/ui/ProgressBar'

// Utilisez :
import { ModernCard, StatCard, ProgressBar } from '@/components/ui'
```

---

## 🚀 Conseils d'Utilisation

### 1. Combinez les Composants

```jsx
<ModernCard icon={TrophyIcon} title="Progression" gradient={true}>
  <ProgressBar value={75} gradient="from-amber-500 to-orange-500" />
  <StatCard label="Score" value="87%" color="green" />
</ModernCard>
```

### 2. Utilisez les Animations

Tous les composants utilisent Framer Motion. Ajoutez des `index` pour des animations en cascade :

```jsx
{items.map((item, index) => (
  <StatCard key={item.id} {...item} index={index} />
))}
```

### 3. Responsive par Défaut

Tous les composants sont responsive. Utilisez les classes Tailwind pour les grilles :

```jsx
<div className="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-4 gap-4">
  <StatCard ... />
  <StatCard ... />
  <StatCard ... />
  <StatCard ... />
</div>
```

---

## 📚 Voir Aussi

- **Showcase** : `/showcase` pour voir tous les composants en action
- **Icônes** : `MinimalIcons.jsx` pour les 60+ icônes disponibles
- **Design System** : `world-class-design.css` pour les classes CSS

---

**🎨 Profitez de ces composants pour moderniser rapidement vos pages ! 🚀**
