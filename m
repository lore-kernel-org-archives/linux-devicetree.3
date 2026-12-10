Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796900295;
	b=a9xCdFxqjtOgmz5jeQfG38H7ddhT5+deMaV7YbLbC/HcPg4Bv0BqBYyN2PaNriHrcnVe
	 4V4lpM0NzDd5wrBU9ZmExnvXRodLFSQDvSJcaj9h1KZ/0kdxKEaeaFjG1F9gpn7+SNUDw
	 6goeFEnDu9+cN5J8bYRKYihbZ80kE8FuKRWytebnD7xYXx7RHE9B6p0Ix2a465oHqp4uq
	 6rAIGWESQVoDnZm0EL353+8dS7VyxYLVL0SyiqezgE1EdEEauTouSorgm/DNTyBfxWCw2
	 Q9ykIMx4G0p3VjSeFoKgpdvjc6mnNqcvIecp5l2SI3a6jvU81OT5+v1RdXyz0IwG0lA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796900295;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=EnPxseqMOT1NTyydXeTCkqvnaYHSimTqG6JQm7+dEy0=;
	b=Cu8ARdHYI9cy2Y5ZLYhH25lM/cJG+Qzwr7WpguSDULUuoCaWQoDJzS1Shhl0k0lH7utT
	 MmJTD0/vVvTMR6mlBdfrpTkuigf7loQ+jGo1ct/uXn9EYdaRoLrWrdlqr8foqHn4AjBGl
	 fD/jWNUGhd2gO27ZBrLB6msbfSMPu18QDRpVMdSrslA5CcVelet3gu8CDj0BXOL8bIBrk
	 FCQ+2Af4VMtD3cK07NIA1fFKOroS7NKPkTZy/CVE8W1E7BVeev4tGmkVWRXmPQcJh54tb
	 3Q015WqgZ/wfSiaGBjlwpSObrmPK64K2TxEE7ohbpLVR6vW+sh0YSEJOzwEsKFeNwfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=ccbE8Gbn;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBC0E606A33E
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 10:58:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CBC0E606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=ccbE8Gbn
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 2AA42C08CBC;
	Thu, 10 Dec 2026 10:58:27 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id AA63A604ED;
	Thu, 10 Dec 2026 10:58:12 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 426FA11ED2757;
	Thu, 10 Dec 2026 11:58:10 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796900291; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=EnPxseqMOT1NTyydXeTCkqvnaYHSimTqG6JQm7+dEy0=;
	b=ccbE8Gbnp2+NFIN4zh6LPQ6MzaVK+Ya5SzpUAFMRFgsOPGgFq8TzgSfhqgSY2W/PcFWgSZ
	1urL1Ck2CJ+zPAoIBpdAG4SRdIBhTyH0By0Q9np5riUW+A1ct6a8Z+M6sua0tEF6CsKu4q
	Ne2TRArAfn/ZHPdvp9hcBBNB6v19Pfkb19idqtGt1ockigeVns627LbbcJRWaGblFPJ11U
	SzTNH1TyfBnX3ZYWKp4A11T5y+jfK791hHBoRkzhC1gkoGEMMNDLcBdXRiEJEz/0LTIm6z
	UhZ/tr6kOny7a6cNKaeZFJwDzG4nmuI6mv7/eE5xSv7iIdlfmW1VqxFpxCEgQw==
From: =?utf-8?q?Beno=C3=AEt_Monin?= <benoit.monin@bootlin.com>
Date: Thu, 10 Dec 2026 11:57:33 +0100
Subject: [PATCH 2/4] dt-bindings: clock: add Metanoia MT2824 CFG gate
 clocks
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261210-mt2824-clk-v1-2-3b9858947189@bootlin.com>
References: <20261210-mt2824-clk-v1-0-3b9858947189@bootlin.com>
In-Reply-To: <20261210-mt2824-clk-v1-0-3b9858947189@bootlin.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Jun Chang <jun.chang@metanoia-comm.com>
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 =?utf-8?q?Randolph_Sheng-Kai_Lin=28=E6=9E=97=E8=81=96=E5=87=B1=29?= <randolph@andestech.com>, 
 linux-clk@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 =?utf-8?q?Beno=C3=AEt_Monin?= <benoit.monin@bootlin.com>
X-Mailer: b4 0.16.0
X-Last-TLS-Session-Version: TLSv1.3

Document the MT2824 CFG clock gate provider. In hardware the gates are
a sub-block at offset 0x404 of the shared CFG system controller. The
gate provider consumes the platform clock pclk/2 and pclk/4 dividers
and exposes the peripheral gates.

Co-developed-by: Jun Chang <jun.chang@metanoia-comm.com>
Signed-off-by: Jun Chang <jun.chang@metanoia-comm.com>
Signed-off-by: Benoît Monin <benoit.monin@bootlin.com>
---
 .../bindings/clock/metanoia,mt2824-cfg-clk.yaml    | 64 ++++++++++++++++++++++
 .../dt-bindings/clock/metanoia,mt2824-cfg-clk.h    | 37 +++++++++++++
 2 files changed, 101 insertions(+)

diff --git a/Documentation/devicetree/bindings/clock/metanoia,mt2824-cfg-clk.yaml b/Documentation/devicetree/bindings/clock/metanoia,mt2824-cfg-clk.yaml
new file mode 100644
index 000000000000..dc6f49c75a34
--- /dev/null
+++ b/Documentation/devicetree/bindings/clock/metanoia,mt2824-cfg-clk.yaml
@@ -0,0 +1,64 @@
+# SPDX-License-Identifier: (GPL-2.0 OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/clock/metanoia,mt2824-cfg-clk.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Metanoia MT2824 CFG Clock Gates
+
+maintainers:
+  - Jun Chang <jun.chang@metanoia-comm.com>
+
+description:
+  The MT2824 CFG block is a shared system controller (syscon/simple-mfd).
+  The clock gates described here are a sub-block of the CFG register
+  space. The gate provider consumes the platform clock dividers and
+  exposes one gate clock per peripheral.
+
+  The parent "metanoia,mt2824-cfg" syscon node is described by its own
+  binding.
+
+properties:
+  compatible:
+    const: metanoia,mt2824-cfg-clk
+
+  reg:
+    maxItems: 1
+
+  clocks:
+    items:
+      - description: platform clock divided by 2
+      - description: platform clock divided by 4
+
+  clock-names:
+    items:
+      - const: pclk-div2
+      - const: pclk-div4
+
+  '#clock-cells':
+    const: 1
+    description:
+      See <dt-bindings/clock/metanoia,mt2824-cfg-clk.h> for the valid indices.
+
+required:
+  - compatible
+  - reg
+  - clocks
+  - clock-names
+  - '#clock-cells'
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/clock/metanoia,mt2824-pll.h>
+
+    /* Child at offset 0x404 of the MT2824 CFG system controller */
+    clock-controller@404 {
+        compatible = "metanoia,mt2824-cfg-clk";
+        reg = <0x404 0x4>;
+        clocks = <&pll MT2824_PLL_PCLK_DIV2>,
+                 <&pll MT2824_PLL_PCLK_DIV4>;
+        clock-names = "pclk-div2", "pclk-div4";
+        #clock-cells = <1>;
+    };
diff --git a/include/dt-bindings/clock/metanoia,mt2824-cfg-clk.h b/include/dt-bindings/clock/metanoia,mt2824-cfg-clk.h
new file mode 100644
index 000000000000..5557373b0c0e
--- /dev/null
+++ b/include/dt-bindings/clock/metanoia,mt2824-cfg-clk.h
@@ -0,0 +1,37 @@
+/* SPDX-License-Identifier: GPL-2.0 OR BSD-2-Clause */
+/*
+ * Copyright (C) 2026 Metanoia Communications Inc.
+ */
+
+#ifndef _DT_BINDINGS_CLOCK_METANOIA_MT2824_CFG_CLK_H
+#define _DT_BINDINGS_CLOCK_METANOIA_MT2824_CFG_CLK_H
+
+#define MT2824_CLK_GPIO		0
+#define MT2824_CLK_DMA		1
+#define MT2824_CLK_QSPI		2
+#define MT2824_CLK_SPI0		3
+#define MT2824_CLK_SPI1		4
+#define MT2824_CLK_SPI2		5
+#define MT2824_CLK_SPI3		6
+#define MT2824_CLK_SPI4		7
+#define MT2824_CLK_SPI5		8
+#define MT2824_CLK_SPI6		9
+#define MT2824_CLK_SPI7		10
+#define MT2824_CLK_I2C0		11
+#define MT2824_CLK_I2C1		12
+#define MT2824_CLK_I2C2		13
+#define MT2824_CLK_UART0	14
+#define MT2824_CLK_UART1	15
+#define MT2824_CLK_UART2	16
+#define MT2824_CLK_UART3	17
+#define MT2824_CLK_LVDS0	18
+#define MT2824_CLK_LVDS1	19
+#define MT2824_CLK_IQB		20
+#define MT2824_CLK_DPD0		21
+#define MT2824_CLK_DPD1		22
+#define MT2824_CLK_OTG		23
+#define MT2824_CLK_MSHC		24
+
+#define MT2824_CLK_NR_CLKS	25
+
+#endif /* _DT_BINDINGS_CLOCK_METANOIA_MT2824_CFG_CLK_H */

-- 
2.56.1

