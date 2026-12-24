# EuroPanelMaker

![GitHub Releases](https://img.shields.io/github/release/benjiaomodular/EuroPanelMaker?sort=date)
[![Tests](https://img.shields.io/github/actions/workflow/status/benjiaomodular/EuroPanelMaker/tests.yml?branch=main&label=tests)](https://github.com/benjiaomodular/EuroPanelMaker/actions/workflows/tests.yml)

Eurorack panel generator for OpenSCAD by [@benjiaomodular](https://www.instagram.com/benjiaomodular/).

![Template preview](preview.png)

I talked about how and why I developed this library on my Youtube channel. Sponsored by [PCBWay](https://pcbway.com)!

[![Watch the video](https://img.youtube.com/vi/8PgxXPMlfh4/0.jpg)](https://youtu.be/8PgxXPMlfh4)

## How to use

### Installing

Copy the `EuroPanelMaker` folder into your project directory.

![Project dir](projectdir.png)

### Importing

Include the `panel.scad` file into your project.
```
include <EuroPanelMaker/panel.scad>
```

### Basic Usage

First, define the mandatory variables.
```
hp = 4;
title = "VCA";
```

Then, define any potentiometers, jacks, switches, and LEDs you need.
```
pots = [
    [x (in HP column), y (mm), label, rotation (degrees)]
];

pots_rd901f = [
    [x (in HP column), y (mm), label, rotation (degrees)]
];

jacks = [
    [x (in HP column), y (mm), label, size, rotation (degrees)]
];

// MTS-102
switches = [
    [x (in HP column), y (mm), label above, label below, rotation (degrees)]
];

switches_sr16 = [
    [x (in HP column), y (mm), label, rotation (degrees)]
];

leds = [
    [x (in HP column), y (mm), diameter (mm)]
];

keys = [
    [x (in HP column, y (mm), label)],
];

rectangular_holes = [
    [x, y, inner_width (mm), inner_height (mm), outer_width (mm), outer_height (mm)]
];

speakers = [
    [x (in HP column), y (mm), speaker hole diameter, mount diameter, distance between two opposite screws]
];

circular_holes = [
    [x, y, diameter]
];

spacers = [
    [x, y, size (2, 2.5, 3, 4, 5, 6)]
];
```

Add as many components as necessary in each array. Some notes:

- The rotation parameter on any component can be omitted for no rotation
- The options for jack size is `"35mm"` (for 3.5mm) or `"14in"` (for 1/4 inch) - if omitted, then it will be 3.5mm
- The label below parameter for a switch can be omitted for no label below the switch

Finally, generate the panel.
```
generatePanel();
```
The panel can also be flipped to be exported for printing.
```
panel_flipped = true;
```

### Advanced Usage
A number of variables can be altered. Here is a list with their default values:
```
margin = 0;
text_depth = 1.4;
title_font_size = 4.5;
title_font = "Overpass:style=Bold";
label_font = "Overpass:style=Bold";
label_font_size = 3;
pot_label_distance = 12;
pot_label_font_size = 3;
jack_label_distance = 8;
jack_label_font_size = 3;
toggle_label_distance = 12;
toggle_label_font_size = 3;
key_label_distance = 14;
key_label_font_size = 3;
```

Additionally, extra labels can be added to the panel.
```
labels = [
    [x (in HP column), y (mm), label, rotation (degrees)]
];
```

Each component also has an alternative form where the x-coordinate can be defined by millimeters as opposed to HP. This can be accomplished by adding `_mm` to the end of the component name.

## Examples
You can use `template.scad` as a starting point for your project.

I have included my own panels under `examples/benjiaomodular` for reference. Feel free to add a folder and submit a pull request if you'd like to include your own panels. 

### benjiaomodular
| Name   |      SCAD file      | Preview |
|----------|:-------------:|:------:|
| bong0 | [bong0.scad](examples/benjiaomodular/bong0.scad) | ![Bong0 Preview](examples/benjiaomodular/bong0.png) |
| ce2lfo | [ce2lfo.scad](examples/benjiaomodular/ce2lfo.scad) | ![CE2LFO Preview](examples/benjiaomodular/ce2lfo.png) |
| gate2trig | [gate2trig.scad](examples/benjiaomodular/gate2trig.scad) | ![Gate2Trig Preview](examples/benjiaomodular/gate2trig.png)|
| oras | [oras.scad](examples/benjiaomodular/oras.scad) | ![Oras Preview](examples/benjiaomodular/oras.png)|
| squares | [squares.scad](examples/benjiaomodular/squares.scad) | ![Squares Preview](examples/benjiaomodular/squares.png)|
| vca | [vca.scad](examples/benjiaomodular/vca.scad) | ![VCA Preview](examples/benjiaomodular/vca.png)|
| wavefolder | [wavefolder.scad](examples/benjiaomodular/wavefolder.scad) | ![Wavefolder Preview](examples/benjiaomodular/wavefolder.png)|


## Contributing

Some helpful tips for contributing to the EuroPanelMaker library. 

TODO: Add guidelines.

### Visual Tests
The panels in `tests/*.scad` exercise the features of the library. The script `tests/run_tests.py` renders them to `tests/output/` and works on Linux, Windows and macOS. It needs Python 3, [OpenSCAD](https://openscad.org/) and [ImageMagick](https://imagemagick.org/) (version 6 or 7).

To look at the renders, run:

```
python3 tests/run_tests.py --show
```

(`./tests.sh` does the same.) A collage like this one opens in your default image viewer:

![docs/example-out.png](docs/example-out.png)

Look out for misaligned or suspicious renderings. Individual SCAD files are available under `tests/` for further investigation.

To compare the renders with the reference images in `tests/expected/`, run:

```
python3 tests/run_tests.py --check
```

A test fails if OpenSCAD reports an error or a warning, or if its image differs from the reference. For each image that differs, a difference image `tests/output/<name>-diff.png` shows the changed pixels in red. GitHub Actions runs this check on pull requests to `main` and again after they are merged, and uploads the renders and difference images when it fails.

#### Getting the same results as GitHub Actions
The reference images are rendered in a fixed environment: Ubuntu 24.04 with OpenSCAD 2021.01, defined in `tests/Dockerfile`. On other machines, other OpenSCAD versions and graphics drivers give small differences. Most are within the tolerance, but a few tests (currently `test-pots-back` and `test-rectangles-*`) have overlapping surfaces whose rendering depends on the graphics driver, and they can fail. `--geometry` is not affected by this.

To get exactly the same results as GitHub Actions, run the script in that environment with [Docker](https://www.docker.com/):

```
tests/run_in_docker.sh --check
```

It takes the same options as `run_tests.py`. The first run builds the Docker image, which takes a minute or two.

#### Updating the reference images
If a change to the library is supposed to change the renders, update the reference images:

1. Render new reference images in the reference environment. Don't use `run_tests.py --update` directly, as images from your own machine would make the check fail on GitHub Actions.

   ```
   tests/run_in_docker.sh --update --geometry
   ```

   To update only some tests, add their names, e.g. `tests/run_in_docker.sh --update --geometry test-pots`.
2. Check the changes, e.g. with `git diff --stat tests/expected/` and by opening the changed images. Only the tests you expected to change should have changed.
3. Commit the changed files in `tests/expected/` together with the library change.

Without Docker, you can instead take the renders from GitHub Actions: when the check fails, the `test-output` artifact of the run contains the new renders and `.json` files. Copy the ones for the changed tests to `tests/expected/`.

Other options:
- `python3 tests/run_tests.py --check jack` only runs the tests whose name contains `jack`.
- `--geometry` also exports each panel to a mesh and checks its volume, centroid and bounding box against `tests/expected/<name>.json`. This is slower, but does not depend on fonts or graphics drivers. It covers only the printable panel, not the transparent components in the previews. GitHub Actions runs it too.
- `--openscad PATH`, or the `OPENSCAD` environment variable, selects the OpenSCAD binary.
- On Linux without a display (e.g. over SSH), run the script under `xvfb-run -a`.
- `--help` lists all options.
