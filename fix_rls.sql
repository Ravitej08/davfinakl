-- Fix Row Level Security (RLS) to allow inserting data
CREATE POLICY "Allow all operations events" ON events FOR ALL USING (true) WITH CHECK (true);
CREATE POLICY "Allow all operations participants" ON participants FOR ALL USING (true) WITH CHECK (true);
CREATE POLICY "Allow all operations event_participants" ON event_participants FOR ALL USING (true) WITH CHECK (true);
CREATE POLICY "Allow all operations event_results" ON event_results FOR ALL USING (true) WITH CHECK (true);
CREATE POLICY "Allow all operations teams" ON teams FOR ALL USING (true) WITH CHECK (true);
CREATE POLICY "Allow all operations team_members" ON team_members FOR ALL USING (true) WITH CHECK (true);
CREATE POLICY "Allow all operations clubs" ON clubs FOR ALL USING (true) WITH CHECK (true);
CREATE POLICY "Allow all operations categories" ON categories FOR ALL USING (true) WITH CHECK (true);

-- Allow new user signups
CREATE POLICY "Allow all operations users" ON users FOR ALL USING (true) WITH CHECK (true);
