Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797457216;
	b=zhZIA0Tzusr46F8wOorhC9To/ro4r3WUzDqpFmVng7AglXnbDOA9VA3ox7dY6Jlt08hG
	 NDtWHwwIMjWaV9E3hS64Vht2FjySyGfVoEblT0GKViBT9vRuEXX26jJsc9qy+7T+VGPUX
	 TsCiQxvc1ZR20+c2RMnOH2L8xiHHr+tBYO7DRAZ6F+1sp3gIMYYR9ySwhDc8bX1jVrMef
	 xLspFqPTbaXhLLqwuFuK+bJyaYYZg2VSWRFpRZ/VvHHBc6e/pTxRDlXTD9A131hEzTeXT
	 ++MTFhbhRp+Qq1F25HBsZYnJDzV8J7Ue2mhLFq5L3iztfyatXDslUbHXKhewAlzbkGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797457216;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+U12Msx/THSJM08V2D7gGhImCQeXFdCjTn3dd8zppMI=;
	b=utIBpYCowu4KTi0F9BjXp7sTGZcCs9EYLE6dDVK6VNPINuG/MEn0/Z7tbDZ4ccthGTiH
	 FMezjqquygStkP9F0Oumx4coG/Lx54WkzmVi1BVL8yVODZMYjFugjpfwQALibqdWjloyV
	 U/f/k4rUSKNn4WllDKuyRSgyYIE5UvGW/Vw1//fKz21acPzoLGRtYMUjYdMkDR/Z1bT24
	 Ezf3G2BQjC2/tb6fGoiT8UQYrKBY/hXuPahXwp6HxxvtV8/5l2PSiJdZbR94f4+vnAqNQ
	 HSF6zy8W9l5itAAIUTa/wrawAAZ9RHaPJ3D2fC+nkWXP13XnLs5LEg/Ghuc4aggu0Tw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WQiHfwRE;
	arc=none smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55AAF606A699
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 21:40:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55AAF606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WQiHfwRE
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c5235be7be9so14826166b.2
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 13:40:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797457215; x=1798062015; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+U12Msx/THSJM08V2D7gGhImCQeXFdCjTn3dd8zppMI=;
        b=WQiHfwREeSv5lv7MTV4BV4ohHZt+zCma2FOk1tnz3aXjg7O+jBe+GfRnQG7T1vrVR7
         rctHV86Omc6KUr7INqtSB5RJHlgCU5A2EAY4iVHPndGl+77s562jb3u2eRUM92WBnuFC
         A8jfK1YuD7OfB45Q/vcfT7Qaojie5hd3V7kInQJXpSbW7H1kuRWT0IkevCSTA+mWLXa3
         N3vlndpSRMcfm8mGb95NMuAD1p7t0926jrgLgdh29xBAvpWkgkGZvr//lZD9ULEaFWt9
         j+S2eORaCNhRW57eJvtc5QrQquH5aY5xFtEY/5ws0rskYYwaCFW5tjV+VeMsnC9Sta8Z
         4MHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797457215; x=1798062015;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+U12Msx/THSJM08V2D7gGhImCQeXFdCjTn3dd8zppMI=;
        b=uaHToedFwwE6+rHUPucsazJsfh3AUcc4mTlV4khnKObnG4ssGrns3Bg0y7p58vKosT
         AYUWSkIisdw+FOqBhEQ8UlyRpjf3cUDwvBe+sM2gdU3IaSdBAdRguGBkh5/SU/PU7Q3S
         JjES4mI82iL6TphFtcwxzh2ddfB+0UppN6LsTbzB9bERREAmrldqa4+EBLKHxBoUiRWa
         GAny/Ykz2CjwvPNMTrorZg/lHKo3he2MHOawHjysM/FOEmNE+HtAaj1jRcgu1rHU5q1u
         8DkOeeA6TB7ULV6/7dzu+FXtnAeUZd7eFOdmErDgTNbAHVeHp+IRl4r/y5KYstW50pnP
         75CQ==
X-Forwarded-Encrypted: i=1; AL+hErFtpWcjiB1AGW0hHby2bx/OzG3K1WADj27kQQirY55I35ZcJkISxYP/atNxxOPcEaFtGSbjUrPg+7NC@vger.kernel.org
X-Gm-Message-State: AB4q+uHazUXnwLIoOOXulgi1h4wL/wOBFZ4yM0S3vusiZPObKzENmqfh
	+Sx61jR9uU24xRPttF1Kz+AuJ4tYkoB9jJjPka8ZNjIt5TtTcWX/ekS1
X-Gm-Gg: AZFdTZeWWVAK40ieSmg7RRkIeybyHJm3rVZvAn1CdxTyG9BDtFdMyfQuvHKYy56sgHy
	Ul2XRHjLEuBqhqXBr1+Mt5hz+5N8a2E64Dlm6ow3KaFJ8LmmHK2Wl1+vS2/oDs+17gWiZQai3MS
	WCVS10IFtyLB8tiX/xGGZ6A4HlEDruV52C4Mf0tOW5SaSkphBkbY9umYZ4ispq7Hv9fGGiIROov
	9fBgeCbErPs+MlPVWq5xECUomWYT7YYwCIIEMwzsW8VisE6ccwEiUQ/zv9FAxSAXMXrMyeskATZ
	W6Z1XSwKT0YaK1F7FH8v0GXp4mIINt2KbR/QkQwM81ZFULegBjgsWPnD3vrbjKJGl2uNQMAjAMx
	CIdi2WPhBNt5OA/ievfu8qWUgJ5bsP4V7PdqysThSMgVl1wVqhhpAMGuo6DZ0aEuTzGp5zUeEuP
	LkW36V4zGJqx4wGzkLl//urPIVeicE6Z3ZXeHeyx2fljrxy5FdWY9aF/82DnbeoOLKwg1f73rW8
	EFiextMwHWVKt9Of2ML1bU/8NXMyBcDRE34W3JEGm4XXP5YiGaHbY0H/wV27x8O6Fhs4uonLKFi
	3dHqoeS2Kq3O3grFcDODXviLjM+ewiCtIKxtz6bTTdsZsgVW
X-Received: by 2002:a17:907:803:b0:c55:4202:adee with SMTP id a640c23a62f3a-c566e605afamr395999366b.21.1797457214532;
        Wed, 16 Dec 2026 13:40:14 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c567bbf9dbbsm81114966b.3.2026.12.16.13.40.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 13:40:14 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: netdev@vger.kernel.org,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Jie Feng <hjf3108@gmail.com>,
	Rajashekar Hudumula <rajashekar.hudumula@broadcom.com>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <rafal@milecki.pl>,
	Russell King <linux@armlinux.org.uk>,
	bcm-kernel-feedback-list@broadcom.com,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Wadim Mueller <wafgo01@gmail.com>
Subject: [PATCH net-next v5 1/2] dt-bindings: net: Add Broadcom BCMBCA SYSTEMPORT
Date: Wed, 16 Dec 2026 22:40:11 +0100
Message-ID: <20261216214012.273316-2-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216214012.273316-1-wafgo01@gmail.com>
References: <20261216214012.273316-1-wafgo01@gmail.com>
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

Add binding for the SYSTEMPORT Ethernet controller in the BCM47622 SoC
(also used in BCM6755). It uses the same UniMAC as brcm,systemport but
the DMA engine is different, so it is not compatible.

Acked-by: Conor Dooley <conor.dooley@microchip.com>
Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
---
 .../net/brcm,bcm47622-systemport.yaml         | 75 +++++++++++++++++++
 1 file changed, 75 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/net/brcm,bcm47622-systemport.yaml

diff --git a/Documentation/devicetree/bindings/net/brcm,bcm47622-systemport.yaml b/Documentation/devicetree/bindings/net/brcm,bcm47622-systemport.yaml
new file mode 100644
index 000000000000..e42f32445450
--- /dev/null
+++ b/Documentation/devicetree/bindings/net/brcm,bcm47622-systemport.yaml
@@ -0,0 +1,75 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/net/brcm,bcm47622-systemport.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Broadcom BCMBCA SYSTEMPORT Ethernet controller
+
+maintainers:
+  - Wadim Mueller <wafgo01@gmail.com>
+
+description:
+  SYSTEMPORT Ethernet controller in the BCM47622 SoC. BCM6755 is a
+  variant of BCM47622 with the same block and uses the same compatible.
+  Not compatible with brcm,systemport, the DMA engine is different.
+
+allOf:
+  - $ref: ethernet-controller.yaml#
+
+properties:
+  compatible:
+    const: brcm,bcm47622-systemport
+
+  reg:
+    maxItems: 1
+
+  interrupts:
+    description:
+      The block has an internal interrupt router. Software selects which
+      RDMA/TDMA events go to which of the five INTRL2 outputs, so these
+      lines have no fixed function. Only the Wake-on-LAN line is fixed.
+    items:
+      - description: interrupt router output 0
+      - description: interrupt router output 1
+      - description: interrupt router output 2
+      - description: interrupt router output 3
+      - description: interrupt router output 4
+      - description: Wake-on-LAN (magic packet) interrupt
+
+  interrupt-names:
+    items:
+      - const: intrl2-0
+      - const: intrl2-1
+      - const: intrl2-2
+      - const: intrl2-3
+      - const: intrl2-4
+      - const: wol
+
+required:
+  - compatible
+  - reg
+  - interrupts
+  - interrupt-names
+  - phy-mode
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+
+    ethernet@80400000 {
+        compatible = "brcm,bcm47622-systemport";
+        reg = <0x80400000 0x10000>;
+        interrupts = <GIC_SPI 96 IRQ_TYPE_LEVEL_HIGH>,
+                     <GIC_SPI 97 IRQ_TYPE_LEVEL_HIGH>,
+                     <GIC_SPI 98 IRQ_TYPE_LEVEL_HIGH>,
+                     <GIC_SPI 99 IRQ_TYPE_LEVEL_HIGH>,
+                     <GIC_SPI 100 IRQ_TYPE_LEVEL_HIGH>,
+                     <GIC_SPI 101 IRQ_TYPE_LEVEL_HIGH>;
+        interrupt-names = "intrl2-0", "intrl2-1", "intrl2-2", "intrl2-3",
+                          "intrl2-4", "wol";
+        phy-handle = <&phy8>;
+        phy-mode = "internal";
+    };
-- 
2.56.1

