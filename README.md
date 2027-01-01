# Canary

A task manager for Linux. It shows what is running, what it takes, and ends it when you say so.

![The processes: the more something takes, the yellower its box](docs/processes.png)

It is written in [Coal](https://github.com/wasselnl77-hash/coal), my own language. Miners took a canary down with them,
because it noticed first when something was wrong.

## What it does

**Processes**
- CPU, memory and disk of everything that runs, new every second. The more it takes, the yellower the box
- Click on a column to sort by it, and again to turn it around
- Search by name or PID, and show everyone's or only yours
- **End task** asks a program to end. If it is still there afterwards, the button turns into **Force to end**
- The right mouse button also pauses a program, lets it go on, and copies its PID or command

**Performance**
- The last minute of CPU, memory, disk, network and graphics
- Speed, temperature and every core of the processor

![The performance page](docs/performance.png)

| Key | |
|---|---|
| up, down, page up, page down, home, end | go through the list |
| Delete | end task |
| Esc | let go of the chosen one |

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

There is no toolkit and no C library in it. Canary reads `/proc` and `/sys` itself, and Coal's `window` module talks to the
desktop and draws every dot. The program is about 390 KB. On my laptop (Ryzen 5 7520U) it uses 3 MB of memory and less than
1% of one core, with 350 processes in the list.

| File | |
|---|---|
| `main.coal` | the window |
| `processes.coal` | the list, and ending things |
| `computer.coal` | processor, memory, disks, network, graphics |
| `looks.coal` | colors, numbers and the pictures of the last minute |
| `reading.coal` | reads the files of the system |

## Good to know

- 100% CPU is the whole computer. A program that keeps one of eight cores busy shows 12.5%.
- Memory is what belongs to a program alone, without what it shares with others. So the numbers are smaller than in `top`.
- Linux only tells you about the disk use of your own programs. For the others there is a –.
- You can only end what belongs to you.
- Graphics is there when the driver says how busy the chip is, like the one for AMD.
- It was only tested on one laptop.

## License

MIT, see `LICENSE`. The letters come from Adwaita Sans, under the SIL Open Font License, see `docs/FONT-LICENSE.txt`.
