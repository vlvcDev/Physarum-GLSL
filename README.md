<h1> Physarum </h1>
<h2> Slime Mold </h2> 
<img height="400" src="https://github.com/vlvcDev/Physarum-GLSL/assets/144645040/7433ae8d-ed49-49fe-8bc4-3690ee1cd42f" />

## Quick start (Ubuntu 24.04, x86-64)

You need a Linux desktop and an OpenGL 4.3-capable graphics driver. The
launcher builds the desktop app with [openFrameworks 0.12.1](https://openframeworks.cc/setup/linux-install/)
and runs both GLSL compute shaders.

```bash
git clone https://github.com/vlvcDev/Physarum-GLSL.git
cd Physarum-GLSL
./run.sh
```

If the launcher lists missing build dependencies, install them once and retry:

```bash
sudo apt-get update
xargs -a scripts/ubuntu-deps.txt sudo apt-get install -y
./run.sh
```

When no SDK is installed, the launcher asks before downloading the pinned SDK
(~340 MiB) into `${XDG_CACHE_HOME:-$HOME/.cache}/physarum`. It verifies the archive
checksum before extracting it. The launcher never uses `sudo`. The first build
takes a few minutes; later launches reuse the build products. No project
generator is needed.

- **Already have the SDK?** Run `OF_ROOT=/path/to/openFrameworks ./run.sh`.
  Keep the SDK and checkout in paths without spaces for the upstream makefiles.
- **Build without a display:** `./run.sh --download-sdk --build-only`.
  `--download-sdk` opts into a noninteractive download. Set `JOBS=2` to
  reduce build parallelism on a machine with less memory.
- **Check that the simulation renders:** `./run.sh --smoke-test` opens a
  window, checks the actual framebuffer for cyan trails, and exits with a
  success or failure status.
- **No desktop?** With `xvfb` and `xauth` installed, run
  `LIBGL_ALWAYS_SOFTWARE=1 xvfb-run -a -s '-screen 0 1280x1120x24' ./run.sh --smoke-test`.
  The software renderer is useful for testing, not a performance benchmark.

If the app cannot create the window, check that a graphical session is
available and the selected graphics driver supports OpenGL 4.3. A shader
compile/link failure names the affected file under `bin/data`.

<p>
(https://www.youtube.com/watch?v=QJHON0vovNc)
<strong>Overview</strong>: The simulation creates a dynamic system that simulates the behavior of slime mold using agent-based modeling.
</p>
<p>
<strong>Agent Properties and Behavior</strong>:

<li><em>Number of Agents</em>: Up to millions of agents, each represented by an Agent class instance which works on your GPU. </li>
<li><em>Movement</em>: Agents move with a customizable speed (moveSpeed) and can turn based on sensory data and random steering.</li>
<li><em>Sensory Mechanism</em>: Agents sense their environment using offset sensors and react to trails and "oats" (food sources).</li>
</p>
<p>
<strong>Environment</strong>:
<li><em>Trail Map</em>: An off-screen buffer (trailMap) is used to draw trails left by agents.</li>
<li><em>Diffusion and Evaporation</em>: Trail substances diffuse and evaporate over time, with adjustable speeds for both processes.</li>
</p>
<p>
<strong>Simulation Dynamics</strong>:

<li>Agents evaluate their surroundings and make decisions on movement and direction.</li>
<li> Trails left by agents influence the movement of other agents.</li>
<li>Agents can find and consume oats, represented by circles.</li>
</p>
<p>
<strong>GUI</strong>:

<li><em>Visual Feedback</em>: The simulation provides visual feedback, including a display of the frame rate. </li>
</p>
<p>
<strong>Setup and Execution</strong>:
  
<li> Initialization of agents with random positions and directions.</li>
<li> Continual updating of agent positions and trail map in the draw() loop.</li>
<li> Processing of the trail map to implement diffusion and evaporation effects.</li>
</p>
<p>
<strong>Graphics and Display</strong>:

<li> The trail map is scaled up and displayed on the main canvas.</li>
<li> Agents leave colored trails on the trail map, visually representing their movement and interactions.</li>
</p>

