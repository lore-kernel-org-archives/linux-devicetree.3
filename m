Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797581399;
	b=x0DNiAW/s9wDPZrnJmFTMfn75SWKeGR7vkvX+sT+behSMjLQAoSX9OL7gwiJPA6AzHMZ
	 aYHirtaDlvcou8QbGOEWQU5tliQZcfCAQP/eLdm9gp0EWdfnnme6dccR9sNnarSwgXYWq
	 nGYTkE0UyfP8CbH+K+lJ79Tzu0CtPSt4tphCQeNyIEuBUPAaOE0cSeVLFZVpNgeG5kYKl
	 EypHagcWICX98Ty+NuTAMp/Q2e2LP0JnxBGZ+L1gXOrJJ8KG3wPpEY99ywGg23d2QdpnS
	 oStP59Rugg47qUoSuiXNhs2ufQjQJ7OpaK1ylY37047bgIk/0ulT9McKx+f00U2ZaNA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797581399;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=GnoK2uz288NOva/98QQTjDILOnjayyXcPdLj9f3QxeM=;
	b=RHBfQ/TjJISFwypmxMAae4JS462wVKdX86+DSbZbbE+DfG0xIFhlpv8SA2mrhIVS21bM
	 pxM7LYbfLui93wgEUyI/siqRHnrv4+vrFXHqb+LubOoHr92oSxxym+uzei73Y78qqxf/O
	 MkMd3lWgZyzrSKAt71lfYa+WLlxbFQeTJl8jppyjEQxw8BSsl7m5nsTpwzdOWi/SDd4QK
	 b97Zwg7g0lS77wOyYNeMijHBZwipjKDWVYutipLCpc4okToqqGRkVGq06dr+7SDOOE3tJ
	 KvrIEjehQvCnO/C93cghF+XOKFeiXPxfNaqGGVxbMNZwKCgms81qPG5js3hrzdFiLyw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZicGu25z;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FE85606A32D
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 08:09:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZicGu25z
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797581399;
	b=Zghocmc33qNI7AwAtOsv/UNGisAS0dQXEoTwKfsLIqZogAFE8c+/9DpB6/5ft+6/Tzzz
	 QILkdsnao2Z/7Bh1rahOMcmKnTfMMa6hPp6ICf/mCxdkySbgDZHaLow879jlNg4HbpDJn
	 4Mp6vuo30A09rh4FHi9wlC9hLY2PdNdcFUP16k2nduM2FHGaVHdzyHlwhN8+z/qvHpp0D
	 +P51uWaIgwmU5x/+XIrZD58Qp5fmM6WBVXD2JWdc43x8AZ2xiycH9daK0pPumR0xqttHl
	 TV6Uk2bipeF8DPshbSwr4mPIsMGlWs/YFrifdRPqFakmlMIgEO1Yy6exRvhhPvuN9uw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797581399;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=GnoK2uz288NOva/98QQTjDILOnjayyXcPdLj9f3QxeM=;
	b=rsHlSkZbQWgkdtCJIMS6OHsh6ZVdG7OFcpxp+Mn1Dodz30MDdWI2S1XeyiKAkLAR2ZUW
	 jKfLYaaJ1DFVNQ6Rmk3DIpcyLTtRodrEGlqxpPblo4F74D7w2emxhUvYG4DlxAFQrZ6jH
	 7jeN35bPdm/Do2lEPHvwjoSr0X4XgH3R8g7TtCz06a1hoZBM6FE3zIu+huUoYiUIxIThM
	 P6qjeNM4Sop4egdDDXqPEJQV+ih/EOSxFDv9TCmUkamhc6kIS95mmVbt4PQAZ07mwF2ZG
	 V0fRw/9NLczyqasbRWyDuLx+aZdTjuXKu0+ZZNdEe5FpM5UtN8PANdLayrjPu81twJQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id AC73D1F000E4;
	Fri, 18 Dec 2026 08:09:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797581399;
	bh=GnoK2uz288NOva/98QQTjDILOnjayyXcPdLj9f3QxeM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ZicGu25zW4tElui4UGuPf0BitVLcYYzYZoEOIA+TjGDY4UwbRQZRPu7LXL/qNYyQC
	 dBRei9x/t7gT0PZ3YBUIW12+SP+0nJB/X12r6XX5YlXoEd65tzf85FZ3sg8pbXiOMs
	 8p36a/j84ALbargxgfWiqVWGnLU9+wHMvW3XT1Q/dLyvAwTMR9VcM4D1mvO8prZKo6
	 3pVLGEvz31uN/5JNrdy0ZXzuAlStCY9Ix9r/nZR+2b+UtJLGy0ntcIAuqjFHID+3Lq
	 2QeIJV4Bg1k9xmJrdEM4pwNLeE/AikBANnQW4uzPvULj6WLc3QazSn+TGfF2eOVhq/
	 x8FeYqfY/ARHQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3D49D4967F;
	Fri, 18 Dec 2026 08:09:58 +0000 (UTC)
From: Ao Xu via B4 Relay <devnull+ao.xu.amlogic.com@kernel.org>
Date: Fri, 18 Dec 2026 08:09:54 +0000
Subject: [PATCH 1/5] dt-bindings: display: meson-vpu: allow RDMA interrupt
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
Message-Id: <20261218-meson-rdma-v1-1-274311e2dcf7@amlogic.com>
References: <20261218-meson-rdma-v1-0-274311e2dcf7@amlogic.com>
In-Reply-To: <20261218-meson-rdma-v1-0-274311e2dcf7@amlogic.com>
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Kevin Hilman <khilman@baylibre.com>, 
 Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: dri-devel@lists.freedesktop.org, linux-amlogic@lists.infradead.org, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 Ao Xu <ao.xu@amlogic.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797581396; l=1465;
 i=ao.xu@amlogic.com; s=20261218; h=from:subject:message-id;
 bh=+2LoB5LUnbi4MzZhRHp8I0NprjD9eIoOnf1aLW0y+PA=;
 b=5sTSeDprLoXeptG7P7dswj8QH3vKXEXNl99NG1OLJsE9dH0oD04YfpHJVNuHu9TZaWl7vwpVN
 Iy4Rjb6rCdbDlFvBQPO/yW0gtSxPEFROfMuEKiP02y9NMU9TT5yUJCR
X-Developer-Key: i=ao.xu@amlogic.com; a=ed25519;
 pk=duGfCOpxaKU6Z7ie8DKxuMHm87VSiFTXpNSxnh6xZbQ=
X-Endpoint-Received: by B4 Relay for ao.xu@amlogic.com/20261218 with
 auth_id=1920
X-Original-From: Ao Xu <ao.xu@amlogic.com>
Reply-To: ao.xu@amlogic.com
Content-Transfer-Encoding: 7bit

From: Ao Xu <ao.xu@amlogic.com>

The Amlogic VPU embeds a Register DMA (RDMA) that can replay register
writes on VSYNC events. On GX and G12 SoCs, the RDMA completion
interrupt is a separate GIC SPI (SPI 89) in addition to the existing
VENC VSYNC interrupt (SPI 3).

The current binding restricts the VPU node to a single interrupt.
Relax the constraint to allow one or two interrupts, with the second
being the RDMA interrupt, and add interrupt-names so thedriver can
look up the RDMA interrupt by name. Existing DTS files that only
specify the VSYNC interrupt remain valid.

Signed-off-by: Ao Xu <ao.xu@amlogic.com>
---
 .../devicetree/bindings/display/amlogic,meson-vpu.yaml        | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/display/amlogic,meson-vpu.yaml b/Documentation/devicetree/bindings/display/amlogic,meson-vpu.yaml
index 3ae45db85ea7..808b00dbe226 100644
--- a/Documentation/devicetree/bindings/display/amlogic,meson-vpu.yaml
+++ b/Documentation/devicetree/bindings/display/amlogic,meson-vpu.yaml
@@ -75,7 +75,16 @@ properties:
       - const: hhi
 
   interrupts:
-    maxItems: 1
+    minItems: 1
+    items:
+      - description: VENC VSYNC interrupt
+      - description: RDMA interrupt
+
+  interrupt-names:
+    minItems: 1
+    items:
+      - const: vsync
+      - const: rdma
 
   amlogic,canvas:
     description: should point to a canvas provider node

-- 
2.53.0


