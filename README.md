# 9front experiments 2026

NOTE: fell out of sequence - moving blocks of text around.

      The document (just below) unlikely to make
      sense as pushed to github.  Future correction
      anticipated. ;)

### A small system of related windows

A brief test showed the entire system wanted was
copied correctly, except the profile 14 pt font (since
corrected).

Can take a 9front generic install to QEMU and in short
order (use hget in 9front) update it to use this rio
based subsystem of related windows. ;)

- **Make/obtain** an installation in QEMU. Video should
     be working minimally.  Font is still the one they
     put in for you.

- **git/clone** this repository.

     Everything needed (that is covered) is in there.

  **TODO**: *exhibit git/clone and placement in this document.*

  Use **`'!rc'`** to gain a shell before video support is working.  Disable video with **`'monitor=trash'`** or any junk string that works to break video, **forcing bail-out** to the **`'/bin/rc'`** shell.

  **`'exit'`** continues; it will fail over to a very simple
  rc shell environment (probably the *kernel* of 9front
  provides this shell environment with a somewhat
  simplified *terminal*).

  The purpose: edit **`'plan9.ini'`** *safely* (or: *more safely* than otherwise).

## Exhibit

  Consider imitating what you see (below) as it is
  an attempt to transcribe what literally happens
  during this part of the installation of this local
  modifiction to a stock 9front install.

  Or just use it as an unanchored reference (no
  particular mapping to a time and place inside a
  specified sequence ;)

  An unspecified reference. ;)  Must think independently
  to gain value from this repository.  Willingness
  (and requisite skillset to do so) is an unstated
  assumption.

  Press ENTER whenever it is 'stalled' (not seeming to
  do something).  This action will accept the default
  response and signal the machine to continue the
  sequence to the next step.

  No annotation in context is made for pressing ENTER -
  it is only implied.  Instead, the Exhibit (just below)
  looks exactly like (a contiguous portion of) your
  screen (the text content of a QEMU window running
  9front at that juncture).

### Exhibit AA - transcript AA
```
  bootargs is (tcp, tls, il,local!device)[local!/dev/sd00/fscache]
  bootargs is (tcp, tls, il,local!device)[local!/dev/sd00/fscache] !rc
  % monitor=trash
  % exit
  bootargs is (tcp, tls, il,local!device)[local!/dev/sd00/fscache]
  user[glenda]:

  possibly missing text here

  aux/vga: controller not in /lib/vgadb, not vesa
  0xC0000 55 AA 4D E9 ...
```
  lot of hex dump here
```
  0xC00F0 66 55 66 89 E5 66 57 66 56 66 53 66 53 66 89 C3  fUf..fWfVfSfSf..
  aux/vga: vgactlw: <type vga>: bad VGA control message "type vga"

  rio: can't open display: initdisplay: /dev/draw/new: file does not exist: '/dev/draw'
  init: rc exit status: rc 316: rio 475: display open

  init: starting /bin/rc
  term%
```
  At that point you can do what you want; you have
  gained a shell instance, probably courtesy of the
  kernel knowing what to do without the GUI system
  available.

  Focus is on editing **`'plan9.ini'`** - to change video
  resolution (required for best font scaling metrics).



  Of (historical) note:

  Early ports of plan9 used this shell environment
  to edit and compile new VGA card drivers.  From a
  single floppy diskette image basis - it was all on
  that diskette.

  And in this way, a novice user could in fact port
  plan9 (wrt basic video support) without assistance.
  Just the installation diskette was needed.

  /phancy/

### Exhibit BB - transcript
```
  term% lc /n/9fat
  term% 9fs 9fat
  term% lc /n/9fat
  9bootfat  9pc64     efi/      pbs.bak   plan9.ini
```
Now `'/n/9fat/plan9.ini'` is visible and can be edited.

```
  term% cd /n/9fat
```
  You must edit `plan9.ini`  using your skillset.

  `'sam -d'` is one way.

  acme is unavailable (text only env).

  `'cat thisfile > thatfile'`

  would be another way and can leverage the git repository
  version of plan9.ini without much else.

  **`'git/clone'`** will be covered (soon?) and is the preferred way to gain a valid copy of the **`'plan9.ini'`** source.

  but for now:

```
  term% sam -d plan9.ini
   -. plan9.ini
  1,
  bootfile=9pc64
  bootargs=local!/dev/sd00/fscache
  mouseport=ps2intellimouse
  monitor=vesa
  vgasize=1024x768x32

  console=0
  tiltscreen=none
  q
  term% echo nothing was modified here
  nothing was modified here
```
  The final `'q'` is something the operator typed (they
  also typed `'1,'` to list the contents of plan9.ini to
  the terminal).
```
  term% pwd
  /n/9fat
  term% cd
  term% pwd
  /usr/glenda
```
  The operator exited the `'/n/9fat'` directory.  They plan to **`unmount`** the 9fat filesystem.

  They make an attempt to list **`/n/9fat`** (which succeeds):

```
  term% lc /n/9fat
  9bootfat  9pc64     efi/      pbs.bak   plan9.ini
```
  *The operator demonstrated that `9fat` is still mounted, in the above.*
```
  term% cd
  term% unmount /n/9fat
  term% lc /n/9fat
```
  *The 9fat fs is now unmounted as safely as* **foo** *where* **foo** *is unspecified here. ;)*

```
  term% !fshalt
```
  System **suddenly** shuts down.  Like: entirely.

  INSET: *remove the bang - the ! - to run that filesystem halt command. It should not be pasted or otherwise run without thinking carefully.*

  It means **'filesystem halt'** and this often also causes the machine to power down.

  In the past, sometimes it just sat there, safe from changes to the filesystem.  Maybe.

  TODO: re-research that claim.

  Reference implementation has QEMU window close itself after the
  insides obeyed the **`'fshalt'`** of 9front.


More out of sequence advice (much of it covered by now):

- **find plan9.ini** in this repository (now on your
     'disk') and use it to source the lines you need
     to make your system more functional (mostly,
     change to the correct video resolution.  Here,
     `'1920x1080x32'` is used).

- **`'cd ; unmount /n/9fat'`**

     This was an early payday during experimentation.
     The idea is to not trust 'fshalt' (also required
     later) on its own to unmount /n/9fat (which
     normally is not visible as it is not mounted when
     not required).

- **`'/usr/glenda/lib/profile'`** sets the font.

     An example is provided; it is usually changed
     from 14 pt to 10 pt until video (at 1920x1080x32)
     is established (this happens about three boots
     ('fshalt or fshalt -r') into it).

     Probably use the 10 pt font during more than
     one boot.

- **overtime: git/clone**

     Time to document git/clone consumed with other tasks today.
 
     Quick recipe (untested):

     (use **`'monitor=trash'`** to gain a shell first)
```
  term% cd
  term% mkdir ttempp.d
  term% cd    ttempp.d
  term% pwd
```
```
  term% git/clone https://github.com/wa1tnr/9fexp-a
  term% cd 9fexp-a
  term% git/branch -a
  term% git/branch dvlp-aa
```

#### git/9fexp-a

#### Wed  2 Dec 18:23:19 UTC 2026
#### end.

