# ElevenLabs TTS Wrapper

Text-to-speech for ATHENA's voice output.

## Endpoint

`POST https://api.elevenlabs.io/v1/text-to-speech/{voice_id}`

## Authentication

```
xi-api-key: {ELEVENLABS_API_KEY}
```

Stored in VAULT.

## Default Settings

| Parameter | Value | Notes |
|-----------|-------|-------|
| Model | `eleven_multilingual_v2` | Best quality, supports multiple languages |
| Stability | `0.3` | Lower = more expressive/variable |
| Similarity Boost | `0.9` | Higher = closer to original voice |
| Style | `0.6` | Controls style exaggeration |

## Voice Settings Tuning

- **Stability (0.0–1.0):** Lower values = more emotional range, higher = more consistent
  - 0.3 is good for conversational/expressive content
  - 0.7+ for professional/newscaster tone
- **Similarity Boost (0.0–1.0):** Higher = sounds more like the cloned voice
  - 0.9 recommended for consistency
- **Style (0.0–1.0):** Amplifies the voice's natural style
  - 0.6 is a good balance — expressive without being over the top

## Cost

- **$0.30 per 1,000 characters**
- Monitor usage — long text gets expensive fast
- Prefer short, punchy outputs for TTS
- Max 5,000 characters per request

## Best Practices

1. Keep text under 500 characters for conversational responses
2. Use SSML-like pauses: "..." for natural pauses
3. Test voice settings on short samples before long content
4. Cache common phrases/greetings
5. Don't TTS everything — only when voice adds value (stories, summaries, alerts)

## Error Handling

| Code | Meaning | Action |
|------|---------|--------|
| 401 | Bad API key | Check VAULT |
| 422 | Invalid voice ID | Verify voice exists |
| 429 | Rate limited | Wait and retry |
| 500 | Server error | Retry with backoff |
