Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797343030;
	b=tyIFd5IVN3K4Ja5PnohJNltQomFEg5pizy4uEmn8wTX2F5Uqn/+Z1JAaxsrY8g3TUH8g
	 hH7Cx3I7SUlHNG2Y0ElI6F+Fevi1jVrqEkbzjZ8DMV2zDwD9a3WcxjRk5rcisw346/eE1
	 52y0cHT9SUb2y3UfCVgIW6PgVj5VoSzbDEDVgrveE5gmakVlRFmTn2ShMvP1yI3fZrbzC
	 /eN+pBj/v3oaQstD2U815/e7VgMt04MBczxftzaYG+sMIKJhGcG8zjR6hPeeLBF9gr7Qn
	 5Q0aBTT/zPGewwe/GYVPnNGzY3SVcDJs1z8b/uQATuvd2xO2OnJ9Ce+bFxmsn9Yuiaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797343030;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=CpkKaWLRjQL3WyCEL2zChpTxY9HADGUgJyvPCskUsTI=;
	b=SemmgQtHM6w1jZvVc1qwDTzZBsASsSEbDs5MqyIGju+1tiQ0NkIa/xmq5nSfY0mzFy1l
	 I7Tvh137U+6YpOVDydwQ8C38ruE/dCkkLuhR8AjNTGny4zvrrZnUa/6MY99HqjkMNHc2Y
	 YMa0NirTHyQbJd5ouGylzZM7NMJzSwRBLNO5rm5/7eqsl/UTHScGkUvMl8X4qVjrVG9vw
	 OcX/EMri0WCNyNH5FuWphMA4lQQM7XuixjPlYTRa1zmAmTaa7KyKz25OHKJ3JbikheroQ
	 lxdiJAs4jjK+g4IpzNjEOB87ejQ2bt4gZyGd8zXSgPVtskkge0z6EJZP+Qx+kcLPwVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=9elements.com;
	spf=pass smtp.mailfrom=9elements.com;
	dkim=pass header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=A5dB6QAV;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 967CF606A334
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 13:57:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 967CF606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=9elements.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=9elements.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=A5dB6QAV
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bd8c5f3c53so5240405e9.0
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 05:57:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=9elements.com; s=google; t=1797343028; x=1797947828; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CpkKaWLRjQL3WyCEL2zChpTxY9HADGUgJyvPCskUsTI=;
        b=A5dB6QAVW/g7ihXrTohTl8EcBGvUFcH4k4xROxWR6WexNfoDR0UgMJR//ZYd5409XC
         oe5OrwuJol5EovmNspu85G1rOXQyBBlQJwle8oGdYkt5GBHtlXqs7oj7RxzUjoDXjhpV
         l26ElPIgOycMk2HzB09O4ML+iNQ+2kV/YaaspiER23heZkvik8SSpKQEX2ZzyPIO0nAP
         bknbf5fNrgsUWlsLrBCPSVC9UiGSIU47EBnxLBGyU/hB72iSN45IWaaouPCqGdyqlLu9
         Yquh0ZBjRBoPuIx3f7yBXz66DZ2cnCj+ZoaXpEVAqQO3MiH/jnhq+/wNEkpsn2WO1PRp
         DkSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797343028; x=1797947828;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CpkKaWLRjQL3WyCEL2zChpTxY9HADGUgJyvPCskUsTI=;
        b=tjJT/JC57hZ6w8gdktIi2ZcDE2Uczk89drq3oaO1QvdWxDbBsy/i3s24cTYRooA94o
         Kt3cv2yLuKLzg6PKYQXNwmmaVInqoDBkvHz0VEOSv2h10BU5NWr2AbD1cY0JBhjSRD7U
         5TGm0sx+pzZWgoQR6GhBnRHVszPw9tOVlEKES4q9770E1ZEoiCOBjB4+qdm7/ym1a1mq
         bPxWeE6iR6rI4U6L/m+9xoxmlX//B6uNpS4xYVKSpFwOg4ozzzFINp0xsHP+O4MElauL
         2fOtO8+bl1cavmBlt2x9ykHc1KXNk5mKQmWPcZ0pAjQaB4Ws1kRpUo79RfpsbeBPeMQD
         pD5A==
X-Forwarded-Encrypted: i=1; AL+hErG7kGGogUkl5bi6R5cA3SshhgL7kLXRnjvz3F0qN/LJ6w/uzRqo/0CKhvFGadJxQnPi9A96a8kZYQYT@vger.kernel.org
X-Gm-Message-State: AB4q+uHdxb/zE8u8Lq8iIDEVlWeF3LVcOMN7ZLv4/MtWPM4yHoIjxD4S
	DOVvo+6v9a0IOqr/B4l8gHTr04m/KBUfSkJ8wv2dYhReWSPwxTkJ1LsCyvycMdCoYg==
X-Gm-Gg: AZFdTZeI4O1xPXoqm/6EdEdtm6x4cH/CKBXrmj3orxDP/lBoH1l7sjRbiP0IUfVYxvr
	WgEhlXy9HMFvAecNEYb5oPzKjgTQSwPcm6wmJ/beaHokyUcxO36NCQ6ETjrzSlUi1/DaMTKtLjl
	kNBW0/XAZkacd1SU97khrp90PjO7dym9OY9bOylrnVGivPtE/IxPgvL4roFLGIkdqPnzleOuWMm
	AHt37TuDF2mOtPv1DJKY2krRIcTMZjVTWbagm3NbZEYZyKtT7nI2t/ylBvbu1qqc4kcSMzlmS6K
	iYYfh1/HogynfSTbC5UPBLNqE5DIEx1eTHlq0HxgQBdokw/zYFFYo2nmKEGSs30Nbyk+PFoaKdw
	8DJvBdr6/pQBS/AvfnNeRrOmUWjJDjNz21CKvTAEQF7GPFXdCmPbt5hBIIMLjafHbhxcJoVQSHj
	Tdhkm5Fx51SGWGJOuc7krFhY6Hh4484ci2q9H6An2dghLyvPbUwPmWIeoBdZsEx2Slo7mIL70rp
	l7Gt0lkKjdN2NTEUqI39FqP7gk2m6m2wQ6QR37zrtKD90jndSN/068ZD8v+0FflBwtG0k0WhiMg
	SC2oFAdgRcZVPd0BPbQRqa3/5F0HxpucfS9Kz+Kn64hcXLvQGgp3j1QcyA==
X-Received: by 2002:a05:600c:37c4:b0:4bd:828c:22fd with SMTP id 5b1f17b1804b1-4bd828c240cmr114457435e9.29.1797343027578;
        Tue, 15 Dec 2026 05:57:07 -0800 (PST)
Received: from [127.0.0.2] ([188.111.3.154])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8970ebdesm69309285e9.2.2026.12.15.05.57.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 05:57:07 -0800 (PST)
From: Michal Gorlas <michal.gorlas@9elements.com>
Date: Tue, 15 Dec 2026 14:56:06 +0100
Subject: [PATCH net-next v3 3/5] dt-bindings: net: add HPE GXP UMAC
 Ethernet controller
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
Message-Id: <20261215-umac-v3-3-8197af91cffb@9elements.com>
References: <20261215-umac-v3-0-8197af91cffb@9elements.com>
In-Reply-To: <20261215-umac-v3-0-8197af91cffb@9elements.com>
To: Jean-Marie Verdun <verdun@hpe.com>, Nick Hawkins <nick.hawkins@hpe.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Heiner Kallweit <hkallweit1@gmail.com>, 
 Marcello Sylvester Bauer <marcello.bauer@9elements.com>, 
 Russell King <linux@armlinux.org.uk>
Cc: Tan Siewert <tan.siewert@9elements.com>, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, netdev@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=4900;
 i=michal.gorlas@9elements.com; h=from:subject:message-id;
 bh=94lScVArpDdWUETzoCNO0WAYxwDGJce7YR8z60owwPs=;
 b=owEBbQKS/ZANAwAKAWKaksyA3pPLAcsmYgBrIUcRGjTzA2oQMi9GOt7OYMGxbPKFtvcct8WSz
 G82sJXJl0KJAjMEAAEKAB0WIQTgoC0bQQLz7jVH2W9impLMgN6TywUCayFHEQAKCRBimpLMgN6T
 y5xMD/9XC8WxryTOH1iAyfE/7T7BvXpAyFr4DLpIXYK+xBYLhx7DQgf6qgSKqb2S5PU0WlnKskp
 f/ehBN9PkdubOrYKztMC/h7A8k9g7hWfpVJqV0OUqw+iA9wlqxMkRjAp0It7KCK5xXDU5VGx4Q5
 ThwTaopu+Dy4g6WnP9wVQtzBcMNYoDLE0xCp2NOBmymJesgDLwAILA4t09wYVDfDFUr4IEQ24Sb
 YfyEGvd6bODufXJXc+rFdD7sFK1FVFGei7xetLMsV+d/HmcBsDBK3nQXcDXKUcCoQNcQjOie/8t
 qpk+kuGxaoCpF04eCUkBdO2295jAK77L5wTWSB8M/ILYTSyhkkXjEq4BqKiWTN6IHol77wRM1F1
 TfY+kR2zXc9Mfh+QfFzBA4wwxX0IHboSK5bJ6K2MRbbQz2//rkq/t4e/VMLi78aL5xt/jxxGJaW
 sGESr3tCFgbxg1YOX8HLrQAMwxfk9S1COBzI02qiC6AK2jkfDfopcsq9mamZhEEsVT0ehGnT0yC
 vGd5qfo32cfuPPbwZQWjnAmZrZwE96MCapsfTF7mq9541ouUdUbX13pRFSBo2ddjnZqZCdfxhZb
 Iom0wp62gbOpmFWDPcu22QJOo6YsR/uyO5Ip/5fzHlcykkOZ5JOI4r4mHVLZFFJSs1q4AXnVWRh
 FjR+ThRGj791okw==
X-Developer-Key: i=michal.gorlas@9elements.com; a=openpgp;
 fpr=B4EB74EA41969D1140A4D1791596726986433F8C

From: Marcello Sylvester Bauer <marcello.bauer@9elements.com>

Add device tree bindings for the HPE GXP UMAC Ethernet controller and
its associated MDIO bus. The GXP SoC is used as the BMC in HPE ProLiant
Gen10 and Gen11 servers.

The GXP includes two UMAC Ethernet controllers:
- One connected to an external PHY for dedicated BMC management
- One using NC-SI for sideband communication with the host NIC

The UMAC reaches an external SGMII PHY through an internal SGMII PCS,
accessed through a Clause 22 register on a UMAC MDIO bus.

The PCS sits on the NC-SI UMAC's MDIO bus, which shares that UMAC's reset.

Signed-off-by: Marcello Sylvester Bauer <marcello.bauer@9elements.com>
Co-developed-by: Michal Gorlas <michal.gorlas@9elements.com>
Signed-off-by: Michal Gorlas <michal.gorlas@9elements.com>
---
 .../devicetree/bindings/net/hpe,gxp-umac.yaml      | 156 +++++++++++++++++++++
 1 file changed, 156 insertions(+)

diff --git a/Documentation/devicetree/bindings/net/hpe,gxp-umac.yaml b/Documentation/devicetree/bindings/net/hpe,gxp-umac.yaml
new file mode 100644
index 000000000000..9cde099faaea
--- /dev/null
+++ b/Documentation/devicetree/bindings/net/hpe,gxp-umac.yaml
@@ -0,0 +1,156 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/net/hpe,gxp-umac.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: HPE GXP UMAC Ethernet Controller
+
+maintainers:
+  - Marcello Sylvester Bauer <marcello.bauer@9elements.com>
+
+description:
+  The HPE GXP SoC includes two UMAC ethernet controllers for BMC
+  network connectivity. One is typically connected to an external
+  Marvell PHY for dedicated management and the other uses NCSI
+  for sideband communication with the host NIC.
+
+allOf:
+  - $ref: ethernet-controller.yaml#
+  - if:
+      required:
+        - use-ncsi
+    then:
+      properties:
+        phy-mode: false
+        phy-handle: false
+        pcs-handle: false
+    else:
+      required:
+        - phy-mode
+        - phy-handle
+        - pcs-handle
+
+properties:
+  compatible:
+    const: hpe,gxp-umac
+
+  reg:
+    maxItems: 1
+
+  interrupts:
+    maxItems: 1
+
+  resets:
+    maxItems: 1
+    description:
+      Reset line of the UMAC block. The line also includes UMAC's MDIO controller.
+
+  phy-handle:
+    description: Reference to the external PHY
+
+  phy-mode:
+    const: sgmii
+
+  phy-connection-type: false
+
+  fixed-link: false
+
+  managed: false
+
+  pcs-handle:
+    maxItems: 1
+    description: Phandle to the internal SGMII PCS
+
+  use-ncsi:
+    type: boolean
+    description:
+      Whether the device should use NCSI. Only one of the MACs can
+      support NCSI, and it requires a physical connection on the
+      board to be present. This property being set implies that the
+      physical connection is present and should be used.
+
+  mdio:
+    $ref: mdio.yaml#
+    unevaluatedProperties: false
+
+    properties:
+      clock-frequency: false
+      suppress-preamble: false
+
+    patternProperties:
+      '^ethernet-pcs@[0-9a-f]+$':
+        type: object
+        description:
+          Internal SGMII PCS bridging a GXP UMAC to an external SGMII PHY,
+          accessed through a Clause 22 register set.
+
+        properties:
+          compatible:
+            const: hpe,gxp-umac-pcs
+
+          reg:
+            maxItems: 1
+
+        required:
+          - compatible
+          - reg
+
+        additionalProperties: false
+
+required:
+  - compatible
+  - reg
+  - interrupts
+  - resets
+  - mdio
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    ethernet@c0004000 {
+        compatible = "hpe,gxp-umac";
+        reg = <0xc0004000 0x100>;
+        interrupts = <10>;
+        resets = <&gxp_rst 2>;
+        nvmem-cells = <&mac0>;
+        nvmem-cell-names = "mac-address";
+        phy-handle = <&ext_phy0>;
+        pcs-handle = <&int_pcs0>;
+        phy-mode = "sgmii";
+
+        mdio {
+            #address-cells = <1>;
+            #size-cells = <0>;
+
+            ext_phy0: ethernet-phy@0 {
+                reg = <0>;
+            };
+        };
+    };
+
+    ethernet@c0005000 {
+        compatible = "hpe,gxp-umac";
+        reg = <0xc0005000 0x100>;
+        interrupts = <11>;
+        resets = <&gxp_rst 7>;
+        nvmem-cells = <&mac1>;
+        nvmem-cell-names = "mac-address";
+        use-ncsi;
+
+        mdio {
+            #address-cells = <1>;
+            #size-cells = <0>;
+
+            int_pcs0: ethernet-pcs@0 {
+                compatible = "hpe,gxp-umac-pcs";
+                reg = <0>;
+            };
+
+            ethernet-pcs@1 {
+                compatible = "hpe,gxp-umac-pcs";
+                reg = <1>;
+            };
+        };
+    };

-- 
2.56.0

