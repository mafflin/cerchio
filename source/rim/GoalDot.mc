import Toybox.Graphics;
import Toybox.Lang;

//! Goal progress on the rim: a ring until done, so it isn't mistaken for the
//! seconds dot, then a smaller filled dot. Laps up to three goals, colored
//! per lap.
class GoalDot {

    private const MAX_LAPS = 3.0;

    //! Against the circle's width
    private const SIZE_RATIO = 1.25;

    //! Against the dot's radius
    private const RING_DIVISOR = 2;
    private const MIN_RING = 2;

    private var color as Number = Graphics.COLOR_WHITE;
    private var ringWidth as Number = 1;
    private var ringRadius as Number = 1;

    private var radius as Number = 0;

    //! Null for no goal
    private var degrees as Number? = null;
    private var share as Float = 0.0;

    private var progress as GoalProgress;

    function initialize() {
        progress = new GoalProgress();
    }

    //! Inside the marks' reach; their outline is the gap
    function prepare(circleWidth as Number, markReach as Number) as Void {
        var dotRadius = Numbers.round(circleWidth * SIZE_RATIO);

        ringWidth = Numbers.max(dotRadius / RING_DIVISOR, MIN_RING);
        ringRadius = dotRadius - (ringWidth / 2);

        radius = markReach - paintedRadius();
    }

    //! The ring's pen overshoots its radius by half its width, rounded up
    function paintedRadius() as Number {
        return ringRadius + Numbers.halfUp(ringWidth);
    }

    function centerOf(degrees as Numeric) as Array<Number> {
        var radians = Dial.radiansOf(degrees);

        return [Dial.pointX(radians, radius), Dial.pointY(radians, radius)];
    }

    function setColor(color as Number) as Void {
        self.color = color;
    }

    function refresh() as Void {
        progress.refresh();
        setShare(progress.share());
    }

    private function setShare(share as Float?) as Void {
        if (share == null) {
            degrees = null;
            return;
        }

        degrees = degreesOf(share);
        self.share = share;
    }

    //! Each lap wraps back to the top; parks there at three
    function degreesOf(share as Float) as Number {
        if (share >= MAX_LAPS) {
            return 0;
        }

        return Numbers.round(share * Dial.DEGREES_PER_CIRCLE) % Dial.DEGREES_PER_CIRCLE;
    }

    function colorOf(share as Float) as Number {
        if (share >= MAX_LAPS) {
            return Palette.TIER_3;
        }

        if (share >= 2.0) {
            return Palette.TIER_2;
        }

        if (share >= 1.0) {
            return Palette.TIER_1;
        }

        return color;
    }

    function draw(dc as Dc) as Void {
        var position = degrees;

        if (position == null) {
            return;
        }

        var center = centerOf(position);

        dc.setColor(colorOf(share), Graphics.COLOR_TRANSPARENT);

        if (share >= 1.0) {
            dc.fillCircle(center[0], center[1], ringRadius);
            return;
        }

        dc.setPenWidth(ringWidth);
        dc.drawCircle(center[0], center[1], ringRadius);
    }
}
