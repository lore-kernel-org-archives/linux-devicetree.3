Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796062387;
	b=TJGg8tdJeW0hqL2TnfbGzIWr3kkPKXYIcVCyWn17cuDgHaSXyKLvxg1d47obkJJChqhF
	 UFJLc3SIKnQqlFexV/bUNz/TwP9zpTCrwBtGn8zpqGetP/BfzLwdzqeYWiQmm07CfoIR2
	 tj/F1rvVVUvC5ruJ4K5P0+suy0hLwq3grOsFWcIKI1/qpTR019xz1kq/Izws8nKLJEceo
	 T/buKjuye+5NXNouPQ8GWVTa3eUH/RX2hrkSp9a4I+JZjdNyQBa6cKbYI5b1C49UKoQgb
	 GdXikY5jH0W9lJ3I5wXYhOnlh66m+z0ZEvJlkwi0IUFvOuX2KAjLrLA5o55zswKeE6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796062387;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=g56+Yp2TKqJ5xV2s8BFdZoIDvKQ0/BGu0qh6iDTvIhE=;
	b=NCxgt58dNlhenw5L2VfBVxorZzhJj+pYt0xaMAzXiOmnEMuGudLzxzjgjc7sUoIjnPnx
	 0NNugwHqB95yIK+nVeJo9WUPKbr3axPAj7eZky4qWIJMdN8pMLRZnhMYtY7ULX0B1EFvD
	 HViDSi/kmv8apQF5gkGBZH4lF1+goYa4XgwbinRU1zZbiMocUrjV5EMdSvj7uKclQBUNp
	 CLCybesaGpLsCe0EiqzcSi9GMlkprKFXz95/GyTq5v+0YjhLpEQX7YkfqxYKdbzFl+R6i
	 sFsyT+nSp1tQdOTiBnh2O7mNaPC+PogSODFtKjxjgZW5/YM9FMNfFNW/COcTICTL8Ag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="dVNPdO/q";
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 557CC606A33E
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 18:13:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 557CC606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dVNPdO/q
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bb666304fdso101997775e9.0
        for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 10:13:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796062385; x=1796667185; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=g56+Yp2TKqJ5xV2s8BFdZoIDvKQ0/BGu0qh6iDTvIhE=;
        b=dVNPdO/q/hl5nFBjdNCOo+4V8j9t7t40vWoDKlCg1UUNb98sv+kB18MpkS4fKcmTE/
         W2aejAP1iOtBzHHLbIuL86MUkmUZAqPjuLnaK+KwBTjm+LmpV8JzlNPQPci3HwPZtUf1
         6gEII8aVXYkLqJbQa94+vTp00L3sz4vk/XI/fsW3sD6tSsgAkbTC8tadf7Vz1l55IrCS
         +0cyLjIf1PgvBBwaTwlgzUo82QIQKEJ596OnPdXADcVSEgCLMyaiYn7tGJkn5ugiQxN+
         JFbMkr+UpWrH9s5KvyfFFVqtgoUP7dLsUHq0+JtySXa0O5P7dXDyXx8YbILAWu5993hF
         Di9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796062385; x=1796667185;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=g56+Yp2TKqJ5xV2s8BFdZoIDvKQ0/BGu0qh6iDTvIhE=;
        b=wteCaOJhOxH+nZ6ai5jpYe8e9sGb3/DmnQj8iwgnWUFJjWTiTgulCb+jmqhrua17we
         uTq6WcRAFxlRhRNZnfgxKWcvTFLXy2w2FKAbMB5NumO3HxryfCAIW2eB1f7FdslkDO7p
         D4d0+qqdfDtzgK66dutZ/qJZSMef/tLVoXRipbmVGt20v9nkwnWU0cIUeOF3y+LAv144
         bxIxiwzMCQSdaqwaYHcEGL+OpApuxT3uLvaKw8jjwHZUmrND1AaCP2vLI5zybISe0zYs
         2u2VEttemLfVbfgIaKI6VwKfI0ZRJbG5agZOpRYhnzfvq6xHY8MM/dNB/Hn/8GemwP/O
         0Tew==
X-Forwarded-Encrypted: i=1; AL+hErGcl0zG/+m05eUizw+5mKTPAlwILJeN7U3rNp3hDhCUgoUEoFIXmIPwLWZ9Spgw/+MLgNdL1CjNDKG0@vger.kernel.org
X-Gm-Message-State: APuU4Z+sNyFVORQTRgxq+8c85qsjlSPQhUwK1wjHZTp29/mey1kH5D7E
	GduY82aW0GoxbK03/yhJQlBgiULpD4rUbIPQfUh5t9VsvGg4ib7X2PKBSf6MQQ==
X-Gm-Gg: AZFdTZdKaJCQ4l6Q7TVevjDdGbbI/gQQ0/4ZHsUhZPOD8PYmTeYU0rzl/5pSfhHqCCU
	3Du7K2Kz9BaRX0u/EPcmyjYWYJfKryodv/lfsqDet7E+3Mde4Q/O63bqM3yJxvv40mzWAyFrnGT
	80TcU3Tr2hKX2SfM3Rqc7Sq6OBOek7c3Yfdc23Y1eJu/YDQr1ygTcG4aHWEQb2XeexcDeI9a2dK
	Ux69mOkd15/oNAicHYUS3GLexiJasW1KhwD+GCRBAdUPvr0gAJl2H7vqSUDcE+QTYemgsndQAU3
	qweQdv/XLadDDLkCcjmQFItbwCSLKUV/+XcN+cztEnHe83wGf5MxBqKjV1MlYuI7mFJL2fe6I/C
	Xg3SijJOzdmgOZ07OSg7YrZnXXt97cM5fkK/epSg93SlRqxESSWm5T0c0L5jukrMh+LONknwmi7
	WOmqmiD/diNWb+dqdy97V7SENnObymdwDjAE+3yPWI+lxBMTpKW0WQXoXfj8604bp2y4b2sVqOD
	sF8v5+o1GYw00qopmbPT6pZMdvvl4wismMOvEXbPDV4HVLnJXpktGk77ytbu4EDyV942jF34hBU
	4bDlJbWC4BVIK7wuXrPVfKfWl/FxOXSM6jFhFV9o5MNUG7Btsa2FrrfSGznFjRIvvsSeFG/ZqJY
	l2hR3LsVHdRfk0JlLICM/WYPQLSPAAH3/VA==
X-Received: by 2002:a05:600c:5303:b0:4ba:4928:8aec with SMTP id 5b1f17b1804b1-4bb88807d7cmr639641365e9.9.1796062384640;
        Mon, 30 Nov 2026 10:13:04 -0800 (PST)
Received: from Ansuel-XPS24.localdomain (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bb884b39b6sm881685715e9.12.2026.11.30.10.13.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 10:13:04 -0800 (PST)
From: Christian Marangi <ansuelsmth@gmail.com>
To: Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Felix Fietkau <nbd@nbd.name>,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Christian Marangi <ansuelsmth@gmail.com>,
	Conor Dooley <conor.dooley@microchip.com>
Subject: [PATCH v17 1/8] dt-bindings: clock: airoha: Document support for AN7583 clock
Date: Mon, 30 Nov 2026 19:12:46 +0100
Message-ID: <20261130181255.693022-2-ansuelsmth@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261130181255.693022-1-ansuelsmth@gmail.com>
References: <20261130181255.693022-1-ansuelsmth@gmail.com>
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

Document support for Airoha AN7583 clock. This is based on the EN7523
clock schema with the new requirement of the "airoha,chip-scu".

The register for clock and reset for normal system and PCIe are scattered
between the "SCU" and "chip SCU" registers (they are 2 different register
block, the name is taken from the programming guide)

- Chip SCU provide register access to some clk gate and clk rate
- SCU provide register for reset, PCIe clock, other clock gate and PHY
  SERDES.

Upcoming and current airoha clock driver all follow this pattern of
declaring one of the 2 register and use a sysconf for the other as the 2
register block are tighlty coupled.

EN7581 internally handle the syscon with a direct reference by the use of
syscon_regmap_lookup_by_compatible while AN7583 wants to make this
explicit in DT with the new "airoha,chip-scu" phandle.

Similar to EN7581, also AN7583 permit the selection of the serdes line.

Add additional binding for additional clock and reset lines.

Acked-by: Conor Dooley <conor.dooley@microchip.com>
Signed-off-by: Christian Marangi <ansuelsmth@gmail.com>
---
 .../bindings/clock/airoha,en7523-scu.yaml     | 26 ++++++++
 include/dt-bindings/clock/en7523-clk.h        |  3 +
 .../dt-bindings/reset/airoha,an7583-reset.h   | 65 +++++++++++++++++++
 3 files changed, 94 insertions(+)
 create mode 100644 include/dt-bindings/reset/airoha,an7583-reset.h

diff --git a/Documentation/devicetree/bindings/clock/airoha,en7523-scu.yaml b/Documentation/devicetree/bindings/clock/airoha,en7523-scu.yaml
index fc37786ac7ed..0d5f89187525 100644
--- a/Documentation/devicetree/bindings/clock/airoha,en7523-scu.yaml
+++ b/Documentation/devicetree/bindings/clock/airoha,en7523-scu.yaml
@@ -31,6 +31,7 @@ properties:
   compatible:
     items:
       - enum:
+          - airoha,an7583-scu
           - airoha,en7523-scu
           - airoha,en7581-scu
           - econet,en751221-scu
@@ -57,12 +58,37 @@ properties:
       available serdes port.
     const: 1
 
+  airoha,chip-scu:
+    $ref: /schemas/types.yaml#/definitions/phandle
+    description: phandle to the Chip SCU providing the registers required
+      for configuring and read the base clock sources, dividers  and
+      clock gates.
+
 required:
   - compatible
   - reg
   - '#clock-cells'
 
 allOf:
+  - if:
+      properties:
+        compatible:
+          const: airoha,an7583-scu
+
+    then:
+      properties:
+        reg:
+          maxItems: 1
+
+      required:
+        - airoha,chip-scu
+        - '#reset-cells'
+        - '#phy-cells'
+
+    else:
+      properties:
+        airoha,chip-scu: false
+
   - if:
       properties:
         compatible:
diff --git a/include/dt-bindings/clock/en7523-clk.h b/include/dt-bindings/clock/en7523-clk.h
index edfa64045f52..0fbbcb7b1b25 100644
--- a/include/dt-bindings/clock/en7523-clk.h
+++ b/include/dt-bindings/clock/en7523-clk.h
@@ -14,4 +14,7 @@
 
 #define EN7581_CLK_EMMC		8
 
+#define AN7583_CLK_MDIO0	9
+#define AN7583_CLK_MDIO1	10
+
 #endif /* _DT_BINDINGS_CLOCK_AIROHA_EN7523_H_ */
diff --git a/include/dt-bindings/reset/airoha,an7583-reset.h b/include/dt-bindings/reset/airoha,an7583-reset.h
new file mode 100644
index 000000000000..433a5c6180bf
--- /dev/null
+++ b/include/dt-bindings/reset/airoha,an7583-reset.h
@@ -0,0 +1,65 @@
+/* SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause) */
+/*
+ * Copyright (c) 2024 AIROHA Inc
+ * Author: Christian Marangi <ansuelsmth@gmail.com>
+ */
+
+#ifndef __DT_BINDINGS_RESET_CONTROLLER_AIROHA_AN7583_H_
+#define __DT_BINDINGS_RESET_CONTROLLER_AIROHA_AN7583_H_
+
+/* RST_CTRL2 */
+#define AN7583_XPON_PHY_RST		 0
+#define AN7583_GPON_OLT_RST		 1
+#define AN7583_CPU_TIMER2_RST		 2
+#define AN7583_HSUART_RST		 3
+#define AN7583_UART4_RST		 4
+#define AN7583_UART5_RST		 5
+#define AN7583_I2C2_RST			 6
+#define AN7583_XSI_MAC_RST		 7
+#define AN7583_XSI_PHY_RST		 8
+#define AN7583_NPU_RST			 9
+#define AN7583_TRNG_MSTART_RST		10
+#define AN7583_DUAL_HSI0_RST		11
+#define AN7583_DUAL_HSI1_RST		12
+#define AN7583_DUAL_HSI0_MAC_RST	13
+#define AN7583_DUAL_HSI1_MAC_RST	14
+#define AN7583_XPON_XFI_RST		15
+#define AN7583_WDMA_RST			16
+#define AN7583_WOE0_RST			17
+#define AN7583_HSDMA_RST		18
+#define AN7583_TDMA_RST			19
+#define AN7583_EMMC_RST			20
+#define AN7583_SOE_RST			21
+#define AN7583_XFP_MAC_RST		22
+#define AN7583_MDIO0_RST		23
+#define AN7583_MDIO1_RST		24
+/* RST_CTRL1 */
+#define AN7583_PCM1_ZSI_ISI_RST		25
+#define AN7583_FE_PDMA_RST		26
+#define AN7583_FE_QDMA_RST		27
+#define AN7583_PCM_SPIWP_RST		28
+#define AN7583_CRYPTO_RST		29
+#define AN7583_TIMER_RST		30
+#define AN7583_PCM1_RST			31
+#define AN7583_UART_RST			32
+#define AN7583_GPIO_RST			33
+#define AN7583_GDMA_RST			34
+#define AN7583_I2C_MASTER_RST		35
+#define AN7583_PCM2_ZSI_ISI_RST		36
+#define AN7583_SFC_RST			37
+#define AN7583_UART2_RST		38
+#define AN7583_GDMP_RST			39
+#define AN7583_FE_RST			40
+#define AN7583_USB_HOST_P0_RST		41
+#define AN7583_GSW_RST			42
+#define AN7583_SFC2_PCM_RST		43
+#define AN7583_PCIE0_RST		44
+#define AN7583_PCIE1_RST		45
+#define AN7583_CPU_TIMER_RST		46
+#define AN7583_PCIE_HB_RST		47
+#define AN7583_XPON_MAC_RST		48
+/* RST_PCIC */
+#define AN7583_PCIC_PERSTOUT0_RST	49
+#define AN7583_PCIC_PERSTOUT1_RST	50
+
+#endif /* __DT_BINDINGS_RESET_CONTROLLER_AIROHA_AN7583_H_ */
-- 
2.55.0

