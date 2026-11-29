import Toybox.Graphics;
import Toybox.Lang;
import Toybox.Test;

(:test)
module RecoveryTest {

    (:test)
    function tints(logger as Test.Logger) as Boolean {
        var recovery = new Recovery();
        var plain = Graphics.COLOR_WHITE;

        Approx.checkEqual(recovery.tintFor(1, plain), plain, "a minute");
        Approx.checkEqual(recovery.tintFor(1440, plain), plain, "a day");
        Approx.checkEqual(recovery.tintFor(1441, plain), Palette.TIER_1, "past a day");
        Approx.checkEqual(recovery.tintFor(2880, plain), Palette.TIER_1, "two days");
        Approx.checkEqual(recovery.tintFor(2881, plain), Palette.TIER_2, "past two days");
        Approx.checkEqual(recovery.tintFor(4320, plain), Palette.TIER_2, "three days");
        Approx.checkEqual(recovery.tintFor(4321, plain), Palette.TIER_3, "past three days");
        Approx.checkEqual(recovery.tintFor(5760, plain), Palette.TIER_3, "four days");

        return true;
    }
}
