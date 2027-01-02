# Idle Programs on Windows

Run your own program on your graphics card while nobody rents your PC. QuickPod starts it when the card is free, stops it before a renter's pod starts, and starts it again after the rental.

The program can be anything you want to run on your own PC, such as a render job, an AI model or a miner. For mining, see the [Acceptable Use Policy](../legal/acceptable-use.md#6-cryptocurrency-mining): the ban is for renters, and hosts may mine on their own machines while the GPUs are not rented, as long as it does not affect rentals.

It is off until you set it up. For Ubuntu hosts, see [Idle Programs (Ubuntu hosts)](idle-programs.md).

## Before you start

* You need QuickPod for Windows **1.3.24 or newer**. Your PC installs it by itself when no pod is running. If the tray menu has no **Idle program** entry, the update hasn't arrived yet.
* The program must be an `.exe`, `.bat` or `.cmd` file that runs without administrator rights.
* Start the program once by hand first. Windows or your antivirus may block some programs, miners in particular. QuickPod doesn't change those settings.

## Set it up

1. Right-click the QuickPod icon next to the clock and open **Idle program**.
2. Click **Choose the program…** and pick the file.
3. If the program needs arguments, click **Edit the setup…**, write them after `arguments =` and save the file.
4. Tick **Run it while nobody rents this PC**.

Now leave the PC alone: the program starts about twelve minutes after you last used the mouse or keyboard (ten minutes of idle time, then two minutes with a free card).

## Settings

**Edit the setup…** opens a text file. QuickPod uses your changes as soon as you save it.

| Setting | Meaning |
| --- | --- |
| `on` | `yes` or `no`, the same as the tick in the menu |
| `program` | the full path of the program |
| `arguments` | what to write after the program. `{gpu}` becomes the number of the card |
| `folder` | the folder it starts in. Empty means the program's own folder |
| `gpus` | `all`, or card numbers such as `0,1` |
| `restart after seconds` | how long a card must be free before the program starts again. Default 120, from 10 to 86400 |
| `run while I use the PC` | `no` (default) or `yes`, see below |

Example:

```
on = yes
program = C:\MyProgram\run.exe
arguments = --gpu {gpu}
folder =
gpus = all
restart after seconds = 120
run while I use the PC = no
```

With several cards, the program is started once per card. Use `{gpu}` in the arguments so that each copy uses its own card.

## What happens when a renter comes

* Your program is stopped first, then the pod starts. This usually takes a few seconds.
* A program that doesn't end by itself is closed by QuickPod. Choose one that can be stopped at any time without losing work.
* After the rental, the program starts again once the card has been free for the time in `restart after seconds`.
* Your PC stays on the market while the program runs. The graphics memory your program uses doesn't hide the card.

## What happens when you use the PC

* **Normally** the program stops shortly after you touch the mouse or keyboard. It comes back after you have been away for ten minutes, plus the time in `restart after seconds`. If you changed the idle time in the auto-pause settings, that time counts instead of the ten minutes.
* **With `run while I use the PC = yes`** it keeps running while you work, and stops when a game or another program uses the graphics card. This can take about a minute, and until then the game may run slowly. If you play often, leave the setting on `no`.

## Good to know

* The program runs only while you are signed in to Windows. A locked screen is fine.
* It stops when the PC goes to sleep. Turn sleep off if you want it to run all night.
* It runs as your own Windows user, without administrator rights.
* The program can only be chosen or changed on your PC. QuickPod never sees the command and can't send one.

## See it and switch it off

The **Idle program** menu shows what the program is doing. In the console, the machine card gets an **Idle programs** button once the program is switched on. There you can also switch it off and on.

## If it doesn't start

Open the **Idle program** menu. It says why the program is waiting:

* **the PC is in use:** wait until the idle time is over, or set `run while I use the PC = yes`.
* **another program needs the card:** close the game or program that uses the graphics card.
* **the program ended by itself** or **could not be started:** run it by hand with the same arguments and look at its message. QuickPod tries again, each time after a longer wait.
* **the program did not leave the graphics card when a rental started:** QuickPod doesn't start it again by itself. Choose a program that ends quickly, or switch it off and on in the console for another try.
* **switched off in the console:** switch it on again there.
* **Problem:** the setup has a mistake. The line says which.
