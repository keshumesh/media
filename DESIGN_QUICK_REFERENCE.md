# Design System Quick Reference

## Color Palette Quick Reference

### Primary Colors
| Color | Tailwind Class | Use Case |
|-------|---|---|
| Blue | `bg-blue-600` / `text-blue-600` | Primary actions, brand color |
| Purple | `bg-purple-600` / `text-purple-600` | Secondary highlights |
| Gray | `bg-gray-200` / `text-gray-800` | Neutral, secondary buttons |

### Semantic Colors
| Color | Tailwind Class | Use Case |
|-------|---|---|
| Green | `bg-green-600` / `text-green-600` | Success, confirmations |
| Red | `bg-red-600` / `text-red-600` | Errors, destructive actions |
| Amber | `bg-amber-500` / `text-amber-800` | Warnings, cautions |
| Blue | `bg-blue-500` / `text-blue-800` | Information, tips |

## Common Class Patterns

### Buttons
```erb
Primary:     class="btn-primary"
Secondary:   class="btn-secondary"
Danger:      class="btn-danger"
Success:     class="btn-success"
Small:       class="btn-primary btn-sm"
Large:       class="btn-primary btn-lg"
```

### Form Fields
```erb
Regular Input:   class="form-input"
Textarea:        class="form-textarea"
With Label:      class="form-label"
With Help Text:  <p class="form-help">Help text</p>
```

### Spacing (Single sided)
```
xs = 4px    | mt-1, mb-1, ml-1, mr-1
sm = 8px    | mt-2, mb-2, ml-2, mr-2
md = 12px   | mt-3, mb-3, ml-3, mr-3
lg = 16px   | mt-4, mb-4, ml-4, mr-4
xl = 24px   | mt-6, mb-6, ml-6, mr-6
2xl = 32px  | mt-8, mb-8, ml-8, mr-8
3xl = 48px  | mt-12, mb-12, ml-12, mr-12
```

### Spacing (Multiple sides)
```
X-axis (left-right): mx = margin, px = padding
Y-axis (top-bottom): my = margin, py = padding
All sides: m = margin, p = padding
```

### Text Sizes
```
H1: text-4xl font-bold
H2: text-2xl font-semibold  
H3: text-xl font-semibold
Body: text-base (default)
Small: text-sm
Tiny: text-xs
```

### Responsive Breakpoints
```
Mobile First (default, < 640px)
sm:     640px  (tablets)
md:     768px
lg:    1024px  (desktops)
xl:    1280px  (large screens)
2xl:   1536px

Usage: <div class="block sm:hidden lg:block">
```

## Display & Visibility

### Display Types
```
block           | Display as block element
inline          | Display as inline element
inline-block    | Display as inline-block
flex            | Use flexbox layout
grid            | Use CSS grid layout
hidden          | Display: none
```

### Flex Utilities
```
justify-start     | Align left
justify-center    | Align center
justify-between   | Space between
justify-end       | Align right
items-start       | Vertical start
items-center      | Vertical center
items-end         | Vertical end
gap-4             | Gap between items
```

### Grid
```
grid-cols-1     | Single column
grid-cols-2     | Two columns
grid-cols-3     | Three columns
grid-cols-4     | Four columns
gap-4           | Grid gap
```

## Borders & Shadows

### Borders
```
border              | All sides, 1px, #E5E7EB
border-t            | Top only
border-b            | Bottom only
border-l            | Left only
border-r            | Right only
border-2            | 2px border
border-gray-300     | Gray color
rounded-lg          | 8px border-radius
rounded-xl          | 12px border-radius
```

### Shadows
```
shadow-sm       | Small shadow
shadow-md       | Medium shadow (hover effect)
shadow-lg       | Large shadow
hover:shadow-lg | Shadow on hover
transition-shadow | Smooth transition
```

## Opacity & Effects

### Opacity
```
opacity-50      | 50% transparent
opacity-75      | 75% visible
opacity-100     | Fully visible (default)
hover:opacity-80 | Change on hover
```

### Transitions
```
transition           | Default. Duration: 150ms
transition-colors   | Only color property
transition-all      | All properties
duration-200        | 200ms duration
ease-in-out        | easing function
```

## Common Component Patterns

### Card Container
```erb
<div class="card">
  <div class="card-header">
    <h2 class="text-lg font-semibold">Title</h2>
  </div>
  <div class="card-body">
    Content here
  </div>
</div>
```

### Centered Content
```erb
<div class="flex items-center justify-center min-h-screen">
  <div>Centered Content</div>
</div>
```

### 2-Column Layout
```erb
<div class="grid grid-cols-1 md:grid-cols-2 gap-4">
  <div>Left Column</div>
  <div>Right Column</div>
</div>
```

### Form Section
```erb
<div class="form-group">
  <%= f.label :field_name, class: "form-label" %>
  <%= f.text_field :field_name, class: "form-input" %>
  <p class="form-help">Help text here</p>
</div>
```

### Alert Box
```erb
<div class="alert alert-error">
  <p class="alert-title">Error!</p>
  <p class="alert-message">Something went wrong.</p>
</div>
```

### Badge
```erb
<span class="badge badge-success">Active</span>
<span class="badge badge-warning">Pending</span>
<span class="badge badge-danger">Failed</span>
```

## Utility Cheat Sheet

### Commonly Used Combinations

**Centered Box**
```
flex items-center justify-center w-full h-full
```

**Boxed Content**
```
rounded-lg border border-gray-200 p-4 shadow-sm
```

**Button-like Link**
```
px-4 py-2 rounded-lg font-medium bg-blue-600 text-white hover:bg-blue-700 transition
```

**Disabled Input**
```
class="form-input disabled:opacity-50 disabled:cursor-not-allowed"
```

**Icon + Text**
```
inline-flex items-center gap-2
```

**Stacked Content**
```
space-y-4 (applies mt-4 to all children except first)
```

**Side-by-side Content**
```
space-x-4 (applies ml-4 to all children except first)
```

## Performance Tips

1. **Use component classes** - Reduces class name repetition
2. **Avoid inline styles** - Use Tailwind classes instead
3. **Purge unused CSS** - Already configured in `tailwind.config.js`
4. **Cache busting** - Rails handles this automatically
5. **Mobile-first** - Build for mobile, enhance for larger screens

## Accessibility Checklist

- [ ] Color contrast at least 4.5:1 for text
- [ ] Interactive elements have focus visible state
- [ ] Touch targets are at least 44x44px
- [ ] Form labels properly associated with inputs
- [ ] Use semantic HTML (`<button>` not `<div>`)
- [ ] Add `alt` text to images
- [ ] Test with keyboard navigation

## Customization

### Add Custom Color
In `tailwind.config.js`:
```js
theme: {
  extend: {
    colors: { mycolor: '#FF0000' }
  }
}
```
Usage: `bg-mycolor`, `text-mycolor`

### Add Custom Spacing
In `tailwind.config.js`:
```js
theme: {
  extend: {
    spacing: { '128': '32rem' }
  }
}
```
Usage: `mt-128`, `p-128`

### Add Custom Component
In `app/assets/stylesheets/tailwind.css`:
```css
@layer components {
  .my-component {
    @apply px-4 py-2 rounded-lg bg-blue-600 text-white;
  }
}
```
Usage: `class="my-component"`

## Useful Plugins & Tools

- **Tailwind CSS IntelliSense** - VS Code extension for autocomplete
- **Tailwind CSS Class Sorter** - Organize class names
- **TailwindCSS Official UI** - Pre-built component library
- **Heroicons** - Beautiful icon set for Tailwind

## Resources

- Tailwind Docs: https://tailwindcss.com
- Color Picker: https://chir.co/tailwind-color-picker
- Generator: https://www.tailwindcss.com/resources
