Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797550334;
	b=rhzExFzUAwAYwo0CDgcw3Sa7gqFLAEUyBHIcr8LXXfI+hXZJRKvIoAGKZNkp1ktoM8pN
	 Fd/yr6HcjpGhUgQl34zXOWbe5qlj7aPuPz4HkgecrYcoLLVtMe06wpiFWk0VsL5PYMbdA
	 8xggghDuH0xZe9X2VrAUk+Bo9bllmLMLokSly6sha7WcuQ4ENMVjPdVCZdnorIl5fVMI+
	 gnZzAgpvmp2GfUwnw+zskadj22ZmhCZDCcZT3TQVWkr5TTpvl+lOjQQjsOOlyPGWHTKc/
	 46vvccla+8HHSaZasBTRLxaLVgtG+BYgpOerfWTEbPWgpNoxXPgodhhLB+G3JHgBB4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797550334;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=UG8cU/ynlwX/swLoI7Ch/nFXWkZe/94uEqNceeK8+No=;
	b=SbE2hshdsZcoLYknoDtVW96kgzoYekK4UtFH4keVGGf4pg52HRg7EzajCAA/QxxndBbQ
	 K2CRLDH4ZKxUSYTI1lhYJhgs9d2diIwK1QrkxwuG3U6T/uxB/FiPO4oYX/ysXnPUs7au4
	 vwK6mZsiZAYPfMwawB2ezZz7X7+LeYdRjlHAQ9lHvHpAs0HbzAR2CQ1e9DDlZMxMkn8QT
	 n2n7iNx7o7WWPJXlT1QV88QhqUo8fbPCB8NIInHg6L517AHM6jN85m18UwcnS8pvWQH6m
	 oo5tsB95NXdHeYhNrBXddjEKFck6lSp5r1F8YGtmsjF2XaTTgUkvxNsQU45fdGMGMtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=O1Z+43Jd;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EEA2606A682
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 23:32:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9EEA2606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=O1Z+43Jd
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4e8cea62795so29944f8f.0
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 15:32:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797550332; x=1798155132; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UG8cU/ynlwX/swLoI7Ch/nFXWkZe/94uEqNceeK8+No=;
        b=O1Z+43Jd0Rf0qrtV+CCgdYs+QF3TOiwNqATjnFiDAC3sD8skbFcUQZ4Bcfsdz/zbpO
         u7i0nIBHaw2D60cvcJeBWFqF6nVL2dKFWiIEObBBJ9Lh1W8X+PmxAzYhHMNQEORIPMrG
         KCirfcfxtg3iEsu5ufKnHWze2vHLmgFqE/iySbwY81nJRYT7TrC7Rmra3sMHo9+7g4TT
         ZwSjsarIqh838rOHJgjYCtXdlHpezXH3X1ghxC+KWGudvPLR5TvmR8p9W4cT3CA7kN9y
         53xqQtsLKTW6XjbU6BiOwE4LR3xF+V3AmgEqwTxDYgTr2eRQ6+xKvL6oCYiP4joaM2NX
         UTFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797550332; x=1798155132;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UG8cU/ynlwX/swLoI7Ch/nFXWkZe/94uEqNceeK8+No=;
        b=hfXfA4hVdRwDhYieHuOvd10EVLNJIvY6ET0SwUh0xpK03SrAZy+baNCb4Wb7OhnJ4Z
         LFBsAXOmICpUfoUQ4pyMg3evXgjfOywEwM7ueHwm/mA+MMcYltin8VjDKZye5086Avns
         gPeNlsQvjmVG3iDA5eI1MG5IcM0jQc4WK4DhnsTjx8KhK9bhbIN9ussCLsWu4opg/ISt
         wjirnZEp75+y+VkCytq7L3aAh2BDJINgZ7KI/8odK1sJ6M37j7Dwelu/Z/bqsZ8Hc0rz
         tzKe1JmhW04l5DSbu7tLhsEbhLHhv/LMqmdFEtf2SelW8Wd69pqv99rc6arUjj2j1B+x
         lk4g==
X-Forwarded-Encrypted: i=1; AL+hErEKrxmZhj/TVft1htr8iQwyDYUul1MH0jFo+mq7xY55sGy8dhk3HuFTd32yA0K+/c6gUfVsV0b6+/Pg@vger.kernel.org
X-Gm-Message-State: AB4q+uHfZZNsTFHz4gJVVmspebWILMCq7M4d8BuPJn3dsNeOUT6PDevP
	lf4HdOwLAshPDU533qmdCGtSwIkV71HYZm8S0S6x59sQM57uThYf+kX3QR4VXSDjjB4=
X-Gm-Gg: AZFdTZcowq1XfzPLj30isLeqMA6nh1NRWFfNtlERodm3F4xGzLfhegRN58lBRESwF2S
	CeS/360p62PpCeq8D9p4WJmLH6kQcgHi4eG9koydJzo60seRQ78Ld2Rm26ualP91yGF24+obz+K
	O2mgaclcimkjOKtrQtClXmtRkdKN8SPllUUYxWpthJXG4PeQoQmQ4UoTYUPJfbnbHtZfNU/+YyL
	G0j423Y8Bu+8R5KEDxLGRRyEx5CvlROhH5tkcGxkc0jM3UxtC10RsrjxLonyu7CjVqW9rMyWJaF
	81krkDRwPg7HUEtNY/MZZU2kOaeSMV6wYaO8wOjssVF5Xn5L6xqacb4A6KTuxrGvYWYYh8F/hDc
	gdbSV6yR27pW9pW7s51IGC4t1WDGxnbjYPalJ99SwIzNtDh7lO545T+i76oPu/rpRb/o2Mh31f/
	BXWihkcmNp/X3R9WaCzPtwJMavIkLzlL4VDOvYXACu1nJvWpa5Xd74JeKibYa8uhSKdA2DqTZhJ
	rHvZsksN2ZyhNvNibEn0UlQpnzyk2hsSQbspVeTX5bc4fkx+9ohFU18L2brCeptGhDZrx7tF8B/
	Ezu8e38xkE8mtLd62j+4LBK7eyEcw7yRqOIIXF+ziIW5+AeSHqofgHKfs/aXD8Yqiw3tcyGwVGC
	n0w==
X-Received: by 2002:a05:6000:240e:b0:4eb:8af3:f44b with SMTP id ffacd0b85a97d-4ec1d0dd4d6mr6314059f8f.6.1797550332010;
        Thu, 17 Dec 2026 15:32:12 -0800 (PST)
Received: from [127.0.1.1] (82-230-44-19.subs.proxad.net. [82.230.44.19])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4ea5c3283e2sm16111036f8f.40.2026.12.17.15.32.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 15:32:11 -0800 (PST)
From: Alexandre Mergnat <amergnat@baylibre.com>
Date: Thu, 17 Dec 2026 23:31:59 +0000
Subject: [PATCH v2 2/2] irqchip: Add MediaTek SMMU wrapper driver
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
Message-Id: <20261217-mt8196-smmu-wrapper-v2-2-d96223b83c43@baylibre.com>
References: <20261217-mt8196-smmu-wrapper-v2-0-d96223b83c43@baylibre.com>
In-Reply-To: <20261217-mt8196-smmu-wrapper-v2-0-d96223b83c43@baylibre.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>
Cc: linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-mediatek@lists.infradead.org, 
 Alexandre Mergnat <amergnat@baylibre.com>
X-Mailer: b4 0.16.0

On MT8196, each interrupt of the multimedia SMMUv3 must be acknowledged in
a MediaTek wrapper, which otherwise keeps its GIC line asserted.

Add a driver for the wrapper as a chained interrupt controller. Each source
is masked through the IRQ_DIS register of the wrapper, which drops the
occurrences that come while the source is masked.

Signed-off-by: Alexandre Mergnat <amergnat@baylibre.com>
---
 drivers/irqchip/Kconfig           |  11 +++
 drivers/irqchip/Makefile          |   1 +
 drivers/irqchip/irq-mtk-smmu-wp.c | 175 ++++++++++++++++++++++++++++++++++++++
 3 files changed, 187 insertions(+)

diff --git a/drivers/irqchip/Kconfig b/drivers/irqchip/Kconfig
index 2edf121c7841..9825745d4535 100644
--- a/drivers/irqchip/Kconfig
+++ b/drivers/irqchip/Kconfig
@@ -807,6 +807,17 @@ config MTK_IRQ
 	  system suspend and resume when the primary interrupt controller
 	  is powered down.
 
+config MTK_SMMU_WP
+	bool "MediaTek SMMU wrapper interrupt controller"
+	depends on (ARCH_MEDIATEK && ARM64) || COMPILE_TEST
+	default ARCH_MEDIATEK && ARM64
+	select IRQ_DOMAIN
+	help
+	  Support for the wrapper block that MediaTek integrates
+	  with the multimedia SMMUv3 of MT8196.
+	  The interrupts of that SMMU do not work without this
+	  driver.
+
 config WPCM450_AIC
 	bool "Nuvoton WPCM450 Advanced Interrupt Controller"
 	depends on ARCH_WPCM450
diff --git a/drivers/irqchip/Makefile b/drivers/irqchip/Makefile
index eb539d41251e..573b6c06fe06 100644
--- a/drivers/irqchip/Makefile
+++ b/drivers/irqchip/Makefile
@@ -73,6 +73,7 @@ obj-$(CONFIG_BRCMSTB_L2_IRQ)		+= irq-brcmstb-l2.o
 obj-$(CONFIG_KEYSTONE_IRQ)		+= irq-keystone.o
 obj-$(CONFIG_MIPS_GIC)			+= irq-mips-gic.o
 obj-$(CONFIG_MTK_IRQ)			+= irq-mtk-sysirq.o irq-mtk-cirq.o
+obj-$(CONFIG_MTK_SMMU_WP)		+= irq-mtk-smmu-wp.o
 obj-$(CONFIG_ARCH_DIGICOLOR)		+= irq-digicolor.o
 obj-$(CONFIG_ARCH_SA1100)		+= irq-sa11x0.o
 obj-$(CONFIG_INGENIC_IRQ)		+= irq-ingenic.o
diff --git a/drivers/irqchip/irq-mtk-smmu-wp.c b/drivers/irqchip/irq-mtk-smmu-wp.c
new file mode 100644
index 000000000000..3de2ba428c63
--- /dev/null
+++ b/drivers/irqchip/irq-mtk-smmu-wp.c
@@ -0,0 +1,175 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * MediaTek SMMU wrapper interrupt controller
+ *
+ * Copyright (C) 2026 BayLibre, SAS
+ * Author: Alexandre Mergnat <amergnat@baylibre.com>
+ *
+ * The wrapper latches each SMMUv3 interrupt source in IRQ_STA and keeps its
+ * single output line asserted while a latched source is not acknowledged.
+ * An acknowledgment clears every pending occurrence of the source, so each
+ * source is handled as an edge, acknowledged before its handler reads the
+ * SMMU state. IRQ_DIS masks a source before it is latched, so an occurrence
+ * that comes while the source is masked is lost.
+ */
+
+#include <linux/bitops.h>
+#include <linux/cleanup.h>
+#include <linux/device.h>
+#include <linux/err.h>
+#include <linux/io.h>
+#include <linux/irq.h>
+#include <linux/irqchip.h>
+#include <linux/irqchip/chained_irq.h>
+#include <linux/irqdomain.h>
+#include <linux/platform_device.h>
+#include <linux/property.h>
+#include <linux/spinlock.h>
+
+#define MTK_SMMU_WP_IRQ_STA		0x80
+#define MTK_SMMU_WP_IRQ_ACK		0x84
+#define MTK_SMMU_WP_IRQ_ACK_CNT		0x88
+#define MTK_SMMU_WP_IRQ_ACK_CNT_MASK	GENMASK(7, 0)
+#define MTK_SMMU_WP_IRQ_DIS		0x8c
+
+#define MTK_SMMU_WP_NR_IRQS		8
+
+struct mtk_smmu_wp {
+	struct device		*dev;
+	void __iomem		*base;
+	struct irq_domain	*domain;
+	raw_spinlock_t		lock;
+};
+
+static void mtk_smmu_wp_ack_source(struct mtk_smmu_wp *wp, unsigned int src)
+{
+	writel_relaxed(BIT(src), wp->base + MTK_SMMU_WP_IRQ_ACK);
+	/* Flush the posted ACK before the SMMU is read */
+	readl(wp->base + MTK_SMMU_WP_IRQ_STA);
+}
+
+static void mtk_smmu_wp_irq_ack(struct irq_data *d)
+{
+	mtk_smmu_wp_ack_source(irq_data_get_irq_chip_data(d), d->hwirq);
+}
+
+static void mtk_smmu_wp_irq_mask(struct irq_data *d)
+{
+	struct mtk_smmu_wp *wp = irq_data_get_irq_chip_data(d);
+	u32 val;
+
+	guard(raw_spinlock)(&wp->lock);
+	val = readl_relaxed(wp->base + MTK_SMMU_WP_IRQ_DIS);
+	writel_relaxed(val | BIT(d->hwirq), wp->base + MTK_SMMU_WP_IRQ_DIS);
+}
+
+static void mtk_smmu_wp_irq_unmask(struct irq_data *d)
+{
+	struct mtk_smmu_wp *wp = irq_data_get_irq_chip_data(d);
+	u32 val;
+
+	guard(raw_spinlock)(&wp->lock);
+	val = readl_relaxed(wp->base + MTK_SMMU_WP_IRQ_DIS);
+	writel_relaxed(val & ~BIT(d->hwirq), wp->base + MTK_SMMU_WP_IRQ_DIS);
+}
+
+static const struct irq_chip mtk_smmu_wp_chip = {
+	.name		= "mtk-smmu-wp",
+	.irq_ack	= mtk_smmu_wp_irq_ack,
+	.irq_mask	= mtk_smmu_wp_irq_mask,
+	.irq_unmask	= mtk_smmu_wp_irq_unmask,
+};
+
+static void mtk_smmu_wp_handler(struct irq_desc *desc)
+{
+	struct mtk_smmu_wp *wp = irq_desc_get_handler_data(desc);
+	struct irq_chip *chip = irq_desc_get_chip(desc);
+	unsigned long pending;
+	unsigned int src;
+
+	guard_chained_irq(chip, desc);
+
+	pending = readl_relaxed(wp->base + MTK_SMMU_WP_IRQ_STA);
+	for_each_set_bit(src, &pending, MTK_SMMU_WP_NR_IRQS) {
+		if (generic_handle_domain_irq(wp->domain, src)) {
+			/* Release an unused source, which would hold the line */
+			mtk_smmu_wp_ack_source(wp, src);
+			dev_warn_ratelimited(wp->dev, "unexpected source %u\n", src);
+		}
+	}
+}
+
+static int mtk_smmu_wp_map(struct irq_domain *d, unsigned int virq, irq_hw_number_t hwirq)
+{
+	irq_set_chip_and_handler(virq, &mtk_smmu_wp_chip, handle_edge_irq);
+	irq_set_chip_data(virq, d->host_data);
+	return 0;
+}
+
+static const struct irq_domain_ops mtk_smmu_wp_domain_ops = {
+	.map	= mtk_smmu_wp_map,
+	.xlate	= irq_domain_xlate_onecell,
+};
+
+static void mtk_smmu_wp_setup(struct mtk_smmu_wp *wp)
+{
+	u32 val;
+
+	/* Mask every source: they are unmasked at reset */
+	writel_relaxed(~0U, wp->base + MTK_SMMU_WP_IRQ_DIS);
+
+	/* Make each IRQ_ACK write clear every pending occurrence */
+	val = readl_relaxed(wp->base + MTK_SMMU_WP_IRQ_ACK_CNT);
+	val |= MTK_SMMU_WP_IRQ_ACK_CNT_MASK;
+	writel_relaxed(val, wp->base + MTK_SMMU_WP_IRQ_ACK_CNT);
+}
+
+static int mtk_smmu_wp_probe(struct platform_device *pdev, struct device_node *parent)
+{
+	struct irq_domain_info info = {
+		.fwnode		= dev_fwnode(&pdev->dev),
+		.size		= MTK_SMMU_WP_NR_IRQS,
+		.hwirq_max	= MTK_SMMU_WP_NR_IRQS,
+		.ops		= &mtk_smmu_wp_domain_ops,
+	};
+	struct device *dev = &pdev->dev;
+	struct mtk_smmu_wp *wp;
+	unsigned long pending;
+	unsigned int src;
+	int parent_irq;
+
+	wp = devm_kzalloc_obj(dev, *wp);
+	if (!wp)
+		return -ENOMEM;
+
+	wp->dev = dev;
+	raw_spin_lock_init(&wp->lock);
+
+	wp->base = devm_platform_ioremap_resource(pdev, 0);
+	if (IS_ERR(wp->base))
+		return PTR_ERR(wp->base);
+
+	parent_irq = platform_get_irq(pdev, 0);
+	if (parent_irq < 0)
+		return parent_irq;
+
+	mtk_smmu_wp_setup(wp);
+
+	/* Release the sources that an earlier boot stage left latched */
+	pending = readl_relaxed(wp->base + MTK_SMMU_WP_IRQ_STA);
+	for_each_set_bit(src, &pending, MTK_SMMU_WP_NR_IRQS)
+		mtk_smmu_wp_ack_source(wp, src);
+
+	info.host_data = wp;
+	wp->domain = devm_irq_domain_instantiate(dev, &info);
+	if (IS_ERR(wp->domain))
+		return PTR_ERR(wp->domain);
+
+	irq_set_chained_handler_and_data(parent_irq, mtk_smmu_wp_handler, wp);
+
+	return 0;
+}
+
+IRQCHIP_PLATFORM_DRIVER_BEGIN(mtk_smmu_wp)
+IRQCHIP_MATCH("mediatek,mt8196-mm-smmu-wp", mtk_smmu_wp_probe)
+IRQCHIP_PLATFORM_DRIVER_END(mtk_smmu_wp)

-- 
2.43.0

