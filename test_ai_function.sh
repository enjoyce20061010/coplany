#!/bin/bash

# Copalny AI功能測試腳本
# 測試兩個API密鑰的AI功能

echo "=== Copalny AI功能測試 ==="
echo ""

# 測試第一個API密鑰
echo "測試第一個API密鑰: AIzaSyDc28Pk6n00BEtUIBqgrg3DGu952PCT1zs"
echo "提示: 請為開發一個簡單的待辦事項應用程序生成步驟"
echo ""

RESPONSE1=$(curl -s -X POST "https://generativelanguage.googleapis.com/v1beta/models/gemini-2.0-flash:generateContent?key=AIzaSyDc28Pk6n00BEtUIBqgrg3DGu952PCT1zs" \
  -H "Content-Type: application/json" \
  -d '{
    "contents": [{
      "parts": [{ "text": "請為開發一個簡單的待辦事項應用程序生成步驟" }]
    }],
    "generationConfig": {
      "responseMimeType": "application/json",
      "responseSchema": {
        "type": "OBJECT",
        "properties": {
          "steps": { "type": "ARRAY", "items": { "type": "STRING" } }
        }
      }
    }
  }')

if echo "$RESPONSE1" | grep -q "steps"; then
    echo "✅ 第一個API密鑰測試成功"
    echo "回應: $(echo "$RESPONSE1" | jq -r '.candidates[0].content.parts[0].text' 2>/dev/null || echo "$RESPONSE1")"
else
    echo "❌ 第一個API密鑰測試失敗"
    echo "錯誤: $RESPONSE1"
fi

echo ""
echo "----------------------------------------"
echo ""

# 測試第二個API密鑰
echo "測試第二個API密鑰: AIzaSyDtgsZ_W2Y5UAxPnKHfF5U31Du922TO6jY"
echo "提示: 請為開發一個簡單的待辦事項應用程序生成步驟"
echo ""

RESPONSE2=$(curl -s -X POST "https://generativelanguage.googleapis.com/v1beta/models/gemini-2.0-flash:generateContent?key=AIzaSyDtgsZ_W2Y5UAxPnKHfF5U31Du922TO6jY" \
  -H "Content-Type: application/json" \
  -d '{
    "contents": [{
      "parts": [{ "text": "請為開發一個簡單的待辦事項應用程序生成步驟" }]
    }],
    "generationConfig": {
      "responseMimeType": "application/json",
      "responseSchema": {
        "type": "OBJECT",
        "properties": {
          "steps": { "type": "ARRAY", "items": { "type": "STRING" } }
        }
      }
    }
  }')

if echo "$RESPONSE2" | grep -q "steps"; then
    echo "✅ 第二個API密鑰測試成功"
    echo "回應: $(echo "$RESPONSE2" | jq -r '.candidates[0].content.parts[0].text' 2>/dev/null || echo "$RESPONSE2")"
else
    echo "❌ 第二個API密鑰測試失敗"
    echo "錯誤: $RESPONSE2"
fi

echo ""
echo "=== 測試完成 ==="