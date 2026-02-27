# Media App Design System Guide

## Overview
This document outlines the design system, color palette, typography, and component styles used throughout the Media App.

## Design Principles
- **Clean & Minimal**: Avoid visual clutter, prioritize content
- **Accessible**: WCAG 2.1 AA compliant with proper contrast ratios
- **Responsive**: Mobile-first design that works on all devices
- **Consistent**: Unified visual language across all pages
- **Modern**: Contemporary design with subtle animations and transitions

## Color Palette

### Primary Colors
- **Primary Blue**: `#3B82F6` - Main action color
- **Primary Dark**: `#1E40AF` - Hover/active states
- **Accent Purple**: `#8B5CF6` - Secondary actions and highlights

### Semantic Colors
- **Success Green**: `#10B981` - Positive actions, confirmations
- **Warning Amber**: `#F59E0B` - Cautions, warnings
- **Danger Red**: `#EF4444` - Destructive actions, errors
- **Info Blue**: `#0EA5E9` - Informational messages

### Neutral Colors
- **White**: `#FFFFFF` - Backgrounds, cards
- **Gray-50**: `#F9FAFB` - Very light backgrounds
- **Gray-100**: `#F3F4F6` - Light backgrounds
- **Gray-500**: `#6B7280` - Secondary text
- **Gray-900**: `#111827` - Primary text/headings

## Typography

### Font Family
- **Primary Font**: System UI stack (San Francisco, Segoe UI, Helvetica)
- **Code Font**: Monospace stack for code examples

### Font Sizes & Weights
- **H1** (Headings): 32px / 36px, Bold (700)
- **H2** (Subheadings): 24px, Semibold (600)
- **H3** (Tertiary): 20px, Semibold (600)
- **Body**: 16px, Regular (400)
- **Small**: 14px, Regular (400)
- **Tiny**: 12px, Regular (400)

## Components

### Buttons
All buttons use consistent styling with rounded corners (8px) and smooth transitions.

#### Button States
- **Default**: Full color, box-shadow on hover
- **Hover**: Slightly darker background
- **Active**: Enhanced shadow
- **Disabled**: Reduced opacity (50%) and cursor not-allowed

#### Button Variants

**Primary Button** (`.btn-primary`)
- Background: Blue-600
- Text: White
- Usage: Main actions like "Save", "Submit", "Update"

**Secondary Button** (`.btn-secondary`)
- Background: Gray-200
- Text: Gray-800
- Usage: Cancel, back, alternative actions

**Danger Button** (`.btn-danger`)
- Background: Red-600
- Text: White
- Usage: Delete, remove, destructive actions

### Form Fields

#### Input Styling (`.form-input`)
- Border: 1px gray-300
- Focus state: Blue ring + border-transparent
- Height: 44px (mobile accessible)
- Padding: 8px 16px
- Border-radius: 8px
- Transition: 200ms smooth

#### Labels (`.form-label`)
- Font-size: 14px
- Font-weight: 500
- Color: Gray-700
- Margin-bottom: 4px

#### Form Groups (`.form-group`)
- Margin-bottom: 24px
- Consistent spacing between fields

### Cards
- Background: White
- Border-radius: 12px
- Box-shadow: 0 1px 3px rgba(0,0,0,0.1)
- Padding: 24px (desktop), 16px (mobile)

### Alert Boxes

#### Error Alert
- Background: Red-50
- Border-left: 4px solid Red-500
- Text: Red-800

#### Warning Alert
- Background: Amber-50
- Border-left: 4px solid Amber-500
- Text: Amber-800

#### Info Alert
- Background: Blue-50
- Border-left: 4px solid Blue-500
- Text: Blue-800

#### Success Alert
- Background: Green-50
- Border-left: 4px solid Green-500
- Text: Green-800

## Spacing Scale
```
xs: 4px
sm: 8px
md: 12px
lg: 16px
xl: 24px
2xl: 32px
3xl: 48px
```

## Shadows
- **sm**: 0 1px 2px rgba(0,0,0,0.05)
- **md**: 0 4px 6px rgba(0,0,0,0.07)
- **lg**: 0 10px 15px rgba(0,0,0,0.1)

## Breakpoints
- **Mobile**: < 640px
- **Tablet**: 640px - 1024px
- **Desktop**: > 1024px

## Responsive Design
Use Tailwind's responsive prefixes:
- `sm:` - 640px and up
- `md:` - 768px and up
- `lg:` - 1024px and up
- `xl:` - 1280px and up

## Animation & Transitions
- **Default Duration**: 200ms
- **Easing**: ease-in-out
- Use `transition` class on interactive elements

## Accessibility Guidelines
1. **Color Contrast**: Minimum WCAG AA (4.5:1 for text)
2. **Touch Targets**: Minimum 44x44px for mobile
3. **Focus States**: Always visible with 2px ring
4. **Semantic HTML**: Use proper heading hierarchy
5. **ARIA Labels**: Add where necessary
6. **Keyboard Navigation**: Tab through interactive elements

## Implementation Examples

### Using Custom Components

#### Form Field
```erb
<div class="form-group">
  <%= f.label :email, class: "form-label" %>
  <%= f.email_field :email, class: "form-input" %>
</div>
```

#### Buttons
```erb
<%= link_to "Save", path, class: "btn-primary" %>
<%= link_to "Cancel", path, class: "btn-secondary" %>
```

#### Alert
```erb
<div class="bg-blue-50 border-l-4 border-blue-500 p-4 rounded-lg">
  <p class="text-blue-800">This is an informational message</p>
</div>
```

## Future Enhancements
- [ ] Dark mode theme
- [ ] Custom design tokens
- [ ] Extended icon library
- [ ] Animation library for transitions
- [ ] Form validation styling
- [ ] Loading skeleton components

## Resources
- [Tailwind CSS Documentation](https://tailwindcss.com)
- [Heroicons](https://heroicons.com) - Icon library
- [WCAG Guidelines](https://www.w3.org/WAI/WCAG21/quickref/)
