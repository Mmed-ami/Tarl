// Script de diagnostic pour la page des élèves
const API_BASE_URL = 'http://localhost:8080/api';

async function diagnosticStudents() {
  console.log('🔍 Diagnostic de la page des élèves...\n');

  // Test 1: Vérifier si le backend répond
  console.log('1. Test de connectivité du backend');
  try {
    const healthResponse = await fetch(`${API_BASE_URL}/auth/health`);
    if (healthResponse.ok) {
      const healthData = await healthResponse.json();
      console.log('✅ Backend accessible:', healthData);
    } else {
      console.log(`❌ Backend répond mais avec erreur: ${healthResponse.status}`);
    }
  } catch (error) {
    console.log('❌ Backend inaccessible:', error.message);
    console.log('💡 Vérifiez que le backend est démarré sur le port 8080');
    return;
  }

  // Test 2: Tester l'endpoint des élèves
  console.log('\n2. Test de l\'endpoint /users/students');
  try {
    const studentsResponse = await fetch(`${API_BASE_URL}/users/students`);
    console.log(`Status: ${studentsResponse.status}`);
    console.log(`Headers:`, Object.fromEntries(studentsResponse.headers.entries()));
    
    if (studentsResponse.ok) {
      const students = await studentsResponse.json();
      console.log(`✅ ${students.length} élèves trouvés`);
      
      if (students.length > 0) {
        console.log('\n📋 Premier élève:');
        console.log(JSON.stringify(students[0], null, 2));
      } else {
        console.log('⚠️  Aucun élève dans la base de données');
      }
    } else {
      const errorText = await studentsResponse.text();
      console.log(`❌ Erreur HTTP ${studentsResponse.status}:`, errorText);
    }
  } catch (error) {
    console.log('❌ Erreur lors de l\'appel à l\'endpoint:', error.message);
  }

  // Test 3: Tester l'endpoint public
  console.log('\n3. Test de l\'endpoint public /users/public/all');
  try {
    const allUsersResponse = await fetch(`${API_BASE_URL}/users/public/all`);
    if (allUsersResponse.ok) {
      const allUsers = await allUsersResponse.json();
      const students = allUsers.filter(user => user.role === 'STUDENT');
      console.log(`✅ ${allUsers.length} utilisateurs totaux, ${students.length} élèves`);
    } else {
      console.log(`❌ Erreur sur l'endpoint public: ${allUsersResponse.status}`);
    }
  } catch (error) {
    console.log('❌ Erreur sur l\'endpoint public:', error.message);
  }

  // Test 4: Vérifier la configuration CORS
  console.log('\n4. Test de configuration CORS');
  try {
    const corsResponse = await fetch(`${API_BASE_URL}/users/students`, {
      method: 'OPTIONS'
    });
    console.log(`CORS preflight status: ${corsResponse.status}`);
  } catch (error) {
    console.log('❌ Erreur CORS:', error.message);
  }

  console.log('\n🔧 Actions recommandées:');
  console.log('1. Vérifiez que le backend est démarré: cd backend && ./start-backend.ps1');
  console.log('2. Vérifiez que la base de données contient des élèves');
  console.log('3. Ouvrez la console du navigateur (F12) pour voir les erreurs');
  console.log('4. Vérifiez l\'URL de l\'API dans les variables d\'environnement');
}

// Exécuter le diagnostic
diagnosticStudents();
