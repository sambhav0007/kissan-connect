const express = require("express");
const mongoose = require("mongoose");
const cors = require("cors");

const app = express();
app.use(cors());
app.use(express.json());

// ✅ CONNECT TO LOCAL MONGODB
mongoose
  .connect("mongodb://127.0.0.1:27017/farmerdb")
  .then(() => console.log("✅ MongoDB connected locally"))
  .catch((err) => console.error("❌ MongoDB error:", err));

// ✅ SAFE FARMER SCHEMA (NO NULLS)
const FarmerSchema = new mongoose.Schema({
  name: { type: String, default: "" },
  mobile: { type: String, default: "" },
  pincode: { type: String, default: "" },
  state: { type: String, default: "" },
  district: { type: String, default: "" },
  taluka: { type: String, default: "" },
  village: { type: String, default: "" },
  crop: { type: String, default: "" },
  acreage: { type: Number, default: 0 },
  harvestDate: { type: String, default: "" },
  distanceKm: { type: Number, default: 0 },
  createdAt: { type: Date, default: Date.now },
});

const Farmer = mongoose.model("Farmer", FarmerSchema);

// ✅ POST: Save farmer (SANITIZED)
app.post("/farmers", async (req, res) => {
  try {
    const farmer = new Farmer({
      name: req.body.name ?? "",
      mobile: req.body.mobile ?? "",
      pincode: req.body.pincode ?? "",
      state: req.body.state ?? "",
      district: req.body.district ?? "",
      taluka: req.body.taluka ?? "",
      village: req.body.village ?? "",
      crop: req.body.crop ?? "",
      acreage: Number(req.body.acreage) || 0,
      harvestDate: req.body.harvestDate ?? "",
      distanceKm: Number(req.body.distanceKm) || 0,
    });

    await farmer.save();
    res.status(201).json(farmer);
  } catch (e) {
    console.error(e);
    res.status(500).json({ error: "Failed to save farmer" });
  }
});

// ✅ GET: Fetch farmers
app.get("/farmers", async (req, res) => {
  try {
    const farmers = await Farmer.find().sort({ createdAt: -1 });
    res.json(farmers);
  } catch (e) {
    res.status(500).json({ error: "Failed to fetch farmers" });
  }
});

// ✅ START SERVER
app.listen(3000, () => {
  console.log("🚀 Backend running on http://localhost:3000");
});
