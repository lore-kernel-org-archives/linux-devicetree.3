Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796951274;
	b=nUeo6dp8knMc45uWMm7jcZERXaNyvMJlJlL3dfxEoa0oC0m/Hu1zd3rEdFxrWP0hjloG
	 atg41EMv9Fr6qwX+lqVHyIPNEINS3/rTngY1YpqoxyOBTkqecOk8LimXuY9xh5W1qc+nD
	 GlOEwqE4RKnY7kUmzJHYiN5Waxpe72c15awQ/RA4brQlH2i33yjrdz1IVuK1E784tvAXL
	 wsm6Abgqf2HRDZ73II5iIzVhTl6v+NzL571AwmicbHa/2l26gBvgpSfFeTHCV4ua+9gP9
	 y3HRV8Zyf6zi5JOyBbUb4XQvyTtRkN9dCXOOj0whiffwzxB5KTbAFX9D5JPRnRgzEBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796951274;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=dCHUPYLJN1+pApv0wak+OCccmrLGQelBLXfMtc/AAEk=;
	b=5rLs0zTrpEIsMNd9YbJUqy/gualo0XTGXV7BPc5aHfkw83hve/c1ho010/oOwpimR03b
	 DNUUh1AqX+SBW8pB7xpHBkMRqclXP1tHmLoIb4PX6QnLENn3ruc6jzHWs0FOqu60EidSk
	 da/cDrDB9o85OnY5FHCJAoc84+hRWMGfFqbWJc+ohJvk7U7IhGTTzubBQi7KZ29WrqWhJ
	 WXIqhXHQBjg6xunaJAPFPiPdePLdOSJs/bDb9n6XJbHZMTdjyFzbIjUTr1TJEoVv7UVGd
	 FBhT+6Dq6O5M8iWUs0bLX7oHj6EdICpmdGEI6iClV/xSQ27ETLEo8cvvVggIeGGKi5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=telaak.dev;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.182
Received: from mail-yw1-f182.google.com (mail-yw1-f182.google.com [209.85.128.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C6CE606A336
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 01:07:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C6CE606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=telaak.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-yw1-f182.google.com with SMTP id 00721157ae682-8b4fb5d96b3so1835057b3.1
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 17:07:53 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796951273; x=1797556073;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dCHUPYLJN1+pApv0wak+OCccmrLGQelBLXfMtc/AAEk=;
        b=DOY8PL72WHfbesptXALF9nGunsPQ3vOA9+f4pvRuYlJ8KG0/evN0P1eXO6xUFpmAxG
         X+W7Lbi+WPtxRlh3g4rw0o73Gwi00O1fSo+QTJsdbXtdI9QTo3qpxZ4Mf/6ZL/Kvoj07
         SpjAVQ/1XcC4MNMU6pkoJ9bwKOVe3mci1P+xfhyXJhpXYS9g1nIeGtIBR26e2lhpUcUl
         j3TCIwo9jIK/Jl38EdugH4DYqlsBZ0gcaUuqVKv1i7e7XtADjqgRR43LtV0Hb8mc8/gQ
         dlUYkzIcr3bMjG3jE6dBRmE7sj6iuIlf+OxVvvlslY69FcOviTxR5pxzT1F7v2KWYkHR
         6Niw==
X-Forwarded-Encrypted: i=1; AL+hErGMHTJvBCT8cKKwFGnZ4chTWb8+7S+yU0Vo2XRSPuWitM4ccdPZQiluVu8kHus7J5/1UZoExrpEjl6m@vger.kernel.org
X-Gm-Message-State: APuU4Z+AOZP+Bt6n4vJWg1O5HCtGHnZjUwRWnE0XvYExVjOM5H3zOIbp
	3TymllVFkmMzBJFRYlQzAuVNZoBffqH4rE+VpNS+LhtJlq+KOnthIBQs
X-Gm-Gg: AZFdTZel2SE/clAajfza5bc+pgeiIdqaO1KpimBafV0uM5h2uLU2/jrUD8jTTKbMfvL
	sep+hdVQiWrMcdopyoLiAyepZV80d84icIkxLmvic/W1FI+nJA36AA/+6HcKYOG7HvBOeAT+yjL
	FRzgOq1bbdfg6NuFQrMbHV8d78XZq2P+H/kgd3wqKzJqQCd6gvTCCRLjHxh6BEVxLnWAhKYkwM/
	EwY6ZLli8fD32GJd7uvqp69f6KROr7dy9kEAmlyRZ18NbZGBAmRHWEm/77VUwLCbASVSvcJtMXJ
	NBVauehKX4CXwG0VGrdqVAUzc4/MfqlRLOjeVGIZjiRlalTQNR5x3pKlzveNexsbQyXhpby8GbC
	WhJpwSdx6Ogl2ggH7wSNBVRXEP68H/50iPCYaGI1B12cLdqA/JLAE4iOA0MUvX8cTlboj+ExcSu
	xY5okk+S88L1BKzId4wNrStQ39oAZt4obuSE6aHYmiV6P9O/C8ZkNJKpQ/0S7O8x3rg2mAL+dRN
	/JsidqwV1LwVLneGO8EDdmTcx8tWCq7/QvlRlqjv0Q7bXVGucQStU8d0WddrGTsk+a3A0rbExDR
	k6MPnmGQjyorrsEKUmjVLawtA4/0gV6nVndAMx3k/j8Bh9xHOF851Vl/xy7CK0nV+2MHqbjKeVe
	v2k9Cn2iv5G5CSuUGu8bgcV/XVBjvDmqeSgQUW1RSw5I9A2+7DQ7aJ1GJMbb+dQCn3rtmBmY/05
	73jySQXR8K86JroJcNwwMbBqIr
X-Received: by 2002:a05:690c:7103:b0:8b7:5558:1aa5 with SMTP id 00721157ae682-8b7626ad3e0mr494787b3.17.1796951272989;
        Thu, 10 Dec 2026 17:07:52 -0800 (PST)
Received: from 1.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.ip6.arpa ([71.68.170.161])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b75ea60483sm3904717b3.6.2026.12.10.17.07.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 17:07:52 -0800 (PST)
From: Joseph Telaak <joseph@telaak.dev>
Date: Thu, 10 Dec 2026 20:07:47 -0500
Subject: [PATCH iwl-next v4 1/4] dt-bindings: net: add the Intel CE4100 GbE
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
Message-Id: <20261210-e1000-phylink-v4-1-849aa0a0bf52@telaak.dev>
References: <20261210-e1000-phylink-v4-0-849aa0a0bf52@telaak.dev>
In-Reply-To: <20261210-e1000-phylink-v4-0-849aa0a0bf52@telaak.dev>
To: Tony Nguyen <anthony.l.nguyen@intel.com>, 
 Przemek Kitszel <przemyslaw.kitszel@intel.com>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Russell King <linux@armlinux.org.uk>
Cc: intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Maxime Chevallier <maxime.chevallier@bootlin.com>, 
 Conor Dooley <conor.dooley@microchip.com>, 
 Aleksandr Loktionov <aleksandr.loktionov@intel.com>, 
 Joseph Telaak <joseph@telaak.dev>
X-Mailer: b4 0.16.0

The Gigabit Ethernet MAC of the Intel CE4100 family (CE4100, CE4200,
CE5300) is a PCI function, 8086:2e6e, driven by e1000. It has an RGMII
interface, which can also run as RMII, and its own MDIO controller.
Boards put a PHY on that bus or wire the MAC straight to a switch port,
which the device tree describes on the PCI device's node with phy-mode
and a phy-handle or a fixed-link. An mdio child node describes the MAC's
MDIO bus. Document the node so those properties have a schema.

The existing falconfalls CE4100 tree lists the full PCI bus binding set
in compatible ("pci8086,2e6e.2", "pci8086,2e6e", "pciclass020000",
"pciclass0200"); only the vendor/device form is documented here, and its
IOAPIC interrupts do not fit the INTx pin pci-device.yaml allows either.

Acked-by: Conor Dooley <conor.dooley@microchip.com>
Reviewed-by: Aleksandr Loktionov <aleksandr.loktionov@intel.com>
Signed-off-by: Joseph Telaak <joseph@telaak.dev>
---
 .../devicetree/bindings/net/intel,ce4100-gbe.yaml  | 90 ++++++++++++++++++++++
 MAINTAINERS                                        |  1 +
 2 files changed, 91 insertions(+)

diff --git a/Documentation/devicetree/bindings/net/intel,ce4100-gbe.yaml b/Documentation/devicetree/bindings/net/intel,ce4100-gbe.yaml
new file mode 100644
index 000000000000..d7a7a4d0f8d0
--- /dev/null
+++ b/Documentation/devicetree/bindings/net/intel,ce4100-gbe.yaml
@@ -0,0 +1,90 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/net/intel,ce4100-gbe.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Intel CE4100 family Gigabit Ethernet MAC
+
+maintainers:
+  - Joseph Telaak <joseph@telaak.dev>
+
+description:
+  The Gigabit Ethernet MAC built into the Intel CE4100 family of media SoCs
+  (CE4100, CE4200, CE5300), a PCI function on the SoC's internal bus. It has
+  an RGMII interface, which can also run as RMII, and its own MDIO
+  controller. A board either puts a PHY on that MDIO bus or wires the MAC
+  straight to a switch port.
+
+allOf:
+  - $ref: /schemas/pci/pci-device.yaml#
+  - $ref: ethernet-controller.yaml#
+
+properties:
+  compatible:
+    const: pci8086,2e6e
+
+  reg:
+    maxItems: 1
+
+  phy-mode:
+    enum:
+      - rgmii
+      - rgmii-id
+      - rgmii-rxid
+      - rgmii-txid
+      - rmii
+
+  mdio:
+    $ref: mdio.yaml#
+    unevaluatedProperties: false
+
+required:
+  - compatible
+  - reg
+
+dependencies:
+  fixed-link: [ phy-mode ]
+  phy-handle: [ phy-mode ]
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    pci {
+        #address-cells = <3>;
+        #size-cells = <2>;
+
+        ethernet@c,0 {
+            compatible = "pci8086,2e6e";
+            reg = <0x6000 0 0 0 0>;
+            phy-mode = "rgmii-id";
+            phy-handle = <&phy1>;
+
+            mdio {
+                #address-cells = <1>;
+                #size-cells = <0>;
+
+                phy1: ethernet-phy@1 {
+                    reg = <1>;
+                };
+            };
+        };
+    };
+  - |
+    pci {
+        #address-cells = <3>;
+        #size-cells = <2>;
+
+        ethernet@c,0 {
+            compatible = "pci8086,2e6e";
+            reg = <0x6000 0 0 0 0>;
+            /* MAC to MAC: the switch port adds the RGMII delays */
+            phy-mode = "rgmii";
+
+            fixed-link {
+                speed = <1000>;
+                full-duplex;
+            };
+        };
+    };
diff --git a/MAINTAINERS b/MAINTAINERS
index 70be821a1bb3..a4994ccd072a 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -13425,6 +13425,7 @@ W:	https://www.intel.com/content/www/us/en/support.html
 Q:	https://patchwork.ozlabs.org/project/intel-wired-lan/list/
 T:	git git://git.kernel.org/pub/scm/linux/kernel/git/tnguy/net-queue.git
 T:	git git://git.kernel.org/pub/scm/linux/kernel/git/tnguy/next-queue.git
+F:	Documentation/devicetree/bindings/net/intel,ce4100-gbe.yaml
 F:	Documentation/networking/device_drivers/ethernet/intel/
 F:	drivers/net/ethernet/intel/
 F:	drivers/net/ethernet/intel/*/

-- 
Git-155)

