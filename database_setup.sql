-- ============================================================
-- BeejSetu Agriculture App - MySQL Database Setup Script
-- Run this in MySQL Workbench or phpMyAdmin or MySQL CLI
-- ============================================================

CREATE DATABASE IF NOT EXISTS beejsetu_db CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE beejsetu_db;

-- ─────────────────────────────────────────────────────────────
-- USERS
-- ─────────────────────────────────────────────────────────────
CREATE TABLE IF NOT EXISTS users (
  id                 INT AUTO_INCREMENT PRIMARY KEY,
  name               VARCHAR(100) NOT NULL,
  email              VARCHAR(150) NOT NULL UNIQUE,
  password           VARCHAR(255) NOT NULL,
  phone              VARCHAR(20),
  location           VARCHAR(150),
  preferred_language VARCHAR(50) DEFAULT 'English',
  created_at         TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at         TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

-- Demo user  (password: demo123)
INSERT INTO users (name, email, password, phone, location) VALUES
('Demo Farmer', 'demo@beejsetu.com', '$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcfl7p92ldGxad68LJZdL17lhWy', '9999999999', 'Sambalpur, Odisha');

-- ─────────────────────────────────────────────────────────────
-- CROPS
-- ─────────────────────────────────────────────────────────────
CREATE TABLE IF NOT EXISTS crops (
  id               INT AUTO_INCREMENT PRIMARY KEY,
  name             VARCHAR(100) NOT NULL,
  type             ENUM('vegetable','fruit','flower','grain','spice','other') NOT NULL,
  season           VARCHAR(100),
  soil_type        VARCHAR(150),
  temperature_range VARCHAR(50),
  growth_duration  VARCHAR(80),
  water_needs      VARCHAR(80),
  fertilizers      TEXT,
  pesticides       TEXT,
  description      TEXT,
  image_url        VARCHAR(255),
  created_at       TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO crops (name, type, season, soil_type, temperature_range, growth_duration, water_needs, fertilizers, pesticides, description) VALUES
('Rice','grain','Kharif (June–Nov)','Clay / Loamy','20–35°C','90–120 days','High (flooded)','Urea, DAP, Potash','Carbofuran, Chlorpyrifos','Rice is the staple food crop of India, grown mainly in kharif season. It requires waterlogged conditions and warm temperatures.'),
('Wheat','grain','Rabi (Oct–Mar)','Loamy / Clay loam','10–25°C','100–150 days','Moderate','Urea, DAP, Zinc Sulphate','Mancozeb, Chlorpyrifos','Wheat is the second most important cereal crop in India. It is grown in cooler temperatures and well-drained loamy soils.'),
('Maize','grain','Kharif / Rabi','Well-drained loamy','18–32°C','85–95 days','Moderate','NPK 10:26:26, Urea','Atrazine, Carbofuran','Maize is a versatile crop used for food, fodder, and industrial purposes. It thrives in well-drained fertile soils.'),
('Cotton','other','Kharif (Apr–Oct)','Black cotton soil','21–35°C','150–180 days','Moderate','DAP, MOP, Boron','Imidacloprid, Cypermethrin','Cotton is an important cash crop known as "white gold". Black cotton soil with good drainage is ideal for its cultivation.'),
('Sugarcane','other','Year-round','Deep alluvial / Loamy','21–38°C','12–18 months','High','Urea, SSP, MOP','Chlorpyrifos, Endosulfan','Sugarcane is the primary source of sugar. It is a long-duration crop requiring warm climate and abundant water.'),
('Groundnut','other','Kharif','Sandy loam','25–35°C','90–110 days','Moderate','SSP, Gypsum, Rhizobium','Chlorothalonil, Mancozeb','Groundnut is an important oilseed crop. Sandy loam soil with good drainage promotes healthy pod development.'),
('Soybean','grain','Kharif (Jun–Sep)','Well-drained loamy','20–30°C','90–120 days','Moderate','Rhizobium, DAP, MOP','Chlorpyrifos, Trifluralin','Soybean is a rich protein and oilseed crop. It fixes atmospheric nitrogen and improves soil health.'),
('Tomato','vegetable','Rabi / Kharif','Sandy loam / Loamy','20–30°C','60–80 days','Moderate','NPK, Calcium Nitrate, Boron','Spinosad, Imidacloprid','Tomato is one of the most widely consumed vegetables. It needs warm temperatures, good drainage, and regular fertilization.'),
('Potato','vegetable','Rabi (Oct–Feb)','Sandy loam','15–20°C','75–120 days','Moderate','NPK 10:26:26, Urea, Zinc','Mancozeb, Metalaxyl','Potato is the most important vegetable crop. It thrives in cool weather and loose, well-drained, fertile soils.'),
('Onion','vegetable','Rabi / Kharif','Well-drained loamy','15–25°C','90–120 days','Low to moderate','NPK, Sulphur, Boron','Chlorpyrifos, Mancozeb','Onion is an essential kitchen vegetable. It needs well-drained soil and moderate temperatures for good bulb development.'),
('Brinjal','vegetable','Year-round','Loamy','25–35°C','70–90 days','Moderate','Urea, SSP, MOP','Imidacloprid, Spinosad','Brinjal (eggplant) is a warm-season vegetable widely grown across India. It tolerates a range of soil types.'),
('Cabbage','vegetable','Rabi (Sep–Jan)','Well-drained loamy','15–20°C','60–90 days','Moderate','NPK, Calcium Nitrate','Cypermethrin, DDVP','Cabbage is a cool-season leafy vegetable. It requires fertile soil, good moisture, and temperatures below 25°C.'),
('Cauliflower','vegetable','Rabi','Loamy / Sandy loam','15–20°C','60–80 days','Moderate','NPK, Boron, Molybdenum','Cypermethrin, Malathion','Cauliflower forms tight white heads (curds) in cool weather. Boron and molybdenum deficiency can cause hollow stem disorder.'),
('Carrot','vegetable','Rabi (Sep–Jan)','Sandy loam','15–20°C','80–100 days','Moderate','NPK, Potash','Mancozeb, Dithane M-45','Carrot is a root vegetable that grows best in deep, loose sandy loam soil with low temperatures for root development.'),
('Bitter Gourd','vegetable','Kharif','Sandy loam / Loamy','25–35°C','55–60 days','Moderate','Urea, DAP, Potash','Imidacloprid, Dimethoate','Bitter gourd is valued for its medicinal properties. It thrives in warm humid conditions and needs a trellis for climbing.'),
('Mango','fruit','Summer (Apr–Jun)','Deep alluvial loamy','24–35°C','5–8 years (tree)','Low (established)','Urea, MOP, Micronutrients','Imidacloprid, Captan','Mango is the national fruit of India. It thrives in tropical and subtropical climates and bears fruit once a year.'),
('Banana','fruit','Year-round','Well-drained loamy','20–35°C','10–15 months','High','NPK, Calcium, Magnesium','Carbendazim, Chlorpyrifos','Banana is a fast-growing tropical fruit crop. It needs regular irrigation, well-drained fertile soil, and warm climate.'),
('Papaya','fruit','Year-round','Sandy loam','22–32°C','8–10 months','Moderate','Urea, SSP, Potash','Imidacloprid, Dimethoate','Papaya is a fast-maturing tropical fruit rich in vitamins. It cannot tolerate waterlogging and needs well-drained soil.'),
('Guava','fruit','Biannual','Well-drained sandy loam','15–35°C','2–3 years (tree)','Moderate','NPK, Zinc, Boron','Chlorpyrifos, Thiram','Guava is a hardy tropical fruit tree that grows in a wide range of soils. It is rich in Vitamin C.'),
('Lemon','fruit','Year-round','Well-drained loamy','20–35°C','3–5 years (tree)','Moderate','NPK, Calcium Nitrate','Copper Oxychloride, Monocrotophos','Lemon is a citrus fruit widely used in cooking and medicine. It prefers warm climate with cool dry periods.'),
('Rose','flower','Year-round','Well-drained sandy loam','15–28°C','1–2 months (bloom)','Moderate','NPK, Rose fertilizer','Malathion, Thiram','Rose is the most popular ornamental flower. It requires well-drained fertile soil, regular pruning, and good sunlight.'),
('Marigold','flower','Rabi (Sep–Dec)','Well-drained loamy','15–30°C','45–60 days','Moderate','NPK, Compost','Monocrotophos, Carbendazim','Marigold is a versatile flower used in religious functions, garlands, and pest management as a trap crop.'),
('Sunflower','flower','Rabi / Kharif','Well-drained loamy','20–30°C','80–100 days','Moderate','NPK, Boron, Zinc','Imidacloprid, Chlorpyrifos','Sunflower is both an ornamental plant and oilseed crop. It follows the sun and is highly phototropic.'),
('Jasmine','flower','Summer / Monsoon','Sandy loam','25–35°C','Perennial','Moderate','NPK, Compost','Dimethoate, Malathion','Jasmine is a fragrant flower widely used in perfumes and garlands. It grows well in tropical climates with full sunlight.'),
('Chilli','spice','Kharif / Rabi','Sandy loam / Loamy','20–30°C','90–120 days','Moderate','NPK, Calcium, Boron','Imidacloprid, Chlorpyrifos','Chilli is one of the most important spice crops of India. It needs warm temperature and well-drained fertile soil.'),
('Turmeric','spice','Kharif (Apr–May)','Loamy / Clay loam','20–35°C','8–9 months','Moderate','FYM, NPK, Zinc','Dithane M-45, Mancozeb','Turmeric is an essential spice and medicinal crop. It requires well-distributed rainfall and well-drained loamy soil.'),
('Ginger','spice','Kharif (Apr–May)','Sandy loam / Loamy','20–30°C','8–9 months','Moderate','FYM, NPK, Potash','Mancozeb, Metalaxyl','Ginger is a rhizome crop with high medicinal value. It requires partial shade, warm humid conditions, and good drainage.'),
('Garlic','spice','Rabi (Oct–Nov)','Sandy loam','15–20°C','130–180 days','Moderate','NPK, Sulphur','Mancozeb, Chlorpyrifos','Garlic is an important spice crop with antibacterial properties. It needs cool weather during bulb formation.'),
('Mustard','grain','Rabi (Oct–Nov)','Loamy / Sandy loam','10–25°C','90–110 days','Low','DAP, Urea, Sulphur','Malathion, Monocrotophos','Mustard is a major oilseed rabi crop. It is drought-tolerant and grows well in loamy soil with good drainage.'),
('Peas','vegetable','Rabi (Oct–Jan)','Well-drained loamy','10–18°C','60–90 days','Moderate','DAP, Rhizobium, Potash','Malathion, Carbendazim','Peas are a cool-season legume vegetable. They fix nitrogen in soil and grow best in cool winters with good sunlight.');

-- ─────────────────────────────────────────────────────────────
-- SOIL TYPES
-- ─────────────────────────────────────────────────────────────
CREATE TABLE IF NOT EXISTS soil_types (
  id             INT AUTO_INCREMENT PRIMARY KEY,
  name           VARCHAR(100) NOT NULL,
  description    TEXT,
  ph_range       VARCHAR(50),
  suitable_crops TEXT,
  characteristics TEXT
);

INSERT INTO soil_types (name, description, ph_range, suitable_crops, characteristics) VALUES
('Alluvial Soil','Most fertile and widespread soil in India found in river plains. Rich in minerals and organic matter.','6.5–8.5','Rice, Wheat, Sugarcane, Cotton, Jute, Oilseeds, Vegetables','Fine-textured, light to dark brown, highly productive'),
('Black Cotton Soil','Also called Regur soil. Found in Deccan Plateau. Excellent water retention.','7.5–8.5','Cotton, Soybean, Jowar, Wheat, Tobacco','Heavy, self-ploughing, rich in calcium and magnesium'),
('Red and Yellow Soil','Found in southern India. Low fertility but can be improved with fertilizers.','5.5–7.0','Groundnut, Millets, Tobacco, Pulses','Porous, less water retention, iron-rich'),
('Laterite Soil','Found in high rainfall areas. Acidic and low in nutrients. Iron and aluminium rich.','4.5–6.5','Tea, Coffee, Cashew, Rubber','Coarse texture, poor in humus, leached heavily'),
('Sandy Soil','Light, fast-draining soil. Heats up quickly. Low in nutrients and organic matter.','5.5–7.5','Groundnut, Carrot, Watermelon, Sweet Potato','Poor water retention, well-aerated, fast draining'),
('Loamy Soil','Ideal garden soil. Balanced mix of sand, silt, and clay. Best for most crops.','6.0–7.0','Wheat, Tomato, Cabbage, Most vegetables','Balanced texture, good water retention, high fertility'),
('Clay Soil','Heavy soil, excellent nutrient and water retention but poor drainage.','6.0–7.5','Rice, Sugarcane, Brinjal, Lotus','Heavy, sticky when wet, hard when dry'),
('Peaty Soil','Rich in organic matter. Found in marshy areas. Dark and acidic.','3.5–5.5','Blueberry, Cranberry, Certain vegetables','Very dark, high moisture, rich in organic matter'),
('Silty Soil','Fine-grained, fertile, and smooth. Good water retention and drainage.','6.0–7.0','Most vegetables and fruits, Wheat, Rice','Smooth texture, easily compacted, high fertility'),
('Desert Soil','Low organic content, porous, and saline. Found in arid regions.','7.0–9.0','Millet, Bajra, Drought-resistant crops','Low moisture, high calcium, poor fertility');

-- ─────────────────────────────────────────────────────────────
-- FERTILIZERS
-- ─────────────────────────────────────────────────────────────
CREATE TABLE IF NOT EXISTS fertilizers (
  id                 INT AUTO_INCREMENT PRIMARY KEY,
  name               VARCHAR(150) NOT NULL,
  type               ENUM('organic','chemical','bio','micronutrient') NOT NULL,
  description        TEXT,
  dosage             VARCHAR(200),
  application_method VARCHAR(200),
  suitable_crops     TEXT,
  precautions        TEXT,
  npk_ratio          VARCHAR(50)
);

INSERT INTO fertilizers (name, type, description, dosage, application_method, suitable_crops, precautions, npk_ratio) VALUES
('Urea','chemical','Most commonly used nitrogen fertilizer. Provides nitrogen for vegetative growth, leaf development and green color.','60–120 kg/acre depending on crop','Broadcast or top-dress into soil before irrigation. Avoid foliar application.','Rice, Wheat, Maize, Vegetables, All crops','Do not over-apply. Avoid contact with seeds. Store in dry place.','46-0-0'),
('DAP (Di-Ammonium Phosphate)','chemical','Major source of phosphorus and nitrogen. Promotes root development and early crop establishment.','50–100 kg/acre','Apply at the time of sowing / planting as basal dose.','All crops, especially Wheat, Rice, Cotton, Vegetables','Avoid mixing with alkaline fertilizers. Store in moisture-free place.','18-46-0'),
('MOP (Muriate of Potash)','chemical','Primary source of potassium. Improves crop quality, disease resistance, and water use efficiency.','25–50 kg/acre','Mix with soil at planting or as top dressing.','Fruits, Vegetables, Potato, Cotton, Sugarcane','Excess application can cause chloride toxicity. Avoid in saline soils.','0-0-60'),
('NPK 10:26:26','chemical','Balanced NPK fertilizer ideal for fruiting and podding stage. Promotes flowering and fruit development.','50–75 kg/acre','Apply at flowering/fruiting stage as top dressing.','Vegetables, Fruits, Oilseeds, Pulses','Do not mix with urea directly. Apply when soil is moist.','10-26-26'),
('SSP (Single Super Phosphate)','chemical','Cheapest source of phosphorus. Also provides sulphur and calcium which benefit oilseeds and legumes.','75–150 kg/acre','Apply as basal dose before sowing.','Oilseeds, Legumes, Groundnut, Mustard','Less concentrated than DAP. Store dry. Avoid very acidic soils.','0-16-0'),
('Vermicompost','organic','Organic fertilizer produced by earthworms. Rich in nutrients, beneficial microbes, and humus.','500 kg–2 ton/acre','Mix into soil during land preparation or as top dressing.','All crops, especially vegetables and fruits','No harmful precautions. The more the better.','N/A - slow release'),
('FYM (Farm Yard Manure)','organic','Traditional organic manure from livestock dung, urine, and bedding. Improves soil structure and fertility.','2–5 ton/acre','Mix thoroughly into soil 2–4 weeks before sowing.','All crops','Well-decomposed FYM only. Fresh manure can burn crops.','0.5-0.2-0.5 (approx)'),
('Neem Cake','organic','By-product of neem oil extraction. Acts as organic fertilizer and natural pesticide. Repels soil pests.','100–200 kg/acre','Apply to soil at sowing or use as top dressing near plant base.','Vegetables, Fruits, Flowers, Nursery plants','Safe for environment. Keep away from eyes.','5-1-1.5 (approx)'),
('Zinc Sulphate','micronutrient','Corrects zinc deficiency which causes stunted growth and white bud disease in rice.','10–20 kg/acre (soil) or 0.5% spray','Apply to soil or spray 0.5% solution on leaves.','Rice, Wheat, Maize, Citrus, Vegetables','Excess zinc is toxic. Use only when deficiency confirmed.','Micronutrient'),
('Boron','micronutrient','Essential for flowering, fruiting and cell wall formation. Deficiency causes hollow stem in cauliflower.','1–2 kg/acre','Soil application or 0.1–0.2% foliar spray.','Cauliflower, Cotton, Sunflower, Fruits','Narrow safety margin — do not over-apply. Boron toxicity is hard to fix.','Micronutrient'),
('Rhizobium Biofertilizer','bio','Nitrogen-fixing bacteria that form symbiosis with legume roots. Reduces need for chemical nitrogen.','200 g/10 kg seeds (seed treatment)','Coat seeds 24 hrs before sowing. Avoid direct sunlight after coating.','Soybean, Groundnut, Peas, Moong, Urad, All legumes','Incompatible with chemical fungicides. Use shade-dried seeds.','Bio - N fixing'),
('PSB (Phosphate Solubilizing Bacteria)','bio','Bacteria that convert insoluble soil phosphorus into plant-available forms. Reduces chemical phosphorus use.','200 g/10 kg seeds or 1 kg/acre soil','Seed treatment or soil application with FYM carrier.','All crops','Do not mix with chemical fertilizers directly. Keep at cool temperature.','Bio - P solubilizing'),
('Compost','organic','Decomposed organic plant and kitchen waste. Improves soil structure, water retention, and microbial activity.','1–3 ton/acre','Mix into soil before planting or use as mulch around plants.','All crops, especially vegetables and flowers','Use fully decomposed compost only. Fresh compost may attract pests.','1-0.5-1 (approx)'),
('Calcium Nitrate','chemical','Fast-acting source of calcium and nitrogen. Prevents blossom end rot in tomatoes and tip burn in lettuce.','25–50 kg/acre or 1% spray','Fertigation, drip irrigation, or foliar spray.','Tomato, Capsicum, Lettuce, Apple, Grapes','Do not mix with phosphate or sulphate fertilizers.','15.5-0-0 + 19% Ca');

-- ─────────────────────────────────────────────────────────────
-- PESTICIDES
-- ─────────────────────────────────────────────────────────────
CREATE TABLE IF NOT EXISTS pesticides (
  id            INT AUTO_INCREMENT PRIMARY KEY,
  name          VARCHAR(150) NOT NULL,
  type          ENUM('organic','chemical','bio') NOT NULL,
  category      ENUM('insecticide','fungicide','herbicide','nematicide','rodenticide') NOT NULL,
  description   TEXT,
  target_pests  TEXT,
  dosage        VARCHAR(200),
  use_for_crop  TEXT,
  precautions   TEXT,
  waiting_period VARCHAR(50)
);

INSERT INTO pesticides (name, type, category, description, target_pests, dosage, use_for_crop, precautions, waiting_period) VALUES
('Chlorpyrifos 20% EC','chemical','insecticide','Broad-spectrum organophosphate insecticide effective against chewing and sucking insects.','Stem borer, Root grub, White fly, Aphids, Termites','2.5 ml/liter of water','Rice, Cotton, Vegetables, Sugarcane','Toxic to fish and birds. Do not spray near water bodies. Wear gloves, mask and goggles.','15–21 days'),
('Imidacloprid 17.8% SL','chemical','insecticide','Systemic neonicotinoid insecticide. Excellent against sucking pests. Also used as seed treatment.','Whitefly, Aphids, Thrips, Jassids, BPH in rice','0.3–0.5 ml/liter of water','Cotton, Rice, Vegetables, Fruit crops','Highly toxic to bees — do not spray during flowering. Toxic to aquatic organisms.','7–10 days'),
('Mancozeb 75% WP','chemical','fungicide','Contact fungicide belonging to dithiocarbamate group. Effective against a wide range of fungal diseases.','Early blight, Late blight, Downy mildew, Rust, Scab','2.5 g/liter of water','Potato, Tomato, Grapes, Onion, Wheat','Avoid inhalation of dust. May irritate eyes. Wash hands after use.','7 days'),
('Neem Oil (Cold Pressed)','organic','insecticide','Natural insecticide and repellent derived from neem seeds. Safe for humans and beneficial insects.','Mites, Thrips, Whitefly, Aphids, Mealybugs','5 ml/liter + 1 ml soap','All crops — especially vegetables and fruits','Non-toxic to humans. May cause mild skin irritation. Apply in evening.','0 days (safe)'),
('Spinosad 45% SC','organic','insecticide','Bio-derived insecticide from soil bacteria. Controls caterpillars and thrips with low environmental impact.','Leaf miner, Thrips, Fruit fly, Caterpillars','0.3 ml/liter of water','Vegetables, Fruits, Flowers','Low mammalian toxicity. Moderately toxic to bees when wet. Rotate to avoid resistance.','1–3 days'),
('Copper Oxychloride 50% WP','chemical','fungicide','Inorganic copper fungicide. Controls bacterial and fungal diseases especially downy mildew and leaf spots.','Downy mildew, Bacterial leaf spot, Citrus canker, Die-back','3 g/liter of water','Citrus, Grapes, Potato, Vegetables','Phytotoxic if over-used. Avoid in acidic conditions. Do not mix with emulsifiable concentrates.','7 days'),
('Atrazine 50% WP','chemical','herbicide','Pre-emergent and post-emergent herbicide for control of broadleaf and grassy weeds in maize.','Annual grasses, Broadleaf weeds','1 kg/acre in 200 liters water','Maize, Sugarcane','Do not use in sandy soil — will leach. Harmful to crops other than maize. Restricted use.','Not applicable'),
('Trichoderma viride','bio','fungicide','Beneficial soil fungus that controls soil-borne diseases. Improves plant growth and immunity.','Damping off, Collar rot, Root rot, Wilt diseases','4–6 g/liter or 2.5 kg/acre soil','Vegetables, Fruits, Nursery crops, All crops','Not compatible with chemical fungicides. Apply separately.','0 days (safe)'),
('Beauveria bassiana','bio','insecticide','Entomopathogenic fungus that infects and kills insects. Effective against various soil and foliar pests.','White grub, Aphids, Whitefly, Thrips, BPH','5–10 ml/liter of water','Rice, Vegetables, Cotton, Oilseeds','Keep away from chemical fungicides. Store in cool dry place. Apply in evening.','0 days (safe)'),
('Metalaxyl 8% + Mancozeb 64% WP','chemical','fungicide','Systemic + contact fungicide combination for effective control of water-mold diseases.','Late blight, Downy mildew, Pythium damping off','2.5 g/liter of water','Potato, Tomato, Grapes, Groundnut','Resistance develops — rotate with other fungicides. Avoid repeated application.','7 days'),
('Malathion 50% EC','chemical','insecticide','Organophosphate insecticide with contact and stomach action. Used for storage pest control also.','Aphids, Jassids, Thrips, Storage pests','2 ml/liter of water','Vegetables, Fruits, Wheat, Stored grains','Moderately toxic. Toxic to bees and fish. Wear protective clothing during application.','7 days'),
('Dimethoate 30% EC','chemical','insecticide','Systemic and contact organophosphate insecticide. Effective against sucking and leaf-mining insects.','Aphids, Thrips, Leaf miners, Mites, Scales','1.5 ml/liter of water','Cotton, Vegetables, Fruits, Ornamentals','Toxic to bees and birds. Do not apply during flowering. Use protective gear.','14 days'),
('Pendimethalin 30% EC','chemical','herbicide','Pre-emergence herbicide for control of grassy and broadleaf weeds.','Annual grasses, Broadleaf weeds before emergence','3–5 ml/liter of water','Onion, Garlic, Chilli, Wheat, Soybean','Apply immediately after sowing before weed germination. Do not use on transplanted seedlings.','Not applicable'),
('Carbendazim 50% WP','chemical','fungicide','Systemic benzimidazole fungicide effective against a wide range of fungal diseases.','Powdery mildew, Blight, Wilt, Sclerotinia rot','1 g/liter of water','Wheat, Rice, Vegetables, Fruits, Flowers','Resistance may develop — rotate with other fungicide groups. Moderately toxic.','7 days');

-- ─────────────────────────────────────────────────────────────
-- SEASON CALENDAR
-- ─────────────────────────────────────────────────────────────
CREATE TABLE IF NOT EXISTS season_calendar (
  id           INT AUTO_INCREMENT PRIMARY KEY,
  month_number INT NOT NULL,
  month_name   VARCHAR(20) NOT NULL,
  crop_name    VARCHAR(100) NOT NULL,
  activity     VARCHAR(150) NOT NULL,
  activity_type ENUM('sow','harvest','fertilize','care','prepare') NOT NULL,
  region       VARCHAR(100),
  notes        TEXT
);

INSERT INTO season_calendar (month_number, month_name, crop_name, activity, activity_type, region, notes) VALUES
(1,'January','Wheat','Fertilizer top-dressing (Urea)','fertilize','North India','Apply 1st top dressing of Urea at tillering stage'),
(1,'January','Mustard','Harvesting','harvest','North India','Harvest when pods turn yellow-brown'),
(1,'January','Potato','Earthing up & irrigation','care','North India','Earth up rows to prevent greening of tubers'),
(1,'January','Tomato','Harvesting','harvest','South India','Peak harvesting season for Rabi tomato'),
(2,'February','Groundnut','Land preparation & sowing','sow','South India','Sow after last frost. Space 30x10 cm'),
(2,'February','Sunflower','Sowing','sow','All India','Good time for Rabi sunflower in irrigated areas'),
(2,'February','Wheat','Irrigation (3rd watering)','care','North India','Critical irrigation at grain filling stage'),
(3,'March','Rice (Boro)','Harvesting','harvest','East India','Harvest Boro rice crop before rising temperatures'),
(3,'March','Sugarcane','Planting','sow','All India','Best time to plant spring sugarcane'),
(3,'March','Maize','Sowing','sow','All India','Summer maize sowing in irrigated conditions'),
(4,'April','Wheat','Harvesting','harvest','North India','Harvest when crop is fully golden yellow'),
(4,'April','Cotton','Land preparation','prepare','All India','Deep ploughing and bed preparation for kharif cotton'),
(4,'April','Jowar','Sowing','sow','Deccan Plateau','Sow early Kharif Jowar'),
(5,'May','Cotton','Sowing','sow','Vidarbha, Gujarat','Sow Bt-Cotton after pre-monsoon showers'),
(5,'May','Groundnut','Sowing (Kharif)','sow','All India','Sow Kharif groundnut in prepared beds'),
(5,'May','Vegetables','Nursery preparation','prepare','All India','Prepare nursery for Kharif vegetables'),
(6,'June','Rice','Nursery sowing','sow','All India','Sow paddy nursery in wet seed beds'),
(6,'June','Maize','Sowing','sow','All India','Start Kharif maize sowing with monsoon onset'),
(6,'June','Soybean','Sowing','sow','Central India','Sow after adequate monsoon rain'),
(6,'June','Arhar Dal','Sowing','sow','All India','Sow pigeon pea at 60x20 cm spacing'),
(7,'July','Rice','Transplanting','sow','All India','Transplant 25-day-old paddy seedlings'),
(7,'July','Cotton','Weeding & thinning','care','All India','First weeding and thinning to proper spacing'),
(7,'July','Groundnut','Fertilizer application','fertilize','All India','Apply Gypsum at pegging stage for calcium'),
(8,'August','Rice','Top dressing of Urea','fertilize','All India','Apply 2nd dose of Urea at panicle initiation'),
(8,'August','Maize','Harvesting','harvest','All India','Harvest early maize cobs for vegetable market'),
(8,'August','Soybean','Pest monitoring','care','Central India','Watch for girdle beetle and stem fly'),
(9,'September','Rice','Harvesting','harvest','South India','Early Kharif paddy harvest in South India'),
(9,'September','Groundnut','Harvesting','harvest','All India','Harvest when lower leaves turn yellow'),
(9,'September','Rabi Crops','Land preparation','prepare','All India','Start preparing fields for Rabi season'),
(10,'October','Wheat','Sowing begins','sow','North India','Sow early wheat varieties with pre-sowing irrigation'),
(10,'October','Potato','Sowing','sow','North India','Plant seed potatoes at 60x20 cm spacing'),
(10,'October','Mustard','Sowing','sow','North India','Sow mustard in well-prepared seedbed'),
(10,'October','Onion','Nursery sowing','sow','All India','Sow onion nursery for Rabi season transplanting'),
(11,'November','Wheat','Main sowing','sow','North India','Peak wheat sowing time. Use certified seed.'),
(11,'November','Chickpea','Sowing','sow','All India','Sow gram in prepared fields after Kharif harvest'),
(11,'November','Lentil','Sowing','sow','North India','Sow masoor dal at 30x10 cm spacing'),
(11,'November','Vegetables','Planting','sow','All India','Plant winter vegetables: cabbage, cauliflower, peas'),
(12,'December','Wheat','Irrigation','care','North India','Apply 2nd irrigation at crown root initiation'),
(12,'December','Potato','Earthing up','care','North India','Earth up potato ridges to protect tubers'),
(12,'December','Tomato','Harvesting','harvest','All India','Peak Rabi tomato harvest across India'),
(12,'December','Peas','Harvesting','harvest','North India','Early green pea harvest for fresh market');

-- ─────────────────────────────────────────────────────────────
-- USER SAVED CROPS
-- ─────────────────────────────────────────────────────────────
CREATE TABLE IF NOT EXISTS user_saved_crops (
  id       INT AUTO_INCREMENT PRIMARY KEY,
  user_id  INT NOT NULL,
  crop_id  INT NOT NULL,
  saved_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,
  FOREIGN KEY (crop_id) REFERENCES crops(id) ON DELETE CASCADE,
  UNIQUE KEY unique_saved (user_id, crop_id)
);

-- ─────────────────────────────────────────────────────────────
-- VERIFY SETUP
-- ─────────────────────────────────────────────────────────────
SELECT 'Database setup complete!' AS status;
SELECT TABLE_NAME, TABLE_ROWS FROM information_schema.TABLES WHERE TABLE_SCHEMA = 'beejsetu_db';
