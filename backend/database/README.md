# StyleCity Database Setup

This directory contains SQL migration files to set up the StyleCity database schema on Supabase.

## Migration Files

Run these migrations in order in your Supabase SQL Editor:

1. **001_initial_schema.sql** - Creates all tables, indexes, and initial data
2. **002_functions_and_triggers.sql** - Creates database functions and triggers
3. **003_full_text_search.sql** - Sets up full-text search capabilities
4. **004_views.sql** - Creates database views for common queries
5. **005_row_level_security.sql** - Sets up Row Level Security (RLS) policies

## Setup Instructions

### Option 1: Run via Supabase Dashboard

1. Go to your Supabase project dashboard
2. Navigate to **SQL Editor**
3. Open each migration file in order
4. Copy and paste the SQL into the editor
5. Click **Run** to execute

### Option 2: Run All Migrations at Once

You can combine all migrations into a single file and run it:

```bash
cat migrations/*.sql > complete_schema.sql
```

Then paste `complete_schema.sql` into the Supabase SQL Editor.

## Verification

After running the migrations, verify the setup:

```sql
-- Check if all tables exist
SELECT table_name 
FROM information_schema.tables 
WHERE table_schema = 'public' 
ORDER BY table_name;

-- Check if functions exist
SELECT routine_name 
FROM information_schema.routines 
WHERE routine_schema = 'public' 
AND routine_type = 'FUNCTION';

-- Check if triggers exist
SELECT trigger_name, event_object_table 
FROM information_schema.triggers 
WHERE trigger_schema = 'public';
```

## Important Notes

1. **Supabase Auth Integration**: The `users` table is designed to work with Supabase Auth. The `id` column should match Supabase Auth user IDs.

2. **Row Level Security**: RLS policies are enabled to secure data access. Make sure Supabase Auth is properly configured.

3. **Full-Text Search**: The search vectors are automatically updated via triggers. You can search using:
   ```sql
   SELECT * FROM businesses 
   WHERE search_vector @@ to_tsquery('english', 'salon');
   ```

4. **Business Ratings**: Ratings are automatically calculated via triggers when reviews are added/updated/deleted.

5. **Materialized Views**: The `business_ratings_view` is a materialized view that should be refreshed periodically:
   ```sql
   SELECT refresh_business_ratings_view();
   ```

## Troubleshooting

### If migrations fail:

1. Check if you have the necessary permissions
2. Ensure UUID extension is enabled: `CREATE EXTENSION IF NOT EXISTS "uuid-ossp";`
3. Check for existing tables that might conflict
4. Review error messages in Supabase logs

### Common Issues:

- **Duplicate key errors**: Some initial data (like service categories) uses `ON CONFLICT DO NOTHING` to handle duplicates
- **Permission errors**: Make sure you're using a user with appropriate permissions
- **RLS blocking queries**: If RLS is too restrictive, you can temporarily disable it for testing (not recommended for production)

## Next Steps

After running the migrations:

1. Configure Supabase Auth settings
2. Set up environment variables in your backend
3. Test the authentication endpoints
4. Verify RLS policies work as expected

## Database Schema Documentation

For detailed schema documentation, see `../DATABASE_SCHEMA.md` in the project root.



