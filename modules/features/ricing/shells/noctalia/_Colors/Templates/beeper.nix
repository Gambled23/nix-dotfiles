{ ... }:
{
  home.file.".config/noctalia/templates/beeper.css".text = ''
    /* === NOCTALIA BEEPER V4 THEME === */
    :root,
    :root[data-theme="dark"],
    :root:not([data-theme="light"]) {
        /* Base Tokens */
        --color-base-black: #000000;
        --color-base-black-rgb: from var(--color-base-black) r g b;
        --color-base-white: #ffffff;
        --color-base-white-rgb: from var(--color-base-white) r g b;

        --color-bg: {{ colors.background.default.hex }};
        --color-bg-rgb: from var(--color-bg) r g b;
        --color-fg: {{ colors.on_background.default.hex }};
        --color-fg-rgb: from var(--color-fg) r g b;
        --color-primary-rgb: from var(--color-primary) r g b;
        --color-gray-rgb: from var(--color-base-gray-70) r g b;

        /* Gray Scale (mapped to Noctalia surfaces, avoiding pure #000000) */
        --color-base-gray-10: {{ colors.background.default.hex }};
        --color-base-gray-10-rgb: from var(--color-base-gray-10) r g b;
        --color-base-gray-20: {{ colors.surface_container_low.default.hex }};
        --color-base-gray-20-rgb: from var(--color-base-gray-20) r g b;
        --color-base-gray-30: {{ colors.surface_container.default.hex }};
        --color-base-gray-30-rgb: from var(--color-base-gray-30) r g b;
        --color-base-gray-40: {{ colors.surface_container_high.default.hex }};
        --color-base-gray-40-rgb: from var(--color-base-gray-40) r g b;
        --color-base-gray-50: {{ colors.surface_container_highest.default.hex }};
        --color-base-gray-50-rgb: from var(--color-base-gray-50) r g b;
        --color-base-gray-60: {{ colors.outline_variant.default.hex }};
        --color-base-gray-60-rgb: from var(--color-base-gray-60) r g b;
        --color-base-gray-70: {{ colors.outline.default.hex }};
        --color-base-gray-70-rgb: from var(--color-base-gray-70) r g b;
        --color-base-gray-80: {{ colors.surface_bright.default.hex }};
        --color-base-gray-80-rgb: from var(--color-base-gray-80) r g b;
        --color-base-gray-85: {{ colors.surface_variant.default.hex }};
        --color-base-gray-85-rgb: from var(--color-base-gray-85) r g b;
        --color-base-gray-90: {{ colors.on_surface_variant.default.hex }};
        --color-base-gray-90-rgb: from var(--color-base-gray-90) r g b;
        --color-base-gray-100: {{ colors.on_surface_variant.default.hex }};
        --color-base-gray-100-rgb: from var(--color-base-gray-100) r g b;
        --color-base-gray-110: {{ colors.on_surface.default.hex }};
        --color-base-gray-110-rgb: from var(--color-base-gray-110) r g b;
        --color-base-gray-120: {{ colors.on_surface.default.hex }};
        --color-base-gray-120-rgb: from var(--color-base-gray-120) r g b;

        --color-base-gray-dark-50: {{ colors.surface_container_highest.default.hex }};
        --color-base-gray-dark-50-rgb: from var(--color-base-gray-dark-50) r g b;
        --color-base-gray-dark-70: {{ colors.surface_container_high.default.hex }};
        --color-base-gray-dark-70-rgb: from var(--color-base-gray-dark-70) r g b;
        --color-base-gray-dark-80: {{ colors.surface_container.default.hex }};
        --color-base-gray-dark-80-rgb: from var(--color-base-gray-dark-80) r g b;

        /* System Blue / Accent Tokens */
        --color-base-system-blue-80: {{ colors.primary_fixed_dim.default.hex }};
        --color-base-system-blue-80-rgb: from var(--color-base-system-blue-80) r g b;
        --color-base-system-blue-90: {{ colors.primary.default.hex }};
        --color-base-system-blue-90-rgb: from var(--color-base-system-blue-90) r g b;
        --color-base-system-blue-100: {{ colors.primary_container.default.hex }};
        --color-base-system-blue-100-rgb: from var(--color-base-system-blue-100) r g b;
        --color-base-system-blue-110: {{ colors.on_primary_container.default.hex }};
        --color-base-system-blue-110-rgb: from var(--color-base-system-blue-110) r g b;

        /* Noctalia Palette Tokens */
        --color-accent-primary: {{ colors.primary.default.hex }};
        --color-accent-secondary: {{ colors.secondary.default.hex }};
        --color-accent-tertiary: {{ colors.tertiary.default.hex }};
        --color-accent-error: {{ colors.error.default.hex }};
        --color-surface-bright: {{ colors.surface_bright.default.hex }};

        /* Beeper v4 Material 3 Tokens */
        --color-surface: {{ colors.background.default.hex }};
        --color-surface-dim: {{ colors.surface_dim.default.hex }};
        --color-surface-rgb: from var(--color-surface) r g b;
        --color-surface-dark: {{ colors.on_surface.default.hex }};
        --color-surface-dark-rgb: from var(--color-surface-dark) r g b;
        --color-on-surface: {{ colors.on_surface.default.hex }};
        --color-on-surface-rgb: from var(--color-on-surface) r g b;
        --color-on-surface-variant: {{ colors.on_surface_variant.default.hex }};
        --color-on-surface-variant-rgb: from var(--color-on-surface-variant) r g b;
        --color-primary: {{ colors.primary.default.hex }};
        --color-on-primary-rgb: from {{ colors.on_primary.default.hex }} r g b;
        --color-primary-container: {{ colors.surface_container.default.hex }};
        --color-secondary-container: {{ colors.surface_container_high.default.hex }};
        --color-container-inside-secondary-container: {{ colors.surface_container_highest.default.hex }};
        --color-on-secondary-container: {{ colors.on_surface_variant.default.hex }};
        --color-tertiary-container: {{ colors.surface_container.default.hex }};
        --color-on-tertiary-container: {{ colors.on_surface_variant.default.hex }};
        --color-container-content-base-1: {{ colors.on_surface_variant.default.hex }};
        --color-outline: {{ colors.outline_variant.default.hex }};
        --color-outline-variant: {{ colors.primary_container.default.hex }};
        --color-highlight-reaction: {{ colors.primary_container.default.hex }};
        --color-on-error-container: {{ colors.error.default.hex }};
        --color-scrim: rgba(from {{ colors.scrim.default.hex }} r g b / 0.55);
        --color-glass-surface: rgba(from {{ colors.surface_container.default.hex }} r g b / 0.65);
        --color-glass-container: rgba(from {{ colors.surface_container_high.default.hex }} r g b / 0.45);

        /* Beeper v4 Appearance Tokens */
        --appearance-color-bg-primary: {{ colors.background.default.hex }};
        --appearance-color-bg-dark: {{ colors.background.default.hex }};
        --appearance-color-bg-primary-elevated: {{ colors.surface_container_low.default.hex }};
        --appearance-color-bg-secondary: {{ colors.surface_container.default.hex }};
        --appearance-color-bg-secondary-elevated: {{ colors.surface_container_high.default.hex }};
        --appearance-color-text-primary: {{ colors.on_surface.default.hex }};
        --appearance-color-text-secondary: {{ colors.on_surface_variant.default.hex }};
        --appearance-color-text-tertiary: rgba(from {{ colors.on_surface_variant.default.hex }} r g b / 0.65);
        --appearance-color-text-on-main: {{ colors.on_primary.default.hex }};
        --appearance-color-text-main: {{ colors.primary.default.hex }};
        --appearance-color-bg-fill-main: {{ colors.primary.default.hex }};
        --appearance-color-bg-fill-main-pressed: {{ colors.primary_fixed_dim.default.hex }};
        --appearance-color-bg-fill-main-muted: {{ colors.primary_container.default.hex }};
        --appearance-color-border: {{ colors.outline_variant.default.hex }};
        --appearance-color-border-secondary: rgba(from {{ colors.outline_variant.default.hex }} r g b / 0.6);
        --appearance-color-border-tertiary: rgba(from {{ colors.outline_variant.default.hex }} r g b / 0.35);

        /* Beeper v4 Semantic Tokens */
        --semantic-colors-bg-primary: {{ colors.background.default.hex }};
        --semantic-colors-bg-secondary: {{ colors.surface_container.default.hex }};
        --semantic-colors-text-primary: {{ colors.on_surface.default.hex }};
        --semantic-colors-text-secondary: {{ colors.on_surface_variant.default.hex }};
        --semantic-colors-text-tertiary: rgba(from {{ colors.on_surface_variant.default.hex }} r g b / 0.65);
        --semantic-colors-border: {{ colors.outline_variant.default.hex }};
        --semantic-colors-border-tertiary: rgba(from {{ colors.outline_variant.default.hex }} r g b / 0.4);

        /* Legacy Background Colors */
        --color-background-app: var(--color-base-gray-10);
        --color-background-app-weak: var(--color-base-gray-20);
        --color-background-elevated: var(--color-base-gray-30);
        --color-background-elevated-hover: var(--color-base-gray-50);
        --color-background-grouped: var(--color-base-gray-20);
        --color-background-grouped-weak: var(--color-base-gray-10);
        --color-background-object: var(--color-base-gray-30);

        /* Legacy Button Backgrounds */
        --color-background-button-primary: var(--color-base-system-blue-90);
        --color-background-button-primary-active: var(--color-base-system-blue-100);
        --color-background-button-primary-disabled: var(--color-base-system-blue-80);
        --color-background-button-secondary: var(--color-base-gray-80);
        --color-background-button-secondary-active: var(--color-base-gray-90);
        --color-background-button-secondary-disabled: var(--color-base-gray-70);
        --color-background-button-translucent: rgba(var(--color-on-surface-rgb) / 0.1);
        --color-background-button-translucent-active: rgba(var(--color-on-surface-rgb) / 0.15);
        --color-background-button-translucent-disabled: rgba(var(--color-on-surface-rgb) / 0.05);

        /* Legacy Sidebar Backgrounds */
        --color-background-sidebar: rgba(var(--color-base-gray-30-rgb) / 0.75);
        --color-background-sidebar-opaque: var(--color-base-gray-30);
        --color-background-sidebar-thread-focus: rgba(var(--color-on-surface-rgb) / 0.1);
        --color-background-sidebar-thread-selected: var(--color-background-selected-primary);
        --color-background-sidebar-thread-selected-unfocused: rgba(var(--color-on-surface-rgb) / 0.15);

        /* Legacy Message Backgrounds */
        --color-background-message-active: var(--color-base-gray-20);
        --color-background-message-bubble-received: var(--color-base-gray-40);
        --color-background-message-bubble-sent: var(--color-primary-container);
        --color-background-message-bubble-linked: var(--color-base-gray-20);

        /* Legacy Selected States */
        --color-background-selected-primary: var(--color-base-system-blue-90);
        --color-background-selected-secondary: rgba(var(--color-on-surface-rgb) / 0.1);

        /* Legacy Input Backgrounds */
        --color-background-input: var(--color-base-gray-20);
        --color-background-kbd: rgba(var(--color-on-surface-rgb) / 0.15);

        /* Legacy Header and Menu Backgrounds */
        --color-background-header-right: rgba(var(--color-base-gray-30-rgb) / 0.9);
        --color-background-header-right-opaque: var(--color-base-gray-30);
        --color-background-menu: rgba(var(--color-base-gray-30-rgb) / 0.9);
        --color-background-menu-opaque: var(--color-base-gray-30);
        --color-background-menu-option-hover: var(--color-base-system-blue-100);

        /* Legacy Border Colors */
        --color-border-neutrals: var(--color-base-gray-60);
        --color-border-neutrals-strong: var(--color-base-gray-70);
        --color-border-neutrals-weak: var(--color-base-gray-40);
        --color-border-input: var(--color-base-gray-60);
        --color-border-input-active: var(--color-base-gray-80);
        --color-border-translucent: rgba(var(--color-on-surface-rgb) / 0.1);
        --color-border-translucent-strong: rgba(var(--color-on-surface-rgb) / 0.15);
        --color-border-translucent-strongest: rgba(var(--color-on-surface-rgb) / 0.5);
        --color-border-translucent-weak: rgba(var(--color-on-surface-rgb) / 0.05);

        /* Legacy Text Colors */
        --color-text-neutrals: var(--color-base-gray-120);
        --color-text-neutrals-subtle: var(--color-base-gray-100);
        --color-text-neutrals-weak: var(--color-base-gray-110);
        --color-text-on-accent: {{ colors.on_primary.default.hex }};
        --color-text-on-accent-weak: rgba(var(--color-on-primary-rgb) / 0.7);
        --color-text-translucent: rgba(var(--color-on-surface-rgb) / 0.9);
        --color-text-translucent-subtle: rgba(var(--color-on-surface-rgb) / 0.5);
        --color-text-translucent-weak: rgba(var(--color-on-surface-rgb) / 0.7);

        /* Legacy Icon Colors */
        --color-icon-neutrals: var(--color-base-gray-110);
        --color-icon-neutrals-strong: var(--color-base-gray-120);
        --color-icon-neutrals-subtle: var(--color-base-gray-80);
        --color-icon-neutrals-weak: var(--color-base-gray-100);
        --color-icon-on-accent: rgba(var(--color-on-primary-rgb) / 0.75);
        --color-icon-on-accent-strong: rgba(var(--color-on-primary-rgb) / 0.9);
        --color-icon-on-accent-weak: rgba(var(--color-on-primary-rgb) / 0.4);
        --color-icon-translucent: rgba(var(--color-on-surface-rgb) / 0.6);
        --color-icon-translucent-strong: rgba(var(--color-on-surface-rgb) / 0.9);
        --color-icon-translucent-subtle: rgba(var(--color-on-surface-rgb) / 0.3);
        --color-icon-translucent-weak: rgba(var(--color-on-surface-rgb) / 0.4);

        /* Scrollbar */
        --color-background-scrollbar: rgba(var(--color-on-surface-rgb) / 0.3);
        --color-background-scrollbar-hover: rgba(var(--color-on-surface-rgb) / 0.5);

        /* Misc */
        --color-background-tag: rgba(var(--color-on-surface-rgb) / 0.1);
        --color-overlay-modal: rgba(var(--color-base-black-rgb) / 0.4);
        --color-transparent: rgba(var(--color-base-black-rgb) / 0);

        /* Pane Backgrounds */
        --left-pane-bg: transparent;
        --right-pane-bg: var(--color-surface);

        /* Legacy Variables for Compatibility */
        --mark-bg: {{ colors.tertiary_container.default.hex }};
        --error-color: {{ colors.error.default.hex }};
        --warning-color: {{ colors.secondary.default.hex }};
        --snoozed-indicator-bg: {{ colors.secondary.default.hex }};
        --error-indicator-bg: var(--error-color);
        --message-snoozed-border: {{ colors.secondary.default.hex }};
        --message-errored-beacon: var(--error-color);
        --sms-sent-bg: {{ colors.tertiary.default.hex }};

        /* Audio Bar */
        --compose-message-accent: {{ colors.outline.default.hex }};
        --audio-bar-button: {{ colors.on_surface_variant.default.hex }};
        --audio-bar-preview-progress: {{ colors.on_surface.default.hex }};
        --audio-bar-bg: {{ colors.surface_container_low.default.hex }};
        --audio-bar-border: {{ colors.outline_variant.default.hex }};

        /* Keyboard Keys */
        --key-border: {{ colors.outline_variant.default.hex }};
        --key-bg: linear-gradient(to bottom, {{ colors.surface_container.default.hex }}, {{ colors.surface_container_high.default.hex }});
        --color-key-bottom-bg: {{ colors.outline_variant.default.hex }};

        /* Preferences */
        --prefs-well: rgba(from {{ colors.scrim.default.hex }} r g b / 0.04);
    }

    @media (prefers-color-scheme: dark) {
        :root,
        :root[data-theme="dark"],
        :root:not([data-theme="light"]) {
            --color-base-black: #000000;
            --color-base-black-rgb: from var(--color-base-black) r g b;
            --color-base-white: #ffffff;
            --color-base-white-rgb: from var(--color-base-white) r g b;

            --color-bg: {{ colors.background.default.hex }};
            --color-bg-rgb: from var(--color-bg) r g b;
            --color-fg: {{ colors.on_background.default.hex }};
            --color-fg-rgb: from var(--color-fg) r g b;
            --color-primary-rgb: from var(--color-primary) r g b;
            --color-gray-rgb: from var(--color-base-gray-70) r g b;

            --color-base-gray-10: {{ colors.background.default.hex }};
            --color-base-gray-10-rgb: from var(--color-base-gray-10) r g b;
            --color-base-gray-20: {{ colors.surface_container_low.default.hex }};
            --color-base-gray-20-rgb: from var(--color-base-gray-20) r g b;
            --color-base-gray-30: {{ colors.surface_container.default.hex }};
            --color-base-gray-30-rgb: from var(--color-base-gray-30) r g b;
            --color-base-gray-40: {{ colors.surface_container_high.default.hex }};
            --color-base-gray-40-rgb: from var(--color-base-gray-40) r g b;
            --color-base-gray-50: {{ colors.surface_container_highest.default.hex }};
            --color-base-gray-50-rgb: from var(--color-base-gray-50) r g b;
            --color-base-gray-60: {{ colors.outline_variant.default.hex }};
            --color-base-gray-60-rgb: from var(--color-base-gray-60) r g b;
            --color-base-gray-70: {{ colors.outline.default.hex }};
            --color-base-gray-70-rgb: from var(--color-base-gray-70) r g b;
            --color-base-gray-80: {{ colors.surface_bright.default.hex }};
            --color-base-gray-80-rgb: from var(--color-base-gray-80) r g b;
            --color-base-gray-85: {{ colors.surface_variant.default.hex }};
            --color-base-gray-85-rgb: from var(--color-base-gray-85) r g b;
            --color-base-gray-90: {{ colors.on_surface_variant.default.hex }};
            --color-base-gray-90-rgb: from var(--color-base-gray-90) r g b;
            --color-base-gray-100: {{ colors.on_surface_variant.default.hex }};
            --color-base-gray-100-rgb: from var(--color-base-gray-100) r g b;
            --color-base-gray-110: {{ colors.on_surface.default.hex }};
            --color-base-gray-110-rgb: from var(--color-base-gray-110) r g b;
            --color-base-gray-120: {{ colors.on_surface.default.hex }};
            --color-base-gray-120-rgb: from var(--color-base-gray-120) r g b;

            --color-base-system-blue-80: {{ colors.primary_fixed_dim.default.hex }};
            --color-base-system-blue-80-rgb: from var(--color-base-system-blue-80) r g b;
            --color-base-system-blue-90: {{ colors.primary.default.hex }};
            --color-base-system-blue-90-rgb: from var(--color-base-system-blue-90) r g b;
            --color-base-system-blue-100: {{ colors.primary_container.default.hex }};
            --color-base-system-blue-100-rgb: from var(--color-base-system-blue-100) r g b;
            --color-base-system-blue-110: {{ colors.on_primary_container.default.hex }};
            --color-base-system-blue-110-rgb: from var(--color-base-system-blue-110) r g b;

            --color-surface: {{ colors.background.default.hex }};
            --color-surface-dim: {{ colors.surface_dim.default.hex }};
            --color-surface-rgb: from var(--color-surface) r g b;
            --color-surface-dark: {{ colors.on_surface.default.hex }};
            --color-surface-dark-rgb: from var(--color-surface-dark) r g b;
            --color-on-surface: {{ colors.on_surface.default.hex }};
            --color-on-surface-rgb: from var(--color-on-surface) r g b;
            --color-on-surface-variant: {{ colors.on_surface_variant.default.hex }};
            --color-on-surface-variant-rgb: from var(--color-on-surface-variant) r g b;
            --color-primary: {{ colors.primary.default.hex }};
            --color-on-primary-rgb: from {{ colors.on_primary.default.hex }} r g b;
            --color-primary-container: {{ colors.surface_container.default.hex }};
            --color-secondary-container: {{ colors.surface_container_high.default.hex }};
            --color-container-inside-secondary-container: {{ colors.surface_container_highest.default.hex }};
            --color-on-secondary-container: {{ colors.on_surface_variant.default.hex }};
            --color-tertiary-container: {{ colors.surface_container.default.hex }};
            --color-on-tertiary-container: {{ colors.on_surface_variant.default.hex }};
            --color-container-content-base-1: {{ colors.on_surface_variant.default.hex }};
            --color-outline: {{ colors.outline_variant.default.hex }};
            --color-outline-variant: {{ colors.primary_container.default.hex }};
            --color-highlight-reaction: {{ colors.primary_container.default.hex }};
            --color-on-error-container: {{ colors.error.default.hex }};
            --color-scrim: rgba(from {{ colors.scrim.default.hex }} r g b / 0.55);
            --color-glass-surface: rgba(from {{ colors.surface_container.default.hex }} r g b / 0.65);
            --color-glass-container: rgba(from {{ colors.surface_container_high.default.hex }} r g b / 0.45);

            --appearance-color-bg-primary: {{ colors.background.default.hex }};
            --appearance-color-bg-dark: {{ colors.background.default.hex }};
            --appearance-color-bg-primary-elevated: {{ colors.surface_container_low.default.hex }};
            --appearance-color-bg-secondary: {{ colors.surface_container.default.hex }};
            --appearance-color-bg-secondary-elevated: {{ colors.surface_container_high.default.hex }};
            --appearance-color-text-primary: {{ colors.on_surface.default.hex }};
            --appearance-color-text-secondary: {{ colors.on_surface_variant.default.hex }};
            --appearance-color-text-tertiary: rgba(from {{ colors.on_surface_variant.default.hex }} r g b / 0.65);
            --appearance-color-text-on-main: {{ colors.on_primary.default.hex }};
            --appearance-color-text-main: {{ colors.primary.default.hex }};
            --appearance-color-bg-fill-main: {{ colors.primary.default.hex }};
            --appearance-color-bg-fill-main-pressed: {{ colors.primary_fixed_dim.default.hex }};
            --appearance-color-bg-fill-main-muted: {{ colors.primary_container.default.hex }};
            --appearance-color-border: {{ colors.outline_variant.default.hex }};
            --appearance-color-border-secondary: rgba(from {{ colors.outline_variant.default.hex }} r g b / 0.6);
            --appearance-color-border-tertiary: rgba(from {{ colors.outline_variant.default.hex }} r g b / 0.35);

            --semantic-colors-bg-primary: {{ colors.background.default.hex }};
            --semantic-colors-bg-secondary: {{ colors.surface_container.default.hex }};
            --semantic-colors-text-primary: {{ colors.on_surface.default.hex }};
            --semantic-colors-text-secondary: {{ colors.on_surface_variant.default.hex }};
            --semantic-colors-text-tertiary: rgba(from {{ colors.on_surface_variant.default.hex }} r g b / 0.65);
            --semantic-colors-border: {{ colors.outline_variant.default.hex }};
            --semantic-colors-border-tertiary: rgba(from {{ colors.outline_variant.default.hex }} r g b / 0.4);
        }
    }

    /* === SENT MESSAGE BUBBLES === */
    body {
        --bubble-out-bg: {{ colors.primary_container.default.hex }};
        --bubble-out-fg: {{ colors.on_primary_container.default.hex }};
        --bubble-out-quote-fg: {{ colors.primary.default.hex }};
    }

    /* === TRANSPARENCY OVERRIDES === */
    .no-transparency,
    .reduce-transparency {
        --left-pane-bg: var(--color-background-sidebar-opaque);
        --color-background-header-right: var(--color-background-header-right-opaque);
        --color-background-menu: var(--color-background-menu-opaque);
    }
  '';
}
