# Traccar on Railway - GPS Tracking Server

Deploy Traccar GPS tracking server on Railway for school bus fleet management.

## Quick Deploy

[![Deploy on Railway](https://railway.app/button.svg)](https://railway.app/new/template)

## Manual Deployment

1. **Push this repo to GitHub**
2. **Create new Railway project** → Deploy from GitHub repo
3. **Generate public domain** in Railway settings
4. **Access Traccar** at your Railway URL
5. **Login** with default credentials (admin/admin)
6. **Change password immediately**

## Default Credentials

- **Username**: `admin`
- **Password**: `admin`

⚠️ **Change these immediately after first login!**

## Ports

Railway automatically handles port mapping:
- **8082** - Web interface (auto-mapped to Railway URL)
- **5000-5150** - Device protocols (various GPS devices)

## Configuration

### Using Built-in H2 Database (Default)
No additional configuration needed. Traccar will use its built-in H2 database.

### Using Supabase PostgreSQL (Optional)
Add these environment variables in Railway:

```bash
TRACCAR_DATABASE_DRIVER=org.postgresql.Driver
TRACCAR_DATABASE_URL=jdbc:postgresql://db.dymabsoaedvgdqarqsao.supabase.co:5432/postgres?user=postgres.dymabsoaedvgdqarqsao&password=jlMQoTWEcFrLN5fT&ssl=true
```

## Post-Deployment Setup

1. **Login to Traccar** at your Railway URL
2. **Change admin password**
3. **Add devices** (GPS trackers for each bus)
4. **Configure notifications**:
   - Go to Settings → Notifications
   - Add webhook: `https://dymabsoaedvgdqarqsao.supabase.co/functions/v1/traccar-webhook`
5. **Set up geofences** for school zones and bus stops

## Device Configuration

Configure GPS devices to send data to:
```
Server: your-traccar-url.railway.app
Port: 5055 (or appropriate protocol port)
```

## Integration with Supabase

Traccar will send location updates via webhook to Supabase Edge Function, which will:
- Update real-time bus locations
- Track trip progress
- Trigger parent notifications
- Log trip history

## Features

- ✅ Real-time GPS tracking
- ✅ Multi-device support
- ✅ Geofencing
- ✅ Route history
- ✅ Webhook notifications
- ✅ Web-based management

## Support

Check Railway logs for troubleshooting.
Default Traccar port 8082 is automatically exposed by Railway.
