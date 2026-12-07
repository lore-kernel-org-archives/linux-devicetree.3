Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796662590;
	b=pEa+kBdqyMXTF2uGq/oKnck24mrKrmkJq+TQTl0zKCnt3g7MIxn4hsiDe1qMtCaR+eZd
	 4tb3JFV5F5Q4igvptdS3Am+dTZ9N2M7MTKiWnU9BrTRDwHZP7bDr3qcZLaf6IcVPrEWNb
	 qdQpsPaLjyFgZwhPciyWeYKn1PxUitx8jwfyDflBU5IVO5cnQphdkkunkzeW+oVMiQjYa
	 yd3H2ERzSQCdj/Ao/PdecqFduKrfDyX7BbHXYAei+AR2cJHGAq++HQFejnE0/zXAGGws6
	 abKyQRsWcTRoAU6jb+qcUtP0z1kxYeEvz9XK9OvWPD0Y4FhKcBYv6rfvbFTqUQTtjsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796662590;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=+3jX3dSoIctd9KqTYkDDHmCXYIFyb8SGsKhkQBgn/o0=;
	b=nQUJnb/knyOcM8YoKIHFXN7nVEWMmkt4+oNRTSSb8nGvQ0VxEfBIq/2dBQwKdyIiFZ0s
	 Oq5OyGbM8K1Scm9VLYAEe0zh4q0y/EcCNRl7+WPA0+Yl458iBmMLO2wiqBUCzQDoJ0c8O
	 rukJyQxbzCERSvfomhjUG7CG1+hUfYivJ558e3VY3Yi3ftI5C4bTjTBzeivQ4e/sg1V8R
	 1HvhQJZB18Iu4nb92e6W0S+Bw3IYulf55YifE3S77mxgD8daSRPJRsuzp+0FSBaUqVmvA
	 7Cqk+Zt5UoD12wG4XwxMcEtFspSxo2+EqBHqYOsT7De87Hy1Xob73gimh1SP1MlQAAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aCymwEGg;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B886C606A334
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 16:56:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B886C606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aCymwEGg
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bb61185057so20489095e9.1
        for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 08:56:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796662588; x=1797267388; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+3jX3dSoIctd9KqTYkDDHmCXYIFyb8SGsKhkQBgn/o0=;
        b=aCymwEGgs2zHcF3eXZCNG2ScyawvundYsMBWGuT2PohU21/a+Ok2D5Ma6ohvURqyuU
         w0p3jkc/NAlt+KRhiMoXY9QP9coVf+pgVR0E2eQbbj8AqbNd4EAqvoB8dO3bu18POoKd
         Ej0Xbq2pTKB5Mh5VU7RWuRWgAIlrVPNV6Vubw6qaI+Ay66F1dX6RPNioeX/WY7BLwtSJ
         0kvAVcpJxmL+/hEU9ALpYUvNb7yKgYqJxnPwQz9ndgKZFa17K3hCckn4C/shuju0ufh0
         8WSKzzRaLz17PcpovPyTii1YRI3NEdF9JIsPOxeTQgjgmBWOaZ7+NZsZszwLBjt+r+Jl
         4DXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796662588; x=1797267388;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+3jX3dSoIctd9KqTYkDDHmCXYIFyb8SGsKhkQBgn/o0=;
        b=NsJAPQQ//XCE9+qwFodzl/jLyQA/pMkFoXH7Jr/ijPt0zwGTQku3ttQ1m75FouxbMK
         EafjeA5DkhTnFySpQqk71HzA36H17RGN8pRl1NKdKgvILy82KVgmnKfQf+i4iNiN6mT2
         hKFwn7DEN1RgqrKzbOu8a3BvsWl5XtikXfJyqSI6gJQq4VfMuaUmQDW/fizP2kWyCmEJ
         kuJN9x8zFIRfELU9KZa0PI8DnfQjXdHGRuVfZYm/RFV2tJjZuu/zswvSJTXpbiomNN7C
         ZeNCPJd8+pgvHuYqrdUWeoOC0k7dDx6zp/0LpU8UkRhoyFw5s0MGuN39RBPCYKNLQwpt
         Q3AQ==
X-Forwarded-Encrypted: i=1; AL+hErF65sMSN4LGLT6fCDfP5ysRXRC4lGiKOdf1j68Ldk8HmGWMsdaWBinpAFqPla2ipvzahs4z5mjb8sFS@vger.kernel.org
X-Gm-Message-State: APuU4Z9EU5qgGWAgnOckyLEpJkTMY/460D/OPJjYzjFZ8lrFXL6lP7TE
	maBHHSwMkwCdarLDzvPASNXZwaz9JgI1YC+vS++KUtd9IMO/bUDvDciRu7lBEygj
X-Gm-Gg: AZFdTZcYno/ruo+v5SsV2ZfxEQlQpbFXuYVQ6jyXZ8QkNSdZA6Wz/H1LgT7nWnj0sE1
	ayWRA8bI3CUj0quqWZaexsUabdS10sYq7OM0ZZxFXBw8iRtbegoZo1n/oFQMzsReAnAn56SEpKB
	qQkCjmqlgTwgts3a4RVKvR2pxN1SIBIZ1d2jpBLvED3lHI/UpsFpX2RW2LnLAD/JW3FHQvJVEyO
	xjsKll9LaSpYgr04i+oaC7uFqlHSIxCW2ZU/y7zEsZaX41uNNhDEDKiQYScxDOGlqIc/3vS/zWm
	ah919tNlKAFa9Z5nVZhrAuCHqRkfysUD0VU3pYJUSyH5tbapkqV9hqsULwiwGqkHGJ31LOxao95
	rhS6Z6IMzzxYiyDJ1kspTRubRQHvfqRflIaqfCs9hWsbmbTjJ3PS/qbzBYzgPHg6mBKSNqdxkoX
	I/AZvBvguuPhfez8UcrIXTwJPyekoKEpD5b33Yxj6C+3T3oLDHEP4oup3d+DHzfd1AjpVu+gB+B
	Mo7ttoS/ZNVQDnxv3JAXF11Oc1U0nuQECJF7gm3NaMKyFp2fewHPfis5Gqbt2W5F4t4/uq218fb
	YkUoPIJMvEWx8Qv0Q5o38g5JquuTv+8AzFBUIclNhJ6ezNFohQFBN9Y+ppgF02IFLDRWKJXX
X-Received: by 2002:a05:600c:670d:b0:4a2:5ca:767f with SMTP id 5b1f17b1804b1-4bbeb6ef3a8mr222911545e9.4.1796662588220;
        Mon, 07 Dec 2026 08:56:28 -0800 (PST)
Received: from [192.168.1.100] ([2a00:1370:81aa:2314:e157:3256:2dc2:48fd])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1724ad3a5sm31884996f8f.9.2026.12.07.08.56.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 08:56:27 -0800 (PST)
From: Alexander Letuchiy <asalde.le1@gmail.com>
Date: Mon, 07 Dec 2026 19:55:56 +0300
Subject: [PATCH 08/19] clk: mediatek: Add MT6895 pericfg_ao clock support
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
Message-Id: <20261207-clk-mt6895-v1-8-50b3bea13c96@gmail.com>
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

Add the driver for the MT6895 pericfg_ao clock gates. Unlike the
pericfg_ao of other recent MediaTek SoCs, each gate group has no
separate set and clear registers: a single register gates the clocks
whose bits are set.

The vendor driver parents the gates of the second USB port to the muxes
of the first one, usb_sel and ssusb_xhci_sel. Parent them to usb_1p_sel
and ssusb_xhci_1p_sel instead: the second port does not release its sys
clock domain from reset while usb_1p_sel is gated, nor its xhci clock
domain while ssusb_xhci_1p_sel is gated, whatever the state of usb_sel
and ssusb_xhci_sel.

Signed-off-by: Alexander Letuchiy <asalde.le1@gmail.com>
---
 drivers/clk/mediatek/Makefile             |   2 +-
 drivers/clk/mediatek/clk-mt6895-peri_ao.c | 107 ++++++++++++++++++++++++++++++
 2 files changed, 108 insertions(+), 1 deletion(-)

diff --git a/drivers/clk/mediatek/Makefile b/drivers/clk/mediatek/Makefile
index 9a280915976f..06db20ffaac2 100644
--- a/drivers/clk/mediatek/Makefile
+++ b/drivers/clk/mediatek/Makefile
@@ -35,7 +35,7 @@ obj-$(CONFIG_COMMON_CLK_MT6797_MMSYS) += clk-mt6797-mm.o
 obj-$(CONFIG_COMMON_CLK_MT6797_VDECSYS) += clk-mt6797-vdec.o
 obj-$(CONFIG_COMMON_CLK_MT6797_VENCSYS) += clk-mt6797-venc.o
 obj-$(CONFIG_COMMON_CLK_MT6895) += clk-mt6895-apmixedsys.o clk-mt6895-topckgen.o \
-				   clk-mt6895-infra_ao.o
+				   clk-mt6895-infra_ao.o clk-mt6895-peri_ao.o
 obj-$(CONFIG_COMMON_CLK_MT2701) += clk-mt2701.o
 obj-$(CONFIG_COMMON_CLK_MT2701_AUDSYS) += clk-mt2701-aud.o
 obj-$(CONFIG_COMMON_CLK_MT2701_BDPSYS) += clk-mt2701-bdp.o
diff --git a/drivers/clk/mediatek/clk-mt6895-peri_ao.c b/drivers/clk/mediatek/clk-mt6895-peri_ao.c
new file mode 100644
index 000000000000..4b0e86e118f1
--- /dev/null
+++ b/drivers/clk/mediatek/clk-mt6895-peri_ao.c
@@ -0,0 +1,107 @@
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
+static const struct mtk_gate_regs perao0_cg_regs = {
+	.set_ofs = 0x3c,
+	.clr_ofs = 0x3c,
+	.sta_ofs = 0x3c,
+};
+
+static const struct mtk_gate_regs perao1_cg_regs = {
+	.set_ofs = 0x40,
+	.clr_ofs = 0x40,
+	.sta_ofs = 0x40,
+};
+
+#define GATE_PERAO0(_id, _name, _parent, _shift)			\
+	GATE_MTK(_id, _name, _parent, &perao0_cg_regs, _shift,		\
+		 &mtk_clk_gate_ops_no_setclr)
+
+#define GATE_PERAO1(_id, _name, _parent, _shift)			\
+	GATE_MTK(_id, _name, _parent, &perao1_cg_regs, _shift,		\
+		 &mtk_clk_gate_ops_no_setclr)
+
+static const struct mtk_gate perao_clks[] = {
+	/* PERAO0 */
+	GATE_PERAO0(CLK_PERI_AO_UART0, "peri_ao_uart0", "uart_sel", 0),
+	GATE_PERAO0(CLK_PERI_AO_UART1, "peri_ao_uart1", "uart_sel", 1),
+	GATE_PERAO0(CLK_PERI_AO_UART2, "peri_ao_uart2", "uart_sel", 2),
+	GATE_PERAO0(CLK_PERI_AO_PWM_HCLK, "peri_ao_pwm_hclk",
+		    "peri_axi_sel", 8),
+	GATE_PERAO0(CLK_PERI_AO_PWM_BCLK, "peri_ao_pwm_bclk", "pwm_sel", 9),
+	GATE_PERAO0(CLK_PERI_AO_PWM_FBCLK1, "peri_ao_pwm_fbclk1",
+		    "pwm_sel", 10),
+	GATE_PERAO0(CLK_PERI_AO_PWM_FBCLK2, "peri_ao_pwm_fbclk2",
+		    "pwm_sel", 11),
+	GATE_PERAO0(CLK_PERI_AO_PWM_FBCLK3, "peri_ao_pwm_fbclk3",
+		    "pwm_sel", 12),
+	GATE_PERAO0(CLK_PERI_AO_PWM_FBCLK4, "peri_ao_pwm_fbclk4",
+		    "pwm_sel", 13),
+	GATE_PERAO0(CLK_PERI_AO_BTIF, "peri_ao_btif", "peri_axi_sel", 14),
+	GATE_PERAO0(CLK_PERI_AO_DISP, "peri_ao_disp", "disp_pwm_sel", 15),
+	GATE_PERAO0(CLK_PERI_AO_DISP_H, "peri_ao_disp_h", "disp_pwm_sel", 16),
+	GATE_PERAO0(CLK_PERI_AO_SPI0_BCLK, "peri_ao_spi0_bclk", "spi_sel", 17),
+	GATE_PERAO0(CLK_PERI_AO_SPI1_BCLK, "peri_ao_spi1_bclk", "spi_sel", 18),
+	GATE_PERAO0(CLK_PERI_AO_SPI2_BCLK, "peri_ao_spi2_bclk", "spi_sel", 19),
+	GATE_PERAO0(CLK_PERI_AO_SPI3_BCLK, "peri_ao_spi3_bclk", "spi_sel", 20),
+	GATE_PERAO0(CLK_PERI_AO_SPI4_BCLK, "peri_ao_spi4_bclk", "spi_sel", 21),
+	GATE_PERAO0(CLK_PERI_AO_SPI5_BCLK, "peri_ao_spi5_bclk", "spi_sel", 22),
+	GATE_PERAO0(CLK_PERI_AO_SPI6_BCLK, "peri_ao_spi6_bclk", "spi_sel", 23),
+	GATE_PERAO0(CLK_PERI_AO_SPI7_BCLK, "peri_ao_spi7_bclk", "spi_sel", 24),
+	/* PERAO1 */
+	GATE_PERAO1(CLK_PERI_AO_DMA_BCLK, "peri_ao_dma_bclk",
+		    "peri_axi_sel", 5),
+	GATE_PERAO1(CLK_PERI_AO_USB_FRMC, "peri_ao_usb_frmc",
+		    "univpll_192m_d4", 8),
+	GATE_PERAO1(CLK_PERI_AO_USB_SYS, "peri_ao_usb_sys", "usb_sel", 10),
+	GATE_PERAO1(CLK_PERI_AO_USB_XHCI, "peri_ao_usb_xhci",
+		    "ssusb_xhci_sel", 11),
+	GATE_PERAO1(CLK_PERI_AO_USB1P_FRMC, "peri_ao_usb1p_frmc",
+		    "univpll_192m_d4", 15),
+	GATE_PERAO1(CLK_PERI_AO_USB1P_SYS, "peri_ao_usb1p_sys",
+		    "usb_1p_sel", 17),
+	GATE_PERAO1(CLK_PERI_AO_USB1P_XHCI, "peri_ao_usb1p_xhci",
+		    "ssusb_xhci_1p_sel", 18),
+	GATE_PERAO1(CLK_PERI_AO_MSDC1, "peri_ao_msdc1", "msdc30_1_sel", 21),
+	GATE_PERAO1(CLK_PERI_AO_MSDC1_HCLK, "peri_ao_msdc1_hclk",
+		    "peri_axi_sel", 22),
+	GATE_PERAO1(CLK_PERI_AO_MSDC2, "peri_ao_msdc2", "msdc30_2_sel", 23),
+	GATE_PERAO1(CLK_PERI_AO_MSDC2_HCLK, "peri_ao_msdc2_hclk",
+		    "peri_axi_sel", 24),
+};
+
+static const struct mtk_clk_desc perao_desc = {
+	.clks = perao_clks,
+	.num_clks = ARRAY_SIZE(perao_clks),
+};
+
+static const struct of_device_id of_match_clk_mt6895_peri_ao[] = {
+	{ .compatible = "mediatek,mt6895-pericfg-ao", .data = &perao_desc },
+	{ /* sentinel */ }
+};
+MODULE_DEVICE_TABLE(of, of_match_clk_mt6895_peri_ao);
+
+static struct platform_driver clk_mt6895_peri_ao_drv = {
+	.probe = mtk_clk_simple_probe,
+	.remove = mtk_clk_simple_remove,
+	.driver = {
+		.name = "clk-mt6895-peri_ao",
+		.of_match_table = of_match_clk_mt6895_peri_ao,
+	},
+};
+module_platform_driver(clk_mt6895_peri_ao_drv);
+
+MODULE_DESCRIPTION("MediaTek MT6895 peripheral clocks driver");
+MODULE_LICENSE("GPL");

-- 
2.56.1

