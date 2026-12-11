Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797007983;
	b=csVNtJsuBwFAVoo+lXmpx9Vhqqs/gGqk1yWpiYygvrA1Ii9jDbdRcDJlDwFmZVaPSB3b
	 p0RELfqMljh2Noj0v1rqOrLWSruoILXuzx1OkRWHGeoAOeXI9lO2ntR56tCZVIbBKGJ+H
	 mq0EPs9GfBmOjs2NCe237/o72xqK05vcZp7/bwYxhiLepNFZP4OrS/7MX37CYdBN/U/dF
	 6VJ36DQEwzgTcliRkXv5QJHSeZ5Qt5EcnsjUlC+T3j4gCo1U/h3AivSBI8NOB/dC5rIua
	 6zt/2edCAmAndyj9KzyRDWlwg25YNhsRSeDXXaWB16kbG/skc5BnXd9nKnMoDz4/J4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797007983;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=iFwEKWix10KPBRh0BpbFMd5EDYzSZsiVCLhBZE+qEiI=;
	b=HMMfJhvgioW87l/RNjjP2jYEOYQOmts92/itREQdjEYMfMAdwIfmty39s7zRJCIEIhub
	 suE800uy5tA+MmMrqYvGik0Fi+AmZfJbAxDIf1yDjmBvbgCGSC7aUO2WU9LsgggDdM3uh
	 SpjHQn9xBiGLA+rRHiJiuYIJ8m1W3eh1QLnWDCa5hcyGfSnCJS/lQTKRXmAc7Qod7ETUA
	 hon4yEXBDUk4RIdHMRZo3NZ28Zh0pCPZoNItStm7Xtda5W7eVdiciDnSR6meO2+XL3lb6
	 ua1jZdRxzrTHjBQ7oJeIyY0s+oqWY/UddcpgB23/WQY1gMsXc+lO1kAvrV+xxbsMTDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riscstar.com;
	spf=pass smtp.mailfrom=riscstar.com;
	dkim=pass header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=VcUgUKP2;
	arc=none smtp.remote-ip=209.85.210.48
Received: from mail-ot1-f48.google.com (mail-ot1-f48.google.com [209.85.210.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 832E3606A681
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 16:53:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 832E3606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riscstar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riscstar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=VcUgUKP2
Received: by mail-ot1-f48.google.com with SMTP id 46e09a7af769-864496f9cffso612275a34.0
        for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 08:53:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1797007981; x=1797612781; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iFwEKWix10KPBRh0BpbFMd5EDYzSZsiVCLhBZE+qEiI=;
        b=VcUgUKP2C1dtHX1R4G2QIJAacPtW4ALw6b14e7cMe47WOw0jiCCod7UuZ8btnG4kR+
         KwZilexUZ2bbCCkGo9zA0BtmMRwnbqnydPn9z2fctuAZbSQAp/gXRHef8SGjwzsipu+q
         lg1VIylme7sJBXuBhQiqDhGwfUUTZiIlOV9JyAKvwS8AS8uTNe53HcoGbZm7fABIYVoh
         IkgPKGrOG51RG3+V7tgL27JGbQgEfGwDO5FgztCfvWERXeWV83PxCCV1khWaiaKqnMXD
         n9OvnkZX0swaOvl6MfVQQtTIj1g8l5MjfWpfXkaOnxBXF1jU2ww0rBP8WLA0mOexbVGS
         iYLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797007981; x=1797612781;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=iFwEKWix10KPBRh0BpbFMd5EDYzSZsiVCLhBZE+qEiI=;
        b=HH1EcXfG9YO2rHZBIYNSk7hLsoCyqw5WfQ41hq6ObHoEWwQuKleREUiSgVrN9TiQgg
         moV/RnpFCUZ/9vAbSTn8KUjrF+YscXey9UdCsG4+Evp3XuzK0YkpSWKJYJf92ofsdQsY
         cf4dDCMb9AC/fMtPdnor3FlvevPd5LDsgiQAaiJOToGueetaE6+HD3FlE+Gd6t+dGMiH
         1xZ+dS2x+bPaF8y76I9zTExbZvE9mcw+/IUXl0v+MJ025LIdw+fg5kEu3PvroWWKYb6U
         HKezpkmzFXM2RAYcW99X66rXeOfOTwUw3eBGZsleyxMe85LFFRurfYV2bJduIaMk6DFd
         9N3w==
X-Forwarded-Encrypted: i=1; AL+hErG/jrr7xLHbn03RXfmTLYM8xyQCyICQS8vBZq6MfoBVWHF2KjhMK8d4tPrEXay+xZsuhvegF/gr6Ect@vger.kernel.org
X-Gm-Message-State: APuU4Z8SwudK1nxVvdrtc4ENW35Kw/BdHPM7a7uG9BQW3If8UBUjFIQw
	D/ZF1B3maGmfROU07M2nS5zXYeSiNfCo+hVIPlYjYnrEWk33KVPdQmGrMUEYwF5hTxE=
X-Gm-Gg: AZFdTZdy5iETVe5++2UlGk2wNNZ+fnlBBZK1ybQNNJus7lIl2RlkFjqKKdTqeSOdVFv
	PDwLZKi2AhRD64GVjnjM1aQAi3CEbLi41npnRrKEgsYHdQoT+Bj5UEjEEQiJjQVnfUpFa2mjz24
	21Gv3zJ3jwN1pxtSl9OTogZT0ITN4wFGyZjxJV0n5lLc3nVpmG1/ARiQ6brbmmyKnO9xEf6nm2G
	I1ZXdzbExlXfJmLdgycI3PZTk4mrDwRbiOTUrG7ERtuV2MlmCjfMp9egsNk2lhBSrAs1CQt5aYW
	9bUY0OzSRJwct785bKGXTlnFVEx/gI4AzkyymMGTTJY4baIhAUvUrk8AuVIGr9+TY2ATrh09pnZ
	CUtPyx/k/3vW8/VhCm9vtGRPRi5u0SKtuGTDt0d4DQi02axJqujNWrOzzgOejivlnwn3Rq/SZzI
	uYg43fHCe/R+CpCT3uZHqQedTLK+BgqJJOikRwvWNR/5sYCRCvDmxfZ/W/B3KGV3E5a9UFmSEym
	BKmvqyo6zivprvJYD7UVyJHTDMCbmLKD47X3KUGhP+qS+BtDfOL4AHqnGyXisGaKRtJ/y6GXLgY
	Uv4ZI5LM+Cx7Y7kxRg3tBzPLfNrmPaFjeqzd
X-Received: by 2002:a05:6830:264a:b0:847:b333:229f with SMTP id 46e09a7af769-8645fde72f1mr1585149a34.19.1797007981369;
        Fri, 11 Dec 2026 08:53:01 -0800 (PST)
Received: from zippy.localdomain ([76.156.233.211])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-86460d577e0sm1824447a34.18.2026.12.11.08.53.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:53:01 -0800 (PST)
From: Alex Elder <elder@riscstar.com>
To: tglx@kernel.org,
	radu@rendec.net,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org
Cc: Daniel Thompson <daniel@riscstar.com>,
	p.zabel@pengutronix.de,
	mohd.anwar@oss.qualcomm.com,
	lorenzo.bianconi@oss.qualcomm.com,
	danielt@kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 2/2] irqchip: introduce TC9564 SoC MSIGEN support
Date: Fri, 11 Dec 2026 10:52:55 -0600
Message-ID: <20261211165256.3050979-3-elder@riscstar.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211165256.3050979-1-elder@riscstar.com>
References: <20261211165256.3050979-1-elder@riscstar.com>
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

From: Daniel Thompson <daniel@riscstar.com>

Define a new irqchip platform driver that represents the MSIGEN
interrupt aggregators present the Toshiba TC9564 SoC.

The Toshiba TC9564 is small and highly-specialized SoC that implements
a PCIe switch as well as an Ethernet AVB/TSN bridge.  An embedded PCI
endpoint attached to one of the switch's downstream points has two PCI
functions, each of which implements a 10 Gbps capable Ethernet interface.
The SoC implements other functions in addition to these, including a
reset and clock controller, a UART, an embedded MCU, SRAM, and others.

Each Ethernet MAC has one general interrupt and 16 interrupts related
to DMA channels.  The MSIGEN unit arbitrates internal events and sends
indications about them the host using MSIs.

PCIe BARs provide access to registers that manage these internal functions.
The SoC is modeled using a PCI endpoint bus in devicetree.  This allows the
IP blocks to be bound to platform drivers that do MMIO via the PCI BARs.

The MSIGEN driver should normally be present whenever the TC9564 PCI
driver is enabled, so have TC9564_PCI *imply* the MSIGEN driver's config
option, TC9564_MSIGEN.

Signed-off-by: Daniel Thompson <daniel@riscstar.com>
Co-developed-by: Alex Elder <elder@riscstar.com>
Signed-off-by: Alex Elder <elder@riscstar.com>
---
v3: - Switched from chained IRQ handler to simple hard handler
    - Added a few fields to the tc9564_msigen structore to support
      the new interrupt model
    - Return IRQ_NONE if no interrupts were handled
    - Interrupt initialization and teardown now happens in the
      init and exit IRQ domain callbacks

 MAINTAINERS                         |   1 +
 drivers/irqchip/Kconfig             |  11 ++
 drivers/irqchip/Makefile            |   1 +
 drivers/irqchip/irq-tc9564-msigen.c | 239 ++++++++++++++++++++++++++++
 drivers/misc/Kconfig                |   1 +
 5 files changed, 253 insertions(+)
 create mode 100644 drivers/irqchip/irq-tc9564-msigen.c

diff --git a/MAINTAINERS b/MAINTAINERS
index 5be3b76190aea..ce4b276202d2f 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -28952,6 +28952,7 @@ M:	Daniel Thompson <danielt@kernel.org>
 M:	Alex Elder <elder@kernel.org>
 S:	Maintained
 F:	Documentation/devicetree/bindings/interrupt-controller/toshiba,tc9564-msigen.yaml
+F:	drivers/irqchip/irq-tc9564-msigen.c
 
 TOSHIBA TC9564 PCI DRIVER
 M:	Alex Elder <elder@kernel.org>
diff --git a/drivers/irqchip/Kconfig b/drivers/irqchip/Kconfig
index 2ac43c21170e1..6f639ff37d680 100644
--- a/drivers/irqchip/Kconfig
+++ b/drivers/irqchip/Kconfig
@@ -880,4 +880,15 @@ config IRQCHIP_XILINX_SMMU_CSR
 	  ZynqMP-class platforms where a vendor CSR block mediates SMMU
 	  interrupts.
 
+# Selecting GENERIC_IRQ_CHIP for irq_generic_chip_ops leads to a recursive
+# dependency, so we depend on it here instead.
+config TC9564_MSIGEN
+	tristate "Toshiba TC9564 MSI distributor"
+	depends on GENERIC_IRQ_CHIP
+	depends on PCI_MSI
+	help
+	  This enables support for the "MSIGEN" MSI distributor embedded
+	  in the Toshiba TC9564.  This device receives wired interrupts
+	  within the TC9564 and raises them to the host using MSI.
+
 endmenu
diff --git a/drivers/irqchip/Makefile b/drivers/irqchip/Makefile
index b37a55d7f75d1..d54caa57fbeee 100644
--- a/drivers/irqchip/Makefile
+++ b/drivers/irqchip/Makefile
@@ -137,3 +137,4 @@ obj-$(CONFIG_SOPHGO_SG2042_MSI)		+= irq-sg2042-msi.o
 obj-$(CONFIG_SUNPLUS_SP7021_INTC)	+= irq-sp7021-intc.o
 obj-$(CONFIG_IRQCHIP_XILINX_SMMU_CSR)	+= irq-xilinx-smmu-csr.o
 obj-$(CONFIG_CS75XX_INTC)		+= irq-cs75xx.o
+obj-$(CONFIG_TC9564_MSIGEN)		+= irq-tc9564-msigen.o
diff --git a/drivers/irqchip/irq-tc9564-msigen.c b/drivers/irqchip/irq-tc9564-msigen.c
new file mode 100644
index 0000000000000..07ef7eccb4d4b
--- /dev/null
+++ b/drivers/irqchip/irq-tc9564-msigen.c
@@ -0,0 +1,239 @@
+// SPDX-License-Identifier: GPL-2.0-only
+
+#include <linux/clk.h>
+#include <linux/interrupt.h>
+#include <linux/irqdesc.h>
+#include <linux/irqdomain.h>
+#include <linux/irq.h>
+#include <linux/module.h>
+#include <linux/of.h>
+#include <linux/pci.h>
+#include <linux/platform_device.h>
+#include <linux/reset.h>
+
+/*
+ * The MSIGEN interrupt controller collects events within the
+ * TC9564 chip and signals them as MSIs to the host.  Each of
+ * the two PCI functions within the TC9564 has an MSIGEN unit.
+ *
+ * The TC9564 is a fairly complex chip that attaches to a host
+ * via the upstream port of a PCIe switch it implements.  That
+ * switch has three downstream ports, and one of those has an
+ * embedded PCI endpoint.  The PCI endpoint implements two PCI
+ * functions, and a 10 Gbps-capable XGMAC interface is attached
+ * to each.
+ *
+ * PCIe BARs provide access to registers that manage these
+ * internal functions.  The SoC is modeled using a PCI endpoint
+ * bus in devicetree.  IP blocks (like MSIGEN) are then bound
+ * to platform drivers that do MMIO via the PCI BARs.  A PCI
+ * endpoint device is the parent of each endpoint bus, and
+ * the grandparent of the devices attached to each bus.
+ */
+
+/* 23 actual IRQs; IRQ bits 22 and 23 are reserved */
+#define MSIGEN_HWIRQ_COUNT		25
+
+#define MSIGEN_MSI_OUT_EN_OFFSET	0x0000
+#define MSIGEN_MSI_MASK_CLR_OFFSET	0x000c
+#define MSI_MASK_VALUE			BIT(0)
+#define MSIGEN_INT_STS_OFFSET		0x0010
+
+/**
+ * struct tc9564_msigen - Context for MSIGEN IRQ domain
+ * @pdev:	Pointer PCI device this MSIGEN is associated with
+ * @ioaddr:	Pointer to MSIGEN registers
+ * @irq_domain:	IRQ domain for events represented by an MSI interrupt
+ * @irq:	IRQ number for MSIGEN
+ */
+struct tc9564_msigen {
+	struct pci_dev		*pdev;
+	void __iomem		*ioaddr;
+	struct irq_domain	*irq_domain;
+	unsigned int		irq;
+};
+
+#ifdef CONFIG_SMP
+/* Mask the IRQ before redirection; it will be unmasked once handled */
+static void tc9564_irq_pre_redirect(struct irq_data *data)
+{
+	irq_gc_mask_clr_bit(data);
+}
+#endif
+
+static int tc9564_msigen_irq_chip_init(struct irq_chip_generic *gc)
+{
+	struct tc9564_msigen *msigen = gc->domain->host_data;
+
+	gc->reg_base = msigen->ioaddr;
+	gc->chip_types[0].regs.mask = MSIGEN_MSI_OUT_EN_OFFSET;
+	gc->chip_types[0].chip.irq_mask = irq_gc_mask_clr_bit;
+	gc->chip_types[0].chip.irq_unmask = irq_gc_mask_set_bit;
+#ifdef CONFIG_SMP
+	gc->chip_types[0].chip.irq_pre_redirect = tc9564_irq_pre_redirect;
+#endif
+	/* Disable all interrupts */
+	irq_reg_writel(gc, 0, MSIGEN_MSI_OUT_EN_OFFSET);
+
+	return 0;
+}
+
+static void tc9564_msigen_irq_chip_exit(struct irq_chip_generic *gc)
+{
+	irq_reg_writel(gc, 0, MSIGEN_MSI_OUT_EN_OFFSET);
+}
+
+static irqreturn_t tc9564_msigen_irq_handler(int irq, void *dev_id)
+{
+	struct tc9564_msigen *msigen = dev_id;
+	void __iomem *ioaddr = msigen->ioaddr;
+	struct irq_domain *irq_domain;
+	unsigned long status;
+	unsigned long hwirq;
+
+	irq_domain = msigen->irq_domain;
+
+	status = readl(ioaddr + MSIGEN_INT_STS_OFFSET);
+	for_each_set_bit(hwirq, &status, MSIGEN_HWIRQ_COUNT)
+		generic_handle_demux_domain_irq(irq_domain, hwirq);
+
+	/*
+	 * Signal EOI to MSIGEN.  If any interrupts are still asserted
+	 * then this will cause the MSI to be regenerated.  This needs
+	 * to be done even if no bits were set in the INT_STS register.
+	 */
+	writel(MSI_MASK_VALUE, ioaddr + MSIGEN_MSI_MASK_CLR_OFFSET);
+
+	return status ? IRQ_HANDLED : IRQ_NONE;
+}
+
+static int tc9564_msigen_irq_domain_init(struct irq_domain *irq_domain)
+{
+	struct tc9564_msigen *msigen = irq_domain->host_data;
+	struct pci_dev *pdev = msigen->pdev;
+	char *name;
+	int ret;
+
+	name = devm_kasprintf(&pdev->dev, GFP_KERNEL, "msigen-%s", pci_name(pdev));
+	if (!name)
+		return -ENOMEM;
+
+	ret = pci_alloc_irq_vectors(pdev, 1, 1, PCI_IRQ_MSI);
+	if (ret < 0)
+		return ret;
+
+	/* The handler needs the irq_domain pointer, so initialize that now */
+	msigen->irq_domain = irq_domain;
+	msigen->irq = pci_irq_vector(pdev, 0);
+
+	ret = request_irq(msigen->irq, tc9564_msigen_irq_handler, IRQF_NO_THREAD, name, msigen);
+	if (ret)
+		pci_free_irq_vectors(pdev);
+
+	return ret;
+}
+
+static void tc9564_msigen_irq_domain_exit(struct irq_domain *irq_domain)
+{
+	struct tc9564_msigen *msigen = irq_domain->host_data;
+
+	free_irq(msigen->irq, msigen);
+	pci_free_irq_vectors(msigen->pdev);
+}
+
+/*
+ * This device sits on a PCI endpoint bus.  We know the device is a
+ * descendent of a PCI function, but it is not one of its direct
+ * children.  Follow parent links up until we find the PCI device
+ * ancestor.
+ */
+static struct pci_dev *tc9564_msigen_find_pci_dev(struct device *dev)
+{
+	struct device *ancestor;
+
+	for (ancestor = dev->parent; ancestor; ancestor = ancestor->parent) {
+		if (dev_is_pci(ancestor)) {
+			/* We currently only support physical functions */
+			if (!dev_is_pf(ancestor))
+				return ERR_PTR(-EINVAL);
+
+			return to_pci_dev(ancestor);
+		}
+	}
+
+	return ERR_PTR(-ENXIO);
+}
+
+static int tc9564_msigen_probe(struct platform_device *pdev)
+{
+	struct irq_domain_chip_generic_info dgc_info = {
+		.name		= "tc9564-msigen",
+		.handler	= handle_level_irq,
+		.irqs_per_chip	= MSIGEN_HWIRQ_COUNT,
+		.num_ct		= 1,
+		.init		= tc9564_msigen_irq_chip_init,
+		.exit		= tc9564_msigen_irq_chip_exit,
+	};
+	struct irq_domain_info info = {
+		.fwnode		= of_fwnode_handle(pdev->dev.of_node),
+		.domain_flags	= IRQ_DOMAIN_FLAG_DESTROY_GC,
+		.size		= MSIGEN_HWIRQ_COUNT,
+		.hwirq_max	= MSIGEN_HWIRQ_COUNT,
+		.ops		= &irq_generic_chip_ops,
+		.dgc_info	= &dgc_info,
+		.init		= tc9564_msigen_irq_domain_init,
+		.exit		= tc9564_msigen_irq_domain_exit,
+	};
+	struct device *dev = &pdev->dev;
+	struct irq_domain *irq_domain;
+	struct tc9564_msigen *msigen;
+	struct reset_control *reset;
+	struct clk *clk;
+
+	msigen = devm_kzalloc(dev, sizeof(*msigen), GFP_KERNEL);
+	if (!msigen)
+		return -ENOMEM;
+
+	msigen->pdev = tc9564_msigen_find_pci_dev(dev);
+	if (IS_ERR(msigen->pdev))
+		return dev_err_probe(dev, PTR_ERR(msigen->pdev), "failed to find PCI device\n");
+
+	msigen->ioaddr = devm_platform_ioremap_resource(pdev, 0);
+	if (IS_ERR(msigen->ioaddr))
+		return dev_err_probe(dev, PTR_ERR(msigen->ioaddr), "failed to map registers\n");
+
+	clk = devm_clk_get_enabled(dev, NULL);
+	if (IS_ERR(clk))
+		return dev_err_probe(dev, PTR_ERR(clk), "failed to get/enable clock\n");
+
+	reset = devm_reset_control_get_shared_deasserted(dev, NULL);
+	if (IS_ERR(reset))
+		return dev_err_probe(dev, PTR_ERR(reset), "failed to get/deassert reset\n");
+
+	info.host_data = msigen;
+	irq_domain = devm_irq_domain_instantiate(dev, &info);
+	if (IS_ERR(irq_domain))
+		return dev_err_probe(dev, PTR_ERR(irq_domain),
+				     "failed to instantiate IRQ domain\n");
+
+	return 0;
+}
+
+static const struct of_device_id tc9564_msigen_of_match[] = {
+	{ .compatible	= "toshiba,tc9564-msigen" },
+	{ }
+};
+MODULE_DEVICE_TABLE(of, tc9564_msigen_of_match);
+
+static struct platform_driver tc9564_msigen_driver = {
+	.probe	= tc9564_msigen_probe,
+	.driver	= {
+		.name		= KBUILD_MODNAME,
+		.of_match_table	= tc9564_msigen_of_match,
+	},
+};
+module_platform_driver(tc9564_msigen_driver);
+
+MODULE_AUTHOR("Daniel Thompson <danielt@kernel.org>");
+MODULE_DESCRIPTION("TC9564 MSIGEN IRQ Controller Driver");
+MODULE_LICENSE("GPL");
diff --git a/drivers/misc/Kconfig b/drivers/misc/Kconfig
index c40e89cc57243..61eeca556c0f3 100644
--- a/drivers/misc/Kconfig
+++ b/drivers/misc/Kconfig
@@ -574,6 +574,7 @@ config TC9564_PCI
 	tristate "Toshiba TC9564 PCI function support"
 	depends on PCI_DYNAMIC_OF_NODES
 	depends on PCI_QUIRKS
+	imply TC9564_MSIGEN
 	default m
 	help
 	  This enables support for two PCI functions implemented by the
-- 
2.53.0

