Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796662626;
	b=j/5umq+MJ0UDyKsWc055D7oDoY8J/UuWQGheAe21/fIMMUxwl8UKRI3Snvr0jWThR8h9
	 Bb68CSXG4cwASaVZxJQMI74HwgOYZSEMC8C6s2iYcl/zXXSxwAH6whetr2uUIcpe/ibnj
	 Fr7t3ia3t1OvoDeylhQc62WjKLnMqkIIQJXMULw7wkBgdbkzIbh+paYzI1cMhBpzvm+JA
	 +iRRAP/1og/ZrdcMJaye6gJyDPxw0+347kdJc6x/zSUwkNC6wnOWShTLVmp/ppVAy6+3T
	 VjyOAfpNmbdnlbrGPz/WuuGshP+dw4kQ0rJ9XF73LOZ4f6SgaZqI7B0GzZHaTYY8sxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796662626;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=IioeBhNxBTiqcicfPmY4GuQBUayT3cPDGNA3LiltnBI=;
	b=W7Pbwg9gHDcrd8Y0jlDfp+esHLB554+sK5VXe3YQpZumAC1LPIKTQET3VEUNI4ArWK6t
	 CDPl/d3Vd/6J5pf0ljOvPjZvzNWukPI/45FHMWsQ2tHun3b+P1e859ww+RMxB3k4QOSpu
	 OLD6DfmMhefJNTznt/pxibZkpPJpUMk73F89IeZcouYvURkxHLRVKBXcOUnkmbpMhkmZZ
	 qSo4AVa+2INa+ZzOk9LVbkUxB9cae+F98HBntaYxB3MHp1bfXY54p2i++1UaqRWpeiDLU
	 j23FPiCjO2TJTQzVMN5sRXHvVxzYEsmEOAbf7wWnhHmt8MtnaK8v+VpGsZy1qlZGpBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gQChZjjX;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C86C3606A69F
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 16:57:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C86C3606A69F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gQChZjjX
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4a2000d5fb1so22053505e9.1
        for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 08:57:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796662624; x=1797267424; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IioeBhNxBTiqcicfPmY4GuQBUayT3cPDGNA3LiltnBI=;
        b=gQChZjjXJGIBRbAQJuxvlk8xW7xuGj8q8s4v8YwbfgZHZgJPC9S9xrDwTIMw5fsURS
         C7+8RC3CYJ9iGkvQyvSGM29u2bDQ82wqnOBiBLxQYz98IR3r6DHz3Q1I0hKHxplHmXj9
         M+kgwshUyuY+0eHuXeU9oQu8TtvKFbGnfhdzoHpemLXPV2arwoDMNtlC9cc6UJndwv6r
         6cG7x/uOs1zct+CEp0YbXjeHMg4wceXJu0JY8L/ixq4kG21vkwHvyAk5hz4NiuZGEnLj
         Q5dRiQ7ktXxafnphxxKDVdo+Dplp+rvP8BoJU0czW7G/yvonfMjEHgSMsutuQ4aTO7JA
         l9Lw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796662624; x=1797267424;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IioeBhNxBTiqcicfPmY4GuQBUayT3cPDGNA3LiltnBI=;
        b=YkLDtwWxuADbIQ/TpF0dhEPherFRIv9zbvpbDmUypRnthbz+N4xWGdROpPKVrtsRhF
         cDBd7+FqcTHClqIYC4NnGYauihEKto8NkeNxCEaTm4ZNAx5PlLCLaGbm4JEF1N/9SsCE
         U3cLM9KBmSiVXuvSao/P6FzUrJWzdXhdD31VcA4/c26HQzRDuP2m8qMVqtmoR0nhzJcS
         JwWDEZsTxtJSuh/HNcbw3aBkbRDDBVyX2lKo0d56aZFNpo0bM/NZ0lpAz0TW2SoOg7Ts
         wGXZtUFSAEJOrSHkp8QW5y9ek9cfnXsUlnXc5ubjjdLuHcOMcGHbpsLJkqiv1aKKxbje
         T/OA==
X-Forwarded-Encrypted: i=1; AL+hErGeQ9YB5mV1BnAMz5fAUmG3rzIfXoNeiuoB3P9nfh8DInUjhhBgtetDC88QIHtkvniibxEzA5plIDBt@vger.kernel.org
X-Gm-Message-State: APuU4Z+2YCgDb4eKXfxe5K+oW1M9mvE14RC+sRFgSWsVC3Ed3TAsMB+W
	sqlJ0D4oJkp4QY5nJdIB58BUd5YmlJhklz7k9SyHfH2SJVlB6Oq59MYQ+DuqQPTM
X-Gm-Gg: AZFdTZe7IFtQ8aMu6OjJZAVFf+hNg9JBO2U3A+gbwc1LqgU/+8zowPGyeSdzSt9AJ3B
	tSKX92Cq34I4fPk9z49JNPhfLwMxLAI80mZ8O2uyVZFfPlELS/txBEYijy7OxdI7lgUYAzFVJGK
	JFToMu86GMJR+ArtdpBLTKEB8UMwfqrYBR5EsvvJD6Qe6p0Iwm0XJXK6/wabyFIMst+FwOfQ88q
	GyRBd2N9gImZ5fBalwFpIAzm/C5E/HDn1//UT1GmVazARN7bDSzI/Uyq5h0+wGE5t2QpL4xJUAg
	SjOOJXn/5LfB96+XEA8IWST7Gj0vqcFlOQQCDqnfCjKp73k9A77Sw6NoYHrzs7NSvQJtCPyR6py
	NG5wDDA/d3bGNrxNMujy3uPVsV9w+DxBUEOjXRCLDO+Itfy3CtT3xGUFF8Oz7cAJduJkH1KO9uA
	sJHr1uYdbjE6CfRs72o16B+xdvniUcXxppxQi24byJBRFs9Oxt63d/VeXhOAzYUX+rNCujaS1Cw
	8BcuC1TYd0Mou9geljnR9lW0szOpB33su3E5gUaDwLxiU2HhWU2sSYe/gI0BUYjBba88cqDtsRq
	AvYqdHOYlMS/LbaGOOLohpiA9pFYeFXRI2ttQRDf6sGqeU4AZY/nBvEu/48I2LDimz2FEry6fw=
	=
X-Received: by 2002:a05:600c:a318:b0:4bc:696:ee68 with SMTP id 5b1f17b1804b1-4bc0696ef22mr4786125e9.7.1796662624173;
        Mon, 07 Dec 2026 08:57:04 -0800 (PST)
Received: from [192.168.1.100] ([2a00:1370:81aa:2314:e157:3256:2dc2:48fd])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1724ad3a5sm31884996f8f.9.2026.12.07.08.57.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 08:57:03 -0800 (PST)
From: Alexander Letuchiy <asalde.le1@gmail.com>
Date: Mon, 07 Dec 2026 19:56:05 +0300
Subject: [PATCH 17/19] clk: mediatek: Add MT6895 ccusys clock support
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
Message-Id: <20261207-clk-mt6895-v1-17-50b3bea13c96@gmail.com>
References: <20261207-clk-mt6895-v1-0-50b3bea13c96@gmail.com>
In-Reply-To: <20261207-clk-mt6895-v1-0-50b3bea13c96@gmail.com>
To: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, Lee Jones <lee@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-clk@vger.kernel.org, linux-mediatek@lists.infradead.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 mfd@lists.linux.dev, devicetree@vger.kernel.org
X-Mailer: b4 0.15.2

Add support for the clock gates of the MT6895 camera control unit
(CCU). The block is in the CAM_MAIN power domain, and SCPSYS needs its
larb gate as a subsys clock to switch that domain, as the vendor driver
does, so the controller can not depend on it and does not use runtime
PM.

Signed-off-by: Alexander Letuchiy <asalde.le1@gmail.com>
---
 drivers/clk/mediatek/Kconfig          |  7 +++++
 drivers/clk/mediatek/Makefile         |  1 +
 drivers/clk/mediatek/clk-mt6895-ccu.c | 59 +++++++++++++++++++++++++++++++++++
 3 files changed, 67 insertions(+)

diff --git a/drivers/clk/mediatek/Kconfig b/drivers/clk/mediatek/Kconfig
index 86a9b5d6253d..3cc889706693 100644
--- a/drivers/clk/mediatek/Kconfig
+++ b/drivers/clk/mediatek/Kconfig
@@ -390,6 +390,13 @@ config COMMON_CLK_MT6895_CAMSYS
 	help
 	  This driver supports MediaTek MT6895 camsys clocks.
 
+config COMMON_CLK_MT6895_CCUSYS
+	tristate "Clock driver for MediaTek MT6895 ccusys"
+	depends on COMMON_CLK_MT6895
+	default COMMON_CLK_MT6895
+	help
+	  This driver supports MediaTek MT6895 ccusys clocks.
+
 config COMMON_CLK_MT6895_IMP_IIC_WRAP
 	tristate "Clock driver for MediaTek MT6895 imp_iic_wrap"
 	depends on COMMON_CLK_MT6895
diff --git a/drivers/clk/mediatek/Makefile b/drivers/clk/mediatek/Makefile
index 1acc505fe9ff..f30346fb5a39 100644
--- a/drivers/clk/mediatek/Makefile
+++ b/drivers/clk/mediatek/Makefile
@@ -38,6 +38,7 @@ obj-$(CONFIG_COMMON_CLK_MT6895) += clk-mt6895-apmixedsys.o clk-mt6895-topckgen.o
 				   clk-mt6895-infra_ao.o clk-mt6895-peri_ao.o \
 				   clk-mt6895-vlpckgen.o
 obj-$(CONFIG_COMMON_CLK_MT6895_CAMSYS) += clk-mt6895-cam.o
+obj-$(CONFIG_COMMON_CLK_MT6895_CCUSYS) += clk-mt6895-ccu.o
 obj-$(CONFIG_COMMON_CLK_MT6895_IMP_IIC_WRAP) += clk-mt6895-imp_iic_wrap.o
 obj-$(CONFIG_COMMON_CLK_MT6895_IMGSYS) += clk-mt6895-img.o
 obj-$(CONFIG_COMMON_CLK_MT6895_MDPSYS) += clk-mt6895-mdpsys.o
diff --git a/drivers/clk/mediatek/clk-mt6895-ccu.c b/drivers/clk/mediatek/clk-mt6895-ccu.c
new file mode 100644
index 000000000000..21c83c7afb79
--- /dev/null
+++ b/drivers/clk/mediatek/clk-mt6895-ccu.c
@@ -0,0 +1,59 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Copyright (c) 2021 MediaTek Inc.
+ * Author: Ren-Ting Wang <ren-ting.wang@mediatek.com>
+ * Copyright (c) 2026 Alexander Letuchiy <asalde.le1@gmail.com>
+ */
+#include <dt-bindings/clock/mediatek,mt6895-clock.h>
+
+#include <linux/clk-provider.h>
+#include <linux/module.h>
+#include <linux/platform_device.h>
+
+#include "clk-gate.h"
+#include "clk-mtk.h"
+
+static const struct mtk_gate_regs ccu_cg_regs = {
+	.set_ofs = 0x4,
+	.clr_ofs = 0x8,
+	.sta_ofs = 0x0,
+};
+
+#define GATE_CCU(_id, _name, _parent, _shift)				\
+	GATE_MTK_FLAGS(_id, _name, _parent, &ccu_cg_regs, _shift,	\
+		       &mtk_clk_gate_ops_setclr, CLK_OPS_PARENT_ENABLE)
+
+static const struct mtk_gate ccu_clks[] = {
+	GATE_CCU(CLK_CCU_LARB19, "ccu_larb19", "ccusys_sel", 0),
+	GATE_CCU(CLK_CCU_AHB, "ccu_ahb", "ccusys_sel", 1),
+	GATE_CCU(CLK_CCUSYS_CCU0, "ccusys_ccu0", "ccusys_sel", 2),
+	GATE_CCU(CLK_CCUSYS_CCU1, "ccusys_ccu1", "ccusys_sel", 3),
+};
+
+/*
+ * SCPSYS needs the ccu larb gate to switch the CAM_MAIN domain, so this
+ * controller must not depend on that domain.
+ */
+static const struct mtk_clk_desc ccu_desc = {
+	.clks = ccu_clks,
+	.num_clks = ARRAY_SIZE(ccu_clks),
+};
+
+static const struct of_device_id of_match_clk_mt6895_ccu[] = {
+	{ .compatible = "mediatek,mt6895-ccusys", .data = &ccu_desc },
+	{ /* sentinel */ }
+};
+MODULE_DEVICE_TABLE(of, of_match_clk_mt6895_ccu);
+
+static struct platform_driver clk_mt6895_ccu_drv = {
+	.probe = mtk_clk_simple_probe,
+	.remove = mtk_clk_simple_remove,
+	.driver = {
+		.name = "clk-mt6895-ccu",
+		.of_match_table = of_match_clk_mt6895_ccu,
+	},
+};
+module_platform_driver(clk_mt6895_ccu_drv);
+
+MODULE_DESCRIPTION("MediaTek MT6895 ccusys clocks driver");
+MODULE_LICENSE("GPL");

-- 
2.56.1

