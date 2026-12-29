# MDV

Simple Markdown Viewer for GNOME 3.

## Usage

```sh
mdv README.md
```

Press Ctrl-R to reload, Ctrl-Q to quit, Ctrl-C to copy selected text.
Links to headings in the current document scroll to the heading. Other links
open in the default application.

## Install

```sh
gem install mdv
```

## Dependencies

MDV depends on the `gir_ffi-gtk` gem. Additionally, you need to install the
WebKit2 Gtk library and its gobject-introspection information. On Debian and
Ubuntu, one of the following should work:

```sh
sudo apt-get install gir1.2-webkit2-4.0
```

or

```sh
sudo apt-get install gir1.2-webkit2-4.1
```

On Ubuntu, you may also have to install two additional packages:

```sh
sudo apt-get install libwebkit2gtk-4.0-dev libjavascriptcoregtk-4.0-dev
```

or

```sh
sudo apt-get install libwebkit2gtk-4.1-dev libjavascriptcoregtk-4.1-dev
```

## Contributing

Contributions are welcome! Please feel free to create issues or pull requests
on GitHub.

## License

Copyright &copy; 2012&ndash;2026 [Matijs van Zuijlen](http://www.matijs.net).
See LICENSE for details.
