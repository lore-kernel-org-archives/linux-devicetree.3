Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796942262;
	b=p0qNgCi9CALy0s8BokKKoSJ7l7daLYf8fVIiiZVc2fDgOzeMkzCCFtog1BR9iG5wvjL4
	 scOXb8EpPL1VPtsLztaAHQfiibssS9ZlvoBXTTzEFglHwbsXmeg7rlR8sQiu5eSj8k5Rw
	 LNEfikzdcBS3yFLUVim2YiP38DSVbE/sUnBoa9MliQTwYOUAZxL52EhvdZSFh9yz96e9c
	 yo4Ra1QpZ5BNSYB8vW/9YTB7XuA7eNPiuO+HJ1+DIlIIDDTCUHXDp2GydT1YVp5JFEyKX
	 M2/kfHqspF0QN+WJpQXzYfCNLlIyWP/jigMmkGBK5HQnSYL5y4eX0LZWNOuLE1O8FmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796942262;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=0qPjACytFl+k6m4jViEWb7hJO9/tXB3SKzeO6u00L24=;
	b=jgMERuvYD4fipdWWVg+8uCviHjlh4rSTDpYGAtbDBVJaHqwmELCOsgcR95/UAIe3CIoW
	 K6TCEEp9RLQ28nI+AmL3EtGQUeOmkWGDyQmH/vw6ixSKwLUDc+B2ZDFulp9jb/zWqIjSC
	 XgeEF7Ieh8KFxcCvuXXfiDQjL/r8iDx7kDk/YrwA/DeIRF+PuSFQHCK7mXAKSviPgyrqS
	 YDBxa7f/v+422bn3+1RrpP8Z0lBvRb72LSPNn578DS0U1odE2L6NytWLpCYWD2YLSnAoP
	 g36Qezcsv9iRco3fJFuI/3k5tMawNhlqEiSEGrYIlEYdhbd4C0QzJa+B84hFAw83B3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=9elements.com;
	spf=pass smtp.mailfrom=9elements.com;
	dkim=pass header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=TbWzRrB7;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CEEB606A6A7
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 22:37:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6CEEB606A6A7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=9elements.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=9elements.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=TbWzRrB7
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bc22955e6cso3270835e9.0
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 14:37:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=9elements.com; s=google; t=1796942260; x=1797547060; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0qPjACytFl+k6m4jViEWb7hJO9/tXB3SKzeO6u00L24=;
        b=TbWzRrB7ZQSeNPCno24aQvvcTtg2lqcuCroF+6dB1wPDof8q45IMjESUPRFozxBD2b
         Hzvj4OyPXcqr2jNLmmkbMx1C53aLir4lxLvM9a1gE6GUXcq7TTkUvgdqXW5xaXAToOt7
         z64JmLaA1JFnuWWCzvY1rZ1quCgfZn5A+UvWBEepYnyfi7iOZsxdPgFCiEjCEbKdFYkP
         NT92li6oKXN0Z9kT+MJeVSk4wLq/unpbbVlEh/fv7nFBMCdA1WGuDf3yNN1vREyGnZNw
         /zNXZhT7UC6WWW/XQoTIug816aDYFstWllOGZiga8OmkegsZWmsaLZLnQZlWAc2VLhKs
         vHdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796942260; x=1797547060;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0qPjACytFl+k6m4jViEWb7hJO9/tXB3SKzeO6u00L24=;
        b=I1GE3A1yTzBwp7fQ/NeERyEOHXPjUUL7WTGPpSdXH7aO6DysPItewjfbndsdeQ3EVm
         8uKVZyvk/O5GrujBpRkRGM5fw7MosmdWwgv2Te3NxKi370Exnk5Cnv4ziKHsI68pXMJ0
         n3DvuL2Ngl/O5RRqq04PMYTIwCcICDKqo0S//dOq7Oil4ZqNaBunaFR1VTvT50vDnxaY
         V0C+pbMNYktCbc2uxhTM5Lq5ortdK/8YMljlgCgd2OzNc56ZTknxKeSVTbzI/hbZrwwP
         DiSUs5O4t43r72hp9+osq16nX7idn26Fjeo3vfV0fqwW9TFWyHCGh09Yn9tBrOzqLOFM
         Js/g==
X-Forwarded-Encrypted: i=1; AL+hErHMGMCF/zYRhcNWl32ckECPxohKhb7YVzhJJxqhZywjXlgAK8jAf9HbohYhsJnIO9ML5tpxBse2wteL@vger.kernel.org
X-Gm-Message-State: APuU4Z9+2INAU59BIPKhc9NEJ2QqvMVFpGX0kIH39M6D5TCPfPVfSaim
	VclNsK3kr7RWtjLUAKSKXEUV+j0H+CocElO9rhaO140877d2Qxg2PKJmDb5yyyWvSw==
X-Gm-Gg: AZFdTZcOIXudqLV4K6EQo/AxH6RLINieO+U2pn3Poh8Ncbepxp7I/cnc3D2Ds7Ah1+U
	BkL2Dy6/0YcMeXFQBfElcZW4YY0KPTK034PwXR/V+//YaKTY4AjlPmcykia4vVN4dVn7ywqShEK
	ZaXIjrtp6oN5SRL1Wr9DBbHdlhyR01jeOoKR9XNNCQ2eei1647/hN3EJYFJ9HoCcc/Ir/bPjpl4
	FfiI3XHjZnfivXCUjEgnvXOcioZw2GqeUttk+U4Z5S4JS7T5Jyd48voUtOjEpn/hMKPS83guNTI
	mnr3hig3AJKWmdxx+dt7vC+M4PvnYc4n/qnPascepf37T5vfh/xVMaixVfj074ftiXoujI9mznc
	vFhTvK/BYo4HO5PwQ44xu/x8FmGxKVd33o/XKbgy1Oha1pww4+0iWM2S2gq2bgn3oZZNXP77x5W
	cGQXPwCHpRMaEaByJvm1GWbyYtng8Q20Ze5+aHnji4p6sHfUcLb64Kzfp6hf2oAuorn631GQaWk
	D8dVXL9/ou9M3dagPHO9prh3OEomfN90jqZ/JhqbW84qcF0dWeh2/gKh9LfzHaepr1dA4mm3v6Z
	WfJldKLvcahX0fUITe7B8aqlw4uyeetBMaUmKb4=
X-Received: by 2002:a05:600c:468a:b0:4a3:5a91:5f61 with SMTP id 5b1f17b1804b1-4bc27a0dea4mr13284055e9.14.1796942259744;
        Thu, 10 Dec 2026 14:37:39 -0800 (PST)
Received: from [127.0.0.2] ([151.241.171.103])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e342348818sm1178027f8f.33.2026.12.10.14.37.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 14:37:39 -0800 (PST)
From: Michal Gorlas <michal.gorlas@9elements.com>
Date: Thu, 10 Dec 2026 23:36:19 +0100
Subject: [PATCH net-next v2 3/5] dt-bindings: net: add HPE GXP UMAC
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
Message-Id: <20261210-umac-v2-3-a046cb62323c@9elements.com>
References: <20261210-umac-v2-0-a046cb62323c@9elements.com>
In-Reply-To: <20261210-umac-v2-0-a046cb62323c@9elements.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=4822;
 i=michal.gorlas@9elements.com; h=from:subject:message-id;
 bh=f958OBn9eDJW8DTywWMI2EOBCDjHDalx8NLvKOY0eAs=;
 b=owEBbQKS/ZANAwAKAWKaksyA3pPLAcsmYgBrGymmZgxFdVoCeaRzeTeP+kD3JdOV/zPXn6vtf
 8hy2XVbjZiJAjMEAAEKAB0WIQTgoC0bQQLz7jVH2W9impLMgN6TywUCaxsppgAKCRBimpLMgN6T
 yxkRD/9cdoctdxMm/oGs/XxqdsoRHv4truuPVbox3JGWiNWhpelMKAnSQA43arz2B57/2SpMbOb
 Gui0mXauOxvQePZIzxZZanbksY6aLAWIlxXsXBV5chTIKC26FSN+agdGHzarNFO+m49MCvKtPd9
 4M6pwZULqIK/FOBgV36cCYDQuf/pBSeK1oDssK0654d0calti7rlRhHBraqj7PXlnMXILVZakse
 4AuOd3tDoVUTtuA0WZDfNIog4+0kBATCNRsOL3Hh6A+s2Ifgg5MWCCV7fBymr0+kIbC2DaL8zUD
 8vzEexgdeeyNR/t7z1+cEXWD82RMmmOTxaKMKqB+4q2Nyl4oOUpc0Ftuwj4kG14h3C7INY6Mnib
 Xb7oxJxGorvR+1rg5NiPWDKwV6vkpmjjO0UljNKWo8jFr402P1u1OVqYAQEYIfh7wb7VMxQp8RH
 2FYPl3AUJYiqCn0v0kCgqE+R881nWoI7TcrQjWhOWIYXtrZ9ynSpr0lsAWg0VRH9BWDUqnZp4t3
 jCwN0OhP05QsWY2P1poPJIbezd2ZZOVd+UWCM7qHO/YteDMFRDn3AO965Tb2cAyDGJGi4KM0eLe
 vCpPfwe9b7WJ0YShVTPZFgbGS2GHJC7tog4bwZl8UsPNkQYfjV1K9ElxJciS/fzV7EGiQEteaqZ
 wOlRDbX3ZYjh4yw==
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

