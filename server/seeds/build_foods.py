"""Generate foods.json from the public-domain USDA FoodData Central SR Legacy CSV export.

Usage: python build_foods.py <folder containing food.csv and food_nutrient.csv>
"""

import csv
import json
import sys
from pathlib import Path

NUTRIENT_IDS = {"1008": "kcal_per_100g", "1003": "protein_g", "1005": "carbs_g", "1004": "fat_g"}
SOURCE = "USDA FoodData Central SR Legacy (2018-04)"

# (base_id, name_en, name_ar, category, raw description, cooked description, step_grams, portions)
PAIRS: list[tuple[str, str, str, str, str, str, int | None, str]] = [
    ("rice_white", "White rice", "أرز أبيض", "grains",
     "Rice, white, long-grain, regular, raw, unenriched",
     "Rice, white, long-grain, regular, unenriched, cooked without salt", 10, "cup_grain"),
    ("rice_brown", "Brown rice", "أرز بني", "grains",
     "Rice, brown, long-grain, raw (Includes foods for USDA's Food Distribution Program)",
     "Rice, brown, long-grain, cooked (Includes foods for USDA's Food Distribution Program)", 10,
     "cup_grain"),
    ("pasta", "Pasta", "مكرونة", "grains",
     "Pasta, dry, enriched", "Pasta, cooked, enriched, without added salt", 10, "cup_grain"),
    ("bulgur", "Bulgur", "برغل", "grains", "Bulgur, dry", "Bulgur, cooked", 10, "cup_grain"),
    ("couscous", "Couscous", "كسكسي", "grains", "Couscous, dry", "Couscous, cooked", 10,
     "cup_grain"),
    ("lentils", "Lentils", "عدس", "legumes",
     "Lentils, raw", "Lentils, mature seeds, cooked, boiled, without salt", 10, "cup_grain"),
    ("fava_beans", "Fava beans (ful)", "فول", "legumes",
     "Broadbeans (fava beans), mature seeds, raw",
     "Broadbeans (fava beans), mature seeds, cooked, boiled, without salt", 10, "cup_grain"),
    ("chickpeas", "Chickpeas", "حمص حب", "legumes",
     "Chickpeas (garbanzo beans, bengal gram), mature seeds, raw",
     "Chickpeas (garbanzo beans, bengal gram), mature seeds, cooked, boiled, without salt", 10,
     "cup_grain"),
    ("kidney_beans", "Kidney beans", "فاصوليا حمراء", "legumes",
     "Beans, kidney, all types, mature seeds, raw",
     "Beans, kidney, all types, mature seeds, cooked, boiled, without salt", 10, "cup_grain"),
    ("chicken_breast", "Chicken breast", "صدر دجاج", "protein",
     "Chicken, broiler or fryers, breast, skinless, boneless, meat only, raw",
     "Chicken, broilers or fryers, breast, meat only, cooked, roasted", 10, "meat"),
    ("chicken_thigh", "Chicken thigh", "ورك دجاج", "protein",
     "Chicken, broilers or fryers, dark meat, thigh, meat only, raw",
     "Chicken, broilers or fryers, thigh, meat only, cooked, roasted", 10, "meat"),
    ("beef_mince_lean", "Minced beef (10% fat)", "لحم مفروم قليل الدهن", "protein",
     "Beef, ground, 90% lean meat / 10% fat, raw",
     "Beef, ground, 90% lean meat / 10% fat, patty, cooked, broiled", 10, "meat"),
    ("beef_mince", "Minced beef (15% fat)", "لحم مفروم", "protein",
     "Beef, ground, 85% lean meat / 15% fat, raw (Includes foods for USDA's Food Distribution Program)",
     "Beef, ground, 85% lean meat / 15% fat, patty, cooked, broiled", 10, "meat"),
    ("lamb_leg", "Lamb leg", "فخذ ضأن", "protein",
     'Lamb, leg, whole (shank and sirloin), separable lean and fat, trimmed to 1/4" fat, choice, raw',
     'Lamb, leg, whole (shank and sirloin), separable lean only, trimmed to 1/4" fat, choice, cooked, roasted',
     10, "meat"),
    ("beef_liver", "Beef liver", "كبدة بقري", "protein",
     "Beef, variety meats and by-products, liver, raw",
     "Beef, variety meats and by-products, liver, cooked, pan-fried", 10, "meat"),
    ("chicken_liver", "Chicken liver", "كبدة دجاج", "protein",
     "Chicken, liver, all classes, raw", "Chicken, liver, all classes, cooked, pan-fried", 10,
     "meat"),
    ("tilapia", "Tilapia", "سمك بلطي", "protein",
     "Fish, tilapia, raw", "Fish, tilapia, cooked, dry heat", 10, "meat"),
    ("shrimp", "Shrimp", "جمبري", "protein",
     "Crustaceans, shrimp, mixed species, raw (may contain additives to retain moisture)",
     "Crustaceans, shrimp, mixed species, cooked, moist heat (may contain additives to retain moisture)",
     10, "meat"),
    ("potato", "Potato", "بطاطس", "grains",
     "Potatoes, flesh and skin, raw",
     "Potatoes, boiled, cooked without skin, flesh, without salt", 10, "meat"),
    ("sweet_potato", "Sweet potato", "بطاطا", "grains",
     "Sweet potato, raw, unprepared (Includes foods for USDA's Food Distribution Program)",
     "Sweet potato, cooked, boiled, without skin", 10, "meat"),
    ("molokhia", "Molokhia", "ملوخية", "vegetables",
     "Jute, potherb, raw", "Jute, potherb, cooked, boiled, drained, without salt", None, "cup_veg"),
    ("okra", "Okra", "بامية", "vegetables",
     "Okra, raw", "Okra, cooked, boiled, drained, without salt", None, "cup_veg"),
]

# (base_id, name_en, name_ar, category, description, adjust_type, unit_or_step_grams, portions)
SINGLES: list[tuple[str, str, str, str, str, str, int | None, str]] = [
    ("egg_boiled", "Egg (boiled)", "بيض مسلوق", "protein", "Egg, whole, cooked, hard-boiled", "unit", 50, "egg"),
    ("egg_fried", "Egg (fried)", "بيض مقلي", "protein", "Egg, whole, cooked, fried", "unit", 46, "egg"),
    ("tuna", "Tuna (canned in water)", "تونة في الماء", "protein",
     "Fish, tuna, light, canned in water, drained solids (Includes foods for USDA's Food Distribution Program)",
     "scalable", 10, "can"),
    ("oats", "Oats (dry)", "شوفان", "grains", "Cereals, oats, regular and quick, not fortified, dry", "scalable", 5, "spoon"),
    ("bread_pita", "Pita bread (white)", "خبز أبيض (شامي)", "bread", "Bread, pita, white, enriched", "unit", 60, "loaf"),
    ("bread_baladi", "Whole-wheat pita (baladi)", "خبز بلدي", "bread", "Bread, pita, whole-wheat", "unit", 64, "loaf"),
    ("bread_toast", "Whole-wheat toast", "توست أسمر", "bread", "Bread, whole-wheat, commercially prepared", "unit", 32, "slice"),
    ("bread_fino", "Fino / French bread", "عيش فينو", "bread", "Bread, french or vienna (includes sourdough)", "scalable", 10, "slice"),
    ("feta", "Feta cheese", "جبنة فيتا", "dairy", "Cheese, feta", "scalable", 10, "spoon"),
    ("cottage", "Cottage cheese (2%)", "جبنة قريش", "dairy", "Cheese, cottage, lowfat, 2% milkfat", "scalable", 10, "spoon"),
    ("white_cheese", "White cheese", "جبنة بيضاء", "dairy", "Cheese, white, queso blanco", "scalable", 10, "spoon"),
    ("yogurt", "Yogurt (whole milk)", "زبادي كامل الدسم", "dairy", "Yogurt, plain, whole milk", "scalable", 25, "cup_dairy"),
    ("yogurt_greek", "Greek yogurt (nonfat)", "زبادي يوناني خالي الدسم", "dairy",
     "Yogurt, Greek, plain, nonfat (Includes foods for USDA's Food Distribution Program)", "scalable", 25, "cup_dairy"),
    ("milk_whole", "Milk (whole)", "لبن كامل الدسم", "dairy", "Milk, whole, 3.25% milkfat, with added vitamin D", "scalable", 25, "cup_dairy"),
    ("milk_low", "Milk (1% fat)", "لبن قليل الدسم", "dairy",
     "Milk, lowfat, fluid, 1% milkfat, with added vitamin A and vitamin D", "scalable", 25, "cup_dairy"),
    ("banana", "Banana", "موز", "fruit", "Bananas, raw", "unit", 118, "piece"),
    ("apple", "Apple", "تفاح", "fruit", "Apples, raw, with skin (Includes foods for USDA's Food Distribution Program)", "unit", 180, "piece"),
    ("orange", "Orange", "برتقال", "fruit", "Oranges, raw, all commercial varieties", "unit", 130, "piece"),
    ("guava", "Guava", "جوافة", "fruit", "Guavas, common, raw", "unit", 55, "piece"),
    ("date_medjool", "Date (Medjool)", "تمر مجدول", "fruit", "Dates, medjool", "unit", 24, "piece"),
    ("date_dry", "Date (Deglet Noor)", "تمر", "fruit", "Dates, deglet noor", "unit", 8, "piece"),
    ("mango", "Mango", "مانجو", "fruit", "Mangos, raw", "scalable", 25, "cup_veg"),
    ("watermelon", "Watermelon", "بطيخ", "fruit", "Watermelon, raw", "scalable", 50, "cup_veg"),
    ("grapes", "Grapes", "عنب", "fruit", "Grapes, red or green (European type, such as Thompson seedless), raw", "scalable", 20, "cup_veg"),
    ("strawberries", "Strawberries", "فراولة", "fruit", "Strawberries, raw", "scalable", 25, "cup_veg"),
    ("cucumber", "Cucumber", "خيار", "vegetables", "Cucumber, with peel, raw", "fixed", None, "cup_veg"),
    ("tomato", "Tomato", "طماطم", "vegetables", "Tomatoes, red, ripe, raw, year round average", "fixed", None, "cup_veg"),
    ("onion", "Onion", "بصل", "vegetables", "Onions, raw", "fixed", None, "cup_veg"),
    ("lettuce", "Lettuce", "خس", "vegetables", "Lettuce, cos or romaine, raw", "fixed", None, "cup_veg"),
    ("spinach", "Spinach (raw)", "سبانخ", "vegetables", "Spinach, raw", "fixed", None, "cup_veg"),
    ("eggplant", "Eggplant (raw)", "باذنجان", "vegetables", "Eggplant, raw", "fixed", None, "cup_veg"),
    ("zucchini", "Zucchini (raw)", "كوسة", "vegetables", "Squash, summer, zucchini, includes skin, raw", "fixed", None, "cup_veg"),
    ("carrot", "Carrot", "جزر", "vegetables", "Carrots, raw", "fixed", None, "cup_veg"),
    ("green_pepper", "Green pepper", "فلفل أخضر", "vegetables", "Peppers, sweet, green, raw", "fixed", None, "cup_veg"),
    ("olive_oil", "Olive oil", "زيت زيتون", "fats", "Oil, olive, salad or cooking", "scalable", 5, "spoon"),
    ("corn_oil", "Corn and canola oil", "زيت ذرة", "fats", "Oil, corn and canola", "scalable", 5, "spoon"),
    ("butter", "Butter", "زبدة", "fats", "Butter, without salt", "scalable", 5, "spoon"),
    ("ghee", "Ghee", "سمن بلدي", "fats", "Butter, Clarified butter (ghee)", "scalable", 5, "spoon"),
    ("tahini", "Tahini", "طحينة", "fats", "Seeds, sesame butter, tahini, from roasted and toasted kernels (most common type)", "scalable", 5, "spoon"),
    ("peanut_butter", "Peanut butter", "زبدة فول سوداني", "fats", "Peanut butter, smooth style, without salt", "scalable", 5, "spoon"),
    ("almonds", "Almonds", "لوز", "snacks", "Nuts, almonds", "scalable", 5, "handful"),
    ("walnuts", "Walnuts", "عين الجمل", "snacks", "Nuts, walnuts, english", "scalable", 5, "handful"),
    ("peanuts", "Peanuts (roasted)", "فول سوداني", "snacks", "Peanuts, all types, dry-roasted, without salt", "scalable", 5, "handful"),
    ("honey", "Honey", "عسل نحل", "sweets", "Honey", "scalable", 5, "spoon"),
    ("sugar", "Sugar", "سكر", "sweets", "Sugars, granulated", "scalable", 5, "spoon"),
    ("dark_chocolate", "Dark chocolate (70%+)", "شوكولاتة داكنة", "sweets", "Chocolate, dark, 70-85% cacao solids", "scalable", 5, "handful"),
    ("hummus", "Hummus", "حمص بالطحينة", "dishes", "Hummus, home prepared", "scalable", 10, "spoon"),
    ("falafel", "Falafel (chickpea)", "فلافل", "dishes", "Falafel, home-prepared", "unit", 17, "piece"),
    ("orange_juice", "Orange juice (fresh)", "عصير برتقال", "drinks", "Orange juice, raw (Includes foods for USDA's Food Distribution Program)", "scalable", 25, "cup_dairy"),
    ("cola", "Cola", "كولا", "drinks", "Beverages, carbonated, cola, regular", "scalable", 25, "cup_dairy"),
]

PORTIONS: dict[str, list[tuple[str, str, int]]] = {
    "cup_grain": [("1 cup", "كوب", 160), ("Half cup", "نصف كوب", 80)],
    "cup_veg": [("1 cup", "كوب", 150)],
    "cup_dairy": [("1 cup", "كوب", 240), ("Half cup", "نصف كوب", 120)],
    "meat": [("Small piece", "قطعة صغيرة", 100), ("Large piece", "قطعة كبيرة", 200)],
    "spoon": [("1 tablespoon", "ملعقة كبيرة", 15), ("1 teaspoon", "ملعقة صغيرة", 5)],
    "handful": [("1 handful", "حفنة", 30)],
    "can": [("1 can (drained)", "علبة مصفاة", 120)],
    "slice": [("1 slice", "شريحة", 32)],
    "loaf": [("1 loaf", "رغيف", 0)],
    "egg": [("1 egg", "بيضة", 0)],
    "piece": [("1 piece", "حبة", 0)],
}


def load(folder: Path) -> dict[str, dict[str, float]]:
    with (folder / "food.csv").open(encoding="utf-8") as handle:
        ids = {row["description"]: row["fdc_id"] for row in csv.DictReader(handle)}
    wanted = {description for pair in PAIRS for description in (pair[4], pair[5])}
    wanted |= {single[4] for single in SINGLES}
    missing = sorted(wanted - ids.keys())
    if missing:
        raise SystemExit("Missing USDA descriptions:\n" + "\n".join(missing))
    by_fdc = {ids[name]: name for name in wanted}
    values: dict[str, dict[str, float]] = {name: {} for name in wanted}
    with (folder / "food_nutrient.csv").open(encoding="utf-8") as handle:
        for row in csv.DictReader(handle):
            name = by_fdc.get(row["fdc_id"])
            field = NUTRIENT_IDS.get(row["nutrient_id"])
            if name and field:
                values[name][field] = round(float(row["amount"]), 1)
    for name, nutrients in values.items():
        nutrients["fdc_id"] = int(ids[name])
        absent = set(NUTRIENT_IDS.values()) - nutrients.keys()
        if absent:
            raise SystemExit(f"{name}: missing {absent}")
    return values


def portions(key: str, unit_grams: int | None) -> list[dict[str, object]]:
    return [
        {"label_en": en, "label_ar": ar, "grams": grams or unit_grams}
        for en, ar, grams in PORTIONS[key]
    ]


def main() -> None:
    values = load(Path(sys.argv[1]))
    items: list[dict[str, object]] = []

    def add(base: str, en: str, ar: str, category: str, state: str, description: str,
            adjust: str, grams: int | None, portion: str) -> None:
        nutrients = values[description]
        items.append({
            "base_food_id": base,
            "name_en": en,
            "name_ar": ar,
            "category": category,
            "state": state,
            **{field: nutrients[field] for field in NUTRIENT_IDS.values()},
            "source": f"{SOURCE}, FDC {int(nutrients['fdc_id'])}",
            "adjust_type": adjust,
            "unit_grams": grams if adjust == "unit" else None,
            "step_grams": grams if adjust == "scalable" else None,
            "common_portions": portions(portion, grams),
        })

    for base, en, ar, category, raw, cooked, step, portion in PAIRS:
        adjust = "scalable" if step else "fixed"
        add(base, en, ar, category, "raw", raw, adjust, step, portion)
        add(base, en, ar, category, "cooked", cooked, adjust, step, portion)
    for base, en, ar, category, description, adjust, grams, portion in SINGLES:
        add(base, en, ar, category, "na", description, adjust, grams, portion)

    target = Path(__file__).with_name("foods.json")
    target.write_text(json.dumps(items, ensure_ascii=False, indent=1) + "\n", encoding="utf-8")
    print(f"Wrote {len(items)} food rows to {target}")


if __name__ == "__main__":
    main()
