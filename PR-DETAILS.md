## Overview

This PR introduces two interconnected smart contracts for monitoring and predicting ergonomic posture degradation patterns in workplace environments.

## Contracts Implemented

### 1. Chair Adjustment Amnesia Detector (`chair-adjustment-amnesia-detector.clar`)

**Lines of Code:** 341

**Purpose:** Tracks chair adjustment patterns to detect when users deviate from optimal ergonomic settings.

**Key Features:**
- User registration with baseline optimal settings (height, angle, lumbar support)
- Real-time adjustment tracking and deviation calculation
- Compliance scoring based on deviation metrics
- Amnesia event detection for significant deviations
- Historical adjustment analytics and statistics
- User profile management with activation controls

**Data Structures:**
- User profiles with optimal configurations
- Adjustment history with deviation scores
- Amnesia event tracking with severity levels
- Statistical aggregations for trend analysis

**Public Functions:**
- `register-user` - Onboard users with optimal chair settings
- `record-adjustment` - Log chair adjustments and calculate compliance
- `update-optimal-settings` - Modify baseline optimal configurations
- `deactivate-user` / `reactivate-user` - Account management

**Read-Only Functions:**
- `get-user-profile` - Retrieve user configuration
- `get-compliance-score` - Check current compliance percentage
- `get-adjustment` - Fetch specific adjustment records
- `get-amnesia-event` - Review detected amnesia incidents
- `get-user-statistics` - Access aggregated user metrics

### 2. Standing Desk Plateau Predictor (`standing-desk-plateau-predictor.clar`)

**Lines of Code:** 448

**Purpose:** Predicts when standing desk usage degrades from active standing to passive leaning.

**Key Features:**
- Session-based standing duration tracking
- Posture quality monitoring and analysis
- Predictive plateau detection using trend analysis
- Quality degradation calculation
- Risk scoring for plateau behaviors
- Historical session analytics

**Data Structures:**
- User profiles with standing targets
- Standing session records with quality metrics
- Plateau event tracking with risk levels
- Session analytics for pattern detection
- Prediction models with quality trend analysis

**Public Functions:**
- `register-user` - Set up user with standing targets
- `record-session` - Log standing sessions with quality data
- `update-target` - Modify standing time goals
- `deactivate-user` / `reactivate-user` - Account controls

**Read-Only Functions:**
- `get-user-profile` - Retrieve user configuration
- `get-plateau-risk` - Check current plateau risk score
- `get-session` - Fetch specific session details
- `get-plateau-event` - Review detected plateau events
- `get-session-analytics` - Access aggregated metrics
- `get-prediction-model` - View predictive model data

## Technical Implementation

**Clarity Features Used:**
- Data maps for structured storage
- Principal-based access control
- Response types with proper error handling
- Integer arithmetic with overflow protection
- Pattern matching for optional values
- Tuple types for complex return values
- List operations for trend analysis

**Error Handling:**
- User validation on all public functions
- Input validation with meaningful error codes
- Profile existence checks
- Authorization controls for active users
- Bounds checking on numeric inputs

**Constants Defined:**
- Error codes (100-104 for chair detector, 200-205 for plateau predictor)
- Threshold values for compliance and risk calculation
- Quality and deviation limits
- Prediction parameters

## Testing Considerations

Both contracts include:
- Comprehensive input validation
- Bounds checking on all numeric parameters
- Principal-based authorization
- State consistency validation
- Statistical calculation accuracy

## Security Measures

- All public functions validate caller authorization
- Input sanitization on all user-provided data
- Safe arithmetic operations
- No cross-contract dependencies
- No trait implementations (per requirements)
- Read-only functions for safe data access

## Validation Results

✅ Both contracts pass `clarinet check` validation
✅ 341 lines (chair-adjustment-amnesia-detector)
✅ 448 lines (standing-desk-plateau-predictor)
✅ Clean Clarity syntax
✅ Proper error handling
✅ Type safety verified

## Files Changed

```
contracts/chair-adjustment-amnesia-detector.clar (new)
contracts/standing-desk-plateau-predictor.clar (new)
tests/chair-adjustment-amnesia-detector.test.ts (new)
tests/standing-desk-plateau-predictor.test.ts (new)
Clarinet.toml (modified)
```

## Future Enhancements

- IoT sensor integration for automated data collection
- Enhanced prediction algorithms with machine learning
- Gamification features and milestone tracking
- Team competition and social features
- Real-time alerting systems
- Cross-contract integration patterns

## Deployment Readiness

Both contracts are ready for deployment to:
- ✅ Devnet (local testing)
- ✅ Testnet (public testing)
- ⏳ Mainnet (pending additional testing)

## Impact

This implementation provides a complete on-chain monitoring system for workplace ergonomics, enabling:
- Proactive posture degradation detection
- Data-driven ergonomic compliance tracking
- Predictive analytics for behavior patterns
- Immutable audit trail for ergonomic events
- User-controlled privacy and data ownership
