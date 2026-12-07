Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796662602;
	b=IFehTtL4RxUxip8yao0OYKYVH+s04OFeaOy/zyQ6+r30nVM4i756ElLLXr9KlHtWsnM3
	 kplMqLu3hbqKfuwYjqKsHGZYNhnktKrhMTUg3YLDS0Xfp2dmiFDxcAYuYKAuzkNGi1vIL
	 Y1uqJpLn/XC0eVeZXydSCglH7yo5K7wOgkvmb4o8F0XEQa8Pu0P4mPNI3pzagmadv+Bpe
	 M5fD4bI24mwagJcLAWJYzNBj+CsuSwu+nXsz40MdNpfZ8Nm4gsMpf4jHXxMRQfAgK9Gi/
	 ARDturCdJ7vSzNPo55AMSAVRuyMrd0gxutzPamR0ZfsJGIvic1KcvVBGffKBgZ+tKGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796662602;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=AjO8PVz2uOu6Vx5rbp/y5QTT179F+ugIpQwdN+rMQGM=;
	b=ewiUacC9JvPL3Bo3Q+NI1mnL6QJx/e9aqLTz5PlnkeRI2pRnc4hAA1nCesRMD7xd95qF
	 jbixl2ZnOc+jQ/nx1DsTwqIaOm+R5fF2NB47BaJU2rry+FzGZZ8IvmxVM7+0fdQ5VDwNL
	 fIYkCeHfLezDY3IeXneLL9QJ2xbtOlZkqhl45UjNrnpcj+HSVr3CfhOiEKONoatKt5YKF
	 ID3w8dtL2D8yDmw112jz49NaH/CVeiLw+LgR6jjGSrZF/3HNy1SIG5H71leb+s91MhNrk
	 KETQ7LO1PTB2r5hNb8w7GYfZJjnYaeceq5Ju9uPZ3O3lDlSlDe1IqEmcNSv8LpVYkTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hxEIx1Ip;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0533E606A33F
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 16:56:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0533E606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hxEIx1Ip
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4c3f0acc1easo28866f8f.0
        for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 08:56:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796662600; x=1797267400; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AjO8PVz2uOu6Vx5rbp/y5QTT179F+ugIpQwdN+rMQGM=;
        b=hxEIx1IpjNxtdAqKnTlyqUrGE0RDgfhbOzbRjUaJaD858amE5lRxkONeuE8Z0i3vtm
         Y/pY7F1GUnEKoQDg90iSbbSE4Nz+4+6RVcuyIl1UNvtr7hJs96Krmy97xDflXVhQaayE
         dLIpNmKmnLlWV2LDM8NcrRWC1A6+eiUF2XfxGQa37lWY+U7bNlKXCnBFfBFEIPxx8XkY
         APK5Pm5OtazepdlCaiF4TE4/2l7Wr3a2E5wLaojitS+B1AccxdM4a09+CWpM/ZWLCdlO
         hp27ny2jLL4pNgxxpOqMCRuoUPMRYEPNfiQ4CeUDKxRTJaVNXDOFjosH37Xna0sFTcVP
         qJeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796662600; x=1797267400;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AjO8PVz2uOu6Vx5rbp/y5QTT179F+ugIpQwdN+rMQGM=;
        b=MpKeK7ZkFf3I+pi/hvMpwMiQOKmq7K79BACRNxtSOHb7VZs2Q0gGmYusXzPqDpjBiz
         S7+5izBvfXweopVRL1Lj6809HkWUr8E7569yhgv1UItXDN4zr1kMBcoG0HL4f3lT1zFE
         FX/aou72Cdt8ibXW3JtFy28TibUyTdJz7GiTmAwIwXr6SeP49Xzy1CwCv7GbfEEKgqeW
         wPkh8N4hXPu5nA6R0UEOR471TinbLorgDy9xA122O6KIGAquPUpHHDRo8cE6zHZ6DuNI
         ZpwgeUifA70InkzepSNzdOQHcmiw9rSNXYTLogdQYx6Ehqvx6Z5ojaL7LfK9Gix9o+cw
         UBIA==
X-Forwarded-Encrypted: i=1; AL+hErFzIk1zolOOleXzB76rtZfds86uo22lJVzfFh7d1//NFVshoLmVFxGRYfC1ID+uOnXuM45HQPUThoWb@vger.kernel.org
X-Gm-Message-State: AB4q+uGPntaAlsndfQfLBBefW2zLpRVbO0/4IKs4Lg2JMM7u2h/2VyYQ
	ZEdqU2CaBE6VVSqvMQxjO2MF1V5Lze5lskicl8wI6LB8pHdTlLrvFve3IN9hkWc1
X-Gm-Gg: AZFdTZeapn5yqGujmlMfwzsjb0z2zMcTjShnYNw9u1NnqRtq0JNJh0ZgMHvunI3+nxZ
	cuwIif2zWaMRKV0DbxGQEqREaZ/WNlnCAlVZ4+5tvZa+tLIKjfoeEJbQQgl1D6DF+lTrdDBWUta
	VOq4z8zcKFVwYbjho4a8FleDHFW6MmKrT+t7Zyybrl/eE43818eONGipGmetnysDIeN1oPl4rA6
	X2/qyGmI6bguL9SZdYVyph8RZoi+FaUrJA6am/EB1koXdpEy+dazuhLZulEnRL/s30YqbphglK7
	iR/45UKYHXynjt4zmIMWvOIdMq5Ro1bXCH1FZWKNhaIf8/cq1yBIbn7lkHUjVtLgZf3DSzYUOts
	X7O5L+mXFNVktl1SJHugxQ4oY3jf3XXVizGY8YgvvqCZCjK1PiC6SoIZJK/IFjVIXBRpolfcCtA
	qL/l8Xu7vvylOUQ7NLudo2ZK9tkmK+dVu9/F2p/c0GHdyPhsq9S8oEZWPpN/Z9Z1jhiYFSNMc83
	fUTuBgcukONKyOMAiQ/kv1aPf434kWhykryJNSU1ea5OwX5YGPRRlUZsz6qpx/MVWGtN4gZAFRR
	Fk3b0egz7grz3IDmcjm9jZb6UpKs2wDnr1YNAUTqk04A/cQDLLiSo83eYTqIK0oxJ66g/xgbsx3
	qmyycmKUbQIJTlhmOqQ==
X-Received: by 2002:a05:6000:5c6:b0:4c8:135e:b43c with SMTP id ffacd0b85a97d-4dd80ec148amr85075f8f.6.1796662600310;
        Mon, 07 Dec 2026 08:56:40 -0800 (PST)
Received: from [192.168.1.100] ([2a00:1370:81aa:2314:e157:3256:2dc2:48fd])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1724ad3a5sm31884996f8f.9.2026.12.07.08.56.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 08:56:39 -0800 (PST)
From: Alexander Letuchiy <asalde.le1@gmail.com>
Date: Mon, 07 Dec 2026 19:55:59 +0300
Subject: [PATCH 11/19] clk: mediatek: Add MT6895 GPU PLL clock support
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
Message-Id: <20261207-clk-mt6895-v1-11-50b3bea13c96@gmail.com>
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

Add the driver for the two MT6895 GPU PLLs, mfgpll and mfgscpll. Each
is in a small controller of its own outside of apmixedsys. They are
the second parents of the GPU muxes mfg_sel_0_sel and mfg_sel_1_sel in
topckgen.

On MT8196 the GPU PLLs can only be accessed with the mfg_eb clock on,
so it is their parent since commit 19024c9980c3 ("clk: mediatek: Add
mfg_eb as parent to mt8196 mfgpll clocks"). MT6895 has no such clock:
the vendor kernel accesses these PLLs without enabling any other clock
first, and their registers read fine with no other clock enabled on
xaga, so they keep the default clk26m parent.

Signed-off-by: Alexander Letuchiy <asalde.le1@gmail.com>
---
 drivers/clk/mediatek/Kconfig          |  7 ++++
 drivers/clk/mediatek/Makefile         |  1 +
 drivers/clk/mediatek/clk-mt6895-mfg.c | 73 +++++++++++++++++++++++++++++++++++
 3 files changed, 81 insertions(+)

diff --git a/drivers/clk/mediatek/Kconfig b/drivers/clk/mediatek/Kconfig
index 84838e1f8c68..e16542cdef75 100644
--- a/drivers/clk/mediatek/Kconfig
+++ b/drivers/clk/mediatek/Kconfig
@@ -390,6 +390,13 @@ config COMMON_CLK_MT6895_IMP_IIC_WRAP
 	help
 	  This driver supports MediaTek MT6895 I2C clocks.
 
+config COMMON_CLK_MT6895_MFGCFG
+	tristate "Clock driver for MediaTek MT6895 mfgcfg"
+	depends on COMMON_CLK_MT6895
+	default COMMON_CLK_MT6895
+	help
+	  This driver supports MediaTek MT6895 mfgcfg clocks.
+
 config COMMON_CLK_MT7622
 	tristate "Clock driver for MediaTek MT7622"
 	depends on ARCH_MEDIATEK || COMPILE_TEST
diff --git a/drivers/clk/mediatek/Makefile b/drivers/clk/mediatek/Makefile
index 2cd1f94b0510..c437368c7b30 100644
--- a/drivers/clk/mediatek/Makefile
+++ b/drivers/clk/mediatek/Makefile
@@ -38,6 +38,7 @@ obj-$(CONFIG_COMMON_CLK_MT6895) += clk-mt6895-apmixedsys.o clk-mt6895-topckgen.o
 				   clk-mt6895-infra_ao.o clk-mt6895-peri_ao.o \
 				   clk-mt6895-vlpckgen.o
 obj-$(CONFIG_COMMON_CLK_MT6895_IMP_IIC_WRAP) += clk-mt6895-imp_iic_wrap.o
+obj-$(CONFIG_COMMON_CLK_MT6895_MFGCFG) += clk-mt6895-mfg.o
 obj-$(CONFIG_COMMON_CLK_MT2701) += clk-mt2701.o
 obj-$(CONFIG_COMMON_CLK_MT2701_AUDSYS) += clk-mt2701-aud.o
 obj-$(CONFIG_COMMON_CLK_MT2701_BDPSYS) += clk-mt2701-bdp.o
diff --git a/drivers/clk/mediatek/clk-mt6895-mfg.c b/drivers/clk/mediatek/clk-mt6895-mfg.c
new file mode 100644
index 000000000000..44606b2e864d
--- /dev/null
+++ b/drivers/clk/mediatek/clk-mt6895-mfg.c
@@ -0,0 +1,73 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Copyright (c) 2021 MediaTek Inc.
+ * Author: Ren-Ting Wang <ren-ting.wang@mediatek.com>
+ * Copyright (c) 2026 Alexander Letuchiy <asalde.le1@gmail.com>
+ */
+
+#include <dt-bindings/clock/mediatek,mt6895-clock.h>
+
+#include <linux/module.h>
+#include <linux/platform_device.h>
+
+#include "clk-mtk.h"
+#include "clk-pll.h"
+
+#define MT6895_PLL_FMAX		(3800UL * MHZ)
+#define MT6895_PLL_FMIN		(1500UL * MHZ)
+#define MT6895_INTEGER_BITS	8
+
+#define MFG_PLL(_id, _name) {					\
+		.id = _id,					\
+		.name = _name,					\
+		.reg = 0x008,					\
+		.pwr_reg = 0x014,				\
+		.fmax = MT6895_PLL_FMAX,			\
+		.fmin = MT6895_PLL_FMIN,			\
+		.pcwbits = 22,					\
+		.pcwibits = MT6895_INTEGER_BITS,		\
+		.pd_reg = 0x00c,				\
+		.pd_shift = 24,					\
+		.pcw_reg = 0x00c,				\
+		.pcw_shift = 0,					\
+	}
+
+static const struct mtk_pll_data mfgpll_plls[] = {
+	MFG_PLL(CLK_MFG_AO_MFGPLL, "mfgpll"),
+};
+
+static const struct mtk_pll_data mfgscpll_plls[] = {
+	MFG_PLL(CLK_MFGSC_AO_MFGSCPLL, "mfgscpll"),
+};
+
+static const struct mtk_clk_desc mfgpll_desc = {
+	.plls = mfgpll_plls,
+	.num_plls = ARRAY_SIZE(mfgpll_plls),
+};
+
+static const struct mtk_clk_desc mfgscpll_desc = {
+	.plls = mfgscpll_plls,
+	.num_plls = ARRAY_SIZE(mfgscpll_plls),
+};
+
+static const struct of_device_id of_match_clk_mt6895_mfg[] = {
+	{ .compatible = "mediatek,mt6895-mfgpll-pll-ctrl",
+	  .data = &mfgpll_desc },
+	{ .compatible = "mediatek,mt6895-mfgscpll-pll-ctrl",
+	  .data = &mfgscpll_desc },
+	{ /* sentinel */ }
+};
+MODULE_DEVICE_TABLE(of, of_match_clk_mt6895_mfg);
+
+static struct platform_driver clk_mt6895_mfg_drv = {
+	.probe = mtk_clk_simple_probe,
+	.remove = mtk_clk_simple_remove,
+	.driver = {
+		.name = "clk-mt6895-mfg",
+		.of_match_table = of_match_clk_mt6895_mfg,
+	},
+};
+module_platform_driver(clk_mt6895_mfg_drv);
+
+MODULE_DESCRIPTION("MediaTek MT6895 GPU PLL clocks driver");
+MODULE_LICENSE("GPL");

-- 
2.56.1

