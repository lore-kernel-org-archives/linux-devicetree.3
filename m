Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796662614;
	b=38HkQio9MKp56z8LfFq3k1kBvSxL1v9hymsZn8LObSoCA1K76Q4ZFagGZejA9F6WHTJD
	 C9UFIrJvvAInfDy83NtWjcKxwLMw/ZDYF2MizoctUFAoWxvKUHRYqa7vvTkCc0VnZ9py2
	 go3N02KOcFjRmGTGr5AfzG/z1wdODIrBsoDa0LA2V8O/C1I7I6AFSat3yAt0CgRmechbD
	 tZMskQVbZwZd8F8UmebM1rif+CFyI40qtBZ3YCrdiWpjAVdF4U6dgfzEUSODsoQ6lzhqi
	 k5aH/xft6agkZV1++mua3tEkVefApg8PHoezL2Ij7bp/jryvkYZJ90sc2HljYIcbtrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796662614;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=9XJl8Cl6y4PS+i++kGWksD9DnpvYsy3Q+gTm6D2bMMc=;
	b=oUvHAPrlVQLq+Z2eA7IRoxtrm54KUpQQxB3ZyZ9EanA8Z2/lVqhK8Jv6GViK70T/0sRT
	 7gAygIIbxnCS8goy26uQ4fkjx6E6+RyG3qccIExLhFr78GjZfDXmli/WvH2pKTjGkeZ2y
	 1CM6tKEVvdQik38qdIIXg4RgWVJACWbTbRq9cbZlxE+UYKaBzZcCReRyIome+bhgtYeW2
	 m7SW3v7PGFbmuFx9Xo3pMj9DuEsebOR8/QKOjlEagWkhv5gI8EtdOgqgucXbfz5v2rpPz
	 N60OPA20xKOK4RdLawLPcpijwPA4QKru/Yh6ouFv+7BZbnWZDd3JFxre2DCBs1ACmgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="l/98BWjY";
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40BA0606A692
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 16:56:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40BA0606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l/98BWjY
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4a9be758734so2932415f8f.1
        for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 08:56:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796662613; x=1797267413; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9XJl8Cl6y4PS+i++kGWksD9DnpvYsy3Q+gTm6D2bMMc=;
        b=l/98BWjYsLMSK/A3TKX51hY6DqXo/5qkCNga9EZlN1JXMzk7Sue/6iwReqntMcAMvy
         yBlURaVqwL/qBcLmXgBkUE3FZRpxdoQdAh0xxdq7/bWuDY/usiJ7JkhQgbWe6Cd2vqCx
         pXqbWK7OuvZN3IUHADFuAxcfbsgkxBruDpMMcOtWxO/2znHVmKDQybm7XOnnL9KDO2oL
         r/plu6vUstJcjDM6Z9AK5jhWADeoIk4lDufi6XU4bvTUR/BdQ7aJrZbIZq7zIMbMvojq
         AiRpElKzUFFYPPFmdidjNsVOwSvUMVZJW4AgCE4P4WbK//59617GFOeAgg9KBKo4nl2l
         qrgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796662613; x=1797267413;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9XJl8Cl6y4PS+i++kGWksD9DnpvYsy3Q+gTm6D2bMMc=;
        b=c1Z2kdlC5JNodZwu2Fefynrvf+F8TRo63F17Cu30w6rxJ7QjsH1aYo/wdoqIJHqPzh
         VctLfjofPx7LImOOSECAQy11muMApQARfbh793wVHKHA4C8MJ88nWuTa0HjVhvxwqivu
         FJ5Gd0uE9i+ObOwDvaEA5r5kal9y7XmHKugi2x/D2GyyQssANrJoKguAvyIp4PzOThW/
         so3Ys1j7BOL2utvAMeNuPr3TVLmEj58CI0aJlh+xWjuN8rbvXs6iI5Bq6O1ealQ8HUkS
         9x79oYLShnFhLL7+Uqn6mriNTKsh0g9hQUQ1rJRKyevvdEsAGLrp52Qf1i38ggR711XR
         /XGw==
X-Forwarded-Encrypted: i=1; AL+hErF6sXaX8amsMEqMAXFQgSOPCeLIQ8jOBU4bbeRwhe/TjTjxnHFk9xDafLA7x4G9aygzyJgkxe5M26GG@vger.kernel.org
X-Gm-Message-State: AB4q+uGd1e9RUvNZR/pKZ369DUg6XPg43c6LYFCREI5GK6RrrWqe/Ocv
	BnhU4pKSkgK6OJ+eCBf5vaRORzEldjJlh4sUNsv39NeKeRlX+jumKFn7tDJjjRBA
X-Gm-Gg: AZFdTZejzRUgyHFeGIbHDaFZkPM7NNgFLHOQYtH5lfd7Q6PUaBrkKFhh/GcmGiGbFe4
	glukH2oiwJHGiHgMsgJG6ZHhZF7fi4kHydSL2zxczE4rFACeOlQt2nquECQQWm5RLguofdwV0O7
	tqXMvYzgCqCFTT25LtH9nCYHhFRD3+WeUoEUYDcECLsg5jFHcJ0jBE/g+/8SVtCBHaL8xVjo3NI
	yxbxh0+gMIiReEefW0uE2H7fZfK2QpoP7D2Q15z3eClt/jOx9YsnwFOhKlwzFfPL8XvE5pfYkpV
	Q62ibuL+X8L3Q3Y1QCDpn30/kvgzRoi2WtueAI8GemrjrWRBdH/I/nbNenkQW/JyOcFv1eUaOWM
	ydy7BW+xrt/icngNDXecTqZYtiAYuiWQWlxPNgcUWfX23j9RPpQBKtjE70YS0QvYEP52YJrjU1g
	u+qYXwrR/HhI8ASpvByzjM1+LYLgOB2GtLj9Q+zMdtVt9jqy+gnNxECghbFOUe7Bq76kEGwZBud
	0nXrPB1UIiqtMJxoRAiytOy6gL0pu/1wfR30cDMTPPgOXWNBEh0cJkrDgsr7U68nlu0q4xRxACo
	vI5OU1jcAQ/ZEkuQC2F6CMFgkfUvLzj/gL+dsCIg/hvza7zWKwNypWTsF9pjqW64pmrEBL6tYLx
	wIsENGespbATsU/GR7w==
X-Received: by 2002:a05:6000:24c3:b0:492:3176:3d6f with SMTP id ffacd0b85a97d-4d1ead4fb98mr22186295f8f.47.1796662612578;
        Mon, 07 Dec 2026 08:56:52 -0800 (PST)
Received: from [192.168.1.100] ([2a00:1370:81aa:2314:e157:3256:2dc2:48fd])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1724ad3a5sm31884996f8f.9.2026.12.07.08.56.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 08:56:52 -0800 (PST)
From: Alexander Letuchiy <asalde.le1@gmail.com>
Date: Mon, 07 Dec 2026 19:56:02 +0300
Subject: [PATCH 14/19] clk: mediatek: Add MT6895 mdpsys clock support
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
Message-Id: <20261207-clk-mt6895-v1-14-50b3bea13c96@gmail.com>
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

Add support for the clock gates of the two MT6895 MDP blocks, mdpsys0
and mdpsys1.

The SMI gate of each block is needed by SCPSYS to power the MDP domain
off, as the SMI larb acknowledges the bus protection, and SCPSYS gets
it as a subsys clock at probe. As for mmsys, the controllers therefore
do not use runtime PM, and the gates are marked CLK_OPS_PARENT_ENABLE.

Signed-off-by: Alexander Letuchiy <asalde.le1@gmail.com>
---
 drivers/clk/mediatek/Kconfig             |   7 ++
 drivers/clk/mediatek/Makefile            |   1 +
 drivers/clk/mediatek/clk-mt6895-mdpsys.c | 122 +++++++++++++++++++++++++++++++
 3 files changed, 130 insertions(+)

diff --git a/drivers/clk/mediatek/Kconfig b/drivers/clk/mediatek/Kconfig
index f02a2c9a91e5..5b299dacd7d1 100644
--- a/drivers/clk/mediatek/Kconfig
+++ b/drivers/clk/mediatek/Kconfig
@@ -390,6 +390,13 @@ config COMMON_CLK_MT6895_IMP_IIC_WRAP
 	help
 	  This driver supports MediaTek MT6895 I2C clocks.
 
+config COMMON_CLK_MT6895_MDPSYS
+	tristate "Clock driver for MediaTek MT6895 mdpsys"
+	depends on COMMON_CLK_MT6895
+	default COMMON_CLK_MT6895
+	help
+	  This driver supports MediaTek MT6895 mdpsys clocks.
+
 config COMMON_CLK_MT6895_MFGCFG
 	tristate "Clock driver for MediaTek MT6895 mfgcfg"
 	depends on COMMON_CLK_MT6895
diff --git a/drivers/clk/mediatek/Makefile b/drivers/clk/mediatek/Makefile
index 002989d7ee0a..3446246c874c 100644
--- a/drivers/clk/mediatek/Makefile
+++ b/drivers/clk/mediatek/Makefile
@@ -38,6 +38,7 @@ obj-$(CONFIG_COMMON_CLK_MT6895) += clk-mt6895-apmixedsys.o clk-mt6895-topckgen.o
 				   clk-mt6895-infra_ao.o clk-mt6895-peri_ao.o \
 				   clk-mt6895-vlpckgen.o
 obj-$(CONFIG_COMMON_CLK_MT6895_IMP_IIC_WRAP) += clk-mt6895-imp_iic_wrap.o
+obj-$(CONFIG_COMMON_CLK_MT6895_MDPSYS) += clk-mt6895-mdpsys.o
 obj-$(CONFIG_COMMON_CLK_MT6895_MFGCFG) += clk-mt6895-mfg.o
 obj-$(CONFIG_COMMON_CLK_MT6895_MMSYS) += clk-mt6895-mminfra.o clk-mt6895-mmsys.o
 obj-$(CONFIG_COMMON_CLK_MT6895_UFSSYS) += clk-mt6895-ufs.o
diff --git a/drivers/clk/mediatek/clk-mt6895-mdpsys.c b/drivers/clk/mediatek/clk-mt6895-mdpsys.c
new file mode 100644
index 000000000000..55cf345a3e19
--- /dev/null
+++ b/drivers/clk/mediatek/clk-mt6895-mdpsys.c
@@ -0,0 +1,122 @@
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
+static const struct mtk_gate_regs mdp_cg_regs = {
+	.set_ofs = 0x104,
+	.clr_ofs = 0x108,
+	.sta_ofs = 0x100,
+};
+
+#define GATE_MDP(_id, _name, _parent, _shift)				\
+	GATE_MTK_FLAGS(_id, _name, _parent, &mdp_cg_regs, _shift,	\
+		       &mtk_clk_gate_ops_setclr, CLK_OPS_PARENT_ENABLE)
+
+static const struct mtk_gate mdp0_clks[] = {
+	GATE_MDP(CLK_MDP_MUTEX0, "mdp_mutex0", "mdp0_sel", 0),
+	GATE_MDP(CLK_MDP_APB_BUS, "mdp_apb_bus", "mdp0_sel", 1),
+	GATE_MDP(CLK_MDP_SMI0, "mdp_smi0", "mdp0_sel", 2),
+	GATE_MDP(CLK_MDP_RDMA0, "mdp_rdma0", "mdp0_sel", 3),
+	GATE_MDP(CLK_MDP_FG0, "mdp_fg0", "mdp0_sel", 4),
+	GATE_MDP(CLK_MDP_HDR0, "mdp_hdr0", "mdp0_sel", 5),
+	GATE_MDP(CLK_MDP_AAL0, "mdp_aal0", "mdp0_sel", 6),
+	GATE_MDP(CLK_MDP_RSZ0, "mdp_rsz0", "mdp0_sel", 7),
+	GATE_MDP(CLK_MDP_TDSHP0, "mdp_tdshp0", "mdp0_sel", 8),
+	GATE_MDP(CLK_MDP_COLOR0, "mdp_color0", "mdp0_sel", 9),
+	GATE_MDP(CLK_MDP_WROT0, "mdp_wrot0", "mdp0_sel", 10),
+	GATE_MDP(CLK_MDP_FAKE_ENG0, "mdp_fake_eng0", "mdp0_sel", 11),
+	GATE_MDP(CLK_MDP_DLI_ASYNC0, "mdp_dli_async0", "mdp0_sel", 12),
+	GATE_MDP(CLK_MDP_DLI_ASYNC1, "mdp_dli_async1", "mdp0_sel", 13),
+	GATE_MDP(CLK_MDP_RDMA1, "mdp_rdma1", "mdp0_sel", 15),
+	GATE_MDP(CLK_MDP_FG1, "mdp_fg1", "mdp0_sel", 16),
+	GATE_MDP(CLK_MDP_HDR1, "mdp_hdr1", "mdp0_sel", 17),
+	GATE_MDP(CLK_MDP_AAL1, "mdp_aal1", "mdp0_sel", 18),
+	GATE_MDP(CLK_MDP_RSZ1, "mdp_rsz1", "mdp0_sel", 19),
+	GATE_MDP(CLK_MDP_TDSHP1, "mdp_tdshp1", "mdp0_sel", 20),
+	GATE_MDP(CLK_MDP_COLOR1, "mdp_color1", "mdp0_sel", 21),
+	GATE_MDP(CLK_MDP_WROT1, "mdp_wrot1", "mdp0_sel", 22),
+	GATE_MDP(CLK_MDP_RSZ2, "mdp_rsz2", "mdp0_sel", 24),
+	GATE_MDP(CLK_MDP_WROT2, "mdp_wrot2", "mdp0_sel", 25),
+	GATE_MDP(CLK_MDP_DLO_ASYNC0, "mdp_dlo_async0", "mdp0_sel", 26),
+	GATE_MDP(CLK_MDP_RSZ3, "mdp_rsz3", "mdp0_sel", 28),
+	GATE_MDP(CLK_MDP_WROT3, "mdp_wrot3", "mdp0_sel", 29),
+	GATE_MDP(CLK_MDP_DLO_ASYNC1, "mdp_dlo_async1", "mdp0_sel", 30),
+	GATE_MDP(CLK_MDP_HRE_TOP_MDPSYS, "mdp_hre_mdpsys", "mdp0_sel", 31),
+};
+
+static const struct mtk_gate mdp1_clks[] = {
+	GATE_MDP(CLK_MDP1_MDP_MUTEX0, "mdp1_mdp_mutex0", "mdp1_sel", 0),
+	GATE_MDP(CLK_MDP1_APB_BUS, "mdp1_apb_bus", "mdp1_sel", 1),
+	GATE_MDP(CLK_MDP1_SMI0, "mdp1_smi0", "mdp1_sel", 2),
+	GATE_MDP(CLK_MDP1_MDP_RDMA0, "mdp1_mdp_rdma0", "mdp1_sel", 3),
+	GATE_MDP(CLK_MDP1_MDP_FG0, "mdp1_mdp_fg0", "mdp1_sel", 4),
+	GATE_MDP(CLK_MDP1_MDP_HDR0, "mdp1_mdp_hdr0", "mdp1_sel", 5),
+	GATE_MDP(CLK_MDP1_MDP_AAL0, "mdp1_mdp_aal0", "mdp1_sel", 6),
+	GATE_MDP(CLK_MDP1_MDP_RSZ0, "mdp1_mdp_rsz0", "mdp1_sel", 7),
+	GATE_MDP(CLK_MDP1_MDP_TDSHP0, "mdp1_mdp_tdshp0", "mdp1_sel", 8),
+	GATE_MDP(CLK_MDP1_MDP_COLOR0, "mdp1_mdp_color0", "mdp1_sel", 9),
+	GATE_MDP(CLK_MDP1_MDP_WROT0, "mdp1_mdp_wrot0", "mdp1_sel", 10),
+	GATE_MDP(CLK_MDP1_MDP_FAKE_ENG0, "mdp1_mdp_fake_eng0", "mdp1_sel", 11),
+	GATE_MDP(CLK_MDP1_MDP_DLI_ASYNC0, "mdp1_mdp_dli_async0",
+		 "mdp1_sel", 12),
+	GATE_MDP(CLK_MDP1_MDP_DLI_ASYNC1, "mdp1_mdp_dli_async1",
+		 "mdp1_sel", 13),
+	GATE_MDP(CLK_MDP1_MDP_RDMA1, "mdp1_mdp_rdma1", "mdp1_sel", 15),
+	GATE_MDP(CLK_MDP1_MDP_FG1, "mdp1_mdp_fg1", "mdp1_sel", 16),
+	GATE_MDP(CLK_MDP1_MDP_HDR1, "mdp1_mdp_hdr1", "mdp1_sel", 17),
+	GATE_MDP(CLK_MDP1_MDP_AAL1, "mdp1_mdp_aal1", "mdp1_sel", 18),
+	GATE_MDP(CLK_MDP1_MDP_RSZ1, "mdp1_mdp_rsz1", "mdp1_sel", 19),
+	GATE_MDP(CLK_MDP1_MDP_TDSHP1, "mdp1_mdp_tdshp1", "mdp1_sel", 20),
+	GATE_MDP(CLK_MDP1_MDP_COLOR1, "mdp1_mdp_color1", "mdp1_sel", 21),
+	GATE_MDP(CLK_MDP1_MDP_WROT1, "mdp1_mdp_wrot1", "mdp1_sel", 22),
+	GATE_MDP(CLK_MDP1_MDP_RSZ2, "mdp1_mdp_rsz2", "mdp1_sel", 24),
+	GATE_MDP(CLK_MDP1_MDP_WROT2, "mdp1_mdp_wrot2", "mdp1_sel", 25),
+	GATE_MDP(CLK_MDP1_MDP_DLO_ASYNC0, "mdp1_mdp_dlo_async0",
+		 "mdp1_sel", 26),
+	GATE_MDP(CLK_MDP1_MDP_RSZ3, "mdp1_mdp_rsz3", "mdp1_sel", 28),
+	GATE_MDP(CLK_MDP1_MDP_WROT3, "mdp1_mdp_wrot3", "mdp1_sel", 29),
+	GATE_MDP(CLK_MDP1_MDP_DLO_ASYNC1, "mdp1_mdp_dlo_async1",
+		 "mdp1_sel", 30),
+	GATE_MDP(CLK_MDP1_HRE_TOP_MDPSYS, "mdp1_hre_mdpsys", "mdp1_sel", 31),
+};
+
+static const struct mtk_clk_desc mdp0_desc = {
+	.clks = mdp0_clks,
+	.num_clks = ARRAY_SIZE(mdp0_clks),
+};
+
+static const struct mtk_clk_desc mdp1_desc = {
+	.clks = mdp1_clks,
+	.num_clks = ARRAY_SIZE(mdp1_clks),
+};
+
+static const struct of_device_id of_match_clk_mt6895_mdpsys[] = {
+	{ .compatible = "mediatek,mt6895-mdpsys0", .data = &mdp0_desc },
+	{ .compatible = "mediatek,mt6895-mdpsys1", .data = &mdp1_desc },
+	{ /* sentinel */ }
+};
+MODULE_DEVICE_TABLE(of, of_match_clk_mt6895_mdpsys);
+
+static struct platform_driver clk_mt6895_mdpsys_drv = {
+	.probe = mtk_clk_simple_probe,
+	.remove = mtk_clk_simple_remove,
+	.driver = {
+		.name = "clk-mt6895-mdpsys",
+		.of_match_table = of_match_clk_mt6895_mdpsys,
+	},
+};
+module_platform_driver(clk_mt6895_mdpsys_drv);
+
+MODULE_DESCRIPTION("MediaTek MT6895 mdpsys clocks driver");
+MODULE_LICENSE("GPL");

-- 
2.56.1

