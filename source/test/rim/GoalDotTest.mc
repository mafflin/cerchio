import Toybox.Graphics;
import Toybox.Lang;
import Toybox.Math;
import Toybox.Test;

(:test)
module GoalDotTest {

    (:test)
    function degrees(logger as Test.Logger) as Boolean {
        var dot = new GoalDot();

        Approx.checkEqual(dot.degreesOf(0.0), 0, "not started");
        Approx.checkEqual(dot.degreesOf(0.25), 90, "a quarter");
        Approx.checkEqual(dot.degreesOf(0.5), 180, "halfway");
        Approx.checkEqual(dot.degreesOf(0.9986), 359, "a degree short");
        Approx.checkEqual(dot.degreesOf(0.9995), 0, "rounds back to the top");
        Approx.checkEqual(dot.degreesOf(1.0), 0, "done");
        Approx.checkEqual(dot.degreesOf(1.5), 180, "second lap, halfway");
        Approx.checkEqual(dot.degreesOf(3.0), 0, "parked at three");
        Approx.checkEqual(dot.degreesOf(4.5), 0, "parked past three");

        return true;
    }

    (:test)
    function color(logger as Test.Logger) as Boolean {
        var dot = new GoalDot();
        dot.setColor(Graphics.COLOR_WHITE);

        Approx.checkEqual(dot.colorOf(0.0), Graphics.COLOR_WHITE, "not started");
        Approx.checkEqual(dot.colorOf(0.5), Graphics.COLOR_WHITE, "halfway");
        Approx.checkEqual(dot.colorOf(0.9995), Graphics.COLOR_WHITE, "at the top, not yet done");
        Approx.checkEqual(dot.colorOf(1.0), Palette.TIER_1, "done");
        Approx.checkEqual(dot.colorOf(1.5), Palette.TIER_1, "second lap");
        Approx.checkEqual(dot.colorOf(1.9995), Palette.TIER_1, "at the top, not yet twice");
        Approx.checkEqual(dot.colorOf(2.0), Palette.TIER_2, "twice");
        Approx.checkEqual(dot.colorOf(3.0), Palette.TIER_3, "three times");
        Approx.checkEqual(dot.colorOf(4.5), Palette.TIER_3, "past three times");

        return true;
    }

    //! Odd and even circle widths, MIP and AMOLED
    const SIZES = [260, 280, 390, 416, 454] as Array<Number>;

    //! A rounded center is off by up to half a pixel's diagonal; that much
    //! into the outline still leaves a gap to the colored mark
    const CENTER_ROUNDING = 0.75;

    (:test)
    function clearsMarks(logger as Test.Logger) as Boolean {
        for (var i = 0; i < SIZES.size(); i++) {
            var size = SIZES[i];
            var circle = new DayCircle(new Daylight());
            var mark = new RimMark();
            var dot = new GoalDot();

            Probe.screen(size);
            circle.prepare();
            mark.prepare(circle.width(), circle.middle());
            dot.prepare(circle.width(), mark.reach());

            // Rounded centers, at every angle the dot can take
            for (var degrees = 0; degrees < Dial.DEGREES_PER_CIRCLE; degrees++) {
                var name = size + "px at " + degrees;
                var center = dot.centerOf(degrees);
                var edge = Math.sqrt(Math.pow(center[0] - Dial.centerX, 2) + Math.pow(center[1] - Dial.centerY, 2)) + dot.paintedRadius();

                Approx.check(edge <= mark.reach() + CENTER_ROUNDING, name + " clears the marks");
                Approx.check(edge <= circle.inner() - Dial.air, name + " clears the circle");
            }
        }

        return true;
    }
}
