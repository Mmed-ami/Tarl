# Testing Framework Documentation

## Overview

This document describes the testing framework for the TARL Platform, covering both backend services and frontend components.

## Backend Testing

### Technologies

- JUnit 5 for unit testing
- Mockito for mocking dependencies
- Testcontainers for integration testing with PostgreSQL
- Spring Boot Test for testing Spring components

### Unit Testing

Unit tests focus on individual components without external dependencies. Each service class should have corresponding unit tests.

#### Example Unit Test Structure

```java
@ExtendWith(MockitoExtension.class)
class UserServiceTest {
    
    @Mock
    private UserRepository userRepository;
    
    @InjectMocks
    private UserService userService;
    
    @Test
    void shouldRegisterUser() {
        // Given
        UserRegistrationDto registrationDto = new UserRegistrationDto();
        registrationDto.setEmail("test@example.com");
        registrationDto.setPassword("password");
        registrationDto.setFirstName("Test");
        registrationDto.setLastName("User");
        registrationDto.setRole("STUDENT");
        
        User user = new User();
        user.setId(1L);
        user.setEmail("test@example.com");
        user.setFirstName("Test");
        user.setLastName("User");
        user.setRole(UserRole.STUDENT);
        
        when(userRepository.save(any(User.class))).thenReturn(user);
        
        // When
        User result = userService.registerUser(registrationDto);
        
        // Then
        assertThat(result).isNotNull();
        assertThat(result.getEmail()).isEqualTo("test@example.com");
        verify(userRepository).save(any(User.class));
    }
}
```

### Integration Testing

Integration tests verify that different components work together correctly. These tests use Testcontainers to run against actual PostgreSQL databases.

#### Example Integration Test Structure

```java
@SpringBootTest
@Testcontainers
class UserServiceIntegrationTest {
    
    @Container
    static PostgreSQLContainer<?> postgres = new PostgreSQLContainer<>("postgres:15")
            .withDatabaseName("tarl_users_test")
            .withUsername("test")
            .withPassword("test");
    
    @DynamicPropertySource
    static void configureProperties(DynamicPropertyRegistry registry) {
        registry.add("spring.datasource.url", postgres::getJdbcUrl);
        registry.add("spring.datasource.username", postgres::getUsername);
        registry.add("spring.datasource.password", postgres::getPassword);
    }
    
    @Autowired
    private UserService userService;
    
    @Test
    void shouldAuthenticateUser() {
        // Given
        UserRegistrationDto registrationDto = new UserRegistrationDto();
        registrationDto.setEmail("test@example.com");
        registrationDto.setPassword("password");
        registrationDto.setFirstName("Test");
        registrationDto.setLastName("User");
        registrationDto.setRole("STUDENT");
        
        // Register user
        userService.registerUser(registrationDto);
        
        // When
        LoginDto loginDto = new LoginDto();
        loginDto.setEmail("test@example.com");
        loginDto.setPassword("password");
        
        // Then
        assertThatNoException().isThrownBy(() -> {
            userService.authenticateUser(loginDto);
        });
    }
}
```

### API Testing

API tests verify that REST endpoints work correctly using MockMvc.

#### Example API Test Structure

```java
@SpringBootTest
@AutoConfigureTestDatabase
@AutoConfigureMockMvc
class AuthControllerTest {
    
    @Autowired
    private MockMvc mockMvc;
    
    @Test
    void shouldRegisterUser() throws Exception {
        // Given
        String userJson = "{"
                + "\"email\":\"test@example.com\","
                + "\"password\":\"password\","
                + "\"firstName\":\"Test\","
                + "\"lastName\":\"User\","
                + "\"role\":\"STUDENT\""
                + "}";
        
        // When/Then
        mockMvc.perform(post("/api/auth/register")
                .contentType(MediaType.APPLICATION_JSON)
                .content(userJson))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.email").value("test@example.com"));
    }
}
```

## Frontend Testing

### Technologies

- Jest for unit testing
- React Testing Library for component testing
- Cypress for end-to-end testing

### Unit Testing Components

Unit tests for React components focus on rendering and basic functionality.

#### Example Component Test Structure

```javascript
import { render, screen } from '@testing-library/react';
import LoginPage from './LoginPage';

test('renders login form', () => {
  // When
  render(<LoginPage />);
  
  // Then
  expect(screen.getByText('Connexion')).toBeInTheDocument();
  expect(screen.getByLabelText('Email')).toBeInTheDocument();
  expect(screen.getByLabelText('Mot de passe')).toBeInTheDocument();
});
```

### Integration Testing Services

Integration tests for services verify that API calls work correctly.

#### Example Service Test Structure

```javascript
import { login } from './authService';

global.fetch = jest.fn();

test('should login user', async () => {
  // Given
  const mockResponse = {
    token: 'jwt_token',
    refreshToken: 'refresh_token',
    userId: 1,
    email: 'test@example.com',
    firstName: 'Test',
    lastName: 'User',
    role: 'STUDENT'
  };
  
  fetch.mockResolvedValueOnce({
    ok: true,
    json: () => Promise.resolve(mockResponse)
  });
  
  // When
  const result = await login('test@example.com', 'password');
  
  // Then
  expect(result).toEqual(mockResponse);
  expect(fetch).toHaveBeenCalledWith(
    'http://localhost:8080/api/auth/login',
    expect.any(Object)
  );
});
```

### End-to-End Testing

End-to-end tests simulate user interactions with the application.

#### Example E2E Test Structure

```javascript
describe('Login Flow', () => {
  it('should login successfully', () => {
    // Given
    cy.visit('/login');
    
    // When
    cy.get('[data-testid="email-input"]').type('test@example.com');
    cy.get('[data-testid="password-input"]').type('password');
    cy.get('[data-testid="login-button"]').click();
    
    // Then
    cy.url().should('include', '/dashboard');
    cy.get('[data-testid="welcome-message"]').should('contain', 'Bienvenue');
  });
});
```

## Running Tests

### Backend Tests

To run backend tests:

```bash
# Run all tests
./mvnw test

# Run tests for a specific service
./mvnw test -pl user-service

# Run tests with coverage
./mvnw test jacoco:report
```

### Frontend Tests

To run frontend tests:

```bash
# Run all tests
npm test

# Run tests in watch mode
npm run test:watch

# Run end-to-end tests
npm run test:e2e

# Run tests with coverage
npm run test:coverage
```

## Test Coverage

The testing framework aims for the following coverage targets:

- Unit tests: 80% coverage for service classes
- Integration tests: 70% coverage for API endpoints
- Component tests: 85% coverage for React components
- End-to-end tests: 60% coverage for critical user flows

## Continuous Integration

Tests are automatically run in the CI pipeline using GitHub Actions:

```yaml
name: Test
on: [push, pull_request]
jobs:
  test:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v3
      - name: Set up JDK 17
        uses: actions/setup-java@v3
        with:
          java-version: '17'
          distribution: 'temurin'
      - name: Run backend tests
        run: ./mvnw test
      - name: Run frontend tests
        run: |
          cd frontend
          npm ci
          npm test
```

## Best Practices

1. **Test Isolation**: Each test should be independent and not rely on state from other tests
2. **Descriptive Names**: Test names should clearly describe what is being tested
3. **Arrange-Act-Assert**: Structure tests with clear setup, execution, and verification phases
4. **Mock External Dependencies**: Use mocks to isolate the code under test
5. **Test Edge Cases**: Include tests for error conditions and boundary values
6. **Maintain Test Data**: Keep test data clean and relevant to the test scenario