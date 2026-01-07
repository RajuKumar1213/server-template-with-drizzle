import dotenv from "dotenv";
import { app } from "./src/app.js";

dotenv.config({ path: "./.env" });

const PORT = process.env.PORT || 8000;

app.listen(PORT, "0.0.0.0", () => {
  console.log(`⚙️  Server is running at http://localhost:${PORT}`);
});

app.on("error", (error) => {
  console.error("SERVER ERROR", error);
});
