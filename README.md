# Configuration files for Gentoo

The `sync.bash` script uses [`rsync`][1] to copy files into proper locations,
creating backups of changed or deleted files. Note that creation of symbolic
links into the user's home directory is intentionally avoided to prevent direct
privilege escalation paths.

[1]: https://en.wikipedia.org/wiki/Rsync

Git mirrors:

- [Codeberg](https://codeberg.org/paveloom/gentoo-dotfiles)
- [GitHub](https://github.com/paveloom/gentoo-dotfiles)
- [GitLab](https://gitlab.com/paveloom-g/personal/gentoo/dotfiles)
