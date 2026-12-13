import Toybox.Graphics;
import Toybox.Lang;

//! A line across the circle over a background outline. The hour hand and
//! the noon mark.
class RimMark {

    //! Shares of the radius; the border goes either side of the line, so
    //! the outline stays even
    private const WIDTH_DIVISOR = 16;
    private const BORDER_DIVISOR = 65;

    private var width as Number = 1;
    private var outlineWidth as Number = 1;

    private var innerEnd as Number = 0;
    private var outerEnd as Number = 0;

    function initialize() {
    }

    function prepare(circleMiddle as Number) as Void {
        width = Dial.rim / WIDTH_DIVISOR;
        outlineWidth = width + (2 * (Dial.rim / BORDER_DIVISOR));

        innerEnd = circleMiddle - (Dial.air / 2);

        // Far past the glass: a long line keeps its angle despite pixel
        // rounding
        outerEnd = Dial.rim * 2;
    }

    //! Innermost the outline paints: a thick line overshoots its end by
    //! half its width, rounded up for odd widths
    function reach() as Number {
        return innerEnd - Numbers.halfUp(outlineWidth);
    }

    function draw(dc as Dc, position as Float, color as Number) as Void {
        var radians = Dial.radiansOf(position);

        drawLine(dc, radians, outlineWidth, Palette.BACKGROUND);
        drawLine(dc, radians, width, color);
    }

    private function drawLine(dc as Dc, radians as Decimal, penWidth as Number, color as Number) as Void {
        dc.setPenWidth(penWidth);
        dc.setColor(color, Graphics.COLOR_TRANSPARENT);
        dc.drawLine(
            Dial.pointX(radians, innerEnd),
            Dial.pointY(radians, innerEnd),
            Dial.pointX(radians, outerEnd),
            Dial.pointY(radians, outerEnd)
        );
    }
}
