# Melo Mobile Project Structure

```
lib/
├── core/                           
│   ├── di/                        # Dependency injection
│   ├── network/                   # Network related utilities
│   ├── storage/                   # Local storage utilities
│   ├── theme/                     # App theming
│   ├── utils/                     # Common utilities
│   └── widgets/                   # Shared widgets
│
├── features/
│   ├── auth/                      # Auth Bounded Context
│   │   ├── api/                   # API for other contexts to use auth features
│   │   ├── application/          # Use cases & business logic
│   │   ├── domain/               # Entities & repository interfaces
│   │   ├── infrastructure/       # Repository implementations & data sources
│   │   └── presentation/         # UI components
│   │
│   ├── journal_entry/            # Journal Entry Bounded Context
│   │   ├── api/                  # API for mood data, entries access
│   │   │   ├── dto/             # Data transfer objects
│   │   │   ├── mappers/         # DTO <-> Entity mappers
│   │   │   └── services/        # API services for other contexts
│   │   ├── application/         
│   │   │   ├── mood/            # Mood selection use cases
│   │   │   ├── gratitude/       # Gratitude entry use cases
│   │   │   ├── prompts/         # Daily prompts use cases
│   │   │   └── export/          # Data export use cases
│   │   ├── domain/              
│   │   │   ├── entities/        
│   │   │   └── repositories/    
│   │   ├── infrastructure/      
│   │   │   ├── repositories/    
│   │   │   └── datasources/     
│   │   └── presentation/        
│   │       ├── bloc/            
│   │       ├── pages/           
│   │       └── widgets/         
│   │
│   ├── analytics/               # Analytics Bounded Context
│   │   ├── api/                 # API for analytics data access
│   │   │   ├── dto/            # Analytics data transfer objects
│   │   │   ├── mappers/        # DTO <-> Entity mappers
│   │   │   └── services/       # Analytics services for other contexts
│   │   ├── application/        
│   │   │   ├── trends/         # Trend analysis use cases
│   │   │   ├── streaks/        # Streak tracking use cases
│   │   │   └── reminders/      # Reminder management use cases
│   │   ├── domain/             
│   │   │   ├── entities/       
│   │   │   └── repositories/   
│   │   ├── infrastructure/     
│   │   │   ├── repositories/   
│   │   │   └── datasources/    
│   │   └── presentation/       
│   │       ├── bloc/           
│   │       ├── pages/          
│   │       └── widgets/        
│   │
│   └── admin/                  # Admin Bounded Context
│       ├── api/                # API for admin operations
│       │   ├── dto/           # Admin data transfer objects
│       │   ├── mappers/       # DTO <-> Entity mappers
│       │   └── services/      # Admin services for other contexts
│       ├── application/       
│       │   ├── prompts/       # Prompt management use cases
│       │   ├── users/         # User management use cases
│       │   └── subscriptions/ # Subscription management use cases
│       ├── domain/            
│       │   ├── entities/      
│       │   └── repositories/  
│       ├── infrastructure/    
│       │   ├── repositories/  
│       │   └── datasources/   
│       └── presentation/      
│           ├── bloc/          
│           ├── pages/         
│           └── widgets/       
│
└── main.dart                   # Entry point of the application
```

## Inter-Context Communication

Each bounded context exposes its API layer which contains:
- **DTOs**: Data Transfer Objects for safe data exchange
- **Mappers**: Convert between DTOs and domain entities
- **Services**: Clean interfaces for other contexts to use

### API Layer Usage Examples:

1. **Journal Entry API**
   - Analytics context uses it to fetch mood data for trends
   - Admin context uses it to access journal statistics

2. **Analytics API**
   - Journal Entry context uses it to show user's streaks
   - Admin context uses it for dashboard data

3. **Admin API**
   - Journal Entry context uses it to fetch daily prompts
   - Analytics context uses it for user subscription status

4. **Auth API**
   - All contexts use it for user authentication and authorization

## Key Features by Developer

### Developer 1: Journal Entry Core
- Mood Selection with Emoji Scale
- Gratitude Text Entry
- Daily Featured Prompts
- Calendar View
- Local Database Storage
- Data Export

### Developer 2: Analytics & Reminders Core
- Mood Trend Charts
- Streak Tracking
- Daily Reminders
- Offline-First Architecture
- Cross-Device Sync
- Dark Mode Support

### Developer 3: Admin Panel Core
- Prompt Management
- Analytics Dashboard
- User Management
- Subscription Management
