# Link it back to OpenClaw workspace
openclaw skill link ~/.openclaw/workspace/skills/travelclaw

# Run full test suite
openclaw skill test travelclaw --demo "Hey Claw, check in my flight LH 456 on March 20 BER-JFK PNR ABC123 last name Ali"

# Or interactive simulation
openclaw roleplay travelclaw
# Then type inside: forward boarding pass screenshot + "do it"