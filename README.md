# yes

![YES! YES! YES! YES! YES!](https://static.jojowiki.com/images/8/88/latest/20191015215454/Yes!_yes!_yes!_yes!_yes!.png)

## Build

Clone the repository:
```sh
git clone https://github.com/uyo9/yes.git
cd yes
```

Build the program:
```sh
as -o yes.o yes.s
ld -o yes yes.o
```

## Installation

Override the default `yes`:
```sh
sudo install -Dm755 yes /usr/local/bin/yes
```

To restore the default `yes`:
```sh
sudo rm /usr/local/bin/yes
```

## Usage

```sh
yes -h
```

## Licence

MIT Licence.

