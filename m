Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=64.106.246.77
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797581173;
	b=QRWKB82oKgH3Q+R362nhgzIX+pszGP7xWebJ7JEmwM4795zW+ZsgMJDo6SD3Gr00HZUD
	 iu/YUJS3QcL8TBMGLEAbS6rDk5wnNptsFgOf3inQYsczUgImeQFn1RQeAyaB9vqWSFJD3
	 O0PlyDdXHEJIjA7kAPCP2lfM3OBWb+v+cvmOpOpHjL9Nsvrunmc0es00kU/HGYvr2O9Iu
	 aP8dp6z5h+snTd5K98aGGVoHXBGjA/qXDZY9TiyzmnbDGEFUufEdESSMfV9CgRvbI7RL5
	 g2wXVhD1KQRbcmst975T2RB5TijQ+7+pQs9RMeZ1DCzdGwwB0R3IFW0n1qVe1VEd8XQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797581173;
	h=DMARC-Filter:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-ID:References:In-Reply-To:To:CC:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=rVRc+wOVZMO5lhdixssXoY2BWueTaTlGKmuqmHVMCVM=;
	b=0NrrbnAHwf3smEwxs2CugMTgw2GcKPr+9uYQCHxTWw9NMELpL2djyJOzLH0aO+8A+Od8
	 +6PnwpzWo0hyp99XqwRrLezZmopZb0HlYN0/73SRsROWS9+kMBcKhhy/qaYS6YqqUgs2x
	 Hk4XknNNN+fdkBT8Ud8G2wRJuEhhyaATZXL1aJoFrgCfXaJrrHdYSyytTq/OmJSxZVK++
	 hWMsBsNHOWgUih5xHvwyxOHs9eN6WXNvBUF615tZeKUXzQO3Lzp5ZcLHb8dt0gcte23b+
	 SXAEw4Unhs7XUxQNT3p5I4/trQm3L7u3cUghr7Tpj5+gyB3HUd069kj/4rf+TOXid9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amlogic.com;
	spf=pass smtp.mailfrom=amlogic.com;
	arc=none smtp.remote-ip=64.106.246.77
Received: from mailsc.amlogic.com (unknown [64.106.246.77])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94D66606A33B
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 08:06:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94D66606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amlogic.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amlogic.com
Received: from [127.0.1.1] (10.18.11.241) by mailsc.amlogic.com (10.8.11.35)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Fri, 18 Dec
 2026 00:06:00 -0800
From: Ao Xu <ao.xu@amlogic.com>
Date: Fri, 18 Dec 2026 08:05:52 +0000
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
Content-Transfer-Encoding: 7bit
Message-ID: <20261218-meson-rdma-v1-1-012a28c1b3fd@amlogic.com>
References: <20261218-meson-rdma-v1-0-012a28c1b3fd@amlogic.com>
In-Reply-To: <20261218-meson-rdma-v1-0-012a28c1b3fd@amlogic.com>
To: Neil Armstrong <neil.armstrong@linaro.org>, David Airlie
	<airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, Maarten Lankhorst
	<maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
	Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>
CC: <dri-devel@lists.freedesktop.org>, <linux-amlogic@lists.infradead.org>,
	<devicetree@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>, Ao Xu
	<ao.xu@amlogic.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797581156; l=1465;
 i=ao.xu@amlogic.com; s=20261218; h=from:subject:message-id;
 bh=+2LoB5LUnbi4MzZhRHp8I0NprjD9eIoOnf1aLW0y+PA=;
 b=TqqcnXc2PcR+BRVvzohz4TBGBk+KOBsBVfDm1T6jEN6MKcuTdO6iPJiaQKCVzJ1TiDtl9m8gb
 3QzIEKb5a20Bi8mi3yE+JyRH7xOtCbfvCQcf7GquhejJyrbe8SC6GFv
X-Developer-Key: i=ao.xu@amlogic.com; a=ed25519;
 pk=duGfCOpxaKU6Z7ie8DKxuMHm87VSiFTXpNSxnh6xZbQ=
X-ClientProxiedBy: mailsh.amlogic.com (10.18.11.5) To mailsc.amlogic.com
 (10.8.11.35)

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

