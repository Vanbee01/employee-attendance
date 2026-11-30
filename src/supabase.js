import { createClient } from "@supabase/supabase-js";
const url = import.meta.env.VITE_SUPABASE_URL;
const key = import.meta.env.VITE_SUPABASE_PUBLISHABLE_KEY;
if (!url || !key) console.error("Supabase environment variables are missing.");
export const supabase = createClient(url || "https://example.supabase.co", key || "missing-publishable-key", {
  auth: { persistSession: true, autoRefreshToken: true, detectSessionInUrl: true }
});
