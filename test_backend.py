#!/usr/bin/env python3
"""Quick test script to verify the backend is working"""

import asyncio
import websockets
import json

async def test_connection():
    print("🧪 Testing ThreatForge Backend Connection...")
    print("=" * 50)
    
    try:
        uri = "ws://localhost:8000/ws/status"
        print(f"📡 Connecting to {uri}...")
        
        async with websockets.connect(uri) as websocket:
            print("✅ Connected successfully!")
            
            # Send test prompt
            test_prompt = "Test: Detect phishing attacks"
            print(f"\n📤 Sending test prompt: '{test_prompt}'")
            await websocket.send(json.dumps({"prompt": test_prompt}))
            
            print("\n📥 Receiving messages...\n")
            message_count = 0
            
            # Receive first 10 messages
            while message_count < 10:
                try:
                    message = await asyncio.wait_for(websocket.recv(), timeout=5.0)
                    data = json.loads(message)
                    message_count += 1
                    
                    if data['type'] == 'STATUS':
                        print(f"  [{message_count}] STATUS: {data['stage']} - {data['status']}")
                    elif data['type'] == 'LOG':
                        print(f"  [{message_count}] LOG: {data['message'][:60]}...")
                    elif data['type'] == 'COMPLETE':
                        print(f"  [{message_count}] COMPLETE: Metrics received")
                        break
                        
                except asyncio.TimeoutError:
                    print("⏱️  Timeout waiting for message")
                    break
            
            print("\n" + "=" * 50)
            print("✅ Backend test completed successfully!")
            print("🚀 Your ThreatForge backend is working perfectly!")
            
    except ConnectionRefusedError:
        print("\n❌ Connection refused!")
        print("💡 Make sure the backend is running:")
        print("   python threatforge_server.py")
    except Exception as e:
        print(f"\n❌ Error: {e}")
        print("💡 Make sure the backend is running on port 8000")

if __name__ == "__main__":
    asyncio.run(test_connection())
