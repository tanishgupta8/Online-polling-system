import { createClient } from '@supabase/supabase-js';

// Get these values from your Supabase Dashboard under Settings > API
const supabaseUrl = process.env.REACT_APP_SUPABASE_URL || 'https://jwvzunaqvmafjtnvgqyk.supabase.co';
const supabaseAnonKey = process.env.REACT_APP_SUPABASE_ANON_KEY || 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6Imp3dnp1bmFxdm1hZmp0bnZncXlrIiwicm9sZSI6ImFub24iLCJpYXQiOjE3Nzk2NDE4MDcsImV4cCI6MjA5NTIxNzgwN30.3XmR7oU_Ho_1f7ixkw-NyW_nblOyI1Yp6EEwNWPNjt8';

export const supabase = createClient(supabaseUrl, supabaseAnonKey);
