control mouse: tracking.control_toggle()
control off: user.mouse_sleep()
zoom mouse: tracking.control_zoom_toggle()
camera overlay: tracking.control_debug_toggle()
run calibration: tracking.calibrate()
(touch | click):
    # close zoom if open
    tracking.zoom_cancel()
    mouse_click(0)
    # close the mouse grid if open
    user.grid_close()
    # End any open drags
    # Touch automatically ends left drags so this is for right drags specifically
    user.mouse_drag_end()

(righty | right click):
    # close zoom if open
    tracking.zoom_cancel()
    mouse_click(1)
    # close the mouse grid if open
    user.grid_close()

mid click:
    # close zoom if open
    tracking.zoom_cancel()
    mouse_click(2)
    # close the mouse grid
    user.grid_close()

back:
    # Button 3
    tracking.zoom_cancel()
    mouse_click(3)
    user.grid_close()

forward:
    # Button 4
    tracking.zoom_cancel()
    mouse_click(4)
    user.grid_close()

#see keys.py for modifiers.
#defaults
#command
#control
#option = alt
#shift
#super = windows key
<user.modifiers> (touch|click):
    # close zoom if open
    tracking.zoom_cancel()
    key("{modifiers}:down")
    mouse_click(0)
    key("{modifiers}:up")
    # close the mouse grid
    user.grid_close()
<user.modifiers> (righty|right click ):
    # close zoom if open
    tracking.zoom_cancel()
    key("{modifiers}:down")
    mouse_click(1)
    key("{modifiers}:up")
    # close the mouse grid
    user.grid_close()
(dub click | dub lick | double click):
    # close zoom if open
    tracking.zoom_cancel()
    mouse_click()
    mouse_click()
    # close the mouse grid
    user.grid_close()
(trip click | trip lick):
    # close zoom if open
    tracking.zoom_cancel()
    mouse_click()
    mouse_click()
    mouse_click()
    # close the mouse grid
    user.grid_close()
left drag | drag | drag start:
    # close zoom if open
    tracking.zoom_cancel()
    user.mouse_drag_toggle(0)
    # close the mouse grid
    user.grid_close()
right drag | righty drag:
    # close zoom if open
    tracking.zoom_cancel()
    user.mouse_drag_toggle(1)
    # close the mouse grid
    user.grid_close()
mid drag | mid rag | middle drag:
    # close zoom if open
    tracking.zoom_cancel()
    user.mouse_drag_toggle(2)
    # close the mouse grid
    user.grid_close()
end drag | drag end: user.mouse_drag_end()
(wheel | mouse) down: user.mouse_scroll_down()
(wheel | mouse) down big: user.mouse_scroll_down(5)
(wheel | mouse) down here:
    user.mouse_move_center_active_window()
    user.mouse_scroll_down()
(wheel | mouse) tiny [down]: user.mouse_scroll_down(0.2)
(wheel | mouse) [down] tiny: user.mouse_scroll_down(0.2)
(wheel | mouse) tiny [down] here:
    user.mouse_move_center_active_window()
    user.mouse_scroll_down(0.2)
(wheel | mouse) downer <number_small>: user.mouse_scroll_down_continuous(number_small)
(wheel | mouse) downer: user.mouse_scroll_down_continuous()
(wheel | mouse) downer here <number_small>:
    user.mouse_move_center_active_window()
    user.mouse_scroll_down_continuous(number_small)
(wheel | mouse) downer here:
    user.mouse_move_center_active_window()
    user.mouse_scroll_down_continuous()
(wheel | mouse) up: user.mouse_scroll_up()
(wheel | mouse) up big: user.mouse_scroll_up(5)
(wheel | mouse) up here:
    user.mouse_move_center_active_window()
    user.mouse_scroll_up()
(wheel | mouse) tiny up: user.mouse_scroll_up(0.2)
(wheel | mouse) up tiny: user.mouse_scroll_up(0.2)
(wheel | mouse) tiny up here:
    user.mouse_move_center_active_window()
    user.mouse_scroll_up(0.2)
(wheel | mouse) upper <number_small>: user.mouse_scroll_up_continuous(number_small)
(wheel | mouse) upper: user.mouse_scroll_up_continuous()
(wheel | mouse) upper here <number_small>:
    user.mouse_move_center_active_window()
    user.mouse_scroll_up_continuous(number_small)
(wheel | mouse) upper here:
    user.mouse_move_center_active_window()
    user.mouse_scroll_up_continuous()
(wheel | mouse) gaze: user.mouse_gaze_scroll()
(wheel | mouse) gaze here:
    user.mouse_move_center_active_window()
    user.mouse_gaze_scroll()
(wheel | mouse) left: user.mouse_scroll_left()
(wheel | mouse) left here:
    user.mouse_move_center_active_window()
    user.mouse_scroll_left()
(wheel | mouse) tiny left: user.mouse_scroll_left(0.5)
(wheel | mouse) tiny left here:
    user.mouse_move_center_active_window()
    user.mouse_scroll_left(0.5)
(wheel | mouse) right: user.mouse_scroll_right()
(wheel | mouse) right here:
    user.mouse_move_center_active_window()
    user.mouse_scroll_right()
(wheel | mouse) tiny right: user.mouse_scroll_right(0.5)
(wheel | mouse) tiny right here:
    user.mouse_move_center_active_window()
    user.mouse_scroll_right(0.5)
copy mouse position: user.copy_mouse_position()
curse no:
    # Command added 2021-12-13, can remove after 2022-06-01
    app.notify("Please activate the user.mouse_cursor_commands_enable tag to enable this command")

# To scroll with a hiss sound, set mouse_enable_hiss_scroll to true in settings.talon
mouse hiss up: user.hiss_scroll_up()
mouse hiss down: user.hiss_scroll_down()
