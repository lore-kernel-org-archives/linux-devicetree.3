Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796662607;
	b=0AEVVPI9Nm81J6zQ4/2yA+8Y8jpKSezvpusqNJ05jnu0PO7y4Jh5pLGjlo3Kqf69kpNG
	 aBvEihV+xfZqrefbH5Fhl41NN73UPWwVFJzbos2QRJPHb9VdE2mWINRFAZRp952zBhxy2
	 HVCO2akRaYuKSl38OC5Itn0RkHo7Cdsz43ZBFc922KmWdZPmvqtr84kwvgQq5Tl4tZN6+
	 hrhghmJ0huZXkGkLPuJJSX8VZiv0L7h7Ewu7ZHH2XDtmrkZWweMVHWD5nb8dKXmXZ+Kad
	 1yGCnNZZeVft9QvXgXk/TCInCcoBYlB9dePmrC5aajBOP0Z1tsLUpOA310GYvBwT1mw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796662607;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=FEIXieNt5xZhZ20n3FuZhf7hr46gvM9OHVUuGrOwJao=;
	b=lkWAmp4rqZrzl/Ug+eGv5T3zIJzcSB6U8nJaY0VTpw0SxbDD5hZJWnjX5yU93THKVGW+
	 SptixEo4qoDxBN7NWJr6Q0uNCLjkVBgizgGfBUHnYDZI2XQLpJzRuH/9UrJ3YDSQeicu3
	 FQgPJhaaFoRJz8xFyrgCVPdGJ5Spp8E8frFWKHmeGvkC8JRnXP5a0HFZKXQgJy+Nhl13e
	 8QboIxm2H6ZJhH8DltJn5lTxQYFGD+X/p3+P99U38lEwGIIVGIBoqfhyup1X0aUCwiSYh
	 UMOVHk+R/hTIQSTNUe0QsiziD8iBUdOYONhtvuCOeurcTdQ1GR1v5TGIT2YWJYce3aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hlSi7QXd;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DB9D606A339
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 16:56:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6DB9D606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hlSi7QXd
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-492f0a1b685so3087725f8f.0
        for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 08:56:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796662605; x=1797267405; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FEIXieNt5xZhZ20n3FuZhf7hr46gvM9OHVUuGrOwJao=;
        b=hlSi7QXdT6azStKXzyeSoH/tJibJ9GmbPyyRUQ8yB0FwXC4OK5WyFzMGBf3no1pPUb
         gaax2w7QRE/cppXk9UAql/AOYoKJckaLst9rHzcilOSR24NR6RWgf+MiwSyIO4hN746K
         Q4xcNHbMz366Ln2/35Q5eRg/Vsq9ugskPa//vcmDpzxHClEYLT0VRf88qaOTS6kuztBs
         qsmu1cucarFbTkYQ0MEqxJ7f1Dp6pVFHQYUdmEAM41NlruITX8GIMLbXyPhNGJKDAApt
         VsU47DVdh3Sw9i9qBtApElB52xcPzzsIJ13uSPUrBanFuuTbofN013FobJE3Izp6xTYB
         nnuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796662605; x=1797267405;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FEIXieNt5xZhZ20n3FuZhf7hr46gvM9OHVUuGrOwJao=;
        b=IaLlcn4kGPDsdIzRz4W0CBCqOiRzK6Rn/LfIaddvnyMsEesC//8x1J6F2cuL4qy4iH
         cuyF5VLpPNCNpFFuC7hMABFekdIaOdzUZLCdE3tV3wZzJbwWHIvc/C+jzJmyF4nUDflt
         6Ddm427bxTxjaTRAy3JcYToAfYSi3Mq3KoCIZ3GG6DwzR3moLHc55qhxWXsnDap4Y1b4
         DPW6D/eDmjAi8lfYjd9i6qwVk5vd59MuAyvGnP6fQOWtlaxjS8VCoTzdFzx8/8/ydbUG
         OarwK5/XPpiXCmvaKw4MprRNMxaLHFTBnR0jn2Ej2iImaude0VLvbmfjz3+GuqiBdLH7
         6hRA==
X-Forwarded-Encrypted: i=1; AL+hErFxC38Ls5QI9ynn6FOE3z76fBi/ZPGuYDeZbnM6+S6TCKYP07Bk/5kqjsrVPf4UJUi6jkVQ5wdCv6k6@vger.kernel.org
X-Gm-Message-State: AB4q+uGhepkvM66rAUsbOhB5WgnedzmiHVrYPthMN3E1gMgXRHgDPWn4
	OHN8fYTZ0s1REEkO5YsEMcCuMONTNf1dMKR7b411JGxkgIpk+r1Q2U96sSQkQ3cU
X-Gm-Gg: AZFdTZfhonZZyzwY+XKOQNtkQOzAqGAOuYkDcDrVlbUbu5+ZmHmYPSxFuG/58u6U0dh
	VHF4SF+URiRd0BRaZJmh/m0ou4S+3GnxCRKsY9JN5ItL90eqn8aCUUEPM5ckegM4tzQ5ZA1HIdv
	NNmtvQHeg5v5JwSN1z1D53JkvNovAi0wchpRsJ6sYpZSPFCyhERt269fZ9WJESOJakKPSoDcf1t
	1/ZR7XAjiJAMEodWBam4IdCYcy8Wn0Ma7jnNN75XzoTEc4KfQ82j04Y1hJMyJV3cj8CBy6URUti
	70hyAJRLhAphhv9HDdGP4NBqxobvDzPRyRYt70aEHsntcJh/lu06MTwFx7zhqiEK6nBTO78+HRr
	IGIh3+DTVL+MyWwtHRQBVWgkjXEAjJRvJGvlcbjFS7OW6Ycoox694svQGkxINytPEegsNlrQUOS
	4ixJ2icQGdK+sbHLr+eXxYHNUcWeEzQXeXqyxIdhqZLSLeZ4SbMrhgaAlWTCeVdrGpxjgSAX1Tt
	EuPBJyN8qeX/NFSX8AffnX8o13YSfcj+zX0BnoTemVXVGFfYEGISRgW3kuPQGuezXLE35yk6y5R
	qRN/EMJwyIy1P3wrart83PAEKnRTJzaSECfRh/P7Lj3tU3UMUD/QMIkVLEXgPZtiCTEa9Epv
X-Received: by 2002:adf:f9c3:0:b0:4ab:f5b0:a7fa with SMTP id ffacd0b85a97d-4d1ea97daefmr16240009f8f.33.1796662604744;
        Mon, 07 Dec 2026 08:56:44 -0800 (PST)
Received: from [192.168.1.100] ([2a00:1370:81aa:2314:e157:3256:2dc2:48fd])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1724ad3a5sm31884996f8f.9.2026.12.07.08.56.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 08:56:43 -0800 (PST)
From: Alexander Letuchiy <asalde.le1@gmail.com>
Date: Mon, 07 Dec 2026 19:56:00 +0300
Subject: [PATCH 12/19] clk: mediatek: Add MT6895 UFS clock support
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
Message-Id: <20261207-clk-mt6895-v1-12-50b3bea13c96@gmail.com>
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

Add the driver for the clock gates of the MT6895 UFS AO and PDN
configuration blocks, which also hold the reset lines of the UFS
controller: UniPro in the AO block, and crypto and UFSHCI in the PDN
block.

The gates are set at offset 0x4 and cleared at 0x8, and their state
reads back from both. The vendor driver reads the state at offset 0x0,
which always reads as zero, so every gate looked enabled. With the
vendor kernel, the gate bits are 0 while the UFS controller transfers
data and 1 while it idles with its clocks gated, at 0x4 and 0x8 alike.

The PDN block is in the UFS0 power domain: while the domain is off, it
reads as zero and writes to it are lost, and its gates come up open
each time the domain is powered on. Its gate registers can only be
accessed while the domain is on, so use runtime PM.

The vendor driver parents the UniPro sys and UFSHCI gates to
ufs_haxi_sel, the UFS AXI bus mux. Parent them to ufs_sel instead, as
on MT8189 and MT8196: with ufs_sel or the UFSHCI gate closed, the first
access to the UFSHCI registers hangs the bus, while closing any other
UFS gate or aes_ufsfde_sel does not, so ufs_sel reaches the controller
through that gate. The UniPro sys gate cannot be checked this way, as
the controller cannot be accessed without ufs_sel; it follows the other
MediaTek SoCs.

Signed-off-by: Alexander Letuchiy <asalde.le1@gmail.com>
---
 drivers/clk/mediatek/Kconfig          |   7 +++
 drivers/clk/mediatek/Makefile         |   1 +
 drivers/clk/mediatek/clk-mt6895-ufs.c | 104 ++++++++++++++++++++++++++++++++++
 3 files changed, 112 insertions(+)

diff --git a/drivers/clk/mediatek/Kconfig b/drivers/clk/mediatek/Kconfig
index e16542cdef75..b0b850ca28f1 100644
--- a/drivers/clk/mediatek/Kconfig
+++ b/drivers/clk/mediatek/Kconfig
@@ -397,6 +397,13 @@ config COMMON_CLK_MT6895_MFGCFG
 	help
 	  This driver supports MediaTek MT6895 mfgcfg clocks.
 
+config COMMON_CLK_MT6895_UFSSYS
+	tristate "Clock driver for MediaTek MT6895 ufssys"
+	depends on COMMON_CLK_MT6895
+	default COMMON_CLK_MT6895
+	help
+	  This driver supports MediaTek MT6895 UFS clocks.
+
 config COMMON_CLK_MT7622
 	tristate "Clock driver for MediaTek MT7622"
 	depends on ARCH_MEDIATEK || COMPILE_TEST
diff --git a/drivers/clk/mediatek/Makefile b/drivers/clk/mediatek/Makefile
index c437368c7b30..a79950db9afc 100644
--- a/drivers/clk/mediatek/Makefile
+++ b/drivers/clk/mediatek/Makefile
@@ -39,6 +39,7 @@ obj-$(CONFIG_COMMON_CLK_MT6895) += clk-mt6895-apmixedsys.o clk-mt6895-topckgen.o
 				   clk-mt6895-vlpckgen.o
 obj-$(CONFIG_COMMON_CLK_MT6895_IMP_IIC_WRAP) += clk-mt6895-imp_iic_wrap.o
 obj-$(CONFIG_COMMON_CLK_MT6895_MFGCFG) += clk-mt6895-mfg.o
+obj-$(CONFIG_COMMON_CLK_MT6895_UFSSYS) += clk-mt6895-ufs.o
 obj-$(CONFIG_COMMON_CLK_MT2701) += clk-mt2701.o
 obj-$(CONFIG_COMMON_CLK_MT2701_AUDSYS) += clk-mt2701-aud.o
 obj-$(CONFIG_COMMON_CLK_MT2701_BDPSYS) += clk-mt2701-bdp.o
diff --git a/drivers/clk/mediatek/clk-mt6895-ufs.c b/drivers/clk/mediatek/clk-mt6895-ufs.c
new file mode 100644
index 000000000000..3b279234b169
--- /dev/null
+++ b/drivers/clk/mediatek/clk-mt6895-ufs.c
@@ -0,0 +1,104 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Copyright (c) 2021 MediaTek Inc.
+ * Author: Ren-Ting Wang <ren-ting.wang@mediatek.com>
+ * Copyright (c) 2026 Alexander Letuchiy <asalde.le1@gmail.com>
+ */
+#include <dt-bindings/clock/mediatek,mt6895-clock.h>
+#include <dt-bindings/reset/mediatek,mt6895-resets.h>
+
+#include <linux/clk-provider.h>
+#include <linux/module.h>
+#include <linux/platform_device.h>
+
+#include "clk-gate.h"
+#include "clk-mtk.h"
+
+#define MT6895_UFS_RST0_SET_OFFSET	0x44
+
+static const struct mtk_gate_regs ufs_cg_regs = {
+	.set_ofs = 0x4,
+	.clr_ofs = 0x8,
+	.sta_ofs = 0x4,
+};
+
+#define GATE_UFS(_id, _name, _parent, _shift)				\
+	GATE_MTK(_id, _name, _parent, &ufs_cg_regs, _shift,		\
+		 &mtk_clk_gate_ops_setclr)
+
+static const struct mtk_gate ufsao_clks[] = {
+	GATE_UFS(CLK_UFSAO_UNIPRO_TX_SYM, "ufsao_unipro_tx_sym", "clk26m", 0),
+	GATE_UFS(CLK_UFSAO_UNIPRO_RX_SYM0, "ufsao_unipro_rx_sym0", "clk26m", 1),
+	GATE_UFS(CLK_UFSAO_UNIPRO_RX_SYM1, "ufsao_unipro_rx_sym1", "clk26m", 2),
+	GATE_UFS(CLK_UFSAO_UNIPRO_SYS, "ufsao_unipro_sys", "ufs_sel", 3),
+	GATE_UFS(CLK_UFSAO_UNIPRO_SAP, "ufsao_unipro_sap", "clk26m", 4),
+	GATE_UFS(CLK_UFSAO_PHY_SAP, "ufsao_phy_sap", "clk26m", 8),
+};
+
+static const struct mtk_gate ufspdn_clks[] = {
+	GATE_UFS(CLK_UFSPDN_UFSHCI_UFS, "ufspdn_ufshci_ufs", "ufs_sel", 0),
+	GATE_UFS(CLK_UFSPDN_UFSHCI_AES, "ufspdn_ufshci_aes",
+		 "aes_ufsfde_sel", 1),
+};
+
+static u16 ufs_rst_ofs[] = {
+	MT6895_UFS_RST0_SET_OFFSET,
+};
+
+static u16 ufsao_rst_idx_map[] = {
+	[MT6895_UFSAO_RST0_UFS_UNIPRO] = 1,
+};
+
+static u16 ufspdn_rst_idx_map[] = {
+	[MT6895_UFSPDN_RST0_UFS_CRYPTO] = 0,
+	[MT6895_UFSPDN_RST0_UFSHCI] = 1,
+};
+
+static const struct mtk_clk_rst_desc ufsao_rst_desc = {
+	.version = MTK_RST_SET_CLR,
+	.rst_bank_ofs = ufs_rst_ofs,
+	.rst_bank_nr = ARRAY_SIZE(ufs_rst_ofs),
+	.rst_idx_map = ufsao_rst_idx_map,
+	.rst_idx_map_nr = ARRAY_SIZE(ufsao_rst_idx_map),
+};
+
+static const struct mtk_clk_rst_desc ufspdn_rst_desc = {
+	.version = MTK_RST_SET_CLR,
+	.rst_bank_ofs = ufs_rst_ofs,
+	.rst_bank_nr = ARRAY_SIZE(ufs_rst_ofs),
+	.rst_idx_map = ufspdn_rst_idx_map,
+	.rst_idx_map_nr = ARRAY_SIZE(ufspdn_rst_idx_map),
+};
+
+static const struct mtk_clk_desc ufsao_desc = {
+	.clks = ufsao_clks,
+	.num_clks = ARRAY_SIZE(ufsao_clks),
+	.rst_desc = &ufsao_rst_desc,
+};
+
+static const struct mtk_clk_desc ufspdn_desc = {
+	.clks = ufspdn_clks,
+	.num_clks = ARRAY_SIZE(ufspdn_clks),
+	.rst_desc = &ufspdn_rst_desc,
+	.need_runtime_pm = true,
+};
+
+static const struct of_device_id of_match_clk_mt6895_ufs[] = {
+	{ .compatible = "mediatek,mt6895-ufscfg-ao", .data = &ufsao_desc },
+	{ .compatible = "mediatek,mt6895-ufscfg-pdn", .data = &ufspdn_desc },
+	{ /* sentinel */ }
+};
+MODULE_DEVICE_TABLE(of, of_match_clk_mt6895_ufs);
+
+static struct platform_driver clk_mt6895_ufs_drv = {
+	.probe = mtk_clk_simple_probe,
+	.remove = mtk_clk_simple_remove,
+	.driver = {
+		.name = "clk-mt6895-ufs",
+		.of_match_table = of_match_clk_mt6895_ufs,
+	},
+};
+module_platform_driver(clk_mt6895_ufs_drv);
+
+MODULE_DESCRIPTION("MediaTek MT6895 UFS clocks driver");
+MODULE_LICENSE("GPL");

-- 
2.56.1

