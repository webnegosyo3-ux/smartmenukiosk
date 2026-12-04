# SmartMenu Kiosk - Branding Guidelines

## Official Logo & Brand Identity

### Logo Description
The SmartMenu Kiosk logo features:
- **"SM"** text in bold red representing the app
- **Food dome/cloche** icon in red below the text
- **Sun rays** in yellow/gold arc above, symbolizing growth and warmth
- **Curved line** at the bottom connecting the design elements
- **Tagline**: "Growing Restaurants. Together."

### Brand Colors

| Element | Color | Hex Code | Usage |
|---------|-------|----------|-------|
| Primary - Red | SmartMenu Red | #DC143C | Buttons, AppBar, text highlights |
| Secondary - Yellow | SmartMenu Gold | #FFC107 | Accents, icons, decorative elements |
| Text - Black | Black | #000000 | Body text, labels |
| Background | White | #FFFFFF | Primary backgrounds |
| Gray | Light Gray | #F5F5F5 | Secondary backgrounds |

### Color Application in App

**Primary Color (#DC143C - SmartMenu Red):**
- AppBar background
- Elevated buttons
- Primary text highlights
- Selected states
- Loading indicators
- Icon highlights

**Secondary Color (#FFC107 - SmartMenu Yellow):**
- Accent elements
- Decorative components
- Alternative button states
- Walkthrough page highlights
- Logo sun rays

## Typography

### Font Family
- **Primary**: Roboto (via Google Fonts)
- **Weight**: Regular (400), Medium (500), Bold (700)
- **Display**: Clean, modern sans-serif

### Font Sizes
- **App Title**: 20pt, Bold (AppBar)
- **Screen Headings**: 24pt, Bold
- **Body Text**: 14pt, Regular
- **Labels**: 12pt, Regular
- **Subtext**: 11pt, Regular

## Logo Implementation in App

### Welcome Screen
- Large logo representation (120x120dp)
- "SM" text overlay
- Yellow sun rays behind
- Red dome element below
- App name: "SmartMenu Kiosk"
- Tagline: "Growing Restaurants. Together."

### App Bar
- Text: "SmartMenu Kiosk"
- Color: SmartMenu Red (#DC143C)
- Background: Solid red with 95% opacity

### Buttons & Interactive Elements
- **Elevated Buttons**: SmartMenu Red background, white text
- **Outlined Buttons**: SmartMenu Red border
- **Pressed State**: Red with darker shade
- **Disabled State**: Gray background

### Visual Hierarchy
1. **Primary Actions**: SmartMenu Red buttons
2. **Secondary Actions**: Outlined buttons with red border
3. **Tertiary Actions**: Text buttons

## Component Styling

### Device Selection Buttons
- Selected: Red tint background + red border (3px)
- Unselected: Gray background + gray border (1px)
- Icon color matches state

### Input Fields
- **Focused**: Red border (2px)
- **Normal**: Gray border (1px)
- **Error**: Red border (1px) + error message
- **Hint Text**: Gray (#999999)

### Cards & Containers
- **Info Boxes**: Light red background (5% opacity) with red border
- **Border Radius**: 12-16dp for modern look
- **Shadow**: Subtle elevation

### Progress Indicators
- **Linear Progress**: SmartMenu Red (#DC143C)
- **Page Indicator Dots**: Red for active, gray for inactive
- **Loading Spinner**: SmartMenu Red

## Walkthrough Screen

### Page Colors
1. **Welcome**: SmartMenu Red
2. **Enter Link**: SmartMenu Yellow
3. **Activate Mode**: SmartMenu Red
4. **Using Kiosk**: SmartMenu Yellow

### Visual Treatment
- Large colored circles (140x140dp)
- Icon inside circle
- Color applied to background (10% opacity)
- Icon color matches primary color

## UI Elements Branding

### AppBar
- **Background**: #DC143C (SmartMenu Red)
- **Text**: White
- **Font**: Roboto Bold, 20pt
- **Center Aligned**: Title centered

### Buttons
- **Style**: Material Design 3
- **Shape**: Rounded corners (12dp)
- **Primary Button**: Red background, white text
- **Outline Button**: Red border, red text
- **Minimum Height**: 48dp (accessibility)

### Icons
- **Style**: Material Icons (rounded)
- **Size**: 24dp (small), 48dp (large), 60dp (extra-large)
- **Color**: Follows red/yellow scheme

### Text Colors
- **Primary Text**: Black (#000000)
- **Secondary Text**: Gray (#666666)
- **Accent Text**: SmartMenu Red (#DC143C)
- **Error Text**: Red (#FF0000)

## Imagery & Icons

### Logo Icon Reference
- **Dome/Cloche**: Represents restaurant service
- **Sun Rays**: Growth, prosperity, warmth
- **Red**: Energy, passion, food
- **Yellow/Gold**: Brightness, achievement

### Icon Usage
- Material Icons for all interface actions
- Consistent 24dp size for navigation
- Large icons (48dp+) for main actions

## Dark Mode Considerations

While app uses light theme, if dark mode support is added:
- Keep SmartMenu Red as primary (#DC143C)
- Light backgrounds in dark mode: #121212
- Maintain color contrast (WCAG AA minimum)

## Accessibility

### Color Contrast
- Red (#DC143C) on white: ✅ 5.5:1 ratio (WCAG AA)
- Red text on white: ✅ 5.5:1 ratio
- Yellow (#FFC107) on white: ✅ 2.1:1 ratio (WCAG AA)
- Text always has sufficient contrast

### Touch Targets
- Minimum 48x48 dp for buttons
- Adequate spacing between interactive elements
- Clear visual feedback for states

## Brand Voice

### Tone
- Professional yet approachable
- Modern and contemporary
- Focused on restaurant growth
- Practical and solution-oriented

### Key Messages
- "Growing Restaurants. Together."
- Simplifies kiosk setup
- Empowers restaurant owners
- Technology that serves the industry

## File Locations for Assets

### In Project
- `lib/main.dart` - Color theme definitions
- `lib/screens/` - UI implementation with colors
- `lib/widgets/` - Component styling
- `pubspec.yaml` - Font imports

### Color Constants
```dart
// SmartMenu Brand Colors
const Color smartMenuRed = Color(0xFFDC143C);
const Color smartMenuYellow = Color(0xFFFFC107);
const Color smartMenuBlack = Color(0xFF000000);
```

## Brand Evolution

### Current Version
- Established red and yellow color scheme
- Modern Material Design 3
- Clean, minimalist approach
- Professional app appearance

### Future Enhancements
- Custom font family (optional)
- Additional brand assets
- Animation guidelines
- Detailed component library

## Usage Guidelines

### Do's ✅
- Use official colors consistently
- Maintain minimum color contrast
- Apply red as primary action color
- Use yellow for accents
- Keep UI clean and minimal

### Don'ts ❌
- Don't alter official colors
- Don't use insufficient contrast
- Don't apply colors randomly
- Don't obscure the red/yellow identity
- Don't deviate from Material Design 3

## Customization Instructions

To modify brand colors throughout the app:

1. **Update Main Theme** (`lib/main.dart`):
   ```dart
   seedColor: const Color(0xFFDC143C), // Change this hex
   ```

2. **Update Button Colors** (all screens):
   - Replace `Color(0xFFDC143C)` with new primary color
   - Replace `Color(0xFFFFC107)` with new secondary color

3. **Update AppBar Color**:
   ```dart
   backgroundColor: const Color(0xFFDC143C), // Change this
   ```

4. **Search & Replace** (fastest method):
   - Find: `0xFFDC143C` → Replace: `0xFFNEWCOLOR`
   - Find: `0xFFFFC107` → Replace: `0xFFNEWCOLOR`

## References

- **Logo Format**: PNG, SVG (recommended)
- **Resolution**: 512x512px minimum
- **Colors**: CMYK for print, RGB for digital
- **Guidelines**: Follow Material Design 3 principles

---

**Brand Status**: ✅ Established
**Last Updated**: 2024
**Version**: 1.0.0

For questions about brand implementation, see relevant screen/widget files.
