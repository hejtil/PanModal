//
//  PanContainerView.swift
//  PanModal
//
//  Copyright © 2018 Tiny Speck, Inc. All rights reserved.
//

#if os(iOS)
import UIKit

/**
 A view wrapper around the presented view in a PanModal transition.

 This allows us to make modifications to the presented view without
 having to do those changes directly on the view
 */
class PanContainerView: UIView {

    init(presentedView: UIView, frame: CGRect) {
        super.init(frame: frame)
        addSubview(presentedView)
    }

    @available(*, unavailable)
    required init?(coder aDecoder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    /// Lässt Touches außerhalb des präsentierten View-Bounds durch (Passthrough-Modus)
    override func hitTest(_ point: CGPoint, with event: UIEvent?) -> UIView? {
        guard let presented = subviews.first else { return nil }
        let converted = presented.convert(point, from: self)
        if presented.bounds.contains(converted) {
            return super.hitTest(point, with: event)
        }
        // Touch liegt außerhalb des Sheets – an darunterliegende Views weitergeben
        return nil
    }

    override func point(inside point: CGPoint, with event: UIEvent?) -> Bool {
        guard let presented = subviews.first else { return false }
        let converted = presented.convert(point, from: self)
        return presented.bounds.contains(converted)
    }
}

extension UIView {

    /**
     Convenience property for retrieving a PanContainerView instance
     from the view hierachy
     */
    var panContainerView: PanContainerView? {
        return subviews.first(where: { view -> Bool in
            view is PanContainerView
        }) as? PanContainerView
    }

}
#endif
