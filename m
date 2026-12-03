Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796328597;
	b=XysCcuCzIGKpcMnZ20G5zWd1OWPtpAd0Ycfbz3zI643wblQwp+gFuYUydVai3R2kf3eG
	 dbO+qNZt5IkpuznoS6fWR1gfkU3EA5rHc2igKurzHu1qrf/LXhwj3vtoXdps9/FSDrsyC
	 sNbuQSryK29Pn4dFi56QQvVrMe2u92jmDH+z0+b1nMo2HmELbvNoxpCYJdMphAIc4Ktkn
	 Zb1x6MX5rh/OquODTzg0AUpyuYEf3cBXrr8DwTR0y1gXQ2XhNZDAhdsyyx/xI/sU6CZMx
	 48QM4gk92TZtCEmr9w5zP5hePxbXSEiLD7ewIZbW/OmjyhXZVqk2n1cfN/7GwlGEvWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796328597;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=pKNRUcVdjv4tNuSPmxml1tKWdPys7wyE9z0BaCVGrJ0=;
	b=AwZ2gG+qK5oKsppQS/iM26LxrBWXGdauAvljwcr8YCk7Cyg06lQXtASWjLZBgdcmxrjY
	 R0ZDZ4pbFGFTOXnIxS0wkoPLNc0ya+QkRsGX6VZR+ytNUNbQtOLifhhx1C+Grzm7FU5XF
	 t6IeolMuJtPV59HBAuxedyki3P7MJdAEeTnLHixEVzeO/hEh1/r8KJrzqYxR4JJz+cK5Q
	 8m5ytDf9DdwuzLSkt1D4T1/d4si+E3bGFOYQIH6v+o3eYkmi0een3cZL4Isvqkelk6esh
	 stltKh26h5TEpYCeI64fESzTwO35Q3A3sszv+w8sFY5L5WIbKfPvRJiQiHAgoqrkJRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riscstar.com;
	spf=pass smtp.mailfrom=riscstar.com;
	dkim=pass header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=eFkW1rMS;
	arc=none smtp.remote-ip=209.85.210.44
Received: from mail-ot1-f44.google.com (mail-ot1-f44.google.com [209.85.210.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C378606A6AE
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 20:09:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C378606A6AE
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riscstar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riscstar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=eFkW1rMS
Received: by mail-ot1-f44.google.com with SMTP id 46e09a7af769-86103aaac12so815540a34.0
        for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 12:09:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1796328595; x=1796933395; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pKNRUcVdjv4tNuSPmxml1tKWdPys7wyE9z0BaCVGrJ0=;
        b=eFkW1rMSL5bpbJXm0d6Bzuf0G/BRD1uuyMmgYvhGGg6Qy0MnHlL894RMp9QAYfkX7K
         pIP3H0MWdK3AeU4sN5M8Fob/+gawMUiLgVN18IzZHPJpsAqMz+ACnXhpdqfNTJvLk7z3
         uDKDUqlLgY3WapgcWnoqUOnavup+XpWG1A9McfK+z653itGTJaUSW/WRuH9sQf5dLpEq
         QSp9f0AXM3Oz/RrO0PxvGobEVWavWRJbE2HkryY8XGLDWXOtRB/V7Z++Tos1sBou2Oew
         bi6p7qBddvF3U/8l+smNOLAMkbzgXlEfTNn+iMKeRCBaQe4hFWQ68yZ5T3eLAAgEg0oO
         Gvcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796328595; x=1796933395;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pKNRUcVdjv4tNuSPmxml1tKWdPys7wyE9z0BaCVGrJ0=;
        b=srXMNEIWc9uNmFVs0ncyZr/RKEr3y4o7Nz93iAfKsUQ9RhitJWqBvpRRmZfgIcLQ8b
         ObGL7MiVC1bN5VQfWwuzCmy05c+dm0jMDuN+KNKfZ+1G4fKqO/RJHBajcjBvc5CHNFlR
         uURVddi0Uuv/zJTgiEtgpL9Xac22RlY4cDVAQD1WSxsLGopPgC8v7tWbTbZAUysuX6Gt
         eFudVt1Zx99AEx5hDSmrjn1QwFQd099uTqloipRqziyKBkF0Z3fFlTEljbXlL0PMa958
         7dCaQAZKqnC/46JRDRT6xpgA3/SKyXMAu9AalNG+Eo/MSgkNjxPk+iueTDTDr9B+XKrP
         i6RQ==
X-Forwarded-Encrypted: i=1; AL+hErHzIY3+zVQ2/g/A1uJ0NRmtl56rM4JEW5efXe8bei7wZSGVMiq93tq95Pw/3mSjm9XEvNylynEmoPw9@vger.kernel.org
X-Gm-Message-State: APuU4Z/aL13exBByLKuwExennvAeOc4BeaPwzTdchpnnYIt7A9R5JPrt
	vGssdZsXkV/SS0IH+zv7+nRydp0nO3K7vcaVmL4I1KcLuLoCjfMHUbtbr4RWsNcYJJk=
X-Gm-Gg: AZFdTZciGuU11YxOrF/PYryZgKR1AoQe/zDJo6RHljxMjDZ6m2GHdRa3zdWvmPBysDt
	iwp9HDJxT4gPOwIw9qJcCOyhMCKMI/j+pjcvcnFopEaZ9UEMDWFCdvkGzqftqJStyJr8Awk5TUB
	ISKOCKSNUmiP3dU4jEHitZDbnkaMtBi+egyr/JQVE19u4cuTn/sVjL4A7kPXIccMziLyoUXZzM6
	k1vV3gv4oELWo6gRJhg8/IeJbjuDFBMSVr9+khzEvLZuUNepASuO7ZmlOoPYBu2tY/qItenCZ/M
	6PpAFkQ+4TG21/dAp9W12EUvJHehUZyUQpVCoeKof3pAp9yjt/3EXU5mtpbBqEzhi2BKdy43K8U
	D4gApVcM/HwS5pzLpQ+8T2T9264opQqOiRJXYmT0FmQF4U6jC+ws/9aYL/49K/2bEBhMwULSbCk
	FQ/Do/S6YnG0b1dZMh7+nxK+t2x5oL3dqszd0nfFJhl8aCH+dVOFwE/I0hojUmviMn50M5sXbhx
	aHVMFqh/U1CAi1mkxZ/3iEIHgpXyK6HedlGSep32xomg8wtnv3VPznyWEjMiofwE0050GfY3hNF
	qdwaRrNW//Kewn7iVE23XWBCq5PQT0dC7mse
X-Received: by 2002:a05:6820:c90:b0:71b:8260:ec2e with SMTP id 006d021491bc7-71bdf4e528emr2503534eaf.7.1796328595543;
        Thu, 03 Dec 2026 12:09:55 -0800 (PST)
Received: from zippy.localdomain ([76.156.233.211])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4bd3008160dsm42590227fac.16.2026.12.03.12.09.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 12:09:55 -0800 (PST)
From: Alex Elder <elder@riscstar.com>
To: sboyd@kernel.org,
	bmasney+clk@redhat.com,
	jbrunet+clk@baylibre.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	p.zabel@pengutronix.de,
	andersson@kernel.org,
	konradybcio@kernel.org,
	abelvesa@kernel.org,
	arnd@arndb.de,
	gregkh@linuxfoundation.org
Cc: daniel@riscstar.com,
	mohd.anwar@oss.qualcomm.com,
	lorenzo.bianconi@oss.qualcomm.com,
	fabrice.gasnier@foss.st.com,
	alexandre.torgue@foss.st.com,
	marex@nabladev.com,
	changhuang.liang@starfivetech.com,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v5 2/4] reset: toshiba: introduce a TC9564 reset driver
Date: Thu,  3 Dec 2026 14:09:45 -0600
Message-ID: <20261203200948.1595470-3-elder@riscstar.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261203200948.1595470-1-elder@riscstar.com>
References: <20261203200948.1595470-1-elder@riscstar.com>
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

Define a new auxiliary device driver that manages resets implemented
by the Toshiba TC9564 SoC.  The TC9564 clock driver will create the
reset device, which will bind to this driver.

The reset controller uses two registers to control a set of 13 resets
that can be asserted or deasserted.  Only a subset of the resets can
currently be managed.

The MMIO region containing the two control registers is mapped by
the clock controller driver, and passed via the auxiliary device's
platform data.

Some common definitions are added to <linux/soc/qcom/tc9563.h> to
specify the interface between the clock and reset drivers.

Reviewed-by: Philipp Zabel <p.zabel@pengutronix.de>
Reviewed-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Co-developed-by: Daniel Thompson <daniel@riscstar.com>
Signed-off-by: Daniel Thompson <daniel@riscstar.com>
Signed-off-by: Alex Elder <elder@riscstar.com>
---
v5: - Code related to the I2C and PCIE resets (including code that
      warned if they were used) has been removed.
    - The Kconfig now selects AUXILIARY_BUS
    - Philipp's Reviewed-by tag has been added.

 MAINTAINERS                     |   1 +
 drivers/reset/Kconfig           |   8 ++
 drivers/reset/Makefile          |   1 +
 drivers/reset/reset-tc9564.c    | 165 ++++++++++++++++++++++++++++++++
 include/linux/soc/qcom/tc9563.h |   9 ++
 5 files changed, 184 insertions(+)
 create mode 100644 drivers/reset/reset-tc9564.c

diff --git a/MAINTAINERS b/MAINTAINERS
index 5d9fc5c5fbcd8..936d60a27dd3c 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -28812,6 +28812,7 @@ M:	Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
 M:	Alex Elder <elder@kernel.org>
 M:	Daniel Thompson <danielt@kernel.org>
 S:	Maintained
+F:	drivers/reset/reset-tc9564.c
 F:	include/dt-bindings/reset/toshiba,tc9564.h
 
 TOSHIBA WMI HOTKEYS DRIVER
diff --git a/drivers/reset/Kconfig b/drivers/reset/Kconfig
index 673bca1e594e0..f8ef663ac5b79 100644
--- a/drivers/reset/Kconfig
+++ b/drivers/reset/Kconfig
@@ -369,6 +369,14 @@ config RESET_SUNXI
 	help
 	  This enables the reset driver for Allwinner SoCs.
 
+config RESET_TC9564
+	tristate "Toshiba TC9564 reset controller driver"
+	select AUXILIARY_BUS
+	help
+	  This enables support for the reset controller embedded in the
+	  Toshiba TC9564 SoC.  The device is created by the TC9564 clock
+	  controller driver as an auxiliary device.
+
 config RESET_TENSTORRENT_ATLANTIS
 	tristate "Tenstorrent atlantis reset driver"
 	depends on ARCH_TENSTORRENT || COMPILE_TEST
diff --git a/drivers/reset/Makefile b/drivers/reset/Makefile
index 2fe527a7be8e1..2144095c14b3d 100644
--- a/drivers/reset/Makefile
+++ b/drivers/reset/Makefile
@@ -47,6 +47,7 @@ obj-$(CONFIG_RESET_SKY1_AUDSS) += reset-sky1-audss.o
 obj-$(CONFIG_RESET_SOCFPGA) += reset-socfpga.o
 obj-$(CONFIG_RESET_SUNPLUS) += reset-sunplus.o
 obj-$(CONFIG_RESET_SUNXI) += reset-sunxi.o
+obj-$(CONFIG_RESET_TC9564) += reset-tc9564.o
 obj-$(CONFIG_RESET_TENSTORRENT_ATLANTIS) += reset-tenstorrent-atlantis.o
 obj-$(CONFIG_RESET_TH1520) += reset-th1520.o
 obj-$(CONFIG_RESET_TI_SCI) += reset-ti-sci.o
diff --git a/drivers/reset/reset-tc9564.c b/drivers/reset/reset-tc9564.c
new file mode 100644
index 0000000000000..218be6dbbb2a3
--- /dev/null
+++ b/drivers/reset/reset-tc9564.c
@@ -0,0 +1,165 @@
+// SPDX-License-Identifier: GPL-2.0-only
+
+/*
+ * Copyright (C) 2026 by RISCstar Solutions Corporation.  All rights reserved.
+ */
+
+#include <linux/auxiliary_bus.h>
+#include <linux/bits.h>
+#include <linux/io.h>
+#include <linux/module.h>
+#include <linux/reset-controller.h>
+#include <linux/slab.h>
+#include <linux/soc/qcom/tc9563.h>
+
+#include <dt-bindings/reset/toshiba,tc9564.h>
+
+/*
+ * Two registers implement the bits that control whether our resets are
+ * asserted.  These offsets are relative to the mapped memory passed
+ * as platform data from the TC9564 clock driver.
+ */
+#define RESET0_OFFSET	0x4
+#define RESET1_OFFSET	0xc
+
+struct tc9564_reset {
+	void __iomem *regs;	/* Mapped registers base address */
+	spinlock_t lock;	/* Protects register updates */
+	struct reset_controller_dev rcdev;
+};
+
+struct reset_init {
+	u16 offset;		/* Control register offset (0x4 or 0xc) */
+	u16 bit;		/* Bit in the control register (0-31) */
+};
+
+static const struct reset_init reset_init[] = {
+	[TC9564_RST_MAC0_MAC] = {
+		.offset = RESET0_OFFSET,
+		.bit = 7,
+	},
+	[TC9564_RST_MSIGEN] = {
+		.offset = RESET0_OFFSET,
+		.bit = 18,
+	},
+	[TC9564_RST_MAC0_PMA] = {
+		.offset = RESET0_OFFSET,
+		.bit = 30,
+	},
+	[TC9564_RST_MAC0_XPCS] = {
+		.offset = RESET0_OFFSET,
+		.bit = 31,
+	},
+	[TC9564_RST_MAC1_MAC] = {
+		.offset = RESET1_OFFSET,
+		.bit = 7,
+	},
+	[TC9564_RST_MAC1_PMA] = {
+		.offset = RESET1_OFFSET,
+		.bit = 30,
+	},
+	[TC9564_RST_MAC1_XPCS] = {
+		.offset = RESET1_OFFSET,
+		.bit = 31,
+	},
+};
+#define RESET_COUNT	ARRAY_SIZE(reset_init)
+
+static int reset_update(struct reset_controller_dev *rcdev,
+			unsigned long id, bool assert)
+{
+	struct tc9564_reset *reset = dev_get_drvdata(rcdev->dev);
+	const struct reset_init *init = &reset_init[id];
+	void __iomem *reg = reset->regs + init->offset;
+	u32 mask = BIT(init->bit);
+	u32 val;
+
+	guard(spinlock_irqsave)(&reset->lock);
+
+	val = readl(reg);
+	if (assert)
+		val |= mask;
+	else
+		val &= ~mask;
+	writel(val, reg);
+
+	return 0;
+}
+
+static int reset_assert(struct reset_controller_dev *rcdev, unsigned long id)
+{
+	return reset_update(rcdev, id, true);
+}
+
+static int reset_deassert(struct reset_controller_dev *rcdev, unsigned long id)
+{
+	return reset_update(rcdev, id, false);
+}
+
+static int reset_status(struct reset_controller_dev *rcdev, unsigned long id)
+{
+	struct tc9564_reset *reset = dev_get_drvdata(rcdev->dev);
+	const struct reset_init *init = &reset_init[id];
+	void __iomem *reg = reset->regs + init->offset;
+
+	return readl(reg) & BIT(init->bit) ? 1 : 0;
+}
+
+static const struct reset_control_ops reset_control_ops = {
+	.assert = reset_assert,
+	.deassert = reset_deassert,
+	.status = reset_status,
+};
+
+static int tc9564_reset_probe(struct auxiliary_device *adev,
+			      const struct auxiliary_device_id *id)
+{
+	struct reset_controller_dev *rcdev;
+	struct tc9564_aux_data *aux_data;
+	struct device *dev = &adev->dev;
+	struct tc9564_reset *reset;
+	int ret;
+
+	aux_data = dev_get_platdata(dev);
+	if (!aux_data)
+		return dev_err_probe(dev, -EINVAL, "no register pointer\n");
+
+	reset = devm_kzalloc_obj(dev, *reset);
+	if (!reset)
+		return -ENOMEM;
+
+	reset->regs = aux_data->regs;
+	spin_lock_init(&reset->lock);
+
+	/* This needs to be set before registering */
+	dev_set_drvdata(dev, reset);
+
+	rcdev = &reset->rcdev;
+	rcdev->ops = &reset_control_ops;
+	rcdev->owner = THIS_MODULE;
+	rcdev->dev = dev;
+	rcdev->of_node = dev_of_node(dev);
+	rcdev->nr_resets = RESET_COUNT;
+
+	ret = devm_reset_controller_register(dev, rcdev);
+	if (ret)
+		return dev_err_probe(dev, ret,
+				     "failed to register reset controller\n");
+	return 0;
+}
+
+static const struct auxiliary_device_id tc9564_reset_ids[] = {
+	{ TC9564_CLK_MODNAME "." TC9564_RESET_DEV_NAME },
+	{ }
+};
+MODULE_DEVICE_TABLE(auxiliary, tc9564_reset_ids);
+
+static struct auxiliary_driver tc9564_reset_driver = {
+	.name = KBUILD_MODNAME,
+	.probe = tc9564_reset_probe,
+	.id_table = tc9564_reset_ids,
+};
+module_auxiliary_driver(tc9564_reset_driver);
+
+MODULE_DESCRIPTION("Toshiba TC9564 Reset Driver");
+MODULE_LICENSE("GPL");
diff --git a/include/linux/soc/qcom/tc9563.h b/include/linux/soc/qcom/tc9563.h
index 086f37a40d801..f778ce9ae2e7c 100644
--- a/include/linux/soc/qcom/tc9563.h
+++ b/include/linux/soc/qcom/tc9563.h
@@ -16,4 +16,13 @@
 #define TC9563_GPIO_CONFIG		TC9563_GPIO_EN0_OFFSET
 #define TC9563_RESET_GPIO		TC9563_GPIO_OUT0_OFFSET
 
+/* Name of the clock driver and the reset auxiliary device it creates */
+#define TC9564_CLK_MODNAME	"clk_tc9564"
+#define TC9564_RESET_DEV_NAME	"tc9564-reset"
+
+/* Platform data passed to the TC9564 reset auxiliary driver */
+struct tc9564_aux_data {
+	void __iomem *regs;
+};
+
 #endif /* __QCOM_TC9563_H */
-- 
2.53.0

