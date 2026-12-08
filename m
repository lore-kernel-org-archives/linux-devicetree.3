Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796772198;
	b=DK3mb1pXUwMOK4TRbtzGRQULF3SCK2i7LDsXt+pQYVll/sNA04sW4mSHWkvWQPNaOJyZ
	 LwzC5BN3AByfoYugr13YCz/pQfouxTsTx7GXy4JfWyUmDjqOPd6Hqiaui5KajCOkEmP5R
	 4H6lz9CiIn5/XnM15wX4sAyL57+XUarY6Hvo0oTeE6m6aG57UzUsg0oOKSFY68yMBohRM
	 Cvf0Ta62uQWbQhhNrDP6BnzYW2odNFEI2twGkGGKqCFghJ4d3BYemaBNE3Xo38ZV26N9H
	 A2G5a852CHBeuh6ykeJ//wiHIiUiJWAkolzDl/TT8tPvZkptesorgGw8dOoBH6eVYQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796772198;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=WxZXEPGyN82nC1GlVuhu6rkiD1livLx84LRW96yFXXI=;
	b=hCk3t2FZfh+lP8b4UtL5BjYtTlEu2j86u9fmUGpgJFV04QIUbc1to+2abY5yIY2hlb9Q
	 vY9OXKEJN/upZ79nZheORbRSBj+fUnyFvMc0dzpiFCV0SGLltMazQ/SoMqjeHH7ZEi5NQ
	 DaWEufzVpu+HVf2Y9cr0sv8+AofRd3OYxQQaN7V2KDw6vhxdOwdTC+fAmti8Rh4nfGSAk
	 YHp5UYUmIO0oU4czVy23rv4dbUfIUSyDv/tO1JA183RJWvIy21PBuiRLH9ZIJLggs/2ya
	 YenaG3UkN1dtkK5U60QcRcdeuaHnVh8x+Xyzp2EdfaLXzHpNZwSeNe/VC/XjfI5d59g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="tWMI8D/7";
	arc=none smtp.remote-ip=209.85.216.53
Received: from mail-pj1-f53.google.com (mail-pj1-f53.google.com [209.85.216.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E1D2606A33E
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 23:23:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E1D2606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tWMI8D/7
Received: by mail-pj1-f53.google.com with SMTP id 98e67ed59e1d1-3b4a93d0814so176897a91.1
        for <devicetree@vger.kernel.org>; Tue, 08 Dec 2026 15:23:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796772197; x=1797376997; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WxZXEPGyN82nC1GlVuhu6rkiD1livLx84LRW96yFXXI=;
        b=tWMI8D/7NriFnGLp0511tPZvZGCXP+m8iBEFItVdq9JLQEnEJhuTdW6U7g58+sxI/e
         MPFmfBaoh02ByzcACZ+wemeqqVzc5OedmLBtMUwZ+0avCrQWH/tdqKdboddXmWB1VRoG
         v2ByusuAyeE1jBE5vYB+F//HgrZYghlMzUk5DyhcMqiQXXfDccdujeM//ZRMkRechBeb
         /aO1rv9LumMIONjzNkXY3REaByhSbQJGCVUkftqAhRMYd2EofiINANVVdkX7imOEfNWX
         yfUzx1cktt/l2EHnWYSYDwqVewIBUiF1tMhb5t8bVaDlWf2gfJVtsUHmWeDb7Q7cIXyr
         1Lzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796772197; x=1797376997;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WxZXEPGyN82nC1GlVuhu6rkiD1livLx84LRW96yFXXI=;
        b=hmsbsKV63r0abe+qKSeYA3xbPJNLsmbr2NnTQHMOpYh0hdTA2CuLF5Nrt1he+wgWpZ
         z6SXagl4QRygsbgGhk95krQFB5mCb0pa554HUux4iew8eUOs49s0+Aul+D1JhwvGKWH5
         aPUVg2rtQ9Ih19pHp+PVTBMw40qTzT9HTf9iMncg6JA42VQ40wdYxiltVNUmu5RrnAKF
         w263r7WjQTuIUMirLMlUwaOFlI8L0O7IcmxchpzQvvtk8baeCl2L9E9B1Nr2JRK06ibv
         mWyLB7rZsOVCXzsUFpGnV0TNGNq7znPcJJ0GaLvatvp+V5oeL/QDelwt11k1MGzyzpSD
         mKxg==
X-Forwarded-Encrypted: i=1; AL+hErG9a9Qsb31ctLMnwYPODqJNRzaSQZD9pq92QFSMqgyyD4C/zTGLT4f2KKgzjLfCdfPSEHX00VNJZm+j@vger.kernel.org
X-Gm-Message-State: AB4q+uGGaDYIP7Qffn3suu1g9gxdpuhd3aMxmAZmABgjNebeLj+U8V6+
	lrVjr8kyIqa5IF6zruMIDAbS62KeBjUwz9FPuBjEtHnESft80gB83Fl5
X-Gm-Gg: AZFdTZdbEc4NvZ7UJg1wkSnfg/tZHAH4Uv9GdVu1SNPYmLD7qCCZ3l9iVO46IXrUigF
	zX06zx9OzA6FhzXtdTUoPREQtgNw78psNBdfdHbVMoA9vyIZZ34TtDSrKsdoJd2C7O34xaTDcDj
	h3axsm/ATqwPVD6G63LU2FOKaz63Wos5RspvX7lPISnHaY9ky1hii4SiC42nTqprRooWt28+KGt
	vJu1BOgOIOEjVFVOLJCZhs/oaQvNuBRZvKLOmQmoKEPNQc8trAX64toR1kIFLmbpj6Ul2/Vn6DR
	H+SlG3i/7rNEJbb+zAQ+kF1ahTe6CYwcJxWlTcyw3Lo1VnxoiHbFgYObSVOOZ1yZslWv0ZUuOjS
	p21Nq44oGNSgsyozz/UDwELepmjxIauz/gJHI5UBoIOW3EQ+YfG2yd7sFEkL7tfPfwRv39D3RCI
	VKhTNH6+HA/47FOn+db0Q8AFnWKOaJtPqOKL4h/NJT36COctzPbT6g9eENiGVqmPXujyMp/bkps
	YJPXBf+mNxnBg1rimUW0KK/ZTWQQi7XoYVXEEEFBvm3wv9LDeufIKJrGtw8jgmvBNoh2Ijl8PgU
	vESdg0fRy7nwTWtpxJusVKztp8YekvhayKrXNlZKXDHMq+Exj4HxaNdVOpsqdkrQA9Fq6HmsqPx
	YndYQDzvTr0hnWuiPHMofBqkhVT6yJavDBH6CCQmOcWuUr9i9CDtwAbjEIFK0tN8BDnv+Mpi31h
	Kjzg==
X-Received: by 2002:a17:90b:548c:b0:3b0:a7e7:68f5 with SMTP id 98e67ed59e1d1-3b86f177c52mr1064726a91.7.1796772196602;
        Tue, 08 Dec 2026 15:23:16 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e52b0325fcsm218265b3a.5.2026.12.08.15.23.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 15:23:16 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Alban Bedel <albeu@free.fr>,
	Antony Pavlov <antonynpavlov@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: linux-kernel@vger.kernel.org,
	linux-mips@vger.kernel.org,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org
Subject: [PATCH v6 2/7] MIPS: ath79: move the bootstrap reference clock to setup
Date: Tue,  8 Dec 2026 15:23:04 -0800
Message-ID: <20261208232309.156415-3-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261208232309.156415-1-rosenp@gmail.com>
References: <20261208232309.156415-1-rosenp@gmail.com>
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

The qca,ath79-pll binding requires the reference clock as an input, and a
rate in the device tree already took precedence over the 25/40 MHz that
the clock code read from the bootstrap pins. Many AR933x boards leave the
rate out, though, and rely on the pins.

Read the pins in plat_time_init() instead. When the device tree gives
no rate, so that the fixed-clock driver can't register the clock, register
it from the pins as the provider of the reference clock node. The clock
code then takes it from the device tree, like every other consumer of the
node, such as the AR933x UART, and no longer needs ath79_reset_base.

When the device tree does give a rate, warn if it disagrees with the
pins: a wrong rate leaves the CPU, DDR and AHB rates off, the UART baud
rate included.

A PLL node without a clocks property is no longer handled, and the
error is reported. The binding has required the property since it was
added in 2015, and every in-tree and OpenWrt device tree has it.

Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 arch/mips/ath79/clock.c |  66 +++++--------------------
 arch/mips/ath79/setup.c | 106 ++++++++++++++++++++++++++++++++++++++++
 2 files changed, 118 insertions(+), 54 deletions(-)

diff --git a/arch/mips/ath79/clock.c b/arch/mips/ath79/clock.c
index dfea050bfa6a..d72e4e4dff97 100644
--- a/arch/mips/ath79/clock.c
+++ b/arch/mips/ath79/clock.c
@@ -25,9 +25,6 @@
 #include <asm/mach-ath79/ar71xx_regs.h>
 #include "common.h"
 
-#define AR71XX_BASE_FREQ	40000000
-#define AR724X_BASE_FREQ	40000000
-
 static struct clk *clks[ATH79_CLK_END];
 static struct clk_onecell_data clk_data = {
 	.clks = clks,
@@ -78,16 +75,12 @@ static struct clk * __init ath79_set_ff_clk(int type, const char *parent,
 	return clk;
 }
 
-static unsigned long __init ath79_setup_ref_clk(unsigned long rate)
+static unsigned long __init ath79_get_ref_rate(void)
 {
-	struct clk *clk = clks[ATH79_CLK_REF];
-
-	if (clk)
-		rate = clk_get_rate(clk);
-	else
-		clk = ath79_set_clk(ATH79_CLK_REF, rate);
+	if (!clks[ATH79_CLK_REF])
+		panic("ath79: no reference clock");
 
-	return rate;
+	return clk_get_rate(clks[ATH79_CLK_REF]);
 }
 
 static void __init ar71xx_clocks_init(void __iomem *pll_base)
@@ -100,7 +93,7 @@ static void __init ar71xx_clocks_init(void __iomem *pll_base)
 	u32 freq;
 	u32 div;
 
-	ref_rate = ath79_setup_ref_clk(AR71XX_BASE_FREQ);
+	ref_rate = ath79_get_ref_rate();
 
 	pll = __raw_readl(pll_base + AR71XX_PLL_REG_CPU_CONFIG);
 
@@ -126,7 +119,7 @@ static void __init ar724x_clocks_init(void __iomem *pll_base)
 	u32 mult, div, ddr_div, ahb_div;
 	u32 pll;
 
-	ath79_setup_ref_clk(AR71XX_BASE_FREQ);
+	ath79_get_ref_rate();
 
 	pll = __raw_readl(pll_base + AR724X_PLL_REG_CPU_CONFIG);
 
@@ -143,7 +136,6 @@ static void __init ar724x_clocks_init(void __iomem *pll_base)
 
 static void __init ar933x_clocks_init(void __iomem *pll_base)
 {
-	unsigned long ref_rate;
 	u32 clock_ctrl;
 	u32 ref_div;
 	u32 ninit_mul;
@@ -152,15 +144,8 @@ static void __init ar933x_clocks_init(void __iomem *pll_base)
 	u32 cpu_div;
 	u32 ddr_div;
 	u32 ahb_div;
-	u32 t;
 
-	t = ath79_reset_rr(AR933X_RESET_REG_BOOTSTRAP);
-	if (t & AR933X_BOOTSTRAP_REF_CLK_40)
-		ref_rate = (40 * 1000 * 1000);
-	else
-		ref_rate = (25 * 1000 * 1000);
-
-	ath79_setup_ref_clk(ref_rate);
+	ath79_get_ref_rate();
 
 	clock_ctrl = __raw_readl(pll_base + AR933X_PLL_CLOCK_CTRL_REG);
 	if (clock_ctrl & AR933X_PLL_CLOCK_CTRL_BYPASS) {
@@ -237,18 +222,11 @@ static void __init ar934x_clocks_init(void __iomem *pll_base)
 	unsigned long ahb_rate;
 	u32 pll, out_div, ref_div, nint, nfrac, frac, clk_ctrl, postdiv;
 	u32 cpu_pll, ddr_pll;
-	u32 bootstrap;
 	void __iomem *dpll_base;
 
 	dpll_base = ioremap(AR934X_SRIF_BASE, AR934X_SRIF_SIZE);
 
-	bootstrap = ath79_reset_rr(AR934X_RESET_REG_BOOTSTRAP);
-	if (bootstrap & AR934X_BOOTSTRAP_REF_CLK_40)
-		ref_rate = 40 * 1000 * 1000;
-	else
-		ref_rate = 25 * 1000 * 1000;
-
-	ref_rate = ath79_setup_ref_clk(ref_rate);
+	ref_rate = ath79_get_ref_rate();
 
 	pll = __raw_readl(dpll_base + AR934X_SRIF_CPU_DPLL2_REG);
 	if (pll & AR934X_SRIF_DPLL2_LOCAL_PLL) {
@@ -355,15 +333,9 @@ static void __init qca953x_clocks_init(void __iomem *pll_base)
 	unsigned long ahb_rate;
 	u32 pll, out_div, ref_div, nint, frac, clk_ctrl, postdiv;
 	u32 cpu_pll, ddr_pll;
-	u32 bootstrap, dith;
-
-	bootstrap = ath79_reset_rr(QCA953X_RESET_REG_BOOTSTRAP);
-	if (bootstrap &	QCA953X_BOOTSTRAP_REF_CLK_40)
-		ref_rate = 40 * 1000 * 1000;
-	else
-		ref_rate = 25 * 1000 * 1000;
+	u32 dith;
 
-	ref_rate = ath79_setup_ref_clk(ref_rate);
+	ref_rate = ath79_get_ref_rate();
 
 	pll = __raw_readl(pll_base + QCA953X_PLL_CPU_CONFIG_REG);
 	out_div = (pll >> QCA953X_PLL_CPU_CONFIG_OUTDIV_SHIFT) &
@@ -453,15 +425,8 @@ static void __init qca955x_clocks_init(void __iomem *pll_base)
 	unsigned long ahb_rate;
 	u32 pll, out_div, ref_div, nint, frac, clk_ctrl, postdiv;
 	u32 cpu_pll, ddr_pll;
-	u32 bootstrap;
 
-	bootstrap = ath79_reset_rr(QCA955X_RESET_REG_BOOTSTRAP);
-	if (bootstrap &	QCA955X_BOOTSTRAP_REF_CLK_40)
-		ref_rate = 40 * 1000 * 1000;
-	else
-		ref_rate = 25 * 1000 * 1000;
-
-	ref_rate = ath79_setup_ref_clk(ref_rate);
+	ref_rate = ath79_get_ref_rate();
 
 	pll = __raw_readl(pll_base + QCA955X_PLL_CPU_CONFIG_REG);
 	out_div = (pll >> QCA955X_PLL_CPU_CONFIG_OUTDIV_SHIFT) &
@@ -536,15 +501,8 @@ static void __init qca956x_clocks_init(void __iomem *pll_base)
 	unsigned long ahb_rate;
 	u32 pll, out_div, ref_div, nint, hfrac, lfrac, clk_ctrl, postdiv;
 	u32 cpu_pll, ddr_pll;
-	u32 bootstrap;
-
-	bootstrap = ath79_reset_rr(QCA956X_RESET_REG_BOOTSTRAP);
-	if (bootstrap &	QCA956X_BOOTSTRAP_REF_CLK_40)
-		ref_rate = 40 * 1000 * 1000;
-	else
-		ref_rate = 25 * 1000 * 1000;
 
-	ref_rate = ath79_setup_ref_clk(ref_rate);
+	ref_rate = ath79_get_ref_rate();
 
 	pll = __raw_readl(pll_base + QCA956X_PLL_CPU_CONFIG_REG);
 	out_div = (pll >> QCA956X_PLL_CPU_CONFIG_OUTDIV_SHIFT) &
diff --git a/arch/mips/ath79/setup.c b/arch/mips/ath79/setup.c
index d9e1cc77ad04..9db8e5e284af 100644
--- a/arch/mips/ath79/setup.c
+++ b/arch/mips/ath79/setup.c
@@ -15,6 +15,8 @@
 #include <linux/memblock.h>
 #include <linux/err.h>
 #include <linux/clk.h>
+#include <linux/clk-provider.h>
+#include <linux/of.h>
 #include <linux/of_clk.h>
 #include <linux/of_fdt.h>
 #include <linux/irqchip.h>
@@ -235,6 +237,109 @@ void __init plat_mem_setup(void)
 	pm_power_off = ath79_halt;
 }
 
+static const struct of_device_id ath79_pll_ids[] __initconst = {
+	{ .compatible = "qca,ar7100-pll" },
+	{ .compatible = "qca,ar7240-pll" },
+	{ .compatible = "qca,ar9130-pll" },
+	{ .compatible = "qca,ar9330-pll" },
+	{ .compatible = "qca,ar9340-pll" },
+	{ .compatible = "qca,qca9530-pll" },
+	{ .compatible = "qca,qca9550-pll" },
+	{ .compatible = "qca,qca9560-pll" },
+	{ /* sentinel */ }
+};
+
+/* the crystal that the bootstrap pins select */
+static unsigned long __init ath79_bootstrap_ref_rate(bool *strapped)
+{
+	unsigned int reg;
+	u32 bit;
+
+	*strapped = true;
+	if (soc_is_ar933x()) {
+		reg = AR933X_RESET_REG_BOOTSTRAP;
+		bit = AR933X_BOOTSTRAP_REF_CLK_40;
+	} else if (soc_is_ar934x()) {
+		reg = AR934X_RESET_REG_BOOTSTRAP;
+		bit = AR934X_BOOTSTRAP_REF_CLK_40;
+	} else if (soc_is_qca953x()) {
+		reg = QCA953X_RESET_REG_BOOTSTRAP;
+		bit = QCA953X_BOOTSTRAP_REF_CLK_40;
+	} else if (soc_is_qca955x()) {
+		reg = QCA955X_RESET_REG_BOOTSTRAP;
+		bit = QCA955X_BOOTSTRAP_REF_CLK_40;
+	} else if (soc_is_qca956x() || soc_is_tp9343()) {
+		reg = QCA956X_RESET_REG_BOOTSTRAP;
+		bit = QCA956X_BOOTSTRAP_REF_CLK_40;
+	} else {
+		/* no bootstrap pin for the crystal on AR71xx, AR724x, AR913x */
+		*strapped = false;
+		return 40000000;
+	}
+
+	return (ath79_reset_rr(reg) & bit) ? 40000000 : 25000000;
+}
+
+/*
+ * The clock code takes the reference clock from the device tree. Many
+ * AR933x boards leave its rate out and rely on the bootstrap pins, so
+ * register it from those for them, as the provider of the DT node so that
+ * its other consumers find it too. Otherwise warn if the device tree
+ * disagrees with the pins, as a wrong rate leaves every derived clock off,
+ * the UART baud rate included.
+ */
+static void __init ath79_setup_ref_clk(void)
+{
+	struct device_node *np, *ref_np;
+	unsigned long strap_rate;
+	struct clk_hw *hw;
+	bool strapped;
+	u32 dt_rate;
+	int ret;
+
+	strap_rate = ath79_bootstrap_ref_rate(&strapped);
+
+	for_each_matching_node(np, ath79_pll_ids)
+		if (of_device_is_available(np))
+			break;
+	if (!np)
+		return;
+
+	ref_np = of_parse_phandle(np, "clocks", 0);
+	of_node_put(np);
+	if (!ref_np) {
+		pr_err("ath79: the PLL node has no reference clock\n");
+		return;
+	}
+
+	if (!of_property_read_u32(ref_np, "clock-frequency", &dt_rate)) {
+		if (strapped && dt_rate != strap_rate)
+			pr_warn("ath79: reference clock is %u Hz in the device tree, but the bootstrap pins select %lu Hz\n",
+				dt_rate, strap_rate);
+		goto out_put;
+	}
+
+	/* stand in only for a fixed-clock that has no rate */
+	if (!of_device_is_compatible(ref_np, "fixed-clock") ||
+	    !of_device_is_available(ref_np))
+		goto out_put;
+
+	hw = clk_hw_register_fixed_rate(NULL, "ref", NULL, 0, strap_rate);
+	if (IS_ERR(hw)) {
+		pr_err("ath79: failed to register the reference clock\n");
+		goto out_put;
+	}
+
+	ret = of_clk_add_hw_provider(ref_np, of_clk_hw_simple_get, hw);
+	if (ret) {
+		pr_err("ath79: failed to add the reference clock provider\n");
+		clk_hw_unregister_fixed_rate(hw);
+	}
+
+out_put:
+	of_node_put(ref_np);
+}
+
 void __init plat_time_init(void)
 {
 	struct device_node *np;
@@ -254,6 +359,7 @@ void __init plat_time_init(void)
 		ath79_reset_wr(AR71XX_RESET_REG_MISC_INT_ENABLE, misc);
 	}
 
+	ath79_setup_ref_clk();
 	of_clk_init(NULL);
 
 	np = of_get_cpu_node(0, NULL);
-- 
2.56.1

