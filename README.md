dotfiles
========

Description
-----------

Configuration files, and their setup scripts, for a productive development environment.

Installation
------------
To install on a new machine, clone the repository under `~/.dotfiles` (or any other location):

Using SSH
```bash
git clone git@github.com:rraheja/dotfiles.git ~/.dotfiles && cd ~/.dotfiles && ./setup.sh
```

Using HTTPS
```bash
git clone https://github.com/rraheja/dotfiles.git ~/.dotfiles && cd ~/.dotfiles && ./setup.sh
```

Using wget
```bash
mkdir -p ~/.dotfiles && cd ~/.dotfiles
wget -O - https://github.com/rraheja/dotfiles/archive/refs/heads/master.tar.gz | tar -xzv --strip-components 1
./setup.sh
```
Setup creates symlinks from the home directory to the dotfiles directory, so any updates are immediately effective.

*OPTIONAL:* Install software applications for a productive workstation experience using the "workstation" repo.

Uninstall
---------

To restore setup and remove dotfile symlinks:

```bash
cd ~/.dotfiles && ./setup.sh -d
```

Or manually remove symlinks (be careful - this removes ALL broken symlinks in home directory):

```bash
# List broken symlinks first to verify
find ~ -maxdepth 1 -L -type l

# Then delete if they look correct
find ~ -maxdepth 1 -L -type l -delete
```
