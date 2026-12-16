extension MHTheme {
    func resolvedActionButtonStyle(
        for role: MHButtonRole,
        context: MHAdaptiveLayoutContext,
        glassPolicy: MHGlassPolicy,
        reduceTransparency: Bool,
        presentation: MHPresentation
    ) -> MHResolvedActionButtonStyle {
        if presentation == .plain {
            var style = quietActionButtonStyle(padding: actionButtonPadding(for: context))
            style.textRole = role == .primary ? .bodyStrong : .body
            if role == .destructive {
                style.foregroundRole = .destructive
            }
            return style
        }

        return resolvedActionButtonStyle(
            for: role,
            context: context,
            glassPolicy: glassPolicy,
            reduceTransparency: reduceTransparency,
            supportsGlass: MHGlassRuntimeSupport.isAvailable
        )
    }

    func resolvedActionButtonStyle(
        for role: MHButtonRole,
        context: MHAdaptiveLayoutContext,
        glassPolicy: MHGlassPolicy,
        reduceTransparency: Bool,
        supportsGlass: Bool
    ) -> MHResolvedActionButtonStyle {
        let padding = actionButtonPadding(for: context)

        switch role {
        case .primary:
            return primaryActionButtonStyle(
                padding: padding,
                glassPolicy: glassPolicy,
                reduceTransparency: reduceTransparency,
                supportsGlass: supportsGlass
            )
        case .secondary:
            return secondaryActionButtonStyle(
                padding: padding,
                glassPolicy: glassPolicy,
                reduceTransparency: reduceTransparency,
                supportsGlass: supportsGlass
            )
        case .quiet:
            return quietActionButtonStyle(padding: padding)
        case .destructive:
            return destructiveActionButtonStyle(
                padding: padding,
                glassPolicy: glassPolicy,
                reduceTransparency: reduceTransparency,
                supportsGlass: supportsGlass
            )
        }
    }
}

private extension MHTheme {
    func actionButtonPadding(
        for context: MHAdaptiveLayoutContext
    ) -> MHActionButtonPadding {
        let isCompactWidth = context.isCompactWidth(
            threshold: layout.compactWidthThreshold
        )

        return .init(
            horizontal: isCompactWidth
                ? presentation.compactActionHorizontalPadding
                : spacing.control,
            vertical: isCompactWidth
                ? presentation.compactActionVerticalPadding
                : spacing.inline
        )
    }

    func primaryActionButtonStyle(
        padding: MHActionButtonPadding,
        glassPolicy: MHGlassPolicy,
        reduceTransparency: Bool,
        supportsGlass: Bool
    ) -> MHResolvedActionButtonStyle {
        let backgroundStyle = resolvedGlassBackgroundStyle(
            .primary,
            glassPolicy: glassPolicy,
            reduceTransparency: reduceTransparency,
            supportsGlass: supportsGlass
        )

        return filledActionButtonStyle(
            backgroundStyle: backgroundStyle,
            foregroundRole: backgroundStyle.usesGlass ? .primaryText : .onAccent,
            padding: padding
        )
    }

    func secondaryActionButtonStyle(
        padding: MHActionButtonPadding,
        glassPolicy: MHGlassPolicy,
        reduceTransparency: Bool,
        supportsGlass: Bool
    ) -> MHResolvedActionButtonStyle {
        filledActionButtonStyle(
            backgroundStyle: resolvedGlassBackgroundStyle(
                .secondary,
                glassPolicy: glassPolicy,
                reduceTransparency: reduceTransparency,
                supportsGlass: supportsGlass
            ),
            foregroundRole: .primaryText,
            padding: padding
        )
    }

    func destructiveActionButtonStyle(
        padding: MHActionButtonPadding,
        glassPolicy: MHGlassPolicy,
        reduceTransparency: Bool,
        supportsGlass: Bool
    ) -> MHResolvedActionButtonStyle {
        filledActionButtonStyle(
            backgroundStyle: resolvedGlassBackgroundStyle(
                .destructive,
                glassPolicy: glassPolicy,
                reduceTransparency: reduceTransparency,
                supportsGlass: supportsGlass
            ),
            foregroundRole: .destructive,
            padding: padding
        )
    }

    func quietActionButtonStyle(
        padding: MHActionButtonPadding
    ) -> MHResolvedActionButtonStyle {
        .init(
            backgroundStyle: nil,
            foregroundRole: .accent,
            horizontalPadding: padding.horizontal,
            verticalPadding: padding.vertical,
            minimumHeight: layout.control.minimumTouchTarget,
            pressedOpacity: MHActionButtonConstants.quietPressedOpacity,
            disabledOpacity: MHActionButtonConstants.quietDisabledOpacity
        )
    }

    func filledActionButtonStyle(
        backgroundStyle: MHResolvedGlassBackgroundStyle,
        foregroundRole: MHColorRole,
        padding: MHActionButtonPadding
    ) -> MHResolvedActionButtonStyle {
        .init(
            backgroundStyle: backgroundStyle,
            foregroundRole: foregroundRole,
            horizontalPadding: padding.horizontal,
            verticalPadding: padding.vertical,
            minimumHeight: layout.control.minimumTouchTarget,
            pressedOpacity: MHActionButtonConstants.filledPressedOpacity,
            disabledOpacity: MHActionButtonConstants.filledDisabledOpacity
        )
    }

    func resolvedGlassBackgroundStyle(
        _ recipe: MHButtonBackgroundRecipe,
        glassPolicy: MHGlassPolicy,
        reduceTransparency: Bool,
        supportsGlass: Bool
    ) -> MHResolvedGlassBackgroundStyle {
        let usesGlass = glassPolicy.resolvesUsesGlass(
            supportsGlass: supportsGlass,
            reduceTransparency: reduceTransparency
        )

        return .init(
            usesGlass: usesGlass,
            fallbackFillRole: recipe.fallbackFillRole,
            fallbackFillOpacity: recipe.fallbackFillOpacity,
            glassTintRole: usesGlass ? recipe.glassTintRole : nil,
            glassTintOpacity: usesGlass
                ? recipe.glassTintOpacity
                : MHActionButtonConstants.noOpacity,
            isGlassInteractive: usesGlass,
            borderRole: usesGlass ? nil : recipe.borderRole,
            borderOpacity: usesGlass
                ? MHActionButtonConstants.noOpacity
                : recipe.borderOpacity
        )
    }
}

private extension MHButtonBackgroundRecipe {
    static let primary = Self(
        fallbackFillRole: .accent,
        fallbackFillOpacity: MHActionButtonConstants.opaque,
        glassTintRole: .accent,
        glassTintOpacity: MHActionButtonConstants.primaryGlassTintOpacity,
        borderRole: .accent,
        borderOpacity: MHActionButtonConstants.noOpacity
    )

    static let secondary = Self(
        fallbackFillRole: .surface,
        fallbackFillOpacity: MHActionButtonConstants.opaque,
        glassTintRole: nil,
        glassTintOpacity: MHActionButtonConstants.noOpacity,
        borderRole: .border,
        borderOpacity: MHActionButtonConstants.secondaryBorderOpacity
    )

    static let destructive = Self(
        fallbackFillRole: .surface,
        fallbackFillOpacity: MHActionButtonConstants.opaque,
        glassTintRole: .destructive,
        glassTintOpacity: MHActionButtonConstants.destructiveGlassTintOpacity,
        borderRole: .destructive,
        borderOpacity: MHActionButtonConstants.destructiveBorderOpacity
    )
}
