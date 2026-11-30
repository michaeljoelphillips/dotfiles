#!/bin/bash

function xconfig() {
	xmodmap .config/xmodrc
	xset r rate 150
	xsetroot -cursor_name left_ptr

	for f in "$xinitdir/xinitrc.d"/?*.sh ; do
		[ -x "$f" ] && . "$f"
	done

	unset f
}

function services() {
	dunst &
	picom -b
	polybar top &
	sxhkd &
	~/.fehbg &
	xidlehook --timer 300 lockgl "" --timer 300 "xset dpms force off" "" --socket /tmp/xidlehook &
	alacritty --option window.class.general=Alacritty --option window.class.instance=Workspace &
	firefox &
}

function main() {
	if [ -d /etc/X11/xinit/xinitrc.d ] ; then
		for f in /etc/X11/xinit/xinitrc.d/?*.sh ; do
			[ -x "$f" ] && . "$f"
		done
		unset f
	fi

	services
	xconfig

	exec bspwm
}

main
