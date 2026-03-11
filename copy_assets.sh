#!/bin/bash

# Create directories
mkdir -p assets/images/promos assets/images/events assets/images/menu assets/images/avatars assets/images/onboarding

# Base images
cp "Golden Bezz Blinc (Copy)/Loader2.png" assets/images/logo.png
cp "Golden Bezz Blinc (Copy)/Onboarding1.png" assets/images/onboarding/onboarding_pc.png
cp "Golden Bezz Blinc (Copy)/Onboarding2.png" assets/images/onboarding/onboarding_setup.png

# Events
cp "Golden Bezz Blinc (Copy)-2/Rectangle 10.png" assets/images/events/event1.png
cp "Golden Bezz Blinc (Copy)-2/Rectangle 11.png" assets/images/events/event2.png
cp "Golden Bezz Blinc (Copy)-2/Rectangle 12.png" assets/images/events/event3.png
cp "Golden Bezz Blinc (Copy)-2/Rectangle 13.png" assets/images/events/event4.png
cp "Golden Bezz Blinc (Copy)-2/Rectangle 9.png" assets/images/events/placeholder.png

# Promos
cp "Golden Bezz Blinc (Copy)/Main menu1.png" assets/images/promos/promo1.png
cp "Golden Bezz Blinc (Copy)/Main menu2.png" assets/images/promos/promo2.png
cp "Golden Bezz Blinc (Copy)/Main menu3.png" assets/images/promos/promo3.png
cp "Golden Bezz Blinc (Copy)/Main menu1.png" assets/images/promos/promo4.png
cp "Golden Bezz Blinc (Copy)/Main menu2.png" assets/images/promos/promo5.png

# Avatars
cp "Golden Bezz Blinc (Copy)/Regist1.png" assets/images/avatars/avatar1.png
cp "Golden Bezz Blinc (Copy)/Regist2.png" assets/images/avatars/avatar2.png
cp "Golden Bezz Blinc (Copy)/Regist3.png" assets/images/avatars/avatar3.png
cp "Golden Bezz Blinc (Copy)/Regist1.png" assets/images/avatars/avatar4.png
cp "Golden Bezz Blinc (Copy)/Regist2.png" assets/images/avatars/avatar5.png
cp "Golden Bezz Blinc (Copy)/Regist3.png" assets/images/avatars/avatar6.png

echo "✅ Assets copied successfully."

flutter pub get
echo "✅ Dependencies updated."
