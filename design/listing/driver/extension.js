import Clutter from 'gi://Clutter';
import Gio from 'gi://Gio';
import GLib from 'gi://GLib';
import Shell from 'gi://Shell';
import {Extension} from 'resource:///org/gnome/shell/extensions/extension.js';
import * as Main from 'resource:///org/gnome/shell/ui/main.js';
const sleep = ms => new Promise(r => GLib.timeout_add(GLib.PRIORITY_DEFAULT, ms, () => { r(); return GLib.SOURCE_REMOVE; }));
const home = p => GLib.build_filenamev([GLib.get_home_dir(), p]);
const log = s => { const f = Gio.File.new_for_path(home('cap.log')); const o = f.append_to(0, null); o.write_all(new TextEncoder().encode(s + '\n'), null); o.close(null); };
const shoot = path => new Promise((res, rej) => {
    const sh = new Shell.Screenshot();
    const stream = Gio.File.new_for_path(path).replace(null, false, 0, null);
    sh.screenshot(false, stream, (o, r) => { try { o.screenshot_finish(r); stream.close(null); res(); } catch (e) { rej(e); } });
});
export default class Cap extends Extension {
    enable() { GLib.timeout_add(GLib.PRIORITY_DEFAULT, 3000, () => { this._run().catch(e => log(`ERR ${e}\n${e.stack}`)); return GLib.SOURCE_REMOVE; }); }
    disable() {}
    async _run() {
        Main.overview.hide();
        let win = null;
        for (let i = 0; i < 60 && !win; i++) {
            win = global.display.list_all_windows().find(w => w.get_wm_class()?.toLowerCase().includes('texteditor'));
            if (!win) await sleep(250);
        }
        log(`win ${win?.get_title()}`);
        const geo = JSON.parse(GLib.getenv('CAP_WIN') ?? '[260,140,1400,820]');
        if (win) { win.unmaximize?.(); win.move_resize_frame(false, ...geo); win.activate(global.get_current_time()); }
        await sleep(1500);
        await shoot(home('desk.png'));
        const ui = Main.screenshotUI;
        await ui.open();
        await sleep(800);
        const sel = ui._areaSelector;
        const [x0, y0, x1, y1] = JSON.parse(GLib.getenv('CAP_SEL') ?? '[420,300,1180,640]');
        sel._startX = x0; sel._startY = y0; sel._lastX = x1; sel._lastY = y1;
        sel._updateSelectionRect();
        sel.opacity = 255;
        await sleep(800);
        await shoot(home('ui.png'));
        log('done');
        GLib.file_set_contents(home('done'), 'ok');
    }
}
