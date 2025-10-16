const express = require('express');
const cors = require('cors');
const jwt = require('jsonwebtoken');
const bcrypt = require('bcrypt');

const app = express();
const PORT = 8080;

// Middleware
app.use(cors());
app.use(express.json());

// Mock user data
const users = [
  {
    id: 1,
    email: 'student@example.com',
    password: '$2b$10$rOzJqQZ8QxQZ8QxQZ8QxQeO7.8H9K0L1M2N3O4P5Q6R7S8T9U0V1W', // "password"
    firstName: 'John',
    lastName: 'Doe',
    role: 'STUDENT'
  },
  {
    id: 2,
    email: 'teacher@example.com',
    password: '$2b$10$rOzJqQZ8QxQZ8QxQZ8QxQeO7.8H9K0L1M2N3O4P5Q6R7S8T9U0V1W', // "password"
    firstName: 'Jane',
    lastName: 'Smith',
    role: 'TEACHER'
  }
];

// JWT secret (in production, use a more secure secret)
const JWT_SECRET = '404E635266556A586E3272357538782F413F4428472B4B6250645367566B5970';

// Login endpoint
app.post('/api/auth/login', async (req, res) => {
  try {
    const { email, password } = req.body;
    
    // Find user
    const user = users.find(u => u.email === email);
    if (!user) {
      return res.status(400).json({ error: 'Email ou mot de passe incorrect' });
    }
    
    // Check password
    const isPasswordValid = await bcrypt.compare(password, user.password);
    if (!isPasswordValid) {
      return res.status(400).json({ error: 'Email ou mot de passe incorrect' });
    }
    
    // Generate tokens
    const token = jwt.sign(
      { 
        sub: user.email,
        role: user.role
      },
      JWT_SECRET,
      { expiresIn: '15m' }
    );
    
    const refreshToken = jwt.sign(
      { sub: user.email },
      JWT_SECRET,
      { expiresIn: '7d' }
    );
    
    // Return response
    res.json({
      token,
      refreshToken,
      userId: user.id,
      email: user.email,
      firstName: user.firstName,
      lastName: user.lastName,
      fullName: `${user.firstName} ${user.lastName}`,
      role: user.role
    });
  } catch (error) {
    res.status(500).json({ error: 'Erreur serveur' });
  }
});

// Register endpoint
app.post('/api/auth/register', async (req, res) => {
  try {
    const { email, password, firstName, lastName, role } = req.body;
    
    // Check if user already exists
    if (users.find(u => u.email === email)) {
      return res.status(400).json({ error: 'Un utilisateur avec cet email existe déjà' });
    }
    
    // Hash password
    const hashedPassword = await bcrypt.hash(password, 10);
    
    // Create new user
    const newUser = {
      id: users.length + 1,
      email,
      password: hashedPassword,
      firstName,
      lastName,
      role: role.toUpperCase()
    };
    
    users.push(newUser);
    
    // Generate tokens
    const token = jwt.sign(
      { 
        sub: newUser.email,
        role: newUser.role
      },
      JWT_SECRET,
      { expiresIn: '15m' }
    );
    
    const refreshToken = jwt.sign(
      { sub: newUser.email },
      JWT_SECRET,
      { expiresIn: '7d' }
    );
    
    // Return response
    res.json({
      token,
      refreshToken,
      userId: newUser.id,
      email: newUser.email,
      firstName: newUser.firstName,
      lastName: newUser.lastName,
      fullName: `${newUser.firstName} ${newUser.lastName}`,
      role: newUser.role
    });
  } catch (error) {
    res.status(500).json({ error: 'Erreur serveur' });
  }
});

// Verify token endpoint
app.get('/api/auth/verify', (req, res) => {
  try {
    const authHeader = req.headers.authorization;
    if (!authHeader || !authHeader.startsWith('Bearer ')) {
      return res.status(401).json({ valid: false });
    }
    
    const token = authHeader.substring(7);
    
    try {
      const decoded = jwt.verify(token, JWT_SECRET);
      res.json({ valid: true, email: decoded.sub, role: decoded.role });
    } catch (error) {
      res.json({ valid: false });
    }
  } catch (error) {
    res.status(500).json({ error: 'Erreur serveur' });
  }
});

// Start server
app.listen(PORT, () => {
  console.log(`Mock server running on http://localhost:${PORT}`);
});