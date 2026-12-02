# 9front experiments 2026

A small system of related windows

A brief test showed the entire system wanted was
copied correctly, except the profile 14 pt font
(since corrected).

Can take a 9front generic install to QEMU and in
short order (use hget in 9front) update it to use
this rio based subsystem of related windows. ;)

```
  a) Make/obtain an installation in QEMU. Video
     should be working minimally.  Font is still the
     one they put in for you.

  b) git/clone this repository.

  Everything needed (that is covered) is in there.

  Use '!rc' to gain a shell before video.  Disable video
  with 'monitor=trash' or any junk string that works.
  'exit' continues; it will fail over to a very simple
  rc shell environment (probably the 'kernel' of 9front
  provides this shell environment with a somewhat
  simplified 'terminal'.

  The purpose: edit plan9.ini 'safely' or 'more safely'
  than otherwise.

  c) 9fs 9fat

  Now '/n/9fat/plan9.ini' is visible and can be edited.

  d) find plan9.ini in this repository (now on your 'disk')
     and use it to source the lines you need to make your
     system more functional (mostly, change to the correct
     video resolution.  Here, '1920x1080x32' is used.

  e) 'cd ; unmount /n/9fat'

     This was an early payday during experimentation.  The
     idea is to not trust 'fshalt' (also required later) on
     its own to unmount /n/9fat (which normally is not visible
     as it is not mounted when not required).


```

#### git/9fexp-a


#### Wed  2 Dec 13:07:07 UTC 2026

#### end.

