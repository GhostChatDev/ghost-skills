---
name: art-styles
description: "Build one consistent look in code: low poly, voxel, toon, pixel art, flat, neon, isometric, clay, cozy, dark, 1-bit, paper. When to use it: Building one consistent look in code: low poly, voxel, toon, pixel art, neon, isometric and more."
license: MIT
metadata:
  library: ghost-game-engine
---
# Skill: Art Styles

## Purpose

Pick one visual style and build it the same way every time, in code, without
external art: low poly, voxel, pixel art, toon, flat, neon, isometric and more.
Each style below says what it is, how to draw it in three.js or a 2D canvas,
its palette and light rules, its cost on a phone, and what usually goes wrong.

A consistent style comes from a few fixed rules applied everywhere (one palette,
one light, one material type, one edge treatment), not from detail.

## When to use it

- `DESIGN.md` asks for a look, or the person says "low poly", "voxel",
  "pixel art", "cartoon", "neon", "cozy" and so on.
- A game looks inconsistent: mixed materials, random colours, mixed pixel sizes.
- Choosing a look that an agent can build without image files.

## When not to use it

- The project ships its own art (sprites, models) with a style guide: follow it.
- Interface-only polish (menus, HUD): `design-kit` in `ghost-project-template`
  and `motion-ui`.

## Required inputs and prerequisites

- The genre (from `game-genres`) and 2D or 3D.
- `DESIGN.md` palette and mood. `DESIGN.md` wins over this file.
- For three.js: `threejs-3d`. For 2D: the engine's skill.
- If the repository is `ghost-game-template`: no post-processing, no external
  art, WebGL2 only. Every style below marked *template-safe* fits those rules.

## Rules for every style

1. **One palette of 5-8 colours**, written as hex in `DESIGN.md` with a role each
   (ground, player, enemy, pickup, danger, sky, UI text). The player and danger
   colours differ in brightness, not only hue, so colour-blind players can tell.
2. **One material family** per game (all Lambert, or all Toon, or all Basic).
3. **One light setup** (one sun + one hemisphere or ambient), fixed in one file.
4. **One scale unit**: 1 unit = one tile, block or pixel step. Nothing off-grid
   unless the style says so.
5. **Gameplay reads first**: the player, the threat and the goal must be
   recognisable in a 390 px wide screenshot. Test that before adding detail.
6. Text and HUD stay HTML over the canvas, in a readable font, at 4.5:1 contrast.

## The styles

### Low poly — *template-safe*
- What: few, visible triangles; flat-coloured faces; soft light.
- Build (three.js): simple geometries with few segments, `flatShading: true`,
  slightly jittered vertices for rocks and terrain.
- Palette: muted, 5-7 colours; sky and fog the same colour.
- Light: one warm directional + hemisphere; fog hides the edge.
- Cost: very low. Merge or instance repeats.
- Fits: explorer, racing, city builder, farming, tower defense, timing games.
- Traps: smooth shading (looks like cheap plastic); too many segments.

```js
const rockGeo = new THREE.IcosahedronGeometry(1, 0); // 20 faces
const pos = rockGeo.attributes.position;
// The geometry is non-indexed (each face has its own copies of its corners), so the jitter is a function of the
// corner's position: the same corner gets the same push in every face, and the rock stays closed.
const jitter = (x, y, z) => 0.85 + 0.3 * (Math.sin(x * 12.9 + y * 78.2 + z * 37.7) * 0.5 + 0.5);
for (let i = 0; i < pos.count; i++) {
  const x = pos.getX(i), y = pos.getY(i), z = pos.getZ(i);
  const s = jitter(x, y, z);
  pos.setXYZ(i, x * s, y * s * 0.7, z * s);
}
rockGeo.computeVertexNormals();
const rock = new THREE.Mesh(rockGeo, new THREE.MeshLambertMaterial({ color: 0x8a8f98, flatShading: true }));
```

### Voxel — *template-safe*
- What: the world built from equal cubes on a grid.
- Build: one `BoxGeometry(1, 1, 1)` and one `InstancedMesh` per material, with
  per-instance colour. Never one mesh per block.
- Palette: 6-8 colours plus one darker shade of each for variety.
- Light: directional from above at an angle so the three visible faces differ.
- Cost: low when instanced; thousands of separate meshes stall a phone.
- Fits: city builder, tower defense, explorer, farming, puzzle.
- Traps: z-fighting on touching faces (place on integer grid, never overlap);
  hidden inner cubes (skip cubes with all six neighbours filled).

```js
const voxels = [[0, 0, 0, 0x6aa84f], [1, 0, 0, 0x6aa84f], [1, 1, 0, 0x8b5a2b]]; // x, y, z, colour
const mesh = new THREE.InstancedMesh(new THREE.BoxGeometry(1, 1, 1), new THREE.MeshLambertMaterial(), voxels.length);
const m = new THREE.Matrix4();
const c = new THREE.Color();
voxels.forEach(([x, y, z, hex], i) => {
  mesh.setMatrixAt(i, m.makeTranslation(x, y + 0.5, z));
  mesh.setColorAt(i, c.setHex(hex));
});
mesh.instanceMatrix.needsUpdate = true;
mesh.instanceColor.needsUpdate = true;
scene.add(mesh);
```

### Toon / cel-shaded — *template-safe*
- What: hard light bands (2-3 steps) instead of smooth shading; cartoon feel.
- Build: `MeshToonMaterial` with a tiny gradient texture using nearest
  filtering. Outlines: a back-face copy scaled up 3-5 %, in a dark colour (no
  post-processing needed).
- Palette: saturated mid-tones; outlines in a dark version of the background.
- Cost: low; outlines double the draw calls of outlined objects, so outline
  only characters and pickups.
- Fits: platformers in 3D, explorer, party, racing.

```js
const steps = new THREE.DataTexture(new Uint8Array([80, 170, 255]), 3, 1, THREE.RedFormat);
steps.minFilter = steps.magFilter = THREE.NearestFilter;
steps.needsUpdate = true;
const toon = new THREE.MeshToonMaterial({ color: 0xff8a3d, gradientMap: steps });
const hero = new THREE.Mesh(new THREE.SphereGeometry(0.5, 24, 16), toon);
const outline = new THREE.Mesh(hero.geometry, new THREE.MeshBasicMaterial({ color: 0x1b1b2f, side: THREE.BackSide }));
outline.scale.setScalar(1.05);
hero.add(outline);
```

### Pixel art (2D)
- What: a low-resolution picture scaled up with hard square pixels.
- Build: draw everything to a small canvas (e.g. 320 × 180), scale it up by a
  whole number with CSS `image-rendering: pixelated`; round every position to
  whole pixels before drawing. Phaser: `pixelArt: true` in the game config.
  Shapes can be drawn in code with `fillRect`; sprites can be strings of
  palette indexes in the source.
- Palette: a small fixed palette (8-16 colours) used everywhere, UI included.
- Cost: very low.
- Fits: platformer, arcade, roguelite, farming, shooter.
- Traps: mixed pixel sizes (one sprite scaled 3×, another 2×); smooth sub-pixel
  movement that blurs; fonts that are not pixel-aligned.

```js
const low = document.createElement("canvas");
low.width = 320; low.height = 180;
const g = low.getContext("2d");
g.imageSmoothingEnabled = false;
// draw the game into g with Math.round(x), Math.round(y), then:
screenCtx.imageSmoothingEnabled = false;
screenCtx.drawImage(low, 0, 0, low.width * scale, low.height * scale); // scale = a whole number
```

### Pixelated 3D (retro 3D) — *template-safe*
- What: a 3D scene rendered at low resolution and scaled up, with vertex-lit
  flat colours.
- Build: `renderer.setPixelRatio(0.25 to 0.5)` and CSS
  `canvas { image-rendering: pixelated; }`; Lambert or Basic materials,
  `flatShading: true`.
- Cost: cheaper than normal rendering (fewer pixels).
- Fits: explorer, atmospheric, racing.
- Traps: HUD text rendered in the canvas (it pixelates too: keep it HTML).

### Flat / minimal vector
- What: solid shapes, no textures, no shading, strong silhouettes.
- Build: 2D canvas paths or SVG; in three.js `MeshBasicMaterial` with an
  orthographic camera.
- Palette: 3-5 colours with one accent for the player or goal.
- Fits: puzzle, word games, merge, hyper-casual, trivia.
- Traps: low contrast between "can touch" and "background".

### Neon / synthwave
- What: dark background, bright glowing lines and shapes.
- Build without post-processing: draw each glowing line twice, a wide
  low-opacity copy behind a thin bright one (`AdditiveBlending` in three.js,
  `globalCompositeOperation = "lighter"` in 2D). In 2D, `shadowBlur` is slow:
  pre-render glowing sprites once to an offscreen canvas.
- Palette: near-black background, 2-3 neon hues, white for the hottest point.
- Fits: arcade, shooter, rhythm, runner.
- Traps: everything glows, so nothing stands out; flashing that breaks the
  photosensitivity rule (no more than 3 flashes per second).

### Isometric
- What: a 3D-looking grid seen from a fixed angle with no perspective.
- Build (three.js): `OrthographicCamera` at an equal distance on x, y and z,
  looking at the centre; on resize set `left/right/top/bottom` from the aspect.
  2D: tile coordinates converted with `sx = (x - y) * tileW / 2`,
  `sy = (x + y) * tileH / 2`, drawn back to front.
- Fits: city builder, tactics, tower defense, farming.
- Traps: tapping the wrong tile (convert screen to tile with the inverse
  formula, or raycast); draw order bugs in 2D (sort by `x + y`).

### Clay / toy-like (soft) — *template-safe*
- What: rounded shapes, soft pastel colours, gentle light.
- Build: capsules, spheres and rounded boxes with high segments; Lambert or
  Standard material with low roughness changes; hemisphere light stronger than
  the sun.
- Fits: party, cozy, puzzle, platformer.
- Traps: everything the same pastel brightness; the player must be the most
  saturated thing on screen.

### Cozy pastel
- What: warm, soft, low contrast world; high-contrast UI.
- Palette: pastel scene colours, but HUD and text keep 4.5:1 contrast.
- Fits: farming, merge, idle, decorating.

### Dark atmospheric
- What: fog, a narrow light, silhouettes.
- Build: `scene.fog` close to the camera, a `PointLight` or `SpotLight` with the
  player, emissive pickups so the goal is always visible.
- Traps: unreadable on a phone in daylight: add a brightness setting; never hide
  the goal in total darkness.

### 1-bit / monochrome
- What: two colours only (or one colour plus black).
- Build: draw every shape in one ink colour; shade with dither patterns
  (checkerboards) instead of greys.
- Fits: puzzle, arcade, story.
- Traps: danger and safe objects must differ in shape or pattern, because there
  is no colour to tell them apart.

### Paper / papercraft
- What: flat cut-out layers with small drop shadows, slight rotation.
- Build: 2D layers, each with an offset shadow; in three.js, thin boxes on
  separate depths with a soft directional light.
- Fits: story, puzzle, platformer.

## Steps

1. Pick one style above and write it into `DESIGN.md` with its palette (hex +
   role), material family, light and scale unit.
2. Build one test scene: ground, player, one threat, one goal. Screenshot it at
   390 px wide and check the four are readable before building more.
3. Put the palette, material and light in one module; every object takes from it.
4. Add the reduced-motion and brightness settings the style needs.
5. Re-check `renderer.info.render.calls` (3D) or the frame time (2D) after the
   style is applied.

## Upstream references

three.js manual and docs for the classes used (`MeshLambertMaterial`,
`MeshToonMaterial`, `DataTexture`, `InstancedMesh`, `OrthographicCamera`,
`AdditiveBlending`). Facts and licence: `docs/repositories.md`. The snippets
were checked against `three@0.187.0`.

## Compatibility and licence cautions

- These styles are drawn in code, so no art licence applies. Any asset pack
  added later goes through `asset-pipeline-and-licensing`.
- A style is not a franchise: never recreate a specific game's characters,
  logo, levels or distinctive look.

## Acceptance criteria and verification

- [ ] `DESIGN.md` names one style, its palette with roles, one material family
      and one light setup.
- [ ] Player, threat and goal are recognisable in a 390 px wide screenshot.
- [ ] Every mesh uses the shared palette and material module.
- [ ] Draw calls or frame time recorded after the style was applied.
- [ ] Danger and safe things differ by more than hue.

## Known limitations

- A style built from code shapes cannot match hand-made art; say plainly which
  simpler version was built.
- Models made in Blender instead of code are external assets: see
  `asset-pipeline-and-licensing`, step 9.
- Glow without post-processing is an approximation.
