Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797405748;
	b=G83EqjPscbRguRBFn4/CI8R5/HTjEp3vKKUPApObl7JoP/fevq4Z8E4/wI1fLDZlm4O8
	 n5jNEclAXhk/N4dqoRO67yGMPSjdQS/QKDC+n3QcPR8wi0peeuc8JJolb4JXQvhpV7pJi
	 1jUux3hWZrTEQUHHXs/A/7h1TOldb84Ph+hbgimWo2+RPcfN23GGOdzM+sp+UeOG0etU3
	 s3P4YRSad82BhsOlIoVVQrQWzsJtoGMj8A4th5OHpbRbXyMagFhAuDILQNPpoE8K4q5TZ
	 6jcqlDLyXPE3mEB4Jy72cBfY+OrU25PHh/uEJdw2FcIxgrPgNNBsUN5ATpthZ8orH/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797405748;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=zhq9cfm3P/15vtAd/ZjDO8vosvLdo/xGcUhHbjHnvjI=;
	b=EEvRO40K7oMxvP/AhSSqgZih3MKa/UB40XCSi1s0hSw8P0f0cUDYYRH2qbVSs4N6G/gk
	 Ybnq4E7zZF5i4DO4pjXP33cxWmLmoFTYqOJRNXEYNwaTxxL/bfW+tIKPDE3F2NSWddmha
	 D9imV4bodx8P+dzSUa4tEqcew8Mcsh312DHgTb+AGCBhOuuzwptMQIlwNVYcRE0Z5VWqX
	 59lZjrQUrvFa3aaRhQiIDaujjjByKBgoZ97cutX8iPOobecIugHrf66WUbxt71hs45QeG
	 eu20bfO02zlBub22g5losz9qJTKJ/qwf2vr3bbXUtk8Uhz9lObX4wz2urixzrZ/RmFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=telaak.dev;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.160.174
Received: from mail-qt1-f174.google.com (mail-qt1-f174.google.com [209.85.160.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DADFF606A338
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 07:22:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DADFF606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=telaak.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-qt1-f174.google.com with SMTP id d75a77b69052e-55fd7f75ff2so17545511cf.2
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 23:22:27 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797405747; x=1798010547;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zhq9cfm3P/15vtAd/ZjDO8vosvLdo/xGcUhHbjHnvjI=;
        b=hLJ/wdkNf8ymN2diDipooSifrm/X+lajS+Cf0cAng8X3Mz4RqXQlNup5PpRReQlRtT
         57SAMlgzILP6XIFoNpYvu3gp8IXsWx87vO01Qp47g1jCdlOmOW9aYXOQvdgjCt3eZoy3
         AN44o6ED3C7mxtuTnIOi495nDxV246lW8/8DlUdifRutfQfRCiF8qHIbxCHST9pvdv75
         2letDVss1se/QFnVUnEGWilIKkKor2MhpsYpk/oi90b6sEidBogtkpHwqEWCuWqx4LhE
         /AWJh7qcAOxT5AA0qTCiCSllJX5MsnJhQ98D/cLr6VMsdzs/N//7KZzsM6Cfe34wt1ly
         oRFw==
X-Forwarded-Encrypted: i=1; AL+hErG5Z5/zpYq/hT6iyQ8AI3Vb6kVlM96tk8Q1Y/ERDAGbAE01q51A78nUkZUs+5tPat3mUX2ipYroV9k5@vger.kernel.org
X-Gm-Message-State: AB4q+uGbGUV5Sw1yMP3rfaru9IbbktDaMGBR/b9rKxbqSevAdTPSG8c/
	NBkuGNXOgrWM7AyZO3qfMSEQ24QMObM8wrLmeHPNR0/LvsDrI4L0Ceax
X-Gm-Gg: AZFdTZf4aGCdwf2cuKPJOkuzro+6OMoStBy+pWYIayYoFhH1GHEM3kjFTGd2bOLMahq
	U/aolMrYS5ahHsHagkvReLgnqpcv43q8nTGoVEXAKed3FeUj8WW7T57XNz/qaf3EjKzZUr0b3X+
	eGHPRFac7XfU720EuU1frFEScC3rv1hwIm8LZQRDeLealazgBQi11PrNirtRSDnlKh5UDvzzpjp
	D/8JaUz6saZ+MpISJ5efgb6zMcqVhvqAK8zWOz4zSXs5BGbAGrgFrk6ujOsHflhlhfqf57KfIig
	oXz51D6eZhCQ/3T255J2sofMmzQXQ6XUkCLU6sayy2ua76SwXWPFe8fKaLX+Mj0DSBwsxtgpLTy
	PtIXln0K88xj29VoEalYzbB4UNqjqO9rj9tREf5IYKFt/Zo/sKUosSCZJUQWzncrLgLrS2JpVgo
	3VmnWgnWrPGUO35fXcnWTUM7vfljVluT4STCT9YxglGHvKzcY5DCYDB5MR531hqcD7RlO23Ud7H
	qZzgqFEQ0SiEyLdrXTn86+2VrMxC0MoD3k5OCh07GOJ03PFT3R0tec4Hox7SW0iQRBdVjhYX+54
	fYfiNYW818MOEdYr/MeCLQACxvTkBqDuOGL90YUZAb89eBF4yMem6yvjKOFDj7ngRgarZYNQ2Ze
	S1He5rN3OJdi18jvpWi9uXSSVVxNiGAad5IS4mzR8LtHETFLgNCR7U2eEX043NuyDA9Q8RsWzGn
	ASEQHo4G5foxAkVbJkS51n5TFgbLw2eekXYRPQYanEVMB5fQ==
X-Received: by 2002:a05:622a:2292:b0:55d:846f:ca79 with SMTP id d75a77b69052e-5604000883dmr20044731cf.55.1797405746781;
        Tue, 15 Dec 2026 23:22:26 -0800 (PST)
Received: from 1.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.ip6.arpa ([71.68.170.161])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9243581e516sm12852896d6.27.2026.12.15.23.22.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 23:22:26 -0800 (PST)
From: Joseph Telaak <joseph@telaak.dev>
Date: Wed, 16 Dec 2026 02:22:21 -0500
Subject: [PATCH iwl-next v5 1/4] dt-bindings: net: add the Intel CE4100 GbE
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
Message-Id: <20261216-e1000-phylink-v5-1-61d881e9e2c7@telaak.dev>
References: <20261216-e1000-phylink-v5-0-61d881e9e2c7@telaak.dev>
In-Reply-To: <20261216-e1000-phylink-v5-0-61d881e9e2c7@telaak.dev>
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
index 0000000000000..d7a7a4d0f8d0a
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
index 0675dbf094ac6..30b6f4dd2f2a0 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -13427,6 +13427,7 @@ W:	https://www.intel.com/content/www/us/en/support.html
 Q:	https://patchwork.ozlabs.org/project/intel-wired-lan/list/
 T:	git git://git.kernel.org/pub/scm/linux/kernel/git/tnguy/net-queue.git
 T:	git git://git.kernel.org/pub/scm/linux/kernel/git/tnguy/next-queue.git
+F:	Documentation/devicetree/bindings/net/intel,ce4100-gbe.yaml
 F:	Documentation/networking/device_drivers/ethernet/intel/
 F:	drivers/net/ethernet/intel/
 F:	drivers/net/ethernet/intel/*/

-- 
Git-155)

