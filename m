Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796109689;
	b=1JDmz96UMgqflU6hmpauFvQ10dK3v0vWzmDiaBtEd1BPefttZDaVuSQYtPTZV3OKLTjg
	 uV5niAJp33Ftude931tiWqZl8F3F8q/VAB3Bzj4aUd6YFBQrD1WMzNP1IY27UXwOuopcO
	 UVVb7j0FsDzwlkqOF3OVt7QJARpYxdwv6iQ6zYbzpQdZoKVKZt2zVHMELPm/z5qs9ocRP
	 YFqZmgMA9bJ/KF5xKfu2CfsJY1Tk607+rBXuICRKTDb5lrzxvinG7QfMJgmsbdD03Z/ZF
	 mDt1HzP2+Sk0h9YeGfluv0MxiVP6dzqE3g7E46pKxtDwEArIkemZGujt7oiOdEEOzCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796109689;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=pmtwH+Tj4EnPT8I69f9BNYADFkI07tF35q4ExoKhLBU=;
	b=dk+0mJClmTSR6k3lTbGtqtT1h2mQjUs822hfZ800+Uein2uLyztoBdWqne4VvdS9nIds
	 UtjbOx7bypN2UIZ7EnWOfDfoT+iq4htaSjlhgD/n074ggjASgjsZlK8l0qHWs4QcPcRzg
	 3/Qyk+bgXPyL4R7CH0FK6+2FUALRULvn7WMIGcaCIuqda2Lxlzq5Aux30nZMNdmHSwy9x
	 kfTazcm6w7zqthyk4G3rbHTU3qDGHDYXHByfQOAZtL6XkZ63mY6Bp4zrybTHF2gc1ciUP
	 rpDuTHcSSJE4VSAcQ/Qubcob1pCQStoGPhk3ezQRpjDE7/b0S4J7ALDgX/RhDr6cp+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=telaak.dev;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.182
Received: from mail-yw1-f182.google.com (mail-yw1-f182.google.com [209.85.128.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CBF0606A687
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 07:21:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0CBF0606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=telaak.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-yw1-f182.google.com with SMTP id 00721157ae682-8b360828905so106512407b3.2
        for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 23:21:27 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796109687; x=1796714487;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pmtwH+Tj4EnPT8I69f9BNYADFkI07tF35q4ExoKhLBU=;
        b=i5943B9yvjloDUpI0goYEg/7vh+1dmUb4wvWGfkY7cWVIOawP+uP55xeL2w/Mhnr1w
         yKoVa6MaJQ9LjU/HAOXnYU/1pCf1gy/jTtOZ2LM123WDhbacgqm839C4dE8Rnu8DelTF
         IJLxNAU2d53wFkks7WEc2MWDhRu14BoPuygnj7vrbHpqW8yQ6FqILYjWlbmIvbyIhA3m
         gpvR6F6zjdBb46+LG4y7PtB+bHp0ss10GiB0X5/WLLU5k46Y8lZ+EU30ZE59r6d7Z3Pl
         S+F/ucBwOdexOUn5gfaBLDPXWuPLBAjPWWwMmAQTl6p7nI893jEBDhOz9PKL89p0MCYp
         JLew==
X-Forwarded-Encrypted: i=1; AL+hErEqsguo4PyLjCHKlmhynDftOy0aYBQleZ5XhQD+AijIDQvgzdLnh46cyXvOdWOCET8cEtNmgsEfgXLC@vger.kernel.org
X-Gm-Message-State: APuU4Z/x8ICkV3sY+bi4Q5EbCEAz+DWZxnT6YimnB9kbMjnZxdyNaV4/
	8BgamnunSklLw5vaxK4/qWr6pV//OmE17MMzY+uIqRjY+WBu7d3mTe04
X-Gm-Gg: AZFdTZf4vUDwRNYrmXtkT21E2tNqDA7lQPgYscf+89gzFDG+Ihe1EFZTal9qy85vK66
	EV0qhH2BYvR0JKhMPd4NIXPRhey7/51UZc0Dez8Zo2EgZoNKcgqwzAdkXh3LqHhpOyQ15e/c5Zy
	5Zbq/Z+fAVbEDwivAplTqU9pnnCKWHSF7OHo44h7BZYpnoHeOMB7PERJmeTRp9CjoUwl06sb855
	FKB19LiGZGPNKZ/1PZa2Zcxc2lYD6K6vN/5fYqueZwqgyJvESgFcxc1zZVyzY9jfAmRX+Wy/AgB
	Rcp/Lzz0H/c+Th/qdvHtY4KiKqwGr8OXmAEN7MTojLmcQbNIxGId+sQClgQoYpuNCpwMRg05QFP
	nroL6yAC/vvhpkIHho8iQ40+npFX0zVlBdkZVp7i0q/oFLW+q2qNubSuyXCy15HIMGgevitBCr5
	EwSMw0iKzlc7PAtZRBnGg7wOnm1l5JM7vU+srHrzjVVBFAs9iGBWd+yMjbNtE1zctMWCAjG3bP7
	B3wXjwRCn942yn9pp0lkUUFKrsQcjRMLMsmMyNYUxjWW9WFw4rJ3O8uEtn6T1uoDOfed5vw4KH5
	UYf3aRvj+8OqJh4GaksBTq4nryXQCQ6MNXZRtdwUlMjofpOw5UoXt6ghK6Em1YriJpze+tpu/y+
	+C51vCITKdVOqp4d5ftJQT49Ty/usnOowWrnB001ES1a3qf+yt+xk4ivE4fldJ1fZy68UngFtwT
	agdGA7fehOQrwr0mXCCQMe6n5ZDmNqenUY+yHBxyBPUvQN
X-Received: by 2002:a05:690c:b9a:b0:8b3:398e:7fe5 with SMTP id 00721157ae682-8b52045f900mr122789417b3.39.1796109687040;
        Mon, 30 Nov 2026 23:21:27 -0800 (PST)
Received: from 1.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.ip6.arpa ([71.68.170.161])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b52028c7f5sm141501177b3.12.2026.11.30.23.21.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 23:21:24 -0800 (PST)
From: Joseph Telaak <joseph@telaak.dev>
Date: Tue, 01 Dec 2026 02:21:17 -0500
Subject: [PATCH iwl-next 1/4] dt-bindings: net: add the Intel CE4100 GbE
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
Message-Id: <20261201-e1000-phylink-v1-1-21e6f1c816a0@telaak.dev>
References: <20261201-e1000-phylink-v1-0-21e6f1c816a0@telaak.dev>
In-Reply-To: <20261201-e1000-phylink-v1-0-21e6f1c816a0@telaak.dev>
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
interface and its own MDIO controller. Boards put a PHY on that bus or
wire the MAC straight to a switch port, which the device tree describes
on the PCI device's node with phy-mode and a phy-handle with an mdio
node, or a fixed-link. Document the node so those properties have a
schema.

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
index 000000000000..98b56e9bb516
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
+  an RGMII interface and its own MDIO controller. A board either puts a PHY
+  on that MDIO bus or wires the MAC straight to a switch port.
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
+  phy-handle: [ phy-mode, mdio ]
+  mdio: [ phy-handle ]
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

