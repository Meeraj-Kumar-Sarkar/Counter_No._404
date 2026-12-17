# Counter No. 404 — design

The Office of Academic Claims handles scholarship applications. To get theirs
approved, the applicant needs a Certificate of Administrative Eligibility: a
certificate that grants permission to be processed. The office is entirely fictional.

## The applicant's route

1. Reception explains **Permission to Apply** and sends the player to Records.
2. The records clerk issues **Form 17-B** directly in **The Correct Form**.
3. Verification takes the issued form and replaces it with **Verified Form 17-B**
   in **Proof of Correctness**.
4. The senior officer checks the verified form and issues and displays the
   **Certificate of Administrative Eligibility** in **The Final Signature**.
5. **Freedom, Pending Approval** ends when the applicant crosses the entrance
   threshold on the way out with the certificate.

The supplied plan puts reception to the south, the waiting room and Records on
the west, and the senior office and Verification on the east of a north–south
corridor. Department signs and notices do the wayfinding. The waiting room is
optional, as waiting is the one thing the office does not need to enforce.

## Technical decisions

- Godot 4.8 stable, GDScript and Forward+; keep APIs compatible with the locally
  installed 4.7.2 as well. One continuous scene with a reusable CharacterBody3D.
- Collision layers separate architecture, player, and aim targets. A single
  camera ray includes both world and interaction layers. Doors are open greybox
  openings during the first milestone.
- One scene-owned application session owns the quest state and document folder.
  Authored quest/item/conversation data is separate from NPC and UI code.
  Finishing a conversation commits its quest event; dismissing it is safe.
- A certificate stays with the applicant through the ending. Verification replaces
  the form in a single update. Departments visited counts distinct administrative
  rooms entered; documents processed counts paperwork transitions.
- The UI is printed-office ephemera: dark ink and muted green on cream stock,
  with thin rules for form fields and burgundy reserved for official stamps.
  Controls are still legible and focusable as ordinary Godot controls.
- The greybox is built for scale and collision. Externally made models are
  installed separately from gameplay-owned collision and target anchors.
