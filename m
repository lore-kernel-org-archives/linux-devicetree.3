Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796365475;
	b=tsU38Q6FhJc3oF9TLdzWE91YPgQJyN8AqM5BDIioh7fujEioQb8htfV5WMSMY8H/cewx
	 QqL9TOwrc/4jtgq83iTcBqMokeDSGuydxLENutW3Y1Kz9ZvqQLjr8aTLIJM//4qoO3B5Z
	 wX98FuAYVYSrB+6I/m8Bx700XUAPtEPZBksBzfvcBw0GvxULpcqfcKXtSewVNg2EZl2ze
	 47LeOtz/grjAnimWpbSvLtzMWvwDTQZ2r2++402g4a1wufa0/rh34PBJt7RM2yQxd4cTS
	 XkQpUGhn4eHmyfrMHjpy6EzTAZ9hDO0rnlR41yRZIvxeUhmwiN5ZV0h9OPsoqkqTixQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796365475;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=LnLi05RDxq0zf1k08aaaaXMo0WnwgLTnOWVHn1jHCAI=;
	b=Fa5KA+9NaknhCeXidkxiKcp+53OzzHmr7qpYMxoHx+HUdIoiWPM26zLF6E37IOorpsl4
	 wetM4s4MMR2rgj2kuYP+uY006L3r30Z6EsK2rcgRFsXmj+/o7i05jXHA/EqGI6qZcQKru
	 4KNMndnHw7X/SFgK3+hj0zK2hd3UY8X2AqcER+2Ed9JkLOYt9+75y8zZRLM3UxReoTpwH
	 TYiyzZBiuE67SiQrj35uKeDB0Nbilf27T32lR5gwbUacz2n9prhE6lXi0fIHjgKuLfKXn
	 a5VAHNXXxIntkxiPCt/BAoah8Uc7V6DYoLU1p1oybDMujaIJVWx+f1GecmdHRfX8NSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0MjYNBbC;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5ADAD606A322
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 06:24:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5ADAD606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0MjYNBbC
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-498f5fa5103so334360f8f.2
        for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 22:24:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796365473; x=1796970273; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LnLi05RDxq0zf1k08aaaaXMo0WnwgLTnOWVHn1jHCAI=;
        b=0MjYNBbCn9QAD+tp5L5g6cKqwMTgjT83M6cBB7ut/sYl1rswukIG1Ryuuq7MjxAt7k
         ZqPXcO4hqOMpKF/66BNusTl/rs9zQxVuAj8WiCQKEpMqcOLxkgYhcW9v/qIMT1NhBllp
         DpXmzfNB5lrX3hAX/b8/7vHcLzxHRRkl0810uBvM1dF3SWS3/URdZJ0lJ8hxdZjDZf5c
         5UNPONMvtFG6W52oqrB0ej96A40R4wXqvF/VGOA1KY2i0CPVrTEPCbmbdfk1NmIT05zQ
         5GbATdAsduVDMuqKBa/a2+AVdpDU3132BUCRgr3bxktiVgP8vwD99+P91XxLgWDITmNo
         FGKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796365473; x=1796970273;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LnLi05RDxq0zf1k08aaaaXMo0WnwgLTnOWVHn1jHCAI=;
        b=DSump4gJluZ/wzj2rTTnOjaTjhzMwJfCZpSqrs4gFRzCDHGCTF8biWcVq+wf8n7UwB
         wqeDjM7PXwArHZb8CnBxgpjHV02y5jKFYw2LtBHa13VfBlkbhGRLt/O7WEQaGJDAjfDK
         NkS3sK+rMb69rmDW2W4XNars3FfRshTDZ9I9aspPC4IjP4j6/y52y6MlfjtDUPEkslda
         oIYUKw7hXEABO3syxYFu0yoqOohY3KEFV2JYVKMz5G7YHrMVLh8RSH957pmBMgxEO3wn
         lUKVm1POXV7JqI4y2qdfH8h2uWvIK0uNi4ULpmjLTay7jXB1RSRDl5DvYSxeRJMkOpia
         aAXA==
X-Forwarded-Encrypted: i=1; AL+hErFv+tRb5TiWCefDJQpwVwq2jOMfDIc8gMRae8lJy8Z/7LipAUqJF0Q5eQHOrnS1cRjjNvgRGYDBSqeM@vger.kernel.org
X-Gm-Message-State: APuU4Z+ZGC0Ubni4re+9UEb5FzejN2nZX5sePt4FJCTHVVdxhgj24ZJB
	pVI8euf77aFEbW7lEkq8eqqg064SQXzk5yTcWsGO23g0DCHrQeCu3j0=
X-Gm-Gg: AZFdTZdkh9ctmm4xdyEF0TPGoD08TAc+C0W9SHIV9bGg+rpzKajf2nqTR3CLvCKZOwK
	glWUKd+TUdtA2uEjp1k2eX2mIWZdCCyjrwmsPu32y8hP2MQxyl/VGMTeDorKBxiT4oAPiL2vcm4
	Xu1VK1FzyynzrWjeajwofH8BgZjW0iSKq6hX1W38oXmUDEBGTk44gVErhdao7sFxSyZMoa67hjB
	u9CQWSmv1l161X6Sw2IV+fPonvx2CCEeYGFnLtv5vmzL7yqSawx1Bb/N7JUOwtWkvcQvurZUzgb
	uNx3pZtmB/X7uD0c+eKRjxt7u6dL7isFT9aop6v+rzp82x5m7J4QpJzBkU5G2dR5ffBJ7rBJqR9
	YHZDjzTj9pNk8tr297ntqZrGGBPdRQkGE0kb8omuYCvjCh2rvUdwOO2b6WLmu3f3NWAy92v0+7v
	FdMa9lLW/9kdB3tS4ZaE2rnhmRmaWSv2nUUJLgzZSITCAyURUcPQzJmjSFg55DsJK98ZqNGDtzV
	NObvDQ1XWBVsqfQ1PZYmDUo8JyIl4hzyKMhHvD5QSgm/qBspLCpKbiYoLF9yz93bvbavHTH0mB8
	4oDppaSY94wqP7xQL+bRR1mnF2Y1P0NdiVw4eh6Jx2xGlPqdM2ao2eUyC+7D7ZbTODC4oqEP1rx
	zPf/lgLC3Trg=
X-Received: by 2002:a05:6000:2612:b0:4ab:c3f8:9f65 with SMTP id ffacd0b85a97d-4d1e86121d4mr1869606f8f.26.1796365472856;
        Thu, 03 Dec 2026 22:24:32 -0800 (PST)
Received: from localhost.localdomain ([151.43.68.108])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d174c08b17sm3271445f8f.54.2026.12.03.22.24.30
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 03 Dec 2026 22:24:32 -0800 (PST)
From: Francesco Saverio Pavone <pavone.lawyer@gmail.com>
To: Joerg Roedel <joro@8bytes.org>,
	Will Deacon <will@kernel.org>,
	Robin Murphy <robin.murphy@arm.com>,
	Sandy Huang <hjc@rock-chips.com>,
	Heiko Stuebner <heiko@sntech.de>,
	Andy Yan <andyshrk@163.com>,
	Chaoyi Chen <chaoyi.chen@rock-chips.com>
Cc: Damon Ding <damon.ding@rock-chips.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Jiaxing Hu <gahing@gahingwoo.com>,
	iommu@lists.linux.dev,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org
Subject: [RFC PATCH 2/3] dt-bindings: display: vop2: Allow memory-region
Date: Fri,  4 Dec 2026 07:24:09 +0100
Message-ID: <6453e078a3d3e8f102a34a48e8bfa98720eca3ed.1796334467.git.pavone.lawyer@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1796334467.git.pavone.lawyer@gmail.com>
References: <cover.1796334467.git.pavone.lawyer@gmail.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

A bootloader that shows a splash screen can leave a VOP2 window
scanning out of its own framebuffer when it starts the kernel.
Describing that buffer as a reserved-memory node with
"iommu-addresses", and pointing the VOP2 at it with "memory-region", is
the generic way to keep it mapped 1:1 behind the IOMMU until the kernel
has taken the display over.

The binding sets additionalProperties to false, so allow the property.
Signed-off-by: Francesco Saverio Pavone <pavone.lawyer@gmail.com>
---
 .../devicetree/bindings/display/rockchip/rockchip-vop2.yaml | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/Documentation/devicetree/bindings/display/rockchip/rockchip-vop2.yaml b/Documentation/devicetree/bindings/display/rockchip/rockchip-vop2.yaml
index 93da1fb9adc47..be75c5ee7042e 100644
--- a/Documentation/devicetree/bindings/display/rockchip/rockchip-vop2.yaml
+++ b/Documentation/devicetree/bindings/display/rockchip/rockchip-vop2.yaml
@@ -120,6 +120,12 @@ properties:
   iommus:
     maxItems: 1
 
+  memory-region:
+    maxItems: 1
+    description:
+      Phandle to a node describing a reserved framebuffer memory region.
+      For example, the splash memory region set up by the bootloader.
+
   power-domains:
     maxItems: 1
 
-- 
2.54.0

