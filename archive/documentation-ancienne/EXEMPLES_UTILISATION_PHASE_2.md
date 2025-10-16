# 📖 Exemples d'Utilisation - Phase 2

## 🎯 Guide Pratique avec Exemples de Code

Ce document fournit des exemples concrets d'utilisation de toutes les fonctionnalités de la Phase 2.

---

## 1️⃣ Pagination Côté Serveur

### Exemple Complet avec une Liste d'Utilisateurs

```jsx
import React from 'react';
import usePagination from '../hooks/usePagination';
import PaginationControls from '../components/ui/PaginationControls';
import { API_ENDPOINTS } from '../config/api';
import LoadingFallback from '../components/LoadingFallback';

function UserListPage() {
  // Hook de pagination
  const {
    data: users,
    loading,
    error,
    currentPage,
    pageSize,
    totalPages,
    totalItems,
    goToPage,
    nextPage,
    previousPage,
    changePageSize,
    refresh
  } = usePagination(
    async ({ page, size }) => {
      return fetch(`${API_ENDPOINTS.USERS.ALL}?page=${page}&size=${size}`);
    },
    1,   // Page initiale
    20   // Éléments par page
  );

  // Gestion d'erreur
  if (error) {
    return <div className="text-red-600">Erreur : {error}</div>;
  }

  // État de chargement
  if (loading && users.length === 0) {
    return <LoadingFallback type="page" />;
  }

  return (
    <div className="space-y-6">
      {/* Actions rapides */}
      <div className="flex justify-between">
        <h1 className="text-2xl font-bold">Utilisateurs ({totalItems})</h1>
        <button onClick={refresh} className="px-4 py-2 bg-blue-600 text-white rounded">
          🔄 Actualiser
        </button>
      </div>

      {/* Liste des utilisateurs */}
      <div className="grid gap-4">
        {users.map(user => (
          <div key={user.id} className="bg-white p-4 rounded shadow">
            <h3>{user.firstName} {user.lastName}</h3>
            <p className="text-gray-600">{user.email}</p>
          </div>
        ))}
      </div>

      {/* Contrôles de pagination */}
      <PaginationControls
        currentPage={currentPage}
        totalPages={totalPages}
        totalItems={totalItems}
        pageSize={pageSize}
        onPageChange={goToPage}
        onPageSizeChange={changePageSize}
        loading={loading}
      />
    </div>
  );
}

export default UserListPage;
```

---

## 2️⃣ Lazy Loading avec Retry

### Exemple dans App.jsx

```jsx
import React, { lazy, Suspense } from 'react';
import { BrowserRouter, Routes, Route } from 'react-router-dom';
import { lazyWithRetry, preloadComponent } from './utils/lazyLoad';
import LoadingFallback from './components/LoadingFallback';

// Pages critiques chargées immédiatement
import HomePage from './pages/HomePage';
import LoginPage from './pages/LoginPage';

// Pages avec lazy loading et retry
const DashboardPage = lazyWithRetry(
  () => import('./pages/DashboardPage'),
  3,    // 3 tentatives
  1000  // 1 seconde entre chaque
);

const UserManagementPage = lazyWithRetry(
  () => import('./pages/EnhancedUserManagementPage')
);

function App() {
  return (
    <BrowserRouter>
      <Suspense fallback={<LoadingFallback type="page" />}>
        <Routes>
          <Route path="/" element={<HomePage />} />
          <Route path="/login" element={<LoginPage />} />
          <Route path="/dashboard" element={<DashboardPage />} />
          <Route path="/users" element={<UserManagementPage />} />
        </Routes>
      </Suspense>
    </BrowserRouter>
  );
}

// Préchargement optionnel au hover
function NavigationLink({ to, children }) {
  return (
    <Link 
      to={to}
      onMouseEnter={() => {
        if (to === '/users') {
          preloadComponent(() => import('./pages/EnhancedUserManagementPage'));
        }
      }}
    >
      {children}
    </Link>
  );
}

export default App;
```

---

## 3️⃣ Audit Logs - Exemples Pratiques

### A. Logger la Création d'un Élève

```jsx
import auditLogService, { ENTITY_TYPES, AUDIT_ACTIONS } from '../services/auditLogService';

async function createStudent(studentData) {
  try {
    // Créer l'élève
    const response = await fetch(API_ENDPOINTS.AUTH.REGISTER_EXTENDED, {
      method: 'POST',
      headers: { 'Content-Type': 'application/json' },
      body: JSON.stringify(studentData)
    });

    if (response.ok) {
      const newStudent = await response.json();

      // Logger la création
      await auditLogService.logCreate(
        ENTITY_TYPES.STUDENT,
        newStudent.id,
        `${studentData.firstName} ${studentData.lastName}`
      );

      toast.success('Élève créé avec succès !');
      return newStudent;
    }
  } catch (error) {
    // Logger l'échec aussi
    await auditLogService.log('ERROR', ENTITY_TYPES.STUDENT, null, {
      action: 'CREATE',
      error: error.message,
      data: studentData
    });
    
    toast.error(`Erreur : ${error.message}`);
  }
}
```

### B. Logger une Suppression

```jsx
async function deleteStudent(studentId, studentName) {
  if (!window.confirm(`Supprimer ${studentName} ?`)) return;

  try {
    // Supprimer l'élève
    const response = await fetch(API_ENDPOINTS.USERS.DELETE(studentId), {
      method: 'DELETE'
    });

    if (response.ok) {
      // Logger la suppression
      await auditLogService.logDelete(
        ENTITY_TYPES.STUDENT,
        studentId,
        studentName
      );

      toast.success(`${studentName} supprimé avec succès`);
      await refreshStudentList();
    }
  } catch (error) {
    toast.error(`Erreur : ${error.message}`);
  }
}
```

### C. Logger un Export

```jsx
async function exportStudents(students, format) {
  try {
    // Exporter les données
    if (format === 'csv') {
      exportToCSV(students);
    } else {
      exportToExcel(students);
    }

    // Logger l'export
    await auditLogService.logExport(
      ENTITY_TYPES.STUDENT,
      students.length,
      format.toUpperCase()
    );

    toast.success(`${students.length} élèves exportés`);
  } catch (error) {
    toast.error(`Erreur d'export : ${error.message}`);
  }
}
```

### D. Logger un Import

```jsx
async function importStudents(file) {
  try {
    // Lire et valider le fichier
    const data = await readExcelFile(file);
    const validation = validateCompleteImport(data, 'student');

    if (!validation.canImport) {
      showValidationErrors(validation);
      return;
    }

    // Importer les données valides
    const imported = await bulkCreateStudents(validation.validation.valid);

    // Logger l'import
    await auditLogService.logImport(
      ENTITY_TYPES.STUDENT,
      imported.length,
      file.name
    );

    toast.success(`${imported.length} élèves importés`);
  } catch (error) {
    toast.error(`Erreur d'import : ${error.message}`);
  }
}
```

### E. Consulter les Logs

```jsx
import auditLogService from '../services/auditLogService';

function AuditDashboard() {
  const [logs, setLogs] = useState([]);

  useEffect(() => {
    loadLogs();
  }, []);

  const loadLogs = async () => {
    // Tous les logs
    const allLogs = await auditLogService.getLogs();
    
    // Logs filtrés
    const deleteLogs = await auditLogService.getLogs({
      action: AUDIT_ACTIONS.DELETE,
      entityType: ENTITY_TYPES.STUDENT,
      startDate: '2025-10-01'
    });
    
    setLogs(allLogs);
  };

  return (
    <div>
      <h2>Dernières Actions</h2>
      {logs.map(log => (
        <div key={log.id}>
          {log.userEmail} a {log.action} {log.entityType} 
          le {new Date(log.timestamp).toLocaleString()}
        </div>
      ))}
    </div>
  );
}
```

---

## 4️⃣ Validation Import/Export

### A. Import avec Validation Complète

```jsx
import React, { useState } from 'react';
import { validateCompleteImport } from '../utils/importValidator';
import ImportValidationModal from '../components/ImportValidationModal';
import * as XLSX from 'xlsx';

function ImportStudentsWithValidation() {
  const [validationResult, setValidationResult] = useState(null);
  const [showValidation, setShowValidation] = useState(false);

  const handleFileUpload = async (event) => {
    const file = event.target.files[0];
    if (!file) return;

    try {
      // 1. Lire le fichier Excel
      const data = await readExcelFile(file);
      
      // 2. Valider complètement
      const result = validateCompleteImport(data, 'student');
      
      // 3. Afficher le modal de validation
      setValidationResult(result);
      setShowValidation(true);

      // 4. Logger la tentative d'import
      await auditLogService.log('IMPORT_ATTEMPT', ENTITY_TYPES.STUDENT, null, {
        fileName: file.name,
        totalRows: data.length,
        validRows: result.validation.summary.valid,
        invalidRows: result.validation.summary.invalid
      });

    } catch (error) {
      toast.error(`Erreur de lecture : ${error.message}`);
    }
  };

  const handleConfirmImport = async (validData) => {
    try {
      // Importer les données valides
      const results = [];
      
      for (const student of validData) {
        const response = await fetch(API_ENDPOINTS.AUTH.REGISTER_EXTENDED, {
          method: 'POST',
          headers: { 'Content-Type': 'application/json' },
          body: JSON.stringify({
            ...student,
            role: 'STUDENT',
            password: `${student.lastName.toLowerCase()}2025!`
          })
        });

        if (response.ok) {
          results.push(await response.json());
        }
      }

      // Logger l'import réussi
      await auditLogService.logImport(
        ENTITY_TYPES.STUDENT,
        results.length,
        'Excel'
      );

      toast.success(`${results.length} élèves importés avec succès !`);
      setShowValidation(false);
      await refreshStudentList();

    } catch (error) {
      toast.error(`Erreur d'import : ${error.message}`);
    }
  };

  const readExcelFile = (file) => {
    return new Promise((resolve, reject) => {
      const reader = new FileReader();
      
      reader.onload = (e) => {
        try {
          const data = new Uint8Array(e.target.result);
          const workbook = XLSX.read(data, { type: 'array' });
          const worksheet = workbook.Sheets[workbook.SheetNames[0]];
          const jsonData = XLSX.utils.sheet_to_json(worksheet);
          resolve(jsonData);
        } catch (error) {
          reject(error);
        }
      };
      
      reader.onerror = () => reject(new Error('Erreur de lecture du fichier'));
      reader.readAsArrayBuffer(file);
    });
  };

  return (
    <div>
      <input 
        type="file" 
        accept=".xlsx,.xls,.csv"
        onChange={handleFileUpload}
      />

      <ImportValidationModal
        isOpen={showValidation}
        onClose={() => setShowValidation(false)}
        validationResult={validationResult}
        onConfirm={handleConfirmImport}
        entityType="élèves"
      />
    </div>
  );
}
```

### B. Export avec Validation

```jsx
function ExportStudentsWithValidation() {
  const exportWithAudit = async (students, format) => {
    try {
      // Validation avant export
      if (students.length === 0) {
        toast.warning('Aucun élève à exporter');
        return;
      }

      if (students.length > 10000) {
        if (!window.confirm('Export de plus de 10,000 élèves. Continuer ?')) {
          return;
        }
      }

      // Export
      if (format === 'csv') {
        exportToCSV(students);
      } else {
        exportToExcel(students);
      }

      // Logger l'export
      await auditLogService.logExport(
        ENTITY_TYPES.STUDENT,
        students.length,
        format.toUpperCase()
      );

      toast.success(`${students.length} élèves exportés en ${format.toUpperCase()}`);

    } catch (error) {
      toast.error(`Erreur d'export : ${error.message}`);
    }
  };

  return (
    <div>
      <button onClick={() => exportWithAudit(students, 'csv')}>
        Export CSV
      </button>
      <button onClick={() => exportWithAudit(students, 'excel')}>
        Export Excel
      </button>
    </div>
  );
}
```

---

## 5️⃣ Navigation au Clavier

### A. Modal avec Support Clavier

```jsx
import React from 'react';
import useKeyboardNav from '../hooks/useKeyboardNav';
import { Modal, Button } from './ui';

function ConfirmDeleteModal({ isOpen, onConfirm, onCancel, studentName }) {
  // Navigation au clavier
  useKeyboardNav({
    onEnter: () => {
      if (isOpen) {
        onConfirm();
      }
    },
    onEscape: () => {
      if (isOpen) {
        onCancel();
      }
    },
    enabled: isOpen
  });

  return (
    <Modal
      isOpen={isOpen}
      onClose={onCancel}
      title="Confirmation de Suppression"
    >
      <div className="space-y-4">
        <p>
          Êtes-vous sûr de vouloir supprimer <strong>{studentName}</strong> ?
        </p>
        <p className="text-sm text-gray-600">
          Cette action est irréversible.
        </p>

        <div className="flex justify-end space-x-3">
          <Button 
            variant="ghost" 
            onClick={onCancel}
            aria-label="Annuler la suppression"
            tabIndex={0}
          >
            Annuler (ESC)
          </Button>
          <Button 
            variant="danger" 
            onClick={onConfirm}
            aria-label="Confirmer la suppression"
            tabIndex={0}
            autoFocus
          >
            Confirmer (ENTER)
          </Button>
        </div>
      </div>
    </Modal>
  );
}
```

### B. Liste Navigable au Clavier

```jsx
import React, { useState } from 'react';
import useKeyboardNav from '../hooks/useKeyboardNav';

function NavigableList({ items, onSelect }) {
  const [focusedIndex, setFocusedIndex] = useState(0);

  useKeyboardNav({
    onArrowUp: () => {
      setFocusedIndex(prev => Math.max(0, prev - 1));
    },
    onArrowDown: () => {
      setFocusedIndex(prev => Math.min(items.length - 1, prev + 1));
    },
    onEnter: () => {
      if (items[focusedIndex]) {
        onSelect(items[focusedIndex]);
      }
    }
  });

  return (
    <ul role="listbox" aria-label="Liste des éléments">
      {items.map((item, index) => (
        <li
          key={item.id}
          role="option"
          aria-selected={index === focusedIndex}
          tabIndex={index === focusedIndex ? 0 : -1}
          className={`p-3 border-b ${
            index === focusedIndex ? 'bg-blue-50 border-blue-500' : ''
          }`}
          onClick={() => onSelect(item)}
        >
          {item.name}
        </li>
      ))}
    </ul>
  );
}
```

### C. Formulaire Accessible

```jsx
function AccessibleForm() {
  const [formData, setFormData] = useState({
    firstName: '',
    lastName: '',
    email: ''
  });

  const handleSubmit = (e) => {
    e.preventDefault();
    // Validation et soumission
  };

  useKeyboardNav({
    onEscape: () => {
      if (window.confirm('Annuler la saisie ?')) {
        resetForm();
      }
    }
  });

  return (
    <form onSubmit={handleSubmit} aria-label="Formulaire de création d'élève">
      <div className="space-y-4">
        <div>
          <label 
            htmlFor="firstName" 
            className="block text-sm font-medium text-gray-700"
          >
            Prénom <span className="text-red-500" aria-label="requis">*</span>
          </label>
          <input
            id="firstName"
            type="text"
            required
            value={formData.firstName}
            onChange={(e) => setFormData({...formData, firstName: e.target.value})}
            className="mt-1 block w-full border-gray-300 rounded-md"
            aria-required="true"
            aria-invalid={!formData.firstName}
            aria-describedby="firstName-error"
          />
          {!formData.firstName && (
            <p id="firstName-error" className="text-sm text-red-600" role="alert">
              Le prénom est requis
            </p>
          )}
        </div>

        {/* Autres champs... */}

        <div className="flex justify-end space-x-3">
          <Button 
            type="button" 
            variant="ghost"
            aria-label="Annuler et revenir en arrière"
          >
            Annuler (ESC)
          </Button>
          <Button 
            type="submit"
            aria-label="Créer l'élève"
          >
            Créer (ENTER)
          </Button>
        </div>
      </div>
    </form>
  );
}
```

---

## 🔄 Exemple d'Intégration Complète

### Page Complète avec Toutes les Fonctionnalités

```jsx
import React, { useState } from 'react';
import usePagination from '../hooks/usePagination';
import useKeyboardNav from '../hooks/useKeyboardNav';
import { validateCompleteImport } from '../utils/importValidator';
import auditLogService, { ENTITY_TYPES } from '../services/auditLogService';
import { 
  Card, 
  Button, 
  SearchBar, 
  Badge,
  Modal
} from '../components/ui';
import PaginationControls from '../components/ui/PaginationControls';
import ImportValidationModal from '../components/ImportValidationModal';
import LoadingFallback from '../components/LoadingFallback';

function CompleteStudentManagement() {
  // 1. Pagination
  const {
    data: students,
    loading,
    currentPage,
    totalPages,
    totalItems,
    pageSize,
    goToPage,
    changePageSize,
    refresh
  } = usePagination(
    async ({ page, size }) => fetch(`/api/students?page=${page}&size=${size}`),
    1,
    20
  );

  // 2. États
  const [searchTerm, setSearchTerm] = useState('');
  const [showImportModal, setShowImportModal] = useState(false);
  const [validationResult, setValidationResult] = useState(null);
  const [showDeleteModal, setShowDeleteModal] = useState(false);
  const [selectedStudent, setSelectedStudent] = useState(null);

  // 3. Navigation clavier pour le modal
  useKeyboardNav({
    onEscape: () => {
      if (showDeleteModal) {
        setShowDeleteModal(false);
      }
    },
    enabled: showDeleteModal
  });

  // 4. Import avec validation
  const handleImport = async (file) => {
    const data = await readExcelFile(file);
    const result = validateCompleteImport(data, 'student');
    setValidationResult(result);
    setShowImportModal(true);
  };

  const confirmImport = async (validData) => {
    await bulkCreateStudents(validData);
    await auditLogService.logImport(ENTITY_TYPES.STUDENT, validData.length, 'Excel');
    setShowImportModal(false);
    refresh();
  };

  // 5. Suppression avec audit
  const handleDelete = async () => {
    if (!selectedStudent) return;

    try {
      await deleteStudentAPI(selectedStudent.id);
      
      await auditLogService.logDelete(
        ENTITY_TYPES.STUDENT,
        selectedStudent.id,
        `${selectedStudent.firstName} ${selectedStudent.lastName}`
      );

      setShowDeleteModal(false);
      setSelectedStudent(null);
      refresh();
      toast.success('Élève supprimé');
    } catch (error) {
      toast.error(`Erreur : ${error.message}`);
    }
  };

  // 6. Export avec audit
  const handleExport = async () => {
    exportToExcel(students);
    await auditLogService.logExport(ENTITY_TYPES.STUDENT, students.length, 'Excel');
  };

  if (loading && students.length === 0) {
    return <LoadingFallback type="page" />;
  }

  return (
    <div className="space-y-6">
      {/* Actions */}
      <Card>
        <div className="flex items-center justify-between">
          <SearchBar
            value={searchTerm}
            onChange={setSearchTerm}
            placeholder="Rechercher un élève..."
            className="flex-1 max-w-md"
          />
          
          <div className="flex space-x-2">
            <Button onClick={refresh} variant="outline">
              🔄 Actualiser
            </Button>
            <Button onClick={handleExport} variant="success">
              📤 Exporter
            </Button>
            <input 
              type="file"
              id="import-file"
              accept=".xlsx,.csv"
              onChange={(e) => handleImport(e.target.files[0])}
              className="hidden"
            />
            <Button 
              onClick={() => document.getElementById('import-file').click()}
              variant="primary"
            >
              📥 Importer
            </Button>
          </div>
        </div>
      </Card>

      {/* Liste */}
      <Card>
        <div className="space-y-4">
          {students.map(student => (
            <div 
              key={student.id}
              className="flex items-center justify-between p-4 border-b hover:bg-gray-50"
            >
              <div>
                <h3 className="font-medium">{student.firstName} {student.lastName}</h3>
                <p className="text-sm text-gray-600">{student.email}</p>
                <Badge variant="info">{student.classLevel}</Badge>
              </div>
              <Button
                variant="danger"
                size="sm"
                onClick={() => {
                  setSelectedStudent(student);
                  setShowDeleteModal(true);
                }}
                aria-label={`Supprimer ${student.firstName} ${student.lastName}`}
              >
                Supprimer
              </Button>
            </div>
          ))}
        </div>

        <PaginationControls
          currentPage={currentPage}
          totalPages={totalPages}
          totalItems={totalItems}
          pageSize={pageSize}
          onPageChange={goToPage}
          onPageSizeChange={changePageSize}
          loading={loading}
        />
      </Card>

      {/* Modal de validation import */}
      <ImportValidationModal
        isOpen={showImportModal}
        onClose={() => setShowImportModal(false)}
        validationResult={validationResult}
        onConfirm={confirmImport}
        entityType="élèves"
      />

      {/* Modal de confirmation suppression */}
      <Modal
        isOpen={showDeleteModal}
        onClose={() => setShowDeleteModal(false)}
        title="Confirmer la Suppression"
      >
        {selectedStudent && (
          <>
            <p>
              Supprimer <strong>{selectedStudent.firstName} {selectedStudent.lastName}</strong> ?
            </p>
            <div className="flex justify-end space-x-3 mt-4">
              <Button variant="ghost" onClick={() => setShowDeleteModal(false)}>
                Annuler
              </Button>
              <Button variant="danger" onClick={handleDelete}>
                Confirmer
              </Button>
            </div>
          </>
        )}
      </Modal>
    </div>
  );
}
```

---

## 🎯 Cas d'Usage Avancés

### Pagination avec Recherche

```jsx
const fetchWithSearch = async ({ page, size }) => {
  const params = new URLSearchParams({
    page,
    size,
    search: searchTerm,
    role: selectedRole
  });
  
  return fetch(`/api/users?${params}`);
};

const pagination = usePagination(fetchWithSearch, 1, 20);

// Re-fetch quand les filtres changent
useEffect(() => {
  pagination.refresh();
}, [searchTerm, selectedRole]);
```

### Actions en Lot avec Audit

```jsx
async function bulkDeleteStudents(studentIds) {
  if (!window.confirm(`Supprimer ${studentIds.length} élèves ?`)) {
    return;
  }

  try {
    // Supprimer
    for (const id of studentIds) {
      await fetch(`/api/users/${id}`, { method: 'DELETE' });
    }

    // Logger l'action en lot
    await auditLogService.logBulkAction(
      AUDIT_ACTIONS.DELETE,
      ENTITY_TYPES.STUDENT,
      studentIds,
      { count: studentIds.length }
    );

    toast.success(`${studentIds.length} élèves supprimés`);
    refresh();
  } catch (error) {
    toast.error(`Erreur : ${error.message}`);
  }
}
```

---

## 📚 Ressources Complémentaires

- `PHASE_2_IMPLEMENTATION.md` - Documentation technique
- `GUIDE_INSTALLATION_PHASE_2.md` - Guide d'installation
- `RECAP_PHASE_2_COMPLETE.md` - Récapitulatif complet

---

**Besoin de plus d'exemples ? Consultez le code source des pages !** 🚀

