# Canary

A task manager for Linux. It shows what is running, what the computer is made of, and ends things when you say so.

![The overview: four rings, the last minute, every core, and who is busiest](docs/overview.png)

It is written in [Coal](https://github.com/wasselnl77-hash/coal), my own language. Miners took a canary down with them,
because it noticed first when something was wrong.

Everything is pushed out of one soft surface or pressed into it. The light follows your mouse and the shadows with it, keys
sink in when you press them, rows glide to their new place, and a program that has ended crumbles to dust.

## What it does

**Programs**
- CPU, memory, disk and graphics of everything that runs, as apps, as a flat list, or as a tree of who started whom
- The last minute of every single program, its open files, connections, priority, and the cores it may use. You can change
  the last two
- **End task** asks a program to end. If it is still there afterwards, the button turns into **Force to end**. The right
  mouse button also ends it with all its children or pauses it
- "↑ growing" marks a program that took more and more memory for a whole minute
- Saves the list as a CSV file

![A program with its details](docs/programs.png)

**Hardware**
- Processor, memory, graphics, disks, network, battery, and every sensor and fan Linux knows
- **Who was it?** Point at any second of the last minute and see who was busy then, even if it has ended since
- How long programs had to wait for the processor, memory or disks

![The processor, and who was busy 43 seconds ago](docs/hardware.png)

**And**
- Services: start, stop, restart, enable, disable, and the last things they said
- Connections: who talks to whom, and the program behind it
- Startup: what starts when you log in, and a switch for your own entries
- A warning when memory runs out or the processor gets too hot

| Key | |
|---|---|
| 1 to 7 | go to a page |
| Ctrl F | search |
| up, down, page up, page down, home, end | go through a list |
| Enter | details |
| Delete | end task |
| right, left | show or hide the parts of a program |
| Ctrl S | save the list |
| Esc | close, let go |

## Install

You need a 64-bit PC, a Wayland desktop, and Coal 0.7 or newer.

```
git clone https://github.com/wasselnl77-hash/canary
cd canary
./build.sh
./install.sh
```

Canary is in your app menu now. `./install.sh --remove` takes it away again.

## How it is made

There is no toolkit, no graphics library and no C library in it. Canary reads `/proc` and `/sys` itself and draws every dot
on the processor, shadows included. The program is about 660 KB.

On my laptop (Ryzen 5 7520U, 350 processes, a window of 1160 x 740) it takes 17 MB of memory, and this much of one core:

| | |
|---|---|
| Overview, graphs gliding | 3% |
| Programs | 8 to 13% |
| Services, connections | 2% |
| while the mouse moves and the light with it | 60% |

Movement and light can be switched off under Options.

| File | |
|---|---|
| `main.coal` | the window, and what happens when |
| `overview.coal`, `programs.coal`, `hardware.coal`, `lists.coal`, `options.coal` | the pages |
| `soft.coal` | the surface, its light and its shadows |
| `kit.coal`, `ring.coal`, `roll.coal` | keys, switches, rings, lists |
| `motion.coal`, `dust.coal` | springs, and what is left of ended programs |
| `hand.coal` | the chosen program and what is done with it |
| `processes.coal`, `computer.coal`, `services.coal`, `network.coal`, `startup.coal`, `reading.coal` | where the numbers come from |
| `looks.coal` | colors, numbers and graphs |
| `ui.coal`, `window.coal` | Coal's own modules with small changes, which are written at their top |

## Good to know

- 100% CPU is the whole computer. A program that keeps one of eight cores busy shows 12.5%.
- Memory is what belongs to a program alone, without what it shares with others. So the numbers are smaller than in `top`.
- Linux only tells you about the disk and graphics use of your own programs. For the others there is a –.
- You can only end what belongs to you, and only raise a priority if your system lets you.
- It can't tell how much network a single program uses.
- Graphics works best with AMD. Other chips only show what the programs say about themselves.
- Services need systemd.
- It was only tested on one laptop.

## License

MIT, see `LICENSE`. The letters come from Adwaita Sans, under the SIL Open Font License, see `docs/FONT-LICENSE.txt`.
