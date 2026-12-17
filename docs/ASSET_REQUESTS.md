# Asset requests

This is the first visual drop for the fictional Office of Academic Claims.
The editable delivery and its archives remain in `Made_Assets/` locally; the
game uses the corresponding GLBs in `assets/models/`. Godot imports the
embedded 1K and 2K PBR maps as Basis Universal textures. Simple colliders,
door poses, and NPC targeting live in the game scenes.

The office is ageing, late 1980s to early 2000s, and South Asian in its
materials and clothing, without naming a country or a real institution. The
palette is faded green and warm cream. Wear is light and operational: dull
paint, softened edges, and a surface that is still in daily use. The rooms
are intact working offices.

Every mesh must fit a greybox with 3.30 m of vertical clearance. Interior
openings are a 1.00 m clear width by a 2.10 m clear height, and the door
below is built to that opening. A desk 1.50 m wide, a bench 1.50 m long, and
a cabinet 0.90 m wide use the same meter scale.

Department signs, notices, form titles, and the approval stamp graphic are
authored in Godot. Models carry no lettering. Do not include a collision
mesh. The level keeps simple box collision. The Blender scene, or its
equivalent, and any uncompressed source textures are delivered separately
and are kept outside the runtime asset tree. Each project file is one GLB at the
destination below, with PBR textures embedded at 1024 or 2048 pixels on a
side. Maps are base color, roughness, metallic, normal, and ambient
occlusion. The base color has no baked lighting. One unit is one meter, the
axis is right-handed and Y-up, and scale is applied. Faces look toward
negative Z. This drop does not use `assets/models/props`.

One employee desk is placed four times: reception, records, verification,
and the senior office. The bench belongs in the waiting room. The cabinet
belongs in records. The door is instanced at each interior opening. The four
employees are separate files. A shared body is acceptable in production only
when each delivered file is still a complete standalone character at its own
height, clothing, and asset ID.

## Employee desk

Asset ID: FURN-DESK-001

Asset name: Employee desk

Status: Integrated

Purpose: One reusable visual for all four stations. Reception, the records
clerk, the verification officer, and the senior administrative officer each
use a placed copy. The applicant stands on the public side.

Approximate dimensions: 1.50 m wide on X, 0.75 m deep on Z, and 0.76 m to
the top on Y. The public front faces negative Z. The pivot is on the floor
at the center of the footprint. The whole desk, including its feet, stays
under the 3.30 m ceiling.

Required moving components: None. Drawer fronts are modeled shut in the desk
mesh. Separate drawer pieces are not requested.

Preferred format: GLB / glTF 2.0

Destination: assets/models/furniture/employee_desk.glb

Generation prompt: Model one complete freestanding employee desk for an
ageing office of the late 1980s to early 2000s, seen and built as the whole
object with nothing cropped. Make it 1.50 meters wide, 0.75 meters deep, and
0.76 meters to the work surface. Use a dark brown varnished timber top
with rounded edges, stout joined wooden legs, a plywood modesty panel on
the public side, and three closed drawers on the employee's right with
dulled metal pulls. Leave a knee space wide enough for a seated adult.
Model the underside, rear, drawer seams, and structural joinery as an
object visible from any angle. Age the surfaces lightly: make the grain
and rubbed varnish visible, soften the front edge from daily use, and leave
minor scuffs, a chipped corner, and faint dust in the recesses. The desk
remains solid and fit for daily work. Create realistic PBR texture maps at
1024 or 2048 pixels, with base color, roughness, metallic, normal, and
occlusion kept separate, and with no lighting baked into the color. Unwrap
clean non-overlapping UVs with even texel density and padding. Keep the
topology quad-based, manifold, and real-time, with detail in the normal map
and the scale applied. Use a right-handed Y-up axis where one unit equals
one meter. Put the pivot at the floor center, run the width along X and the
depth along Z, and turn the public front toward negative Z. The delivered
mesh is the full desk and contains no writing.

Negative prompt: Text, letters, numbers, logos, watermarks, labels,
nameplates, paper, pens, stamps, files, computers, monitors, keyboards,
telephones, cables, lamps, chairs, people, extra furniture, cropped legs,
missing feet, open or separated drawers, floating parts, broken welds, rust
holes, rot, splinters, peeling sheets, graffiti, grime piles, blood, horror
damage, cartoon shading, low-poly facets, voxels, photogrammetry junk, Z-up
axis, centimeter scale, unapplied transforms, overlapping UVs, non-manifold
surfaces, interior faces, baked lighting, flags, seals, insignia, national
symbols, burgundy panels, and glossy modern retail furniture.

## Waiting-room bench

Asset ID: FURN-BENCH-001

Asset name: Waiting-room bench

Status: Integrated

Purpose: Seating for the optional waiting room, in the same faded green and
cream office as the staff desks.

Approximate dimensions: 1.50 m long on X, 0.50 m deep on Z, seat height 0.45
m, and back top 0.82 m on Y. The seat faces negative Z. The pivot is on the
floor at the center of the footprint.

Required moving components: None.

Preferred format: GLB / glTF 2.0

Destination: assets/models/furniture/waiting_bench.glb

Generation prompt: Model one complete waiting-room bench for an ageing
institutional office of the late 1980s to early 2000s, shown in full with
every foot included. Make it 1.50 meters long, 0.50 meters deep, with the
seat at 0.45 meters and the backrest rising to 0.82 meters. Build a tubular
mild-steel frame painted a faded chalky green, with warm cream wooden slats
for the seat and the back, three quiet sitting places, and low returned ends
that read as armrests. Join the tubes as a real welded frame and fasten the
slats with small dulled screws. Keep the paint mostly non-metallic, the wood
matte, and the fasteners only slightly metallic. Wear is light and
operational: polish on the seat slats, a softened paint edge where hands
rest, and faint scuffs at the feet. The bench is sturdy, clean enough to sit
on, and free of breaks. Create realistic PBR maps at 1024 or 2048 pixels for
base color, roughness, metallic, normal, and occlusion, without baked light
in the color. Unwrap clean non-overlapping UVs at an even texel density. Use
quad-based manifold real-time topology, applied scale, and a right-handed
Y-up axis at one unit per meter. Place the pivot at the floor center, the
length along X, the depth along Z, and the sitting direction toward negative
Z. The mesh contains no writing.

Negative prompt: Text, letters, numbers, logos, watermarks, labels, plaques,
cushions, bags, newspapers, people, extra benches, cropped feet, broken
welds, torn slats, rust holes, rot, splinters, graffiti, trash, blood,
horror damage, cartoon shading, low-poly spikes, voxels, Z-up axis, wrong
scale, unapplied transforms, overlapping UVs, non-manifold mesh, baked
lighting, flags, seals, insignia, national colors as a graphic, plastic
stadium seating, and chrome contemporary furniture.

## Storage cabinet

Asset ID: FURN-CABINET-001

Asset name: Storage cabinet

Status: Integrated

Purpose: One closed cabinet for the records room, tall enough to read as
staff storage and short enough for the 3.30 m greybox.

Approximate dimensions: 0.90 m wide on X, 0.48 m deep on Z, and 1.85 m high
on Y. The front faces negative Z. The pivot is on the floor at the center of
the footprint.

Required moving components: None. The doors stay shut in the cabinet mesh.

Preferred format: GLB / glTF 2.0

Destination: assets/models/furniture/storage_cabinet.glb

Generation prompt: Model one complete freestanding storage cabinet for an
ageing office of the late 1980s to early 2000s, the entire object from its
plinth to its top. Make it 0.90 meters wide, 0.48 meters deep, and 1.85
meters tall. Build it from sheet steel with a small recessed plinth, two
full-height doors meeting at a narrow center gap, a plain vertical handle on
each door, and a thin top overhang. Paint the body a faded chalky green and
leave the handles in dulled metal. The doors are closed and are part of the
same mesh, with no visible interior. Materials are painted steel, mostly
non-metallic, with the handles slightly metallic and a soft roughness in the
paint. Wear is mild: a paler patch on the door faces, a scuff along the
lower kick, and dust in the top recess. The cabinet is square, closed, and
still in service. Create realistic PBR maps at 1024 or 2048 pixels for base
color, roughness, metallic, normal, and occlusion, with no baked lighting in
the color. Unwrap clean non-overlapping UVs with even texel density. Keep
the topology quad-based, manifold, and real-time, with applied scale. Use a
right-handed Y-up axis at one unit per meter. Put the pivot at the floor
center, the width along X, the depth along Z, and the front toward negative
Z. The mesh contains no writing.

Negative prompt: Text, letters, numbers, logos, watermarks, labels, file
tabs, paper, padlocks with markings, open doors, separated doors, drawers,
interior shelves, people, extra furniture, cropped top or base, rust holes,
dents that break the volume, rot, graffiti, grime piles, blood, horror
damage, cartoon shading, low-poly rubble, voxels, Z-up axis, centimeter
scale, unapplied transforms, overlapping UVs, non-manifold surfaces, baked
lighting, glass doors, flags, seals, insignia, national symbols, and a
glossy new appliance finish.

## Interior wooden door

Asset ID: ARCH-DOOR-001

Asset name: Interior wooden door

Status: Integrated

Purpose: Visual door and frame for the greybox interior openings. The level
can instance it at each doorway. Walk collision stays on the greybox
opening.

Approximate dimensions: Clear opening 1.00 m wide on X and 2.10 m high on Y,
matching the greybox doorway. The leaf is about 0.98 m wide, 2.08 m high,
and 0.04 m thick so it sits in that opening. The frame and architrave
assemble to about 1.20 m wide, 2.24 m high, and 0.14 m deep. The head stays
far below the 3.30 m ceiling. The public face looks toward negative Z.

Required moving components: A separate leaf mesh named DoorLeaf, with its
pivot on the hinge at the negative-X stile on the floor, so the level can
swing it. A static frame mesh named DoorFrame. No animation clip.

Preferred format: GLB / glTF 2.0

Destination: assets/models/architecture/interior_door.glb

Generation prompt: Model one complete single-leaf interior wooden door and
its frame for an ageing office of the late 1980s to early 2000s. The clear
walk-through is 1.00 meters wide and 2.10 meters high. Build a painted
timber leaf about 0.98 meters wide, 2.08 meters high, and 0.04 meters thick,
with a raised lower panel and a small upper frosted glass pane held by
wooden glazing beads. The glass lets light through but obscures the view,
with neutral color, subtle texture, and no etched print. Include a plain
round handle on the latch stile and exposed hinges opposite it. Build the jamb, stop, and
architrave around that opening so the assembled frame is about 1.20 meters
wide, 2.24 meters high, and 0.14 meters deep, leaving the 1.00 by 2.10 meter
opening clear. Paint the leaf a warm aged cream and the frame a faded chalky
green. The wood reads under a worn paint film at the edges, and the handle
and hinges are dulled metal with low metallic response. Wear is light:
darkening around the handle, a soft scuff at the bottom rail, and a dull
sheen on the lower panel. The door is square, intact, and in daily use.
Both faces of the leaf are complete. Name the static frame DoorFrame
and the leaf DoorLeaf. Put the assembly root at the center of the threshold
on the floor, and put the DoorLeaf pivot at the bottom of the hinge stile on
the negative-X side while the leaf is closed in the frame. Create realistic
PBR maps at 1024 or 2048 pixels for base color, roughness, metallic, normal,
and occlusion, without baked light in the color. Unwrap clean
non-overlapping UVs at an even texel density. Use quad-based manifold
real-time topology and applied scale. Use a right-handed Y-up axis at one
unit per meter, with the public face toward negative Z. The meshes contain
no writing and no animation.

Negative prompt: Text, letters, numbers, room numbers, logos, watermarks,
signs, peepholes, clear or patterned glass, missing glazing, louver slots,
people, keys, extra doors,
cropped architrave, missing handle, broken hinges, cracks through the leaf,
rot, splinters, rust holes, graffiti, burn marks, blood, horror damage,
cartoon shading, low-poly shards, voxels, Z-up axis, wrong scale, unapplied
transforms, overlapping UVs, non-manifold surfaces, baked lighting, a single
fused leaf and frame, an included animation, flags, seals, insignia,
national symbols, and a new showroom varnish.

## Receptionist

Asset ID: CHAR-RECEPTIONIST-001

Asset name: Receptionist

Status: Integrated

Purpose: Stationary receptionist at the south reception desk, distinct from
the other three employees at a glance. The mesh stands on the character
anchor and faces the applicant.

Approximate dimensions: Adult height 1.64 m including shoes. Standing
footprint about 0.45 m wide and 0.35 m deep. The body faces negative Z. The
pivot is on the floor midway between the feet. The height passes through the
2.10 m doorway and sits under the 3.30 m ceiling.

Required moving components: None. A static standing mesh in the described
pose. No skeleton is requested.

Preferred format: GLB / glTF 2.0

Destination: assets/models/characters/receptionist.glb

Generation prompt: Model one complete adult receptionist standing in a calm
office pose, full body from the soles of the shoes to the top of the hair,
with nobody else and no room around her. She is a South Asian woman in her
early thirties, 1.64 meters tall in her shoes, with ordinary working
proportions of about seven and a half heads, a warm medium-brown complexion,
and black hair in a low neat bun. She wears credible office clothing of the
late 1980s to early 2000s: a plain warm-cream cotton sari with soft modeled
folds, a muted faded-green short-sleeve blouse, and worn dark-brown closed
shoes. The sari and blouse are part of a clean game mesh, with real cloth
thickness at the hems and no paper-thin interpenetration. Her arms hang
relaxed at her sides, her hands are empty, her feet are slightly apart, her
mouth is closed, and her expression is neutral and attentive, looking
forward. Skin, hair, and cloth use realistic PBR maps at 1024 or 2048
pixels, including base color, roughness, metallic, normal, and occlusion,
with natural skin roughness and matte cotton. Clothing wear is mild: a
softened collar edge and a slightly faded fold, while the garments remain
presentable. Unwrap clean non-overlapping UVs with even texel density. Keep
the topology quad-based, manifold, and real-time, with facial detail in the
normal map and solid hair rather than alpha cards. Apply scale. Use a
right-handed Y-up axis at one unit per meter, face her toward negative Z,
and place the pivot on the floor between her feet. The mesh contains no
writing, badge, or insignia.

Negative prompt: Text, letters, numbers, logos, name tags, watermarks,
lanyards with print, flags, seals, medals, uniform insignia, military or
police clothing, modern smartphones, headsets, laptops, documents, pens,
extra people, a background room, a floor plane, cropped feet or hair,
missing hands, extra limbs, distorted face, horror wounds, blood, dirt-caked
skin, rags, cartoon proportions, anime styling, T-pose, A-pose, sitting
pose, skeleton rig requirement, alpha-card hair, overlapping UVs,
non-manifold mesh, Z-up axis, centimeter scale, unapplied transforms, baked
lighting, nudity, and a child or teenage appearance.

## Records clerk

Asset ID: CHAR-RECORDS-CLERK-001

Asset name: Records clerk

Status: Integrated

Purpose: Stationary records clerk in the west records room. He reads as a
different person from the receptionist, the verification officer, and the
senior administrative officer while standing on the same kind of floor
anchor.

Approximate dimensions: Adult height 1.72 m including shoes. Standing
footprint about 0.48 m wide and 0.35 m deep. The body faces negative Z. The
pivot is on the floor midway between the feet.

Required moving components: None. A static standing mesh in the described
pose. No skeleton is requested.

Preferred format: GLB / glTF 2.0

Destination: assets/models/characters/records_clerk.glb

Generation prompt: Model one complete adult records clerk standing in a calm
office pose, the whole person from shoe soles to hair, isolated from any
room. He is a South Asian man in his mid-forties, 1.72 meters tall in his
shoes, with credible working proportions, a medium-brown complexion, short
black hair with a little grey at the temples, and plain thin metal
spectacles. He wears late-1980s to early-2000s office clothes with no badge:
a faded sage-green cotton shirt with the cuffs at the wrists, a worn brown
knitted vest, dark brown trousers, and scuffed dark-brown leather shoes. The
clothing is modeled with believable thickness and a clean game-ready fit
over the body. His arms rest at his sides, his hands are empty, his stance
is even, his mouth is closed, and his expression is neutral and patient,
looking forward. Skin, hair, cloth, and the small glass lenses use realistic
PBR maps at 1024 or 2048 pixels for base color, roughness, metallic, normal,
and occlusion. Wear is light: a softened shirt placket, a slightly pilled
vest, and a dull shoe toe. Unwrap clean non-overlapping UVs at an even texel
density. Use quad-based manifold real-time topology, solid hair, facial
detail in the normal map, and applied scale. Use a right-handed Y-up axis at
one unit per meter, turn him toward negative Z, and put the pivot on the
floor between his feet. The mesh contains no writing and no insignia.

Negative prompt: Text, letters, numbers, logos, name tags, watermarks,
printed files, flags, seals, medals, uniform insignia, khaki service dress,
military or police clothing, computers, phones, clipboards, extra people, a
background, cropped limbs, extra fingers, broken spectacles, horror wounds,
blood, grime, rags, cartoon proportions, anime styling, T-pose, A-pose,
seated pose, required skeleton, alpha-card hair, overlapping UVs,
non-manifold mesh, Z-up axis, wrong scale, unapplied transforms, baked
lighting, nudity, and a youthful or elderly caricature.

## Verification officer

Asset ID: CHAR-VERIFICATION-OFFICER-001

Asset name: Verification officer

Status: Needs revision

The delivered model is installed and playable. Its jacket and trousers
visibly intersect at the front waist. In a revision, keep the same pose,
scale, and pivot, and remove the green fabric protruding through the trousers.

Purpose: Stationary verification officer in the east verification room. The
tailored green jacket sets her apart from the receptionist in a sari and
from the senior officer in a darker jacket.

Approximate dimensions: Adult height 1.68 m including shoes. Standing
footprint about 0.46 m wide and 0.34 m deep. The body faces negative Z. The
pivot is on the floor midway between the feet.

Required moving components: None. A static standing mesh in the described
pose. No skeleton is requested.

Preferred format: GLB / glTF 2.0

Destination: assets/models/characters/verification_officer.glb

Generation prompt: Model one complete adult verification officer standing
upright in a neutral office pose, full body, isolated, with both shoes on
the ground. She is a South Asian woman in her early fifties, 1.68 meters
tall in her shoes, with ordinary adult proportions, a deep warm-brown
complexion, and black hair pinned close to the head. She wears credible
late-1980s to early-2000s office clothes and no badge: a warm-cream cotton
shirt, matching cream trousers, a tailored faded-green cotton jacket with
plain cuffs and no braid, and worn dark-brown shoes. The jacket has a clear
shoulder line so her silhouette stays distinct, and the cloth is modeled
with real thickness and a tidy game-ready fit. Her arms hang at her sides,
her hands are empty, her weight is even, her mouth is closed, and her
expression is calm and exact, looking forward. Skin, hair, and clothing use
realistic PBR maps at 1024 or 2048 pixels, with base color, roughness,
metallic, normal, and occlusion, matte cotton, and natural skin. Wear is
mild: a softened jacket cuff and a slight fade at the elbow. Unwrap clean
non-overlapping UVs with even texel density. Keep quad-based manifold
real-time topology, solid hair, and applied scale. Use a right-handed Y-up
axis at one unit per meter, face her toward negative Z, and place the pivot
on the floor between her feet. The mesh contains no writing and no insignia.

Negative prompt: Text, letters, numbers, logos, name tags, watermarks,
stamps in the hands, flags, seals, medals, epaulettes, uniform insignia,
military or police clothing, lab coats with print, phones, folders, extra
people, a background room, cropped body, extra limbs, distorted hands,
horror wounds, blood, dirt, torn cloth, cartoon proportions, anime styling,
T-pose, A-pose, a walking pose, required skeleton, alpha-card hair,
overlapping UVs, non-manifold mesh, Z-up axis, centimeter scale, unapplied
transforms, baked lighting, nudity, and a glamorous or costume-like outfit.

## Senior administrative officer

Asset ID: CHAR-SENIOR-OFFICER-001

Asset name: Senior administrative officer

Status: Integrated

Purpose: Stationary senior administrative officer in the east senior office.
He is the oldest and tallest of the four, in a darker jacket, and he is the
person who issues the Certificate of Administrative Eligibility.

Approximate dimensions: Adult height 1.76 m including shoes. Standing
footprint about 0.50 m wide and 0.36 m deep. The body faces negative Z. The
pivot is on the floor midway between the feet.

Required moving components: None. A static standing mesh in the described
pose. No skeleton is requested.

Preferred format: GLB / glTF 2.0

Destination: assets/models/characters/senior_administrative_officer.glb

Generation prompt: Model one complete adult senior administrative officer
standing in a composed office pose, the entire body from shoe soles to hair,
with no surrounding room. He is a South Asian man in his early sixties, 1.76
meters tall in his shoes, with credible older-adult proportions, a
medium-brown complexion, and short grey hair. He wears late-1980s to
early-2000s office clothes and no badge: a warm-cream shirt, dark trousers,
a worn charcoal-brown cotton-blend jacket with plain buttons, and older
dark-brown leather shoes. The jacket is slightly looser than a fashion cut
and shows mild wear at the cuffs while remaining neat. His arms rest at his
sides, his hands are empty, his stance is steady, his mouth is closed, and
his expression is neutral and settled, looking forward. Skin, hair, and
cloth use realistic PBR maps at 1024 or 2048 pixels for base color,
roughness, metallic, normal, and occlusion, with grey hair in the color map
and matte suiting cloth. Unwrap clean non-overlapping UVs at an even texel
density. Use quad-based manifold real-time topology, solid hair, facial
detail in the normal map, and applied scale. Use a right-handed Y-up axis at
one unit per meter, turn him toward negative Z, and put the pivot on the
floor between his feet. The mesh contains no writing and no insignia.

Negative prompt: Text, letters, numbers, logos, name tags, watermarks,
medals, sashes, flags, seals, uniform insignia, military or police clothing,
ceremonial costume, canes, documents, stamps, phones, extra people, a
background, cropped feet, extra limbs, distorted face, frailty caricature,
horror wounds, blood, grime, rags, cartoon proportions, anime styling,
T-pose, A-pose, seated pose, required skeleton, alpha-card hair, overlapping
UVs, non-manifold mesh, Z-up axis, wrong scale, unapplied transforms, baked
lighting, nudity, and a young appearance.

## Fixed exterior window

Asset ID: ARCH-WINDOW-001

Asset name: Fixed steel office window

Status: Integrated

Set2 supplies a 1.48 × 1.22 m frame with separate steel and alpha-blended
glass surfaces. All four openings use it at the supplied sill origin and
scale. The steel casts shadows; Godot's alpha blend keeps the glass out of
the shadow map. The level still owns the blocking volumes.

Purpose: One reusable exterior window for Reception, Waiting, Records, and
Verification. The Godot opening and its simple blocking volume already exist.
The frame and glass will replace the temporary pale pane.

Approximate dimensions: Fits a 1.48 m wide × 1.22 m high opening in a
0.16 m wall. Keep the recessed main frame about 1.46 × 1.20 m, with a face
width of about 45–50 mm and frame depth of about 70 mm. A trim lip can extend
onto the wall. The level places the sill at 1.10 m above the floor.

Required moving components: None. Glass and frame must have separate material
slots so Godot can control the appearance of the glass independently.

Preferred format: GLB / glTF 2.0

Destination: `assets/models/architecture/fixed_steel_window.glb`

Generation prompt: Model one complete fixed two-light mild-steel window
unit for a working late-1980s to early-2000s administrative office. Fit it
inside a 1.48 by 1.22 metre wall opening, with a slim central mullion,
slim glazing beads, an outward-draining sill, and roughly 6 mm panes of
lightly textured translucent glass. Give the painted steel a desaturated
institutional green with softened corners, small contact scratches, dust in
recesses, and occasional dull oxidation along the sill. Keep the glazing
mostly neutral and show very soft variation in roughness. Build both faces,
the underside and the edges. Put the origin at the bottom midpoint of the
opening, with Y up, X across the width, and the indoor face toward −Z.
Use clean game-ready geometry, undistorted UVs with padding, and embedded
1K or 2K PBR maps for base color, roughness, metallic, normal and occlusion.
Use separate glass and painted-metal materials. Deliver the isolated unit
without wall geometry, text or baked lighting.

Negative prompt: Windows combined with walls, outdoor views or scenery,
skies baked into the glass, opaque white panes, mirror glass, broken
glass, heavy rust, plastic-looking frame, residential curtains, fancy
leadwork, etching, stickers, watermarks, seals, chrome, floating mullions,
warped channels, doubled panes, crossed surfaces, an incorrectly centered
pivot, reversed face orientation, distorted or overlapping UVs, stylized
shading, and baked sunlight or shadows.

## Surface-mounted fluorescent fitting

Asset ID: ARCH-LIGHT-001

Asset name: Twin-tube fluorescent ceiling fitting

Status: Integrated

Set2 supplies a 1.26 × 0.24 m housing with a 0.10 m overall drop including
the lamps and hardware. The fitting mounts flush at all eight ceiling
anchors. The supplied emission is on the tubes; the existing emitters light
the rooms and sit below the fitting.

Purpose: Visual light source for the overhead office and corridor lights.
Godot's existing light cones provide illumination independently.

Approximate dimensions: Two 1.20 m tubes in a housing approximately
1.26 m long × 0.24 m wide × 0.075 m deep, with the upper mounting surface
flush with the 3.30 m ceiling.

Required moving components: None. Tube surfaces use a material distinct
from the housing for controllable emission.

Preferred format: GLB / glTF 2.0

Destination: `assets/models/architecture/fluorescent_ceiling_fitting.glb`

Generation prompt: Model one complete late-twentieth-century ceiling
fluorescent batten with two full-length parallel straight tubes, a shallow
folded cream-painted steel housing, practical mounting screw heads, and
yellowed off-white lamp holders. Use frosted glass for the tubes, muted
enamel on the housing, and slightly oxidized hardware. Add faint dust at
the ends, softened screw slots and light handling scuffs; the fitting is
in daily use and intact. Model the underside, ends, rear mounting surface,
and tube holders at real size. Place the pivot at the center of the
top mounting face, Y up and length along X; the housing extends down
toward −Y. Keep the lamps in their own material and do not bake their
glow onto the housing. Use clean game-ready geometry and UVs with embedded
1K or 2K metallic-roughness PBR textures. Deliver one isolated fitting
with no ceiling, light nodes, or surrounding objects.

Negative prompt: LED strips, modern recessed troffers, colored tubes,
oversized industrial cages, emergency signage, applied text, brand
logos, fixtures in a room, emissive housings, baked bloom or light spill,
missing or floating tube ends, bent tubes, exposed loose wires, dense
unnecessary topology, nonuniform applied scale, incorrect mounting pivot,
chrome, deep grime, damaged or flickering lamps, and cartoon materials.

## Terrazzo and wall finish swatches

Asset ID: ARCH-FINISH-001

Asset name: Office floor and wall PBR swatches

Status: Integrated

The three 2K sets use the supplied base color and OpenGL normal PNGs and
the supplied packed ORM maps. The pack's red and green channels match the
individual AO and roughness PNGs; its blue channel is zero. The in-game
materials repeat every 2 m in world space. The GLB is an editor preview
and is omitted from the Windows executable.

Purpose: Replace the untextured material slots for the office floor and
upper and lower walls. The material maps are used on the existing
architectural surfaces; any swatch geometry is for preview only.

Approximate dimensions: Each seamless 2K material repeat spans 2 × 2 m.
Terrazzo tiles are 0.40 × 0.40 m, with about 3 mm joints and mostly 4–8 mm
stone chips. Painted wall relief should be below 1 mm.

Required moving components: None.

Preferred format: GLB / glTF 2.0 swatches, with matching seamless PNG
maps for use in Godot.

Destination: `assets/models/architecture/office_finish_swatches.glb`;
individual PNG maps under `assets/textures/architecture/office_finishes/`.

Generation prompt: Produce three isolated square, metric-scaled game
material swatches with one independent tileable PBR set each. The honed
cement terrazzo floor has a warm dusty beige matrix, irregular muted grey
and green mineral chips, narrow slightly darkened tile joints, lighter
traffic wear and low-gloss finish. The upper-wall finish is warm cream
paint over fine plaster with restrained roller stipple and slight age
variation. The lower-wall finish is muted dark-green institutional paint
over similar plaster, with shallow scattered rub marks and softened
sheen. Keep the finishes cared for and dry. Supply seamless 2048×2048
base color, roughness, OpenGL tangent-space normal and ambient occlusion
maps for each. These materials are nonmetallic. Keep lighting and
occlusion out of the base color. Specify a 2×2 metre repeat and ordinary
0–1 UVs; the preview faces are one repeat each with no frame or text.

Negative prompt: Visible repeat seams, dominant repeating stains,
overscale terrazzo chips, thick raised grout, wet epoxy, marble
veins, mirror polish, metallic flakes, bricks, cracks through the wall,
exposed rubble, mold, graffiti, logos, wallpaper patterns, baked ambient
shadows, baked window light, height exaggerated by normal maps, tiled
paint edges, and stylized or saturated colors.
