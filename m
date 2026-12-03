Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796278435;
	b=iKH9n/SZeJGItbTDVCyIxkd8MSs6dCRizS+d2z7SgzDms+6D1lshMmc7g/TyT8Th3/tg
	 jIl/1Tl7x8g+9tVht+obCADSVtT6WjP8aM26tHFtlXPbuYJDeSRIA6H64V5/XNLs1ydNX
	 9QZPFy+UJ6XGgsZ+k/n3x0nYh2Z8vz/EMhjBVzpQ45TkvEUYWn7k/nY2Mi3vt9P0mq7Hr
	 gDoIbL/GY5TDcJj4LbN2QNwVODLwOYmZ3mMaaFRgoVVN82CwYIhZ+gYwStErkjij7JAzR
	 qJSPLdbQCzTSb4RP3/hbIb0IljUuoGgjy3/lzEt3BEV1Di3ARnoV3Ui/nzzgTVmXNCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796278435;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=ygYTH2wMXJCFteNK2MDiELZLL3jXB3zxR0OsifalOWk=;
	b=Lb8anobs1yPcvn+SmBgI33yQYBvDY04gC1lNn206Wt3h7+GH0DAtxFqxB61UCPD28aEF
	 DzFR/23X29o6TnrcMKLkgiOmzdHWM2cBLzQSgqj5aOq8PcQ+PGR3EgSmZw3EYzojqxxvL
	 JoM0Xcnv2iPBmlduejqkbN6jApx0s0aPYrygSWrCNePuUpyP9AvTM1MX/Kr7eIzN/vJVb
	 3gpSY35eYldcv03anny+wZLnEGJ4MT9xWg0BKn+ufgfg468gNFPqdH2JU39tjOHQIUBXs
	 Byp6P9bqOEpwQxa4vZ8OWVBL2wNoDf2gjMOhCra3QNcYGA2B2pyu7k3Hu1wxCR0/YDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=telaak.dev;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.222.174
Received: from mail-qk1-f174.google.com (mail-qk1-f174.google.com [209.85.222.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E38F1606A33D
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 06:13:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E38F1606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=telaak.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-qk1-f174.google.com with SMTP id af79cd13be357-949680e6d83so1289651085a.3
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 22:13:54 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796278434; x=1796883234;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ygYTH2wMXJCFteNK2MDiELZLL3jXB3zxR0OsifalOWk=;
        b=YnQ3gl+gmCHQ6FChFsExCk2xFHU9BRahqXcxEwYhyrkjP9sfvAwcjPA+NIGZYZ9rzk
         alF3bp0gOyFcrv3XdChm9je8DT/FgnWYoSU2gZK3DO6QAu4ahWu+sJ3NT/3aZf5Qr4vR
         iKN//316mK16yGEH/0mzgkous/SqjEM0yZyiQ2UF74P8msp1Tzh9KyJyczS9Xc5I4OVK
         pZsHmcWOAWCBeThAPhIX/S7NiSOL9sOGU36EnaM27fD46lKgTmRELSfK3QNVWRQJHUDG
         qrrO7T+wAsESj6u/7wb9ZswSKnPi2tDPfRiG9tntGHcnQ/K5N/AJhppUkUCokUP3o1uG
         zApA==
X-Forwarded-Encrypted: i=1; AL+hErEHu9xz74y5lxaCwxMfwePCIHkXEyq6wtraxUssFpEnlgN/3sf7Q+M+1juEynMr/NVW7kGgGIUbYaSj@vger.kernel.org
X-Gm-Message-State: APuU4Z9xginuWjHf257jsvJN0tsW3abwJmNYNE8kL3FaldERw6z7rbki
	3mVBtOtpZL1pH+HjY3sge/vKQv+8VHJy8N1lbcDiSbsqIqcZgo82xUMB
X-Gm-Gg: AZFdTZfAwhqnerQL2s0rOiSufVzh5I99mH1ELm2bqn3kKB2bb15B6HzzDCnt2ZIG/VH
	Hlsrekz2ThFnLYjykHyCPHvdvxE5AFLnrd4itqZZWHYXFYaEX9kBWt5zleZ7aBFCO5zeMd6NMWi
	MI2F6UFxOH83L1zkQfCuk76/EVYLsj9V3lRSQzS1j7PmoZNlo8sQURYE985huMHbNJ2MWaccF31
	J1R7jEKGDz9ztkbbVFpEQo5++zLFVduN5b4EstinE2nqyBLJLmj3pRc0pX2bJ/hq1wic6KlDJQ+
	sKDVcF6pXZJ3bguedX9kHR/MRdpdDpjyJ7hi12ZAbh2KuuQBNHK3/P3mCIn+6lNl5H4YFJRdmf9
	++RcnRdjInq00SkROPbqgVUvT+Tdi2ETsKQ2NIjRBUq2ESPno/IbTwz7XykXIQvH/3KjK7Zoor8
	iULFdeG3wdKtYL/GJ/CDq3rFA9kOnr4VpscouwIj2qgjw6n0A82+p71BMUx9a9JTZwu8r25WvqF
	dPYmqDIHeNNk9PTxdag/M7eMmTFs+U6ZlL0o/jtGarw0tBYeFT4MBaXMFNSMOms6yFhPeC4W0FK
	W8Vc9NHYDxZ8Uk+WBmuFFRerxoylzR/aJk1PfvYV3eyHxam4MwhWOmrqoKyKeLsSAhL+J4emQ0l
	VFIUfeyDzP6KE2sB6oRYsK35oFWxhRolvPGXmseMXUWjtepBEkf6G5CgvhrnPcVvOnoewYLejtv
	ihG/IKRGfvFXBjfmejJjlA4A78
X-Received: by 2002:a05:620a:468d:b0:93e:d051:8f19 with SMTP id af79cd13be357-949ba9b3950mr7693112285a.40.1796278434028;
        Wed, 02 Dec 2026 22:13:54 -0800 (PST)
Received: from 1.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.ip6.arpa ([71.68.170.161])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-949ca98d9d6sm3077137885a.18.2026.12.02.22.13.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 22:13:53 -0800 (PST)
From: Joseph Telaak <joseph@telaak.dev>
Date: Thu, 03 Dec 2026 01:13:47 -0500
Subject: [PATCH iwl-next v2 1/4] dt-bindings: net: add the Intel CE4100 GbE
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
Message-Id: <20261203-e1000-phylink-v2-1-0a8f80515363@telaak.dev>
References: <20261203-e1000-phylink-v2-0-0a8f80515363@telaak.dev>
In-Reply-To: <20261203-e1000-phylink-v2-0-0a8f80515363@telaak.dev>
To: Tony Nguyen <anthony.l.nguyen@intel.com>, 
 Przemek Kitszel <przemyslaw.kitszel@intel.com>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Russell King <linux@armlinux.org.uk>
Cc: intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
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
 .../devicetree/bindings/net/intel,ce4100-gbe.yaml  | 92 ++++++++++++++++++++++
 MAINTAINERS                                        |  1 +
 2 files changed, 93 insertions(+)

diff --git a/Documentation/devicetree/bindings/net/intel,ce4100-gbe.yaml b/Documentation/devicetree/bindings/net/intel,ce4100-gbe.yaml
new file mode 100644
index 000000000000..afaab28e4292
--- /dev/null
+++ b/Documentation/devicetree/bindings/net/intel,ce4100-gbe.yaml
@@ -0,0 +1,92 @@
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
+  managed: false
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
index 9336fa93ce38..5573e4204746 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -13424,6 +13424,7 @@ W:	https://www.intel.com/content/www/us/en/support.html
 Q:	https://patchwork.ozlabs.org/project/intel-wired-lan/list/
 T:	git git://git.kernel.org/pub/scm/linux/kernel/git/tnguy/net-queue.git
 T:	git git://git.kernel.org/pub/scm/linux/kernel/git/tnguy/next-queue.git
+F:	Documentation/devicetree/bindings/net/intel,ce4100-gbe.yaml
 F:	Documentation/networking/device_drivers/ethernet/intel/
 F:	drivers/net/ethernet/intel/
 F:	drivers/net/ethernet/intel/*/

-- 
Git-155)

