"""
PaintOne Content Pipeline — Seeds Firebase with sample coloring pages.

Usage:
  1. Download your Firebase service account key:
     Firebase Console → Project Settings → Service Accounts → Generate New Private Key
     Save it as `serviceAccountKey.json` in this same folder.

  2. pip install firebase-admin

  3. python seed_content.py
"""

import os
import json
import datetime
import re

import firebase_admin
from firebase_admin import credentials, firestore, storage

# ──────────────────────────────────────────────────────────────────
# CONFIG — edit these
# ──────────────────────────────────────────────────────────────────
PROJECT_ID = "paintone-b38bf"
STORAGE_BUCKET = f"{PROJECT_ID}.firebasestorage.app"
SERVICE_ACCOUNT_PATH = os.path.join(os.path.dirname(__file__), "serviceAccountKey.json")

# ──────────────────────────────────────────────────────────────────
# SAMPLE SVGS — Kid-friendly coloring pages
# ──────────────────────────────────────────────────────────────────
SAMPLE_SVGS = {
    # ── Animals ──
    "gato_feliz": {
        "title": "Gato Feliz",
        "category": "animales",
        "difficulty": 1,
        "svg": """<svg viewBox="0 0 200 200" xmlns="http://www.w3.org/2000/svg">
  <!-- Head -->
  <circle id="head" cx="100" cy="90" r="50"/>
  <!-- Left ear -->
  <polygon id="ear_left" points="60,50 50,10 80,40"/>
  <!-- Right ear -->
  <polygon id="ear_right" points="140,50 150,10 120,40"/>
  <!-- Left eye -->
  <circle id="eye_left" cx="80" cy="80" r="8"/>
  <!-- Right eye -->
  <circle id="eye_right" cx="120" cy="80" r="8"/>
  <!-- Nose -->
  <polygon id="nose" points="100,95 95,102 105,102"/>
  <!-- Body -->
  <ellipse id="body" cx="100" cy="160" rx="40" ry="35"/>
  <!-- Tail -->
  <path id="tail" d="M140,160 Q170,130 160,100"/>
  <!-- Left paw -->
  <ellipse id="paw_left" cx="75" cy="190" rx="12" ry="8"/>
  <!-- Right paw -->
  <ellipse id="paw_right" cx="125" cy="190" rx="12" ry="8"/>
</svg>""",
    },
    "perro_dormilon": {
        "title": "Perro Dormilón",
        "category": "animales",
        "difficulty": 1,
        "svg": """<svg viewBox="0 0 200 200" xmlns="http://www.w3.org/2000/svg">
  <!-- Head -->
  <circle id="head" cx="100" cy="70" r="45"/>
  <!-- Left ear (floppy) -->
  <ellipse id="ear_left" cx="55" cy="55" rx="20" ry="30" transform="rotate(-20 55 55)"/>
  <!-- Right ear (floppy) -->
  <ellipse id="ear_right" cx="145" cy="55" rx="20" ry="30" transform="rotate(20 145 55)"/>
  <!-- Left eye (closed, sleeping) -->
  <path id="eye_left" d="M75,65 Q85,60 95,65"/>
  <!-- Right eye (closed, sleeping) -->
  <path id="eye_right" d="M105,65 Q115,60 125,65"/>
  <!-- Nose -->
  <ellipse id="nose" cx="100" cy="85" rx="10" ry="7"/>
  <!-- Mouth -->
  <path id="mouth" d="M90,92 Q100,100 110,92"/>
  <!-- Body -->
  <ellipse id="body" cx="100" cy="150" rx="55" ry="40"/>
  <!-- Front left leg -->
  <rect id="leg_fl" x="60" y="170" width="15" height="25" rx="5"/>
  <!-- Front right leg -->
  <rect id="leg_fr" x="125" y="170" width="15" height="25" rx="5"/>
</svg>""",
    },
    "pez_payaso": {
        "title": "Pez Payaso",
        "category": "animales",
        "difficulty": 2,
        "svg": """<svg viewBox="0 0 200 200" xmlns="http://www.w3.org/2000/svg">
  <!-- Body -->
  <ellipse id="body" cx="100" cy="100" rx="70" ry="40"/>
  <!-- Tail fin -->
  <polygon id="tail" points="170,100 200,70 200,130"/>
  <!-- Top fin -->
  <path id="fin_top" d="M70,60 Q100,20 130,60"/>
  <!-- Bottom fin -->
  <path id="fin_bottom" d="M80,140 Q100,170 120,140"/>
  <!-- Stripe 1 -->
  <rect id="stripe1" x="60" y="60" width="12" height="80" rx="4"/>
  <!-- Stripe 2 -->
  <rect id="stripe2" x="100" y="60" width="12" height="80" rx="4"/>
  <!-- Stripe 3 -->
  <rect id="stripe3" x="140" y="65" width="12" height="70" rx="4"/>
  <!-- Eye -->
  <circle id="eye" cx="50" cy="90" r="10"/>
  <!-- Pupil -->
  <circle id="pupil" cx="48" cy="88" r="4"/>
  <!-- Mouth -->
  <path id="mouth" d="M30,105 Q40,115 50,105"/>
</svg>""",
    },
    "mariposa": {
        "title": "Mariposa",
        "category": "animales",
        "difficulty": 2,
        "svg": """<svg viewBox="0 0 200 200" xmlns="http://www.w3.org/2000/svg">
  <!-- Body -->
  <ellipse id="body" cx="100" cy="110" rx="8" ry="50"/>
  <!-- Head -->
  <circle id="head" cx="100" cy="55" r="12"/>
  <!-- Left antenna -->
  <path id="antenna_l" d="M95,45 Q75,20 70,25"/>
  <!-- Right antenna -->
  <path id="antenna_r" d="M105,45 Q125,20 130,25"/>
  <!-- Upper left wing -->
  <path id="wing_ul" d="M92,80 Q40,30 50,90 Q60,110 92,100"/>
  <!-- Upper right wing -->
  <path id="wing_ur" d="M108,80 Q160,30 150,90 Q140,110 108,100"/>
  <!-- Lower left wing -->
  <path id="wing_ll" d="M92,105 Q50,110 55,150 Q70,160 92,130"/>
  <!-- Lower right wing -->
  <path id="wing_lr" d="M108,105 Q150,110 145,150 Q130,160 108,130"/>
  <!-- Wing spots -->
  <circle id="spot_l1" cx="65" cy="75" r="8"/>
  <circle id="spot_r1" cx="135" cy="75" r="8"/>
  <circle id="spot_l2" cx="70" cy="130" r="6"/>
  <circle id="spot_r2" cx="130" cy="130" r="6"/>
</svg>""",
    },

    # ── Dinosaurs ──
    "t_rex": {
        "title": "T-Rex",
        "category": "dinosaurios",
        "difficulty": 2,
        "svg": """<svg viewBox="0 0 250 200" xmlns="http://www.w3.org/2000/svg">
  <!-- Head -->
  <path id="head" d="M180,40 Q220,30 220,60 Q220,80 190,80 L170,70 Z"/>
  <!-- Jaw -->
  <path id="jaw" d="M190,80 Q220,85 215,95 Q200,100 180,90 Z"/>
  <!-- Eye -->
  <circle id="eye" cx="200" cy="52" r="6"/>
  <!-- Body -->
  <ellipse id="body" cx="130" cy="90" rx="60" ry="40"/>
  <!-- Tail -->
  <path id="tail" d="M70,90 Q30,70 20,90 Q15,110 40,100 Q60,95 70,100"/>
  <!-- Left leg -->
  <rect id="leg_left" x="105" y="120" width="20" height="50" rx="8"/>
  <!-- Right leg -->
  <rect id="leg_right" x="145" y="120" width="20" height="50" rx="8"/>
  <!-- Left foot -->
  <ellipse id="foot_left" cx="115" cy="172" rx="18" ry="8"/>
  <!-- Right foot -->
  <ellipse id="foot_right" cx="155" cy="172" rx="18" ry="8"/>
  <!-- Tiny arm -->
  <path id="arm" d="M165,75 Q175,90 170,95 Q168,92 165,95"/>
  <!-- Teeth -->
  <path id="teeth" d="M195,78 L198,85 L201,78 L204,85 L207,78"/>
</svg>""",
    },
    "estegosaurio": {
        "title": "Estegosaurio",
        "category": "dinosaurios",
        "difficulty": 3,
        "svg": """<svg viewBox="0 0 280 200" xmlns="http://www.w3.org/2000/svg">
  <!-- Head -->
  <ellipse id="head" cx="40" cy="100" rx="25" ry="18"/>
  <!-- Eye -->
  <circle id="eye" cx="30" cy="95" r="5"/>
  <!-- Neck -->
  <path id="neck" d="M60,95 Q80,80 100,90"/>
  <!-- Body -->
  <ellipse id="body" cx="160" cy="110" rx="80" ry="45"/>
  <!-- Tail -->
  <path id="tail" d="M240,110 Q270,95 265,120 Q260,130 250,120"/>
  <!-- Back plates -->
  <polygon id="plate1" points="100,65 110,35 120,65"/>
  <polygon id="plate2" points="125,60 138,25 150,60"/>
  <polygon id="plate3" points="155,58 170,22 185,58"/>
  <polygon id="plate4" points="185,62 198,30 210,62"/>
  <polygon id="plate5" points="210,68 220,40 230,68"/>
  <!-- Legs -->
  <rect id="leg_fl" x="100" y="145" width="18" height="35" rx="6"/>
  <rect id="leg_fr" x="130" y="145" width="18" height="35" rx="6"/>
  <rect id="leg_bl" x="185" y="145" width="18" height="35" rx="6"/>
  <rect id="leg_br" x="215" y="145" width="18" height="35" rx="6"/>
  <!-- Tail spikes -->
  <polygon id="spike1" points="255,105 270,90 260,110"/>
  <polygon id="spike2" points="260,115 275,125 255,120"/>
</svg>""",
    },

    # ── Vehicles ──
    "coche": {
        "title": "Coche",
        "category": "vehiculos",
        "difficulty": 1,
        "svg": """<svg viewBox="0 0 250 150" xmlns="http://www.w3.org/2000/svg">
  <!-- Body -->
  <rect id="body" x="30" y="60" width="190" height="50" rx="10"/>
  <!-- Roof -->
  <path id="roof" d="M70,60 L90,25 L170,25 L190,60"/>
  <!-- Window left -->
  <rect id="window_left" x="95" y="30" width="30" height="28" rx="3"/>
  <!-- Window right -->
  <rect id="window_right" x="135" y="30" width="30" height="28" rx="3"/>
  <!-- Front light -->
  <rect id="light_front" x="210" y="70" width="12" height="15" rx="3"/>
  <!-- Rear light -->
  <rect id="light_rear" x="28" y="70" width="10" height="15" rx="3"/>
  <!-- Left wheel -->
  <circle id="wheel_left" cx="80" cy="115" r="22"/>
  <circle id="hubcap_left" cx="80" cy="115" r="10"/>
  <!-- Right wheel -->
  <circle id="wheel_right" cx="180" cy="115" r="22"/>
  <circle id="hubcap_right" cx="180" cy="115" r="10"/>
  <!-- Door handle -->
  <rect id="handle" x="130" y="75" width="15" height="5" rx="2"/>
</svg>""",
    },
    "cohete": {
        "title": "Cohete",
        "category": "vehiculos",
        "difficulty": 2,
        "svg": """<svg viewBox="0 0 150 250" xmlns="http://www.w3.org/2000/svg">
  <!-- Nose cone -->
  <path id="nose" d="M75,10 Q90,10 90,50 L60,50 Q60,10 75,10"/>
  <!-- Body -->
  <rect id="body" x="55" y="50" width="40" height="120" rx="5"/>
  <!-- Window 1 -->
  <circle id="window1" cx="75" cy="80" r="12"/>
  <!-- Window 2 -->
  <circle id="window2" cx="75" cy="120" r="10"/>
  <!-- Left fin -->
  <polygon id="fin_left" points="55,140 25,190 55,170"/>
  <!-- Right fin -->
  <polygon id="fin_right" points="95,140 125,190 95,170"/>
  <!-- Bottom fin -->
  <polygon id="fin_bottom" points="65,170 75,200 85,170"/>
  <!-- Exhaust -->
  <path id="exhaust1" d="M65,170 Q70,210 75,230 Q80,210 85,170"/>
  <path id="exhaust2" d="M60,175 Q65,200 70,220"/>
  <path id="exhaust3" d="M90,175 Q85,200 80,220"/>
  <!-- Stripe -->
  <rect id="stripe" x="55" y="145" width="40" height="8" rx="2"/>
</svg>""",
    },

    # ── Flowers ──
    "flor_simple": {
        "title": "Flor Simple",
        "category": "flores",
        "difficulty": 1,
        "svg": """<svg viewBox="0 0 200 250" xmlns="http://www.w3.org/2000/svg">
  <!-- Stem -->
  <rect id="stem" x="95" y="110" width="10" height="110" rx="3"/>
  <!-- Left leaf -->
  <path id="leaf_left" d="M95,160 Q60,140 65,170 Q70,185 95,175"/>
  <!-- Right leaf -->
  <path id="leaf_right" d="M105,180 Q140,165 135,190 Q130,205 105,195"/>
  <!-- Center -->
  <circle id="center" cx="100" cy="80" r="20"/>
  <!-- Petals -->
  <ellipse id="petal_top" cx="100" cy="45" rx="18" ry="22"/>
  <ellipse id="petal_right" cx="132" cy="68" rx="22" ry="18"/>
  <ellipse id="petal_bottom" cx="100" cy="115" rx="18" ry="22"/>
  <ellipse id="petal_left" cx="68" cy="68" rx="22" ry="18"/>
  <ellipse id="petal_tr" cx="122" cy="52" rx="18" ry="20" transform="rotate(45 122 52)"/>
  <ellipse id="petal_br" cx="122" cy="108" rx="18" ry="20" transform="rotate(-45 122 108)"/>
  <ellipse id="petal_bl" cx="78" cy="108" rx="18" ry="20" transform="rotate(45 78 108)"/>
  <ellipse id="petal_tl" cx="78" cy="52" rx="18" ry="20" transform="rotate(-45 78 52)"/>
</svg>""",
    },
    "girasol": {
        "title": "Girasol",
        "category": "flores",
        "difficulty": 3,
        "svg": """<svg viewBox="0 0 200 280" xmlns="http://www.w3.org/2000/svg">
  <!-- Stem -->
  <rect id="stem" x="93" y="130" width="14" height="130" rx="4"/>
  <!-- Left leaf -->
  <path id="leaf_l" d="M93,190 Q50,170 55,200 Q60,220 93,210"/>
  <!-- Right leaf -->
  <path id="leaf_r" d="M107,220 Q150,200 145,230 Q140,250 107,240"/>
  <!-- Petals ring 1 -->
  <ellipse id="p1" cx="100" cy="40" rx="12" ry="25"/>
  <ellipse id="p2" cx="130" cy="50" rx="12" ry="25" transform="rotate(45 130 50)"/>
  <ellipse id="p3" cx="145" cy="80" rx="25" ry="12"/>
  <ellipse id="p4" cx="130" cy="110" rx="12" ry="25" transform="rotate(-45 130 110)"/>
  <ellipse id="p5" cx="100" cy="120" rx="12" ry="25"/>
  <ellipse id="p6" cx="70" cy="110" rx="12" ry="25" transform="rotate(45 70 110)"/>
  <ellipse id="p7" cx="55" cy="80" rx="25" ry="12"/>
  <ellipse id="p8" cx="70" cy="50" rx="12" ry="25" transform="rotate(-45 70 50)"/>
  <!-- Inner petals -->
  <ellipse id="ip1" cx="100" cy="52" rx="8" ry="18"/>
  <ellipse id="ip2" cx="125" cy="60" rx="8" ry="18" transform="rotate(45 125 60)"/>
  <ellipse id="ip3" cx="133" cy="80" rx="18" ry="8"/>
  <ellipse id="ip4" cx="125" cy="100" rx="8" ry="18" transform="rotate(-45 125 100)"/>
  <ellipse id="ip5" cx="100" cy="108" rx="8" ry="18"/>
  <ellipse id="ip6" cx="75" cy="100" rx="8" ry="18" transform="rotate(45 75 100)"/>
  <ellipse id="ip7" cx="67" cy="80" rx="18" ry="8"/>
  <ellipse id="ip8" cx="75" cy="60" rx="8" ry="18" transform="rotate(-45 75 60)"/>
  <!-- Center (seed area) -->
  <circle id="center" cx="100" cy="80" r="22"/>
</svg>""",
    },
}

# ── Categories ──
CATEGORIES = {
    "animales": {
        "name": "Animales",
        "icon_emoji": "🐱",
        "display_order": 0,
    },
    "dinosaurios": {
        "name": "Dinosaurios",
        "icon_emoji": "🦕",
        "display_order": 1,
    },
    "vehiculos": {
        "name": "Vehículos",
        "icon_emoji": "🚗",
        "display_order": 2,
    },
    "flores": {
        "name": "Flores",
        "icon_emoji": "🌻",
        "display_order": 3,
    },
}


def count_paths(svg_string: str) -> int:
    """Count fillable elements in an SVG string."""
    tags = ["path", "circle", "ellipse", "rect", "polygon"]
    count = 0
    for tag in tags:
        count += len(re.findall(rf"<{tag}\s", svg_string))
    return count


def extract_viewbox(svg_string: str) -> tuple[float, float]:
    """Extract viewBox width and height."""
    match = re.search(r'viewBox="([^"]+)"', svg_string)
    if match:
        parts = match.group(1).split()
        return float(parts[2]), float(parts[3])
    return 200.0, 200.0


def main():
    print("🎨 PaintOne Content Pipeline")
    print("=" * 50)

    # ── Initialize Firebase ──
    if not os.path.exists(SERVICE_ACCOUNT_PATH):
        print(f"\n❌ Service account key not found at:\n   {SERVICE_ACCOUNT_PATH}")
        print("\n📋 To get it:")
        print("   1. Go to Firebase Console → Project Settings → Service Accounts")
        print("   2. Click 'Generate New Private Key'")
        print(f"   3. Save the file as: {SERVICE_ACCOUNT_PATH}")
        return

    cred = credentials.Certificate(SERVICE_ACCOUNT_PATH)
    firebase_admin.initialize_app(cred, {
        "storageBucket": STORAGE_BUCKET,
    })

    db = firestore.client()
    bucket = storage.bucket()

    print(f"\n✅ Connected to project: {PROJECT_ID}")
    print(f"✅ Storage bucket: {STORAGE_BUCKET}")

    # ── Step 1: Upload SVGs to Storage ──
    print(f"\n📤 Uploading {len(SAMPLE_SVGS)} SVG files to Storage...")
    svg_urls = {}

    for svg_id, data in SAMPLE_SVGS.items():
        svg_content = data["svg"].strip()
        blob_path = f"svgs/{svg_id}.svg"
        blob = bucket.blob(blob_path)

        blob.upload_from_string(
            svg_content,
            content_type="image/svg+xml",
        )
        blob.make_public()
        svg_urls[svg_id] = blob.public_url
        print(f"   ✅ {blob_path} → {blob.public_url}")

    # ── Step 2: Create category docs ──
    print(f"\n📁 Creating {len(CATEGORIES)} categories in Firestore...")
    category_items = {cat_id: [] for cat_id in CATEGORIES}

    for cat_id, cat_data in CATEGORIES.items():
        doc_ref = db.collection("paintone_categories").document(cat_id)
        doc_ref.set({
            "name": cat_data["name"],
            "icon_url": "",  # No icon images — using emoji in app for now
            "display_order": cat_data["display_order"],
            "item_count": 0,  # Updated below
            "total_size_bytes": 0,
            "is_active": True,
        })
        print(f"   ✅ paintone_categories/{cat_id}")

    # ── Step 3: Create catalog docs ──
    print(f"\n📄 Creating {len(SAMPLE_SVGS)} catalog items in Firestore...")

    for svg_id, data in SAMPLE_SVGS.items():
        svg_content = data["svg"].strip()
        path_count = count_paths(svg_content)
        vb_w, vb_h = extract_viewbox(svg_content)
        file_size = len(svg_content.encode("utf-8"))
        cat_id = data["category"]

        category_items[cat_id].append(file_size)

        doc_ref = db.collection("paintone_catalog").document(svg_id)
        doc_ref.set({
            "title": data["title"],
            "category_id": cat_id,
            "svg_url": svg_urls[svg_id],
            "thumbnail_url": "",  # No thumbnail for now
            "difficulty": data["difficulty"],
            "is_active": True,
            "file_size_bytes": file_size,
            "created_at": firestore.SERVER_TIMESTAMP,
            "metadata": {
                "path_count": path_count,
                "width": vb_w,
                "height": vb_h,
            },
        })
        print(f"   ✅ paintone_catalog/{svg_id} ({path_count} paths, {data['difficulty']}⭐)")

    # ── Step 4: Update category item counts ──
    print("\n🔄 Updating category item counts...")
    for cat_id, sizes in category_items.items():
        db.collection("paintone_categories").document(cat_id).update({
            "item_count": len(sizes),
            "total_size_bytes": sum(sizes),
        })
        print(f"   ✅ {cat_id}: {len(sizes)} items, {sum(sizes)} bytes")

    # ── Done ──
    print("\n" + "=" * 50)
    print("🎉 Content pipeline complete!")
    print(f"   • {len(SAMPLE_SVGS)} SVGs uploaded to Storage")
    print(f"   • {len(CATEGORIES)} categories created")
    print(f"   • {len(SAMPLE_SVGS)} catalog items created")
    print("\n💡 Your app can now load these drawings from Firebase!")


if __name__ == "__main__":
    main()
