Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.225
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796848467;
	b=lFComyfH2pw8OajUaswHHa2egSQAVLIGOy7tpBM+qcy4CZ1j+4O+BdX6TnKnNWmTNAes
	 mfdOmc11zwHJ9Dzd4Vyu/QMo4JpTGM8laAGLbOVVfdgRxQiG83u5sJKyuJ4NE71aMekWL
	 ctY0V/K2/djo0u1pYMD059OhnsMO/oSg4celsCNbZHXxp5zu+sPGvugNiXv3SoMrvbxOJ
	 HbbH3nybD/74pEu49XgT7c5Wx4ZTdjBlpoX/D4sq1Y7rFoLu2h48aQWPKg2xHmWC76vx+
	 uzkySsijAZ7uWpMq1L8ob6Gst/hzBpZjRrP+pObeZSCbr+/i2LRlwEu93B1zhruKkAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796848467;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=tOzAk9RM392vJroKq+fQFqKY6r+8W5frQpBBPN3j9a8=;
	b=vuR6ZGqQ2b28e3UQugsUUdZERHSlw8B1EyymqgKemTVWdA5HSUcgQRvDAkjwE8h+/QUG
	 utPWcUyBrQZT7NN3O3ClTuMlxNxIK8fVbf4kgUwXSWDCE/pibOKwYAK98maEMyQbY96mG
	 hJ4mVaUKH3KP+OhLd+zMHoAnPT2Hh1zAMzAyjEHCTyZ2R3u2fvRNrEJpP/vvfY482yk98
	 wvpkySfnpIRutBHJMuQJEDIs/EcevRfct84rmpKm5bwvZct8FLq28UJvCp29GLT6FrckN
	 /2r7ZsZpjLq64tDSahFUEsbDvI9kFTOIUwqTjrvA60T9CYc+wACiwjWnOvPflrFFSBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=bxWoxGzS;
	arc=none smtp.remote-ip=209.85.222.225
Received: from mail-qk1-f225.google.com (mail-qk1-f225.google.com [209.85.222.225])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F4D5606A693
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 20:34:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F4D5606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=bxWoxGzS
Received: by mail-qk1-f225.google.com with SMTP id af79cd13be357-943e8d35f74so147971185a.0
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 12:34:27 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796848466; x=1797453266;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tOzAk9RM392vJroKq+fQFqKY6r+8W5frQpBBPN3j9a8=;
        b=HyODJyog5iEre7EW7Z0V1G0IRjk3iKr7RediMvBpM91RAF/jfvhFO1yz+SPhNyh3Fj
         TLbKE4UROU5rfTb64VRoHliSQ2cyWHNIdVjrLT/LJq4XlhLp37SHXCIS5bwCeW0Jqub1
         w47WsKjZ6oDoxTa9iynkxkZPrGwNntaHkRcOW0FvZ/qmQsqpeggIejfHgU7CKCytHQ7a
         X3YbU0ospQaKcZH5gqc3vG9DhsEtKX5jE808wGkQ0rcfYTBHCdWGotM6bZEcYG3B1YgE
         dsbc2t7q5l1AVEmHhgxdpl3UcDg8NcR8rrBxPyf8vA6WscVScNwxEZN2ZOl6BLzkBgGZ
         lKWQ==
X-Forwarded-Encrypted: i=1; AL+hErEuw2zPtNUsodvPlcGxzaMWKqOKs0MOd3e7DDE2y58TIVkSjkxQT+i1yX2L71aB1/7JXQ77jfhtfWrI@vger.kernel.org
X-Gm-Message-State: APuU4Z+Sy19EYesPemIimxRJ1bsv1x9ODBA4ZpMI9EIaQerhfljFnpgK
	tZe5sipaxpzgeDavHengkQVsLPcpiMMGZd4C1gJfW00hP7M4za6k8WySs5VTYRIN03ahC6bHfOO
	0leMGrdX9wMPwlToHsbf2SJ94pqwt9ZgJleSqMJ0RT4oy3joHSKSQNe/pzVcZwCdaDMYxIIcU+H
	6PKi8wCtQalUZSVCrYN3ZMMmWsNmV/99q50jG4NUaxcY2weetQ1dzbLOHdJbPwX1dtotFOJudWm
	5ctg+f25WnrStToG8gH5g==
X-Gm-Gg: AZFdTZd79Fe9cqOVcinb33Yo9q80H8yhhNHz7hUrPzk7YW351S0T5Gooz/lCwYtxrSq
	u8YZ3Kv8xl2Q09oxWH03fDXooOnvzoCn5xYOSFE8iaKMv/wg5RHCbjLcJN8VcKPftxmoNwzxjQ8
	HCvjDmxHiCsjuxHdZy0O8iaV5eichR9HzJXapSybZNn7xx5xDZMqqXNgaaUVNz00OQqtGHrFrlc
	NVKjWA5s3PA7nkORTs2nALdtVTqu69Ii1ziQIaHxM1eJdb4iiO2RDcQgkdYHrsUCUN/ejAvmhLo
	tPLotcvrKJQJtsjAszLiODGPmYpdOjsszvi+6YzAIXAjJ0uoZdVAoIk889TBcUWzRYxKFMlWHld
	ILyOBkhInh1lw9zJ7tT3/vVHuTywRQpvMtwBQ+2rT8lzUafKjJ9WZDuhQbeLt889iD1JPz3YycS
	MNgXUDUClkmeVoXo+E11MCV2i5v0GlrCATxd9hH0LJjCc=
X-Received: by 2002:a05:620a:46ac:b0:944:dbd:8253 with SMTP id af79cd13be357-94ac2f59a62mr758813585a.59.1796848466210;
        Wed, 09 Dec 2026 12:34:26 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-125.dlp.protect.broadcom.com. [144.49.247.125])
        by smtp-relay.gmail.com with ESMTPS id af79cd13be357-94ac435e0e2sm32026185a.8.2026.12.09.12.34.25
        for <devicetree@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Wed, 09 Dec 2026 12:34:26 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-53661e036a2so24393491cf.1
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 12:34:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796848465; x=1797453265; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tOzAk9RM392vJroKq+fQFqKY6r+8W5frQpBBPN3j9a8=;
        b=bxWoxGzSFeZz2iVwlw0+4HdUItnieMvJqXeMEdwt2rq+kCVLDEfYW2DjnqE+rtZRh2
         GpdgukPkIi4TeuggILrXQ1YUQ3q7fKeT9sDgd8K6kKolPS8J68yCr8qf6yGrnQjcevs7
         RyOYUU5i3f3W0z9/hIKNWbLG5gb44vs+3baiw=
X-Forwarded-Encrypted: i=1; AL+hErH17Muw/kTXhgOOkQVM8SrIj1mkykOSnm6MgNSYOy9XmUTlXjq5WxY0uPBWlZROISGHVFSCohJWSUPK@vger.kernel.org
X-Received: by 2002:a05:622a:348:b0:53f:8b6e:5380 with SMTP id d75a77b69052e-55e7da697aemr62116311cf.62.1796848465362;
        Wed, 09 Dec 2026 12:34:25 -0800 (PST)
X-Received: by 2002:a05:622a:348:b0:53f:8b6e:5380 with SMTP id d75a77b69052e-55e7da697aemr62115681cf.62.1796848464805;
        Wed, 09 Dec 2026 12:34:24 -0800 (PST)
Received: from fainelli-desktop.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55e7c90ab2fsm28693041cf.1.2026.12.09.12.34.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 12:34:24 -0800 (PST)
From: Florian Fainelli <florian.fainelli@broadcom.com>
To: netdev@vger.kernel.org
Cc: Florian Fainelli <florian.fainelli@broadcom.com>,
	andrew+netdev@lunn.ch,
	conor+dt@kernel.org,
	davem@davemloft.net,
	devicetree@vger.kernel.org,
	edumazet@kernel.org,
	krzk+dt@kernel.org,
	kuba@kernel.org,
	linux-kernel@vger.kernel.org,
	pabeni@redhat.com,
	robh@kernel.org,
	andrew@lunn.ch,
	bcm-kernel-feedback-list@broadcom.com,
	bridge@lists.linux.dev,
	corbet@lwn.net,
	coreteam@netfilter.org,
	fw@strlen.de,
	horms@kernel.org,
	idosch@nvidia.com,
	jonas.gorski@gmail.com,
	linux-doc@vger.kernel.org,
	netfilter-devel@vger.kernel.org,
	olteanv@gmail.com,
	pablo@netfilter.org,
	phil@nwl.cc,
	rafal@milecki.pl,
	razor@blackwall.org,
	rdunlap@infradead.org,
	skhan@linuxfoundation.org
Subject: [PATCH net-next v3 1/8] dt-bindings: net: describe the Northstar flow accelerator
Date: Wed,  9 Dec 2026 12:34:04 -0800
Message-ID: <20261209203411.1103378-2-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261209203411.1103378-1-florian.fainelli@broadcom.com>
References: <20261209203411.1103378-1-florian.fainelli@broadcom.com>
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
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

Describe the BCM4708/BCM53011/BCM53012 accelerator register resource and
the GMAC2 consumer phandle. The accelerator is inline on switch CPU port
8 (IMP0); GMAC0 and GMAC1 bypass it. Document the additional port 5
(IMP1)/GMAC0 CPU connection for exceptions that cannot safely traverse
the inline lookup. Keep existing boards unchanged unless their topology
explicitly opts in.

The accelerator registers belong to the AXI MAC + flow accelerator block
and sit in the 4 KiB BCMA window of the GMAC3 core, outside of the range
described for the GMAC3 node. BCMA GMAC nodes have no compatible string,
so select the controller schema when the FA phandle is present.
Describe the complete node using the common Ethernet schema, one
required register range and the optional MDIO child. Reject unknown
properties and inherit the common Ethernet node-name constraints;
document GMAC2 eligibility without encoding its unit address.

Signed-off-by: Florian Fainelli <florian.fainelli@broadcom.com>
---
Changes in v3:
  - Address Rob Herring's review by replacing the FA-only fragment with a
    complete BCMA GMAC controller schema. Reference the common Ethernet and
    MDIO schemas, require one register range, and reject unevaluated
    properties.
  - Remove the exact ethernet@26000 node-name constraint and use plain
    descriptions. Keep the GMAC2-only physical connection documented and
    add a complete GMAC example.
  - Validate both examples, 176 GMAC nodes from 44 existing Northstar board
    DTBs, standard MAC/NVMEM/PHY/MDIO properties and malformed cases,
    including the old unknown-property acceptance reproducer.

 .../bindings/net/brcm,bcm4708-fa.yaml         | 52 ++++++++++++++++++
 .../bindings/net/brcm,bcm5301x-gmac.yaml      | 55 +++++++++++++++++++
 MAINTAINERS                                   |  2 +
 3 files changed, 109 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/net/brcm,bcm4708-fa.yaml
 create mode 100644 Documentation/devicetree/bindings/net/brcm,bcm5301x-gmac.yaml

diff --git a/Documentation/devicetree/bindings/net/brcm,bcm4708-fa.yaml b/Documentation/devicetree/bindings/net/brcm,bcm4708-fa.yaml
new file mode 100644
index 0000000000000..69dcfd060589b
--- /dev/null
+++ b/Documentation/devicetree/bindings/net/brcm,bcm4708-fa.yaml
@@ -0,0 +1,52 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/net/brcm,bcm4708-fa.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Broadcom Northstar BCM4708 and BCM5301X flow accelerator
+
+maintainers:
+  - Florian Fainelli <f.fainelli@gmail.com>
+
+description: |
+  The flow accelerator is part of the AXI MAC + flow accelerator block, which
+  also contains the four GMAC cores enumerated by BCMA. It is inline between
+  GMAC2 and switch port 8 (IMP0); GMAC0 and GMAC1 bypass it. The GMAC2 BCMA
+  Ethernet node references this register block through a
+  brcm,flow-accelerator phandle. Miss packets carry a prepended accelerator
+  descriptor in place of the embedded switch tag.
+
+  The registers are in the same 4 KiB BCMA window as the GMAC3 core (the
+  loopback port of the block), above the 0x800 bytes that the GMAC3 node
+  describes. The accelerator is part of that block and has no clock or reset
+  input of its own in the device tree.
+
+  Switch port 5 (IMP1), connected to GMAC0, provides a second CPU path for
+  exceptions that must bypass the accelerator, including TCP control,
+  low-TTL and oversized packets. Describe that CPU port with an ethernet
+  phandle to GMAC0 and an internal, 1 Gbps full-duplex fixed link in the
+  switch's ports node. Port 8 remains the data connection to GMAC2.
+
+properties:
+  compatible:
+    enum:
+      - brcm,bcm4708-fa
+      - brcm,bcm53011-fa
+      - brcm,bcm53012-fa
+
+  reg:
+    maxItems: 1
+
+required:
+  - compatible
+  - reg
+
+additionalProperties: false
+
+examples:
+  - |
+    flow-accelerator@18027c00 {
+        compatible = "brcm,bcm53011-fa";
+        reg = <0x18027c00 0xc0>;
+    };
diff --git a/Documentation/devicetree/bindings/net/brcm,bcm5301x-gmac.yaml b/Documentation/devicetree/bindings/net/brcm,bcm5301x-gmac.yaml
new file mode 100644
index 0000000000000..ecdfda56fb51e
--- /dev/null
+++ b/Documentation/devicetree/bindings/net/brcm,bcm5301x-gmac.yaml
@@ -0,0 +1,55 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/net/brcm,bcm5301x-gmac.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Broadcom Northstar BCMA Gigabit Ethernet controller
+
+maintainers:
+  - Florian Fainelli <f.fainelli@gmail.com>
+
+description:
+  BCMA enumerates the Northstar GMACs, and their nodes have no compatible
+  string. This schema is therefore selected by the brcm,flow-accelerator
+  property. It describes the Ethernet controller, including the optional
+  inline flow accelerator connection on GMAC2, connected to switch IMP0.
+
+allOf:
+  - $ref: ethernet-controller.yaml#
+
+select:
+  required:
+    - brcm,flow-accelerator
+
+properties:
+  reg:
+    maxItems: 1
+
+  mdio:
+    $ref: mdio.yaml#
+    unevaluatedProperties: false
+
+  brcm,flow-accelerator:
+    $ref: /schemas/types.yaml#/definitions/phandle
+    description:
+      Phandle to the BCM4708, BCM53011 or BCM53012 inline flow accelerator.
+      Only GMAC2 (BCMA Ethernet core unit 2) has this connection.
+
+required:
+  - reg
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    ethernet@26000 {
+        reg = <0x26000 0x800>;
+        phy-mode = "internal";
+        brcm,flow-accelerator = <&fa>;
+
+        fixed-link {
+            speed = <1000>;
+            full-duplex;
+        };
+    };
diff --git a/MAINTAINERS b/MAINTAINERS
index 56212dbc9a0d0..dce9a88f4aef4 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -5669,6 +5669,8 @@ R:	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>
 L:	netdev@vger.kernel.org
 S:	Maintained
 F:	Documentation/devicetree/bindings/net/brcm,amac.yaml
+F:	Documentation/devicetree/bindings/net/brcm,bcm4708-fa.yaml
+F:	Documentation/devicetree/bindings/net/brcm,bcm5301x-gmac.yaml
 F:	drivers/net/ethernet/broadcom/bgmac*
 F:	drivers/net/ethernet/broadcom/unimac.h
 
