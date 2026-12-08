Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796689412;
	b=FV8uaYFBfVbKeDF5WlYacDZ8dG/sLvaFUCrQwq8sQCv8JNuSAwsxgET68uEuhS8tfuYZ
	 RwLsq36IFUr+JagFjWW/5TjkOlgCVWOPjtQ3OWM4zbmTArosi2If/qOErPRo/s6Gf4bqS
	 kouijnL4t4ti2QrIcvR906PRfEL1VOJWGbcd5ilOWH9KV1n/nbHhgTcuE2D9l8vbWrd3H
	 IwjSKwYs1I+Lx1FWoP1sVZJw+K4cTLs2KTUi3eqh4dp4kqGiVN7RKVc24zIZKlQqYHuul
	 762zMKcxWaXmVVdz1P0+jl+yf02maO4as+StIQkEnUOwg+HVEAXoBrJjpbTKMkFwtKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796689412;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=MJjUiP1QJk6mO4CwfSsdi/aDmU3M9qepeiSvjnKKhBk=;
	b=benY9e7Sj0d9R0OjfqMDv1J+EFBJ++4CpTFZtrJZtfbEnFn71aJQZgWmMrdpTr+6I1hy
	 pMDKFaRb6T9otCR2H7K0X0kUrdr+/Q4RzMIfX6nSvrNsDy0RXwn8Jj05ojlNz2EMABpDz
	 w1s8lrREShKbm8/NSxQ23d8rX31w2pyD9qIFcxPb8PmITg3jGTuVATN4xrXD2aFa3M9Ba
	 e2MzkYdLtXzNUyIbnucUYgLedLUaHlALp5bebh0f43O6UMu8wB5bhwZ5HCCKG0w+eLGpc
	 tuK+ba1dHtN6Hm1Cr3HAQE2t++eAUCNX5hibyqp/fE8hAhj679h2jyjM4Vu4n+obEBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=telaak.dev;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.222.170
Received: from mail-qk1-f170.google.com (mail-qk1-f170.google.com [209.85.222.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A40A4606A688
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 00:23:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A40A4606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=telaak.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-qk1-f170.google.com with SMTP id af79cd13be357-94a7abed56aso427363585a.2
        for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 16:23:31 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796689410; x=1797294210;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MJjUiP1QJk6mO4CwfSsdi/aDmU3M9qepeiSvjnKKhBk=;
        b=MVXzRcPjHGuBTm90erXrbgyLgp+p73lfhKQKHfuamWH4X22NvhazKqtXUJucK9/QGG
         KYW32WE3egH7zKrdMHT/OYUitdiBq9wtnKMs8w93r41SjNLbpVEIF8CDc0LsOVq5NdtE
         LeAJO3Xu5j7AzNZ/qjCoBSKsQITZ4eilUkESVyio/kkAKqRZQvVktYMcTyyqeA67bUaU
         1i8DjHsf7ql0CQqEt+3ihLH4UiLLEMTPxL7TJuZabEKjKj10sdFhSHuQH3a4o1Vrg5wO
         5qOxlyzHrn/tpRrV2r863+909rUqDHa16b81fHCKzZ+gRU+MDkjKca+6ckVKh7DuMyIN
         oxKA==
X-Forwarded-Encrypted: i=1; AL+hErHdBbXF7Ve+f/Cdrtb4a0y018qZAJuZ5q8GCKXeOEKV1dnBd7hPqNXgKbIL+9UcXjSsjbBf7CCOCYzv@vger.kernel.org
X-Gm-Message-State: APuU4Z8Dt98xrkCyqQ0zkx+1T8cC+Cu55Cv9ZJyq8+nRXNpRfBP0fTMy
	GbRwWdkMZ+3BUrPdanLfmj6UqtWzsgAn6h7/AiRHQS3gHssXI/9MZcNy
X-Gm-Gg: AZFdTZc1Ro4d7vips84SYwozMn636jcaeO7VtlzgvmMhY5FY6PeB55TECQRfPvtkUVx
	ron2qXSdShY5ct+gPO6P7amXIG2eZIhqB4kzvtcoq91c0GLStBLKl064V6swI8WIJ2PlhuE6jtn
	xTF+zQxGUoEJyAkePPD1L6kKafjMLWllOaEiCWD23AUT6TGTIF/F8u+NQOrN68zIMTcgOB2bKFY
	0LPWeyrKdeDJ/8U/9PCQTr0Mp78LDu6Gtkl14zqxUw/RMZQit73xW4UavKZgx2HZ8/MDIAbis69
	zXGQspyD9/4Jpi0YD6U42ichx4VJoZLlk2fpBc5kFXQl77L5tZTno3amHjtIq43KpmdW08h+4lY
	wsYjx0HblvVUA65qzMPLTnHM23eFRqGNEIc5vZYQYPPNdAJPd8e+ydxToH/G+rUqdfrvmgeJqEm
	Wekd8ZPAN2RZ3vE9Bk0XXPl1Q+bwvkLF68m8HA89sf4GmNV3S7CzLJ2XZAUsjVT1X3RsX/ToKrL
	RbtvGKLm3Ivfemzg8Y55PqPTgnJGVa0+CTPpYa2d+xHpjdi6wPmpBeuAXEFVcZOUaHE8E12a0Bf
	sKl+J5CsYH5IO3sjrNGoHBkKOzabz60n6J5E9k+YZ5egt2lWJY4VLAkkCDbUYYfOwX06Bm5W2Eo
	wr4dcQMVmr/scPKFxVkWFh6FNP1oxm6bM7nXuYQYApLLZku1RBXEvQLcSi2VW8+8vDm3Tr5bfzW
	TfNO/hJX8Ak6zIh/pKVG+tcG8opBh6H5Pia4r97RFQ/exr
X-Received: by 2002:a05:620a:7083:b0:936:ab1f:6aa4 with SMTP id af79cd13be357-94a826b7a0cmr1742888585a.1.1796689410490;
        Mon, 07 Dec 2026 16:23:30 -0800 (PST)
Received: from 1.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.ip6.arpa ([71.68.170.161])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f4b93efsm1046287685a.20.2026.12.07.16.23.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 16:23:30 -0800 (PST)
From: Joseph Telaak <joseph@telaak.dev>
Date: Mon, 07 Dec 2026 19:23:20 -0500
Subject: [PATCH iwl-next v3 1/4] dt-bindings: net: add the Intel CE4100 GbE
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
Message-Id: <20261207-e1000-phylink-v3-1-c9976c2047b7@telaak.dev>
References: <20261207-e1000-phylink-v3-0-c9976c2047b7@telaak.dev>
In-Reply-To: <20261207-e1000-phylink-v3-0-c9976c2047b7@telaak.dev>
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
index bfa5a7248973..4bb2bfb1cf30 100644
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

