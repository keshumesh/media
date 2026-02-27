# Design System Implementation Guide

This guide explains the newly implemented Tailwind CSS design system for the Media App.

## Quick Start

### Setup
The app already has Tailwind CSS configured. All you need to do is:

1. **Bundle Install** (if needed)
   ```bash
   bundle install
   ```

2. **Start the Rails server**
   ```bash
   rails server
   ```

3. **Watch Tailwind CSS** (optional - for development)
   ```bash
   rails tailwindcss:watch
   ```

### File Structure
```
app/
  assets/stylesheets/
    tailwind.css          # Tailwind directives and custom components
    application.css       # Asset pipeline manifest
  views/
    components/
      _alert.html.erb     # Alert component partial
      _badge.html.erb     # Badge component partial
      _card.html.erb      # Card component partial
      _form_field.html.erb # Form field component partial
  layouts/
    application.html.erb  # Main layout with Tailwind CSS
config/
  tailwind.config.js      # Tailwind configuration
postcss.config.js         # PostCSS configuration
DESIGN_SYSTEM.md          # Design system documentation
```

## Using Components

### Alert Component
Display informational, warning, error, or success messages.

```erb
<!-- Success Alert -->
<% render 'components/alert', type: 'success', title: 'Success!', message: 'Changes saved successfully.' %>

<!-- Error Alert -->
<% render 'components/alert', type: 'error', title: 'Error', message: 'Something went wrong.' %>

<!-- Warning Alert -->
<% render 'components/alert', type: 'warning', message: 'Please review before proceeding.' %>

<!-- Info Alert (default) -->
<% render 'components/alert', message: 'Here is some information.' %>
```

### Badge Component
Use badges to tag, label, or highlight content.

```erb
<!-- Different Types -->
<% render 'components/badge', text: 'Active', type: 'success' %>
<% render 'components/badge', text: 'Pending', type: 'warning' %>
<% render 'components/badge', text: 'Failed', type: 'danger' %>
<% render 'components/badge', text: 'New', type: 'primary' %>
<% render 'components/badge', text: 'Archived', type: 'gray' %>
```

### Card Component
Container for grouped content with optional header.

```erb
<!-- With Header -->
<% render 'components/card', title: 'User Profile', subtitle: 'Manage your account' do %>
  <p>Card content here...</p>
  <p>Multiple paragraphs or elements allowed.</p>
<% end %>

<!-- Simple Content -->
<% render 'components/card' do %>
  <p>Basic card without header</p>
<% end %>

<!-- With Custom Padding -->
<% render 'components/card', padding: 'lg' do %>
  <p>Card with large padding</p>
<% end %>
```

### Form Field Component
Consistent styled form fields with labels and help text.

```erb
<% render 'components/form_field', 
    form: f, 
    field: :email, 
    type: :email_field,
    label: 'Email Address',
    help: 'We\'ll never share your email.',
    required: true %>

<% render 'components/form_field', 
    form: f, 
    field: :message, 
    type: :text_area,
    label: 'Message',
    help: 'Maximum 500 characters',
    options: { rows: 4 } %>
```

## Using Tailwind CSS Classes

### Button Classes
```erb
<button class="btn-primary">Primary Button</button>
<button class="btn-secondary">Secondary Button</button>
<button class="btn-danger">Delete</button>
<button class="btn-success">Confirm</button>

<!-- Sizes -->
<button class="btn-primary btn-sm">Small Button</button>
<button class="btn-primary btn-lg">Large Button</button>
```

### Text Styling
```erb
<!-- Headings -->
<h1 class="text-4xl font-bold">Large Heading</h1>
<h2 class="text-2xl font-semibold">Medium Heading</h2>
<h3 class="text-xl font-semibold">Small Heading</h3>

<!-- Text Colors -->
<p class="text-gray-900">Primary text</p>
<p class="text-gray-600">Secondary text</p>
<p class="text-muted">Muted text</p>
```

### Spacing
```erb
<!-- Margins: mt, mb, ml, mr, mx, my (t/b/l/r/x/y) -->
<div class="mt-4 mb-8">Content with spacing</div>

<!-- Padding: pt, pb, pl, pr, px, py -->
<div class="px-6 py-4">Content with padding</div>

<!-- Gap (for flex/grid) -->
<div class="flex gap-4">
  <div>Item 1</div>
  <div>Item 2</div>
</div>
```

### Colors
```erb
<!-- Background Colors -->
<div class="bg-blue-600">Blue background</div>
<div class="bg-red-100">Light red background</div>
<div class="bg-gray-50">Very light gray</div>

<!-- Text Colors -->
<p class="text-blue-600">Blue text</p>
<p class="text-red-600">Red text</p>
<p class="text-green-600">Green text</p>
```

### Responsive Design
```erb
<!-- Different layouts at different breakpoints -->
<div class="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-3">
  <div>Responsive Grid</div>
  <div>1 column on mobile</div>
  <div>2 on tablet, 3 on desktop</div>
</div>

<!-- Hide/Show Based on Screen Size -->
<div class="block sm:hidden">Mobile Only</div>
<div class="hidden sm:block">Tablet and Desktop</div>
```

### Flexbox Utilities
```erb
<!-- Center content -->
<div class="flex items-center justify-center gap-4">
  <span>Centered content</span>
</div>

<!-- Space between -->
<div class="flex justify-between items-center">
  <h1>Title</h1>
  <button>Action</button>
</div>
```

### Border and Shadow
```erb
<!-- Borders -->
<div class="border border-gray-300 rounded-lg">Content</div>
<div class="border-b border-gray-200">Underline only</div>

<!-- Shadows -->
<div class="shadow-md hover:shadow-lg transition-shadow">Shadowed card</div>
```

## Customizing the Design System

### Adding New Colors
Edit `tailwind.config.js`:

```javascript
theme: {
  extend: {
    colors: {
      brand: '#FF6B6B',
      accent: '#4ECDC4',
    }
  },
}
```

Then use in your HTML:
```erb
<button class="bg-brand text-white">Brand Button</button>
```

### Adding New Component Classes
Edit `app/assets/stylesheets/tailwind.css`:

```css
@layer components {
  .custom-component {
    @apply px-4 py-2 rounded-lg bg-blue-600 text-white;
  }
}
```

### Configure Purge Paths
The `content` array in `tailwind.config.js` tells Tailwind where to look for class names. Keep it updated if you add new file types.

## Good Practices

1. **Use Component Partials** for consistency
   - Instead of repeating alert HTML, use `render 'components/alert'`
   - Easier to maintain and update

2. **Use Semantic HTML**
   - `<button>` for buttons, not `<div>` with button styles
   - `<header>`, `<main>`, `<section>` for structure

3. **Keep Lines Reasonable**
   - If a class list gets too long, consider creating a component
   - Example: Multiple long class strings = create a component

4. **Use Focus States**
   - Always include `focus:outline-none focus:ring-2` for accessibility
   - Already included in button and form input components

5. **Test Responsiveness**
   - Use browser dev tools to test at different breakpoints
   - Mobile-first approach: build for mobile, add enhancements for larger screens

## Troubleshooting

### Styles Not Showing?
1. Check that `app/assets/stylesheets/tailwind.css` exists
2. Verify `app/views/**/*.{erb,html}` is in `tailwind.config.js` content array
3. Restart the Rails server and browser cache

### Class Names Don't Work?
1. Ensure class name is in the `content` paths in `tailwind.config.js`
2. Check for typos in class names
3. Restart the watch process

### Bundle Install Fails?
```bash
# Try this:
gem install bundler
bundle update
bundle install
```

## Resources

- [Tailwind CSS Documentation](https://tailwindcss.com/docs)
- [Tailwind CSS IDE Plugins](https://tailwindcss.com/docs/editor-setup)
- [Heroicons - Icon Library](https://heroicons.com/)
- [Tailwind UI - Component Examples](https://tailwindui.com/)

## Support

For questions or issues with the design system:
1. Check `DESIGN_SYSTEM.md` for design guidelines
2. Review existing components in `app/views/components/`
3. Consult the Tailwind CSS documentation
4. Check the component examples in this guide
