<h1> Physarum </h1>
<h2> Slime Mold </h2> 
<img height="400" src="https://github.com/vlvcDev/Physarum-GLSL/assets/144645040/7433ae8d-ed49-49fe-8bc4-3690ee1cd42f" />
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

<p>
Below are some pictures of patterns that the slimes have made so far!
</p>
