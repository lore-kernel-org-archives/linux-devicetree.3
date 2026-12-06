Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796585725;
	b=PgNUcQeXHPPtFMDd1/bwARBsKmqKWctMZbThOVpYazJZkucmjYmB0dBe1DktnNSaF3Ft
	 oGI+ntPWB93UQMnrU/9ia0JNtZUdbPfKwPfs6piac/x1argPbmHfAZUCpjIqMceMvJHb2
	 r7EUfqsfTOuWEHpXrhSGpWJFFMYfC6N9yVj61hQN6QIyZvf0p6Tg9wvtt+0JUAnYFFXUE
	 mNyPq7QOCfHjn3dFknwlajtbkEKB20y25f67IktNqWqz8ZT2Vi0kmtHyjNsxicP31179r
	 m0zjDaixsrGn4HRoebP3LB0DwOpmZCdgypX6ueJoARleiLoMQBrpOHiPSZRg3jo76Bg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796585725;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7Qgfqn0VnSUJ3d9Bom2pJYxMiGPy3dMOuxI4nLfvPwU=;
	b=ipYSmZhHFk8kWY7/zyC2UbRsYsPXIJcmNYKDLKwt/tXcYxWM0zCWbwktWeL6cmXBr1qg
	 3JJ7kbIuJwaqw3JeK7w31XUnzJLeWmkXfRr/WMwL1GiPcRV7spSC6rVvUJ2ixAaemm4TV
	 gW/z2bKGw8DfQUBfO3l+utgwxlQfYwBw3MQwCnWF95tdgFek0NSylSyyNt9wrBVXg4Flk
	 DiGzrrtscVVcw0bAQLD2y2crJJVAjYcuu344k3xufMWdpp4qGO1KqJzf9/gBY6Rk7LaZa
	 iTbljBOPt30ijVDJ4sYoDYiOkbXdmk/dGDjc+FXIHbe/2o+TST80LBPZ87FejHNH9/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l0lEtv0r;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54B59606A687
	for <devicetree@vger.kernel.org>; Sun,  6 Dec 2026 19:35:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54B59606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l0lEtv0r
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bb9d8e8e90so27492755e9.3
        for <devicetree@vger.kernel.org>; Sun, 06 Dec 2026 11:35:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796585723; x=1797190523; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7Qgfqn0VnSUJ3d9Bom2pJYxMiGPy3dMOuxI4nLfvPwU=;
        b=l0lEtv0rGAdifVzA6c8quRY5//aG59A/L1NMICtQQSOxXrG0N3s1fMe8ASox0bgD70
         WhBwNqYnzqzNeVUkBu6UtLlvm+gp6A6KeKm0EXtsRak2i/D/waRHtZFGQWqSzWXX38mo
         3r/MFdv6y8lrAh3s7Wzd9ZFIVmOTXL/wYuzwicUR3orfMegGijL/5zBXjKO6iSxxPFG3
         FdqbQdJM4FSs0WHvREcaCqs53GlhAnJr4bu4EJz86irsN2rGhTLkmH0C0BsLJgz7la/i
         Re5PbXrOezjplt03qT+Qi45lXJQRq10mvmfrCNL53RH6f+zzxIT2D9rmKHj8tk/pnsdR
         McqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796585723; x=1797190523;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7Qgfqn0VnSUJ3d9Bom2pJYxMiGPy3dMOuxI4nLfvPwU=;
        b=pfp0t57kd4m4ZMGPu/ZzVOo3raSg6IJa40r4051ltxUuge5XYyaUVY56gqsqdSZZRx
         CTAp+QvdjFt6/e20DQoHRyMA3ybcf85ltyYMf++gIR61O8gxRr5+MzhLpOFBOLbFe/Fh
         lE/lyQ1OcvbBtHejgmx0fOAuhLQiEOekcn33m22Bcj/cIVzGKGB0jPEcHvayLQ5Sp1Dj
         +uFV//WzbXKjIGWORWkdsJC6ON8l04+0UO1EHc9sh30DJ1apNlW4erRBesixb7Naah1h
         zJzBb5ClOA3q4qv7A72UsyZbOfNi1LAvx6fCOG1FVhTZ3xzzpIIHiwXBHctxpkDIgFQK
         My4A==
X-Forwarded-Encrypted: i=1; AL+hErGVHiAxplOMPNbA9lUUOnvZcFJwvxo51ST24rnCZY1ADXFsh7CHdT6xlupDukZ+bWaK6g8BorTx3ZiW@vger.kernel.org
X-Gm-Message-State: APuU4Z9OQrFBbOoPYU54DIJ8uLWx1h6ONWa+s0mNC1qxiE9OkPw2/+MV
	26925bc67AD3e/tKpPiMICx1hmXtxpQMHZt4XY/i2vmn+jyfp1L12mTXpaJZABoK
X-Gm-Gg: AZFdTZel7Rwdm7yfCR8OBgclWuIX1zVbKwlW7Rc/kT94OI9NEE/BjO0BGiWFGho8LKy
	aq7RYCdzuMEojssxc9hDt75mpu+xDVgwEPr6bUq1U7E/qxXfhTRnCpZ4LULFpBJCfcHB2eBoKDZ
	1gjCOR1CmaNZDF7SnvyukaLHNjxq7TgIuEY7ySxirYhGTsDyxgepjPUs9XbVac06KGG/NAY0/mA
	b6RuD5GypnG7WGIJACiWbjTrevRH+DMmHPmr7Ej9kREPsiqMWq1VBip1o1a/IX6V/fWx6lelpZp
	CKcTzmKMNMFPhEOMZB35v5en23EcwLTYnDor2kaTh6MSMTOoOPoVKRpyy+QpZOlENBkSqd69lZy
	3l9cuM2l4//5j0kBx3oq+94HS/w9nLqgatvlvSBHzO7wMv2iqOiWCFG2XfFbwRrkVdlEcjwQPLY
	UopXfLcCJO4td9UWMR6eM8AT2f5MtmQuHDHrirNIhGhVcLHGUN92tKrVCvPRgeMgL5RTK0UB+AJ
	f4ll1oGngt4auiNw4FxDS+eY4uCUKSgLtRUxGgg3arldORnQuKYjJj9RSRXzZjdyYkizSYNbd7u
	SKKIWOh5vnzQOEzxtxBLqaTawdE=
X-Received: by 2002:a05:600c:4514:b0:4bb:7571:5743 with SMTP id 5b1f17b1804b1-4bbeb8bf3a0mr174586715e9.27.1796585722463;
        Sun, 06 Dec 2026 11:35:22 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:a7a0:969:aa02:c198:7d11])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00dafdfsm316894295e9.12.2026.12.06.11.35.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 11:35:22 -0800 (PST)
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
Subject: [PATCH net-next v2 1/2] dt-bindings: net: Add Broadcom BCMBCA SYSTEMPORT
Date: Sun,  6 Dec 2026 20:35:15 +0100
Message-ID: <20261206193516.136771-2-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261206193516.136771-1-wafgo01@gmail.com>
References: <20261206193516.136771-1-wafgo01@gmail.com>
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

Add binding for the SYSTEMPORT Ethernet controller in BCM47622 family
SoCs. It uses the same UniMAC as brcm,systemport but the DMA engine is
different, so it is not compatible.

Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
---
 .../net/brcm,bcm47622-systemport.yaml         | 81 +++++++++++++++++++
 1 file changed, 81 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/net/brcm,bcm47622-systemport.yaml

diff --git a/Documentation/devicetree/bindings/net/brcm,bcm47622-systemport.yaml b/Documentation/devicetree/bindings/net/brcm,bcm47622-systemport.yaml
new file mode 100644
index 000000000000..ab489ec1a6ef
--- /dev/null
+++ b/Documentation/devicetree/bindings/net/brcm,bcm47622-systemport.yaml
@@ -0,0 +1,81 @@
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
+  SYSTEMPORT Ethernet controller in BCM47622 family SoCs (e.g. BCM6755).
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
+    minItems: 2
+    items:
+      - description: INTRL2_0 interrupt controller output
+      - description: INTRL2_1 interrupt controller output
+      - description: INTRL2_2 interrupt controller output
+      - description: INTRL2_3 interrupt controller output
+      - description: INTRL2_4 interrupt controller output
+      - description: Wake-on-LAN (MPD) interrupt
+
+  interrupt-names:
+    minItems: 2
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
+
+    mdio {
+        #address-cells = <1>;
+        #size-cells = <0>;
+
+        phy8: ethernet-phy@8 {
+            reg = <8>;
+        };
+    };
-- 
2.56.1

