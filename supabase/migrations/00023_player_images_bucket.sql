-- Migration 00023: Create player-images storage bucket

-- Create the bucket (public so images are accessible via public URL)
INSERT INTO storage.buckets (id, name, public)
VALUES ('player-images', 'player-images', true)
ON CONFLICT (id) DO NOTHING;

-- Allow anyone to read from the bucket
CREATE POLICY "Public read player images"
  ON storage.objects FOR SELECT
  USING (bucket_id = 'player-images');

-- Allow anyone to upload to the bucket
CREATE POLICY "Public upload player images"
  ON storage.objects FOR INSERT
  WITH CHECK (bucket_id = 'player-images');

-- Allow anyone to update/replace images
CREATE POLICY "Public update player images"
  ON storage.objects FOR UPDATE
  USING (bucket_id = 'player-images');

-- Allow anyone to delete images
CREATE POLICY "Public delete player images"
  ON storage.objects FOR DELETE
  USING (bucket_id = 'player-images');
