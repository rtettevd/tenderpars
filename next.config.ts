import type { NextConfig } from "next";

const nextConfig: NextConfig = {
  serverExternalPackages: ["playwright-core", "cheerio"],
  devIndicators: false,
};

export default nextConfig;
