Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797949947;
	b=bj32VzXULKN970Mlpo7Yy0Cjo+B+7xb6KycF5PSfurAVHJ47H6xlvoG6jE0PJqlYqj4U
	 o/wEQQ/Dm7lJwp/N9zwmqPElDQW9fyhssjVUmxqCN1jDEUQyoEW8NNhGSsOLL02NTTpyJ
	 seCmUfw4lPPNCCQoM5k8E2nmYOXp/mtgZrY7bnG8PcYaLpzWRIpSa0KLKBmKkQ7JdXFx/
	 5jXxGNF5NVvqZN9v8zWHsGCtqQybx7tGVe9iSlRmD0gkD658FIPoTuDEILduAbXPWihWz
	 +JlLjqCM1JudS4sCeSb2VnPRjI7ZZ3wh/XDWYx4LvE11X9ysMTKzOTR3FTuUxkC2WSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797949947;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=EyMfN6W5bjfM1C7xidJw4ZqSAgz/9KDgZc0umWbAbKs=;
	b=pESEITplGCPsWisMNk65YQRMjSxE7+FM9I1qlrZBWj3pJtmnrQJjK/LAEwe81gwIXSVx
	 VHbc7+4phkzT8Ig9maeTu7+BJkccQVlGhrKdJoGcN5YKz4znnwemtwZmW75teruIOBv63
	 aKi9Fk4QeS8FsNUVRVczv1iU0aOBR/Ou3CN4CTocVtiOm4Zp8svE+W6uXTwkCE9M1jXeJ
	 RUlrqPWrnvaiUzZ+egcmFDPgnkJSG5uF1ZKbS+L1Rpa9UKw4QDhNAxYeNIK9YEbPy1uDY
	 tyCrSjkRQZSsn1w8g9Qg8FPWjitwSsbeXCm5CMcEtxTdAN+/HCv0/2WlOE31UxCE76A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fairphone.com;
	spf=pass smtp.mailfrom=fairphone.com;
	dkim=pass header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=sYFFz3a9;
	arc=none smtp.remote-ip=209.85.218.44
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83FFA606A698
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 14:32:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83FFA606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fairphone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fairphone.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=sYFFz3a9
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c59da68672dso139560366b.3
        for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 06:32:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=fairphone.com; s=fair; t=1797949945; x=1798554745; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EyMfN6W5bjfM1C7xidJw4ZqSAgz/9KDgZc0umWbAbKs=;
        b=sYFFz3a9DwSg5wafXY8wF+XLRafEJSu+IyLrdfJO/BohKGorNeQh9zgg4emN4o0YA/
         vRNMoiy/FV/6RkMPHdA/cKW0hNRu6VpEPyX+lgEFsG6WvZhZYThwpzdevJaa/9L6HhvX
         sb3M45nuxYHxXEfHM/5jlWjdMmxb3tCdFSOPhmzQC41oAdQJHVR14AN3sSxPNNzLNSny
         0kuX0scKv+XSq5rnEul1hT/A9rfwV2FV0hMj7X7TzYBzqCFSVy0r6HSqiAZ6vM0GNS0v
         h3PeYp6R43Y/cNUpxmJ4ZdfALj1pX7G3aKNzFKXy+TjHQN1We4Jc2jYYjB5GqB50+jID
         JGlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797949945; x=1798554745;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EyMfN6W5bjfM1C7xidJw4ZqSAgz/9KDgZc0umWbAbKs=;
        b=SSukDBrGpfr3BmJqwg2FqmHmrmkhgI+HDG5iSAsGEkN4PVctqWvyBbC2LzXiLyGDjT
         NJAoIgeJNbPPHMN8g7M1ZhqFr9LvXhUo+hU0WwuOFmb3cHmEYGFO0NUKVVq8fFqc5/xm
         N8IV8Zedm0lgWT5fdl/LdlvrBZ8a22JKVIROALm2ezXK0TkbHdl87fHfeMvxWoAQE3M5
         OHQQI0XLfoPNUHkMoaAyiEGipsvw19gOLONZVD/hwuWKKrxxmUbBt2zEF84axR8irH4O
         gs43BdwNvaVLiVZJq5suw76tPgUM4UrGp66U02MH53Y6MBQLjxW0qbm5bWqKeNs/aN2B
         xV3A==
X-Forwarded-Encrypted: i=1; AL+hErGN8kSiGpbDVHOwlTCQx1vgAjLPt83hcxuPfyf8ILOyoCn8wV8zgT5afrYBDK6XLKk3MH1O+wo9Nl4S@vger.kernel.org
X-Gm-Message-State: AB4q+uESB7uA7EM4eVH8uD4kGo24d0yRiqEChZHpnH5L9H7GScy4qBz3
	zS94pHZDGk5v1ho31x9GSGYA0nqFF1TLLoUlbkRma9P6BFS8QHsH4jiM6RV8GZqrkSo=
X-Gm-Gg: AZFdTZdLfb+5Ybm2kKrY6BzMWhLIgxnTHq0S+lAx1Pubf4OLAW9tYxiXxpAKi+QjjXF
	6WA6qAqzn5MDTNfI88rzKzfj/EYdC9CVQzNr0jumCoocdKTxAf+mPpmC4a1YukIIfBSzfxUSyyd
	jTNc9EvAeWG/U1bD3wkuTYPA8WWatLh4BCCqEMipqbQx7NcV+g9WkASmDNl2rWrHqU869crFO5B
	HL86sAyxtJYrF1EuQuy2gXa08t96gDCZhBEr6spsbzlyFLlXbOPc3WMUedHEDR3ecSoCHKsDPvV
	JUuAd10lYVoaSsjegP7C82K5JA8GpI+bf7j8XRwK0GZAL8JJmVdE7FL+T7HFhViRliM4M1r+wWd
	2mjO3wWYtpCO4qDMIdATgBTFUo+MzrDPL0CB0qDkJxf/CNrPDl5Bm4mlH4QHvE3Ma0Zkm87HRDI
	9kMBM+c4J6AGuCDp9qCaXELL1okQrFwKbvZVDdqNv9kdGfxseE/nPMO/TjrOjAUMJE94MrQj64Z
	FcBpv01WYFbgPRjdhRRnFC+FjKgZkuaS1vpxKdXLRNBL6y9V1mTEUdph9/jqcldxUodtKSAWTXN
	V9kX3R3Fne9slqbUaI5KCt1QHwIGY2aP5muk0afSTlnazyLryveIsC0bTsDfIAeRqWJvhBbVaMe
	AeRIRsIGHGC9SeSqld93po/MV4K1W
X-Received: by 2002:a17:907:c1e:b0:c59:890d:92cb with SMTP id a640c23a62f3a-c59ea828400mr147042266b.37.1797949944981;
        Tue, 22 Dec 2026 06:32:24 -0800 (PST)
Received: from [172.16.220.101] (144-178-202-138.static.ef-service.nl. [144.178.202.138])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5f3373sm245855266b.44.2026.12.22.06.32.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 06:32:24 -0800 (PST)
From: Luca Weiss <luca.weiss@fairphone.com>
Date: Tue, 22 Dec 2026 15:32:18 +0100
Subject: [PATCH v2 3/8] dt-bindings: vendor-prefixes: Add Pixelworks
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261222-px8618-v2-3-5b8052d07339@fairphone.com>
References: <20261222-px8618-v2-0-5b8052d07339@fairphone.com>
In-Reply-To: <20261222-px8618-v2-0-5b8052d07339@fairphone.com>
To: Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Stephen Boyd <sboyd@kernel.org>, 
 Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Dmitry Baryshkov <lumag@kernel.org>, 
 Luca Ceresoli <luca.ceresoli@bootlin.com>, Robert Foss <rfoss@kernel.org>, 
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org, 
 linux-arm-msm@vger.kernel.org, mfd@lists.linux.dev, 
 devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Luca Weiss <luca.weiss@fairphone.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797949941; l=888;
 i=luca.weiss@fairphone.com; s=20250611; h=from:subject:message-id;
 bh=b9fEIpiwXuSFE2n0kGYPtpm9jQaMza/PX3pICfbtwOw=;
 b=01aT5kZEfdUVelPTV31ShmNr9DQ/ojQndPypawkHawTr+lehJRgYlIaYLqcMI7o2k6TfdbBqN
 hfxDISKQXIBBBsuFW1A+8G64IHaELcx7Fc3KF51EOONpU2zGeVBL2yN
X-Developer-Key: i=luca.weiss@fairphone.com; a=ed25519;
 pk=O1aw+AAust5lEmgrNJ1Bs7PTY0fEsJm+mdkjExA69q8=

Add Pixelworks, Inc. to the vendor prefixes.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
---
 Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/vendor-prefixes.yaml b/Documentation/devicetree/bindings/vendor-prefixes.yaml
index 3dbc42c2ade9..ab4b09c75538 100644
--- a/Documentation/devicetree/bindings/vendor-prefixes.yaml
+++ b/Documentation/devicetree/bindings/vendor-prefixes.yaml
@@ -1363,6 +1363,8 @@ patternProperties:
     description: Shenzhen PineRiver Designs Co., Ltd.
   "^pixcir,.*":
     description: PIXCIR MICROELECTRONICS Co., Ltd
+  "^pixelworks,.*":
+    description: Pixelworks, Inc.
   "^plantower,.*":
     description: Plantower Co., Ltd
   "^plathome,.*":

-- 
2.56.1

