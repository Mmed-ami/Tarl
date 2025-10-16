# TARL Platform Architecture

## Overview Diagram

```mermaid
graph TD
    A[Client - React Frontend] --> B[API Gateway - Spring Cloud Gateway]
    
    B --> C[Auth Service - Spring Boot]
    B --> D[Assessment Service - Spring Boot]
    B --> E[Content Service - Spring Boot]
    B --> F[AI Service - Spring Boot]
    B --> G[Analytics Service - Spring Boot]
    
    C --> H[(PostgreSQL - tarl_users)]
    D --> I[(PostgreSQL - tarl_assessments)]
    E --> J[(PostgreSQL - tarl_content)]
    F --> K[(PostgreSQL - tarl_ai)]
    G --> L[(PostgreSQL - tarl_analytics)]
    
    subgraph Frontend
        A
    end
    
    subgraph Backend
        B
        C
        D
        E
        F
        G
        H
        I
        J
        K
        L
    end
    
    style A fill:#4CAF50,stroke:#388E3C
    style B fill:#2196F3,stroke:#0D47A1
    style C fill:#FF9800,stroke:#E65100
    style D fill:#FF9800,stroke:#E65100
    style E fill:#FF9800,stroke:#E65100
    style F fill:#FF9800,stroke:#E65100
    style G fill:#FF9800,stroke:#E65100
    style H fill:#9C27B0,stroke:#4A148C
    style I fill:#9C27B0,stroke:#4A148C
    style J fill:#9C27B0,stroke:#4A148C
    style K fill:#9C27B0,stroke:#4A148C
    style L fill:#9C27B0,stroke:#4A148C
```

## Component Details

### Frontend (React)
- **Technology**: React with Tailwind CSS
- **Features**:
  - Responsive user interface
  - Multi-language support (French, English, Arabic)
  - Role-based dashboards
  - Authentication and user management
  - TARL methodology implementation
  - Adaptive testing system

### API Gateway (Spring Cloud Gateway)
- **Technology**: Spring Cloud Gateway
- **Features**:
  - API routing
  - Load balancing
  - Security filtering
  - Request/response transformation

### Auth Service (Spring Boot)
- **Technology**: Spring Boot with Spring Security
- **Database**: PostgreSQL (tarl_users)
- **Features**:
  - User registration and authentication
  - JWT token management
  - Role-based access control
  - User profile management

### Assessment Service (Spring Boot)
- **Technology**: Spring Boot
- **Database**: PostgreSQL (tarl_assessments)
- **Features**:
  - Assessment creation and management
  - Question bank management
  - Progress tracking
  - Score calculation

### Content Service (Spring Boot)
- **Technology**: Spring Boot
- **Database**: PostgreSQL (tarl_content)
- **Features**:
  - Content management (videos, PDFs, exercises)
  - Content categorization by subject and skill level
  - Content delivery and tracking

### AI Service (Spring Boot)
- **Technology**: Spring Boot
- **Database**: PostgreSQL (tarl_ai)
- **Features**:
  - Learning path generation
  - AI-driven content recommendations
  - Adaptive learning algorithms

### Analytics Service (Spring Boot)
- **Technology**: Spring Boot
- **Database**: PostgreSQL (tarl_analytics)
- **Features**:
  - User progress tracking
  - Class performance analysis
  - Reporting and dashboard data

## Data Flow

1. User accesses frontend application
2. Frontend makes API calls to API Gateway
3. Gateway routes requests to appropriate backend service
4. Backend service processes request and interacts with database
5. Response is returned through Gateway to Frontend

## Security

- JWT-based authentication
- Role-based access control
- Password encryption with BCrypt
- Input validation and sanitization
- HTTPS enforcement

## Deployment

The platform can be deployed using Docker Compose, which manages all services and their dependencies including PostgreSQL databases.