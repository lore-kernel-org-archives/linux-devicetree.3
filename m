Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796803608;
	b=1XY3Yw5RM6Kj+uEfT1ljELDMA5hKHlyJ53A/lK8YPpySiBFCHjCYbyTLZtj31W9F0Ifm
	 y2eZGWl2xX7vC2jd0T/jKHJjyAB1ht7L6nzC35fdT7nDLfC+XtTvDExSbvta8qWl7/74d
	 +w2emOI/nBl40CPiPXIJSajCh0kzTzCobSB60YN3VLMH7/dqnJlfYafA+dzvXqT12zrIQ
	 I0FYntkfvkZuYtucCjk/9oQyzpLU93Zbw5MO1kgPXqNK4q7j3OT/sqvoFd7VDwIniYtG4
	 rqLYu3td1FKEFZ808rS9JFbuM+7CMA7GafMlGWeuKpkY+HJK4Ah+ypprEv+DrFAtEgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796803608;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/o4mvspB8gjLFE5fdkGoyF6GbFS6EgeBtGanDKoQjWI=;
	b=5QkNZIfpsDxeuEetLfQdfSkjLHzjFftC58e8HdmjNtA+kNThlA6W6onBeKtxOqRDEcZN
	 GBkkkwnZ04pCHdL5ZPOip5cSR+D/Cx9QLQYRREZVlv+xFQ4NDVcRHf5sh0vSMDH/4N8JD
	 CmhaHcgQ2N1+RHoF7Kj7hGCphChL5nBqYqi9FKFu+w+BBkHuDJfkvNX3JXtv3yO+uFt6a
	 Q5w2ykaN9vY9eQvuq/UK6ZL++jGMjMXxTOK0+se/Lk+ZQGh4AO8riDcCG9fDeXuxQRp+2
	 SAxi8zIMqbKl0ukrFy0sJ3uDE5gAR/zWlZwKWFZsXwFgL+whGFnc3zNBPACWWRP8/Xw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=slotk4cA;
	arc=none smtp.remote-ip=209.85.208.53
Received: from mail-ed1-f53.google.com (mail-ed1-f53.google.com [209.85.208.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8891F606A688
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 08:06:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8891F606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=slotk4cA
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6bc48670259so790138a12.0
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 00:06:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796803607; x=1797408407; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/o4mvspB8gjLFE5fdkGoyF6GbFS6EgeBtGanDKoQjWI=;
        b=slotk4cA5s55T2D81jAi5zuQxs3hvFD8ZRyuVC6pS+h63E2vad2x5TUBVPnJtfeqao
         KkebDC2iqZB/Q+U9otZk58AjHrxm2bKwN4lYZIolzt+jLXiVx4Fbo+y/EwJTz+KVy7jz
         Ch4JYbvtE8TXy+cY0LXkesIC+G5peH81m57+FpCc5evgcuex0fahFK2FK3PR5LfvLqzs
         aYArkNGAJt0tG77zcdskby9TP3jQ5rxMsxv3LymblvAK5fklfpSxqEYH1ujzTUJrA7NL
         5EaXHv1LVh8jIeYZ/QTk843m7XMzzsyd0s7lWsd3Ki5bhGUYuBK4YxZWwn00vvcGVIKJ
         yokA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796803607; x=1797408407;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/o4mvspB8gjLFE5fdkGoyF6GbFS6EgeBtGanDKoQjWI=;
        b=igXdQ64+Erp77y82lgiLBzRbPcme5rh5enK9osTstmMIAOt1M69Wlq4kG9pYrbUtNl
         5q8g42cXjaY2p0gpVnDwY2PbGUWrSx77/lFyygjUXF9Tm8YxWrefkOmYlH/ab+d9fNAc
         5BxSxvntVKyBx29fuLUa7ewlJfTsusp0VP+wqo3/s3RuJK/6JRsWKbAzsH/5fqjY+uTh
         C3EAEtDc4BsTgO/raDeKvANlfvDUuRVUFoJnRMSmN0RHlSFK2IUS0EyzhIqK5Z/TYQMg
         nsKjp1KeQgynpv+mwPKpzsYhxFld1ckgvaeISwKQ6q06tr7IUONwkmzbPL0yYjq2/rmV
         kBLA==
X-Forwarded-Encrypted: i=1; AL+hErGno9mJP/Fphtxa1xVWbNNB49gNKstM4MhyGxYESdCm8uwGQEBR2BZpoLQ8V+lY1LONnZ6dzu7xYI8Y@vger.kernel.org
X-Gm-Message-State: AB4q+uEK8DaWGJ1nT6bjRGqAEsg62omZSMIwnmZ2yMYLIcl0uB+pf3oY
	qzZs00P5ZyIfO62XePY8Ed0iY6yaYrNjekpab2qLA6szVLro+S+VS6Q3
X-Gm-Gg: AZFdTZep0wndZP2CcPxN0bzC5F1itaRsXLeQ/y/2wCLYR5QotOIKaWYG7HF3BhFKFi1
	9eYVgdpQ0akChhzF32OSe5VATbG0YPzLFSZYB/ej0g+t5+cFOH/lGuvFJ9PLYtCI/yPBTuXhzIH
	5BCjImmuFmQWXunxLmA89muj89hOsxo1ZNRrD5fvB9YOnqBGOy7iyahAV8zknyH0cFBWmX4LapX
	lKeWAks7ib8/s+pkrFBcLahM2m+pfo6GUL0ETLQNxE43jS0Kh1OsiVRXVHDx9Kfxij1n5YgWLNy
	UuEfT6PpcEJ/xGdPpgUD7HGdD7ldxySLUEF7aQ+G9NlOiFxCpd4mtA8QDam1QvH+jyHrFsVTVnJ
	Us2HHC08+rcRCyTZREaYpdPvbHQYbcCVprPTV27jDaT1anutSSRvr8xo4opx3jINEL8IK8Aa1/6
	lvFEUzYgqwlwcYSnoKOIf4JKnew4zJgQ/z7uv7MymiIjAgdUWZAq2p+7zVdaBEV6NlnOFooOaHn
	ci5QhnVAD8sLz6pr1t+J6sX505v1qfspM8L2JOpLjBFdNRH6PxGPNR1e0GgnDpSYW3O1rPMnx83
	Tjrl8gvlZubS0oTA3Y4D/Gno4vTqH0TRDvvbVs0ehy1xPlHq
X-Received: by 2002:aa7:d353:0:b0:6bb:82a:ec5 with SMTP id 4fb4d7f45d1cf-6be65fbf95amr626633a12.40.1796803606840;
        Wed, 09 Dec 2026 00:06:46 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:bfe9:2afd:b7e0:2df])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6be65e250cdsm483842a12.4.2026.12.09.00.06.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 00:06:46 -0800 (PST)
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
Subject: [PATCH net-next v3 1/2] dt-bindings: net: Add Broadcom BCMBCA SYSTEMPORT
Date: Wed,  9 Dec 2026 09:06:41 +0100
Message-ID: <20261209080642.24787-2-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261209080642.24787-1-wafgo01@gmail.com>
References: <20261209080642.24787-1-wafgo01@gmail.com>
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

