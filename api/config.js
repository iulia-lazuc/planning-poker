// Returns the public Supabase settings stored in Vercel environment variables.
module.exports = (req, res) => {
  res.setHeader("Cache-Control", "no-store");
  res.status(200).json({
    url: process.env.SUPABASE_URL || null,
    key: process.env.SUPABASE_ANON_KEY || null,
  });
};
