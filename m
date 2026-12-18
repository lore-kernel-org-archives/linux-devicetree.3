Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797613768;
	b=KGBlui7wcu6w2WG8BX7wn1oGDn5INX521a3hEFz8k8S8DKPZgm3IdDHA8wU/SLJlATdS
	 0BNSaLhjcmpH49l129XtpyvhySMbqaAHM4CEeMe5+3mAoEUqIOwdK2yflYK24ZE30aZv5
	 nwGgnU6jMD/30EASuU3+19GIAaiXEV41jjkCGP3JqIEzk4KicVkiYUrpo95XA/9Jjs46s
	 WT1WL7GKA7MQ1V5H98D9nrI/MNqNXkiQJYgAggFRuvLT79/3gD9n8rFt9Vc+7MNAXD0PJ
	 +H2ZvJfrbAzpQjxKD9+6jCLnbLeuLPTv/y8VJvXH//1SA/K0v9Es27xhuD6AxCAaNgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797613768;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=ZpbMzPrS0fm3cd3QIylngsU/OM/HUvS0rqvc3/lUb3M=;
	b=LA/VxFmrBp4bRo8UozBMg/3FsdTxG0av2bZy0GZKeuFYk/B1MG7KwSYx870gXqED3dZ1
	 WX3hZK9ONKA/f2+LHDtgMBmiu5qsPB5c6nlQjdnNUj2WtZMficANnrktoQ6dX7tDXMCDx
	 dSo2zG87VvCc/4qJA90TiLcE4n3yrj2sZBoNMehT3SZ48psnAP53q04T0X7eVGRaueP+C
	 KDfjdSeMdtZzwFvVFxSZSUkr4VSkqdWvB6r5EHNhMAMewRhY0Gff7oeOb3y8z2wmOZJ/D
	 kUDaS9yb/OZWSldv2BRUxLe4UpJ6NLLpFIsXS0OmlXwch3qsrtD5Dd0rI58J2+MqORw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=ZwboQLY6;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29EC5606A32E
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 17:09:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29EC5606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=ZwboQLY6
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 851481A1B1A;
	Fri, 18 Dec 2026 17:09:21 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 592E46044E;
	Fri, 18 Dec 2026 17:09:21 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id CBA62103C1ABE;
	Fri, 18 Dec 2026 18:09:14 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797613756; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding:in-reply-to:references;
	bh=ZpbMzPrS0fm3cd3QIylngsU/OM/HUvS0rqvc3/lUb3M=;
	b=ZwboQLY6BjWR8YlOLmbjICjH8/HqDnvreWLVC9PjoTrm0NKnLt8UdJqzNJabkxElrWEM2q
	Dlu3zm7c6oUbFlU+T5O/q8lFQohec2z9aUzGEFR/JXvD8tI0We6+KEC4/vMHc5j1eskr//
	KRyu0TuYyEVZrGRjViK7PK+tEKuaVn7Gee1oebmKocoBVB26xqkKzwI+I54lkB4PWBkTBJ
	rSuM7u7jbQAl9YhMhGBF2nwG8RfJF1SEJez7ElFE/VhY5CsT3oXJidw3ZJiAk6gdjTqPp+
	DOOlbvx1JhP5zoNxaQACYpwUwH0sFUcps01H366pOi9TxmzhfGD4VSpmIPAAQg==
From: Paul Cercueil <paul.cercueil@bootlin.com>
To: Jassi Brar <jassisinghbrar@gmail.com>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
	Sunil Kovvuri Goutham <sgoutham@marvell.com>,
	gregory.clement@bootlin.com,
	maxime.chevallier@bootlin.com,
	thomas.richard@bootlin.com,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	George Cherian <gcherian@marvell.com>,
	Sujeet Baranwal <sbaranwal@marvell.com>,
	Paul Cercueil <paul.cercueil@bootlin.com>
Subject: [PATCH v12 2/2] mailbox: marvell-mhu: add Marvell MHU driver
Date: Fri, 18 Dec 2026 18:08:57 +0100
Message-ID: <20261218170857.156953-2-paul.cercueil@bootlin.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261218170857.156953-1-paul.cercueil@bootlin.com>
References: <20261218170857.156953-1-paul.cercueil@bootlin.com>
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
X-Last-TLS-Session-Version: TLSv1.3

From: George Cherian <gcherian@marvell.com>

Add support for Message Handling Units on Marvell OcteonTx and OcteonTx2
platforms. The module uses mailbox controller interface to provide
communication between SCP and AP using SCMI protocol over a single
shared memory communication channel.

Signed-off-by: George Cherian <gcherian@marvell.com>
Co-developed-by: Sujeet Baranwal <sbaranwal@marvell.com>
Signed-off-by: Sujeet Baranwal <sbaranwal@marvell.com>
Signed-off-by: Paul Cercueil <paul.cercueil@bootlin.com>
---

v12:
- Restore calling enable_irq() / disable_irq(). Sashiko complains with
  it, sashiko complains without it.
- Improve IRQ tear-down. Disable the IRQ first, then call
  synchronize_irq() to make sure any handler is done processing, and
  finally ACK the IRQ just in case, so that it's not left in an active
  state.
- Add and use helper functions mrvl_mhu_irq_ack() and mrvl_mhu_flush().
- Add a define for the bit 0 of the IRQ status register.

v11:
- Don't dynamically enable_irq() / disable_irq(). Sashiko gets extremely
  annoying with it and now that I found the register to disable IRQ
  generation in the IP, I don't need these anymore.
- Restore sending the ARBITRARY_VALUE, and ignore the content of the
  mailbox register when receiving an alert.
- Flush PCIe writes after disabling IRQs in mrvl_mhu_shutdown()
- Make sure IRQ generation is disabled before requesting the PCI IRQ

v10:
- Use non-relaxed writeq() everywhere. Sashiko was complaining about the
  other ones in v9.
- Clean up register definitions. It should be much more readable now.
- Actually read the mailbox in the SCP->AP0 direction, and pass a
  pointer to the data read to mbox_chan_received_data().
- Disable IRQ generation in the IP block too in mrvl_mhu_shutdown()
- Write data pointer to mailbox instead of arbitrary value
- Make sure the IRQ disable writeq() is flushed before the irq_enable()

v9:
- Use non-relaxed writeq() to clear remaining interrupt flags before
  enabling IRQs
- Drop DT match table. The PCI core does not use it for probing, and PCI
  drivers don't need the DT alias.
- Drop mrvl_mhu_driver.driver.name, since it's overwritten by PCI core
- Move PCI ID table right above the struct pci_driver

v8:
 - Depend on PCI_MSI instead of PCI
 - Clear any remaining interrupt bits before enabling IRQs
 - Do not register devm action for pci_free_irq_vectors(), as
   pcim_enable_device() is used.
 - Set txpoll period to 5ms

v7:
 - (ARM64 || COMPILE_TEST) && 64BIT -> ARM64 || (COMPILE_TEST && 64BIT)
 - Add "ARBITRARY_VALUE" macro for the arbitrary value written to the
   mailbox
 - Add macros to define the register bases
 - Remove useless <include/acpi.h> include
 - Drop some newlines, enforce inverted christmas tree
 - Invert branch in IRQ handler to reduce nesting
 - Add call to pci_set_master(pdev)
 - Probe using "pci177d,a067" compatible string

v6:
 - Probe using the marvell,octeontx-mhu string

v5:
 - Probe driver using the base compatible string

v4:
 - Use readq / writeq instead of ioread64 / iowrite64, which aren't
   available on every arch.

v3:
 - Request an interrupt vector of exactly 3 interrupts
 - Pass IRQF_NO_AUTOEN to devm_request_irq()
 - Invert success condition of mrvl_mhu_last_tx_done()

v2:
 - Add Kconfig dependency on PCI
 - Order includes properly
 - Remove duplicated macros
 - Pass a pointer to the "mhu" variable to mrvl_mhu_setup_irq(), instead
   of getting it from drvdata. Then we don't even need to set drvdata.
 - Use devm functions unconditionally. This fixes an issue where
   pci_free_irq_vectors() was called while IRQs were still in place.
   It also allows to drop mrvl_mhu_remove().
 - Use pcim_iomap_region() instead of pcim_request_region() +
   pcim_iomap().
 - Enable IRQ in .startup(), disable it in .shutdown().
 - ACK the IRQ after calling mbox_chan_received_data()
 - Fix register used for polling TX done
 - Clean up macros
---
 MAINTAINERS                   |   1 +
 drivers/mailbox/Kconfig       |  11 ++
 drivers/mailbox/Makefile      |   2 +
 drivers/mailbox/marvell_mhu.c | 233 ++++++++++++++++++++++++++++++++++
 4 files changed, 247 insertions(+)
 create mode 100644 drivers/mailbox/marvell_mhu.c

diff --git a/MAINTAINERS b/MAINTAINERS
index 0d575f85283b..b4c2616d0ff5 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -16192,6 +16192,7 @@ M:	Sujeet Baranwal <sbaranwal@marvell.com>
 M:	George Cherian <gcherian@marvell.com>
 S:	Maintained
 F:	Documentation/devicetree/bindings/mailbox/marvell,mhu.yaml
+F:	drivers/mailbox/marvell_mhu.c
 
 MARVELL MV643XX ETHERNET DRIVER
 M:	Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>
diff --git a/drivers/mailbox/Kconfig b/drivers/mailbox/Kconfig
index cd51b05b9ff3..0e88af5a20f8 100644
--- a/drivers/mailbox/Kconfig
+++ b/drivers/mailbox/Kconfig
@@ -218,6 +218,17 @@ config MAILBOX_TEST
 	  Test client to help with testing new Controller driver
 	  implementations.
 
+config MARVELL_MHU
+	tristate "Marvell Message Handling Unit"
+	depends on ARM64 || (COMPILE_TEST && 64BIT)
+	depends on PCI_MSI && OF
+	help
+	  This driver adds support for Marvell MHU controller.
+	  The MHU mailbox is used by SCMI for OcteonTX and OcteonTX2
+	  to control various aspects of platform operation like cpufreq
+	  or sensors. The controller supports single channel to SCP.
+	  Say Y here to build this module. If unsure say N.
+
 config POLARFIRE_SOC_MAILBOX
 	tristate "PolarFire SoC (MPFS) Mailbox"
 	depends on HAS_IOMEM
diff --git a/drivers/mailbox/Makefile b/drivers/mailbox/Makefile
index e6c69e331003..d93821ca05d5 100644
--- a/drivers/mailbox/Makefile
+++ b/drivers/mailbox/Makefile
@@ -52,6 +52,8 @@ obj-$(CONFIG_BCM_PDC_MBOX)	+= bcm-pdc-mailbox.o
 
 obj-$(CONFIG_BCM_FLEXRM_MBOX)	+= bcm-flexrm-mailbox.o
 
+obj-$(CONFIG_MARVELL_MHU)	+= marvell_mhu.o
+
 obj-$(CONFIG_POLARFIRE_SOC_MAILBOX)	+= mailbox-mpfs.o
 
 obj-$(CONFIG_MCHP_SBI_IPC_MBOX)		+= mailbox-mchp-ipc-sbi.o
diff --git a/drivers/mailbox/marvell_mhu.c b/drivers/mailbox/marvell_mhu.c
new file mode 100644
index 000000000000..55d76bf2f9fb
--- /dev/null
+++ b/drivers/mailbox/marvell_mhu.c
@@ -0,0 +1,233 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Marvell Message Handling Unit
+ *
+ * Copyright (c) 2023, 2026 Marvell
+ */
+
+#define DRIVER_NAME	"marvell-mhu"
+
+#define pr_fmt(fmt)	DRIVER_NAME ": " fmt
+
+#include <linux/device/devres.h>
+#include <linux/interrupt.h>
+#include <linux/io.h>
+#include <linux/mailbox_controller.h>
+#include <linux/pci.h>
+
+#define XCP_IS_SCP		0x0
+#define DEV_IS_AP0		0x2
+#define SCP_TO_AP_INTERRUPT	2
+#define INT_VECS		3
+#define ARBITRARY_VALUE		0xff
+
+/* Device->XCP mailbox */
+#define DEV_TO_XCP_MBOX			0xE1000
+
+/* Device->XCP Interrupt status register */
+#define DEV_TO_XCP_MBOX_INT		0xE1C00
+
+/* XCP->Device mailbox */
+#define XCP_TO_DEV_MBOX			0xD1000
+
+/* XCP->Device Interrupt status register */
+#define XCP_TO_DEV_MBOX_INT		0xD1C00
+
+/* XCP->Device Interrupt Enable register */
+#define XCP_TO_DEV_MBOX_INT_EN_W1S	0xD1C40
+
+/* XCP->Device Interrupt Disable register */
+#define XCP_TO_DEV_MBOX_INT_EN_W1C	0xD1CC0
+
+#define MBOX_IRQ			BIT(0)
+
+struct mrvl_mhu {
+	/* SCP link information */
+	void __iomem *base; /* tx_reg, rx_reg */
+	int irq;
+	struct mbox_controller ctrl;
+	struct mbox_chan chan;
+};
+
+static inline u64 xcp_dev_reg_offset(u64 offt, u64 xcp, u64 dev)
+{
+	return offt | xcp << 36 | dev << 4;
+}
+
+/* Get the register offset used for the AP0 (main processor) <-> SCP co-processor mailbox */
+static inline u64 scp_ap0(u64 offt)
+{
+	return xcp_dev_reg_offset(offt, XCP_IS_SCP, DEV_IS_AP0);
+}
+
+static inline void mrvl_mhu_flush(struct mrvl_mhu *mhu)
+{
+	/* Flush posted PCI writes with a readq() */
+	readq(mhu->base + scp_ap0(XCP_TO_DEV_MBOX_INT));
+}
+
+static void mrvl_mhu_irq_ack(struct mrvl_mhu *mhu)
+{
+	/* Clear any pending interrupt. */
+	writeq(MBOX_IRQ, mhu->base + scp_ap0(XCP_TO_DEV_MBOX_INT));
+	mrvl_mhu_flush(mhu);
+}
+
+static irqreturn_t mrvl_mhu_rx_interrupt(int irq, void *p)
+{
+	struct mrvl_mhu *mhu = p;
+	u64 val;
+
+	/* Read interrupt status register */
+	val = readq(mhu->base + scp_ap0(XCP_TO_DEV_MBOX_INT));
+	if (!(val & MBOX_IRQ))
+		return IRQ_NONE;
+
+	/* Poke mbox */
+	mbox_chan_received_data(&mhu->chan, NULL);
+
+	mrvl_mhu_irq_ack(mhu);
+
+	return IRQ_HANDLED;
+}
+
+static int mrvl_mhu_send_data(struct mbox_chan *chan, void *data)
+{
+	struct mrvl_mhu *mhu = chan->con_priv;
+
+	/* signal SCP */
+	writeq(ARBITRARY_VALUE, mhu->base + scp_ap0(DEV_TO_XCP_MBOX));
+
+	return 0;
+}
+
+static bool mrvl_mhu_last_tx_done(struct mbox_chan *chan)
+{
+	struct mrvl_mhu *mhu = chan->con_priv;
+
+	return !readq(mhu->base + scp_ap0(DEV_TO_XCP_MBOX_INT));
+}
+
+static int mrvl_mhu_startup(struct mbox_chan *chan)
+{
+	struct mrvl_mhu *mhu = chan->con_priv;
+
+	mrvl_mhu_irq_ack(mhu);
+	enable_irq(mhu->irq);
+
+	writeq(MBOX_IRQ, mhu->base + scp_ap0(XCP_TO_DEV_MBOX_INT_EN_W1S));
+	mrvl_mhu_flush(mhu);
+
+	return 0;
+}
+
+static void mrvl_mhu_irq_disable(struct mrvl_mhu *mhu)
+{
+	writeq(MBOX_IRQ, mhu->base + scp_ap0(XCP_TO_DEV_MBOX_INT_EN_W1C));
+	mrvl_mhu_flush(mhu);
+}
+
+static void mrvl_mhu_shutdown(struct mbox_chan *chan)
+{
+	struct mrvl_mhu *mhu = chan->con_priv;
+
+	mrvl_mhu_irq_disable(mhu);
+	synchronize_irq(mhu->irq);
+	mrvl_mhu_irq_ack(mhu);
+
+	disable_irq(mhu->irq);
+}
+
+static const struct mbox_chan_ops mrvl_mhu_chan_ops = {
+	.startup = mrvl_mhu_startup,
+	.shutdown = mrvl_mhu_shutdown,
+	.send_data = mrvl_mhu_send_data,
+	.last_tx_done = mrvl_mhu_last_tx_done,
+};
+
+static int mrvl_mhu_setup_irq(struct mrvl_mhu *mhu, struct pci_dev *pdev)
+{
+	struct device *dev = &pdev->dev;
+	int nvec;
+
+	/* Make sure IRQ generation is disabled */
+	mrvl_mhu_irq_disable(mhu);
+	mrvl_mhu_irq_ack(mhu);
+
+	nvec = pci_alloc_irq_vectors(pdev, INT_VECS, INT_VECS, PCI_IRQ_MSIX);
+	if (nvec < 0)
+		return nvec;
+
+	mhu->irq = pci_irq_vector(pdev, SCP_TO_AP_INTERRUPT);
+	if (mhu->irq < 0)
+		return mhu->irq;
+
+	return devm_request_irq(dev, mhu->irq, mrvl_mhu_rx_interrupt,
+				IRQF_NO_AUTOEN, "mvl-mhu", mhu);
+}
+
+static int mrvl_mhu_probe(struct pci_dev *pdev, const struct pci_device_id *id)
+{
+	struct device *dev = &pdev->dev;
+	struct mrvl_mhu *mhu;
+	int ret;
+
+	/* Only support PCI devices with a corresponding OF node. */
+	if (!dev->of_node)
+		return -ENODEV;
+	if (!of_device_is_compatible(dev->of_node, "pci177d,a067"))
+		return -EINVAL;
+
+	mhu = devm_kzalloc(dev, sizeof(*mhu), GFP_KERNEL);
+	if (!mhu)
+		return -ENOMEM;
+
+	mhu->chan = (struct mbox_chan) {
+		.con_priv = mhu,
+	};
+
+	mhu->ctrl = (struct mbox_controller){
+		.chans = &mhu->chan,
+		.num_chans = 1,
+		.txdone_poll = true,
+		.txpoll_period = 5,
+		.ops = &mrvl_mhu_chan_ops,
+		.dev = dev,
+	};
+
+	ret = pcim_enable_device(pdev);
+	if (ret)
+		return ret;
+
+	pci_set_master(pdev);
+
+	mhu->base = pcim_iomap_region(pdev, 0, DRIVER_NAME);
+	if (IS_ERR(mhu->base))
+		return PTR_ERR(mhu->base);
+
+	/* Configure IRQ from SCP to AP */
+	ret = mrvl_mhu_setup_irq(mhu, pdev);
+	if (ret)
+		return ret;
+
+	return devm_mbox_controller_register(dev, &mhu->ctrl);
+}
+
+#define PCI_DEVICE_ID_CAVIUM_OCTEON_MHU	0xa067
+static const struct pci_device_id mrvl_mhu_ids[] = {
+	{ PCI_VDEVICE(CAVIUM, PCI_DEVICE_ID_CAVIUM_OCTEON_MHU) },
+	{ 0 },
+};
+MODULE_DEVICE_TABLE(pci, mrvl_mhu_ids);
+
+static struct pci_driver mrvl_mhu_driver = {
+	.name = DRIVER_NAME,
+	.id_table = mrvl_mhu_ids,
+	.probe = mrvl_mhu_probe,
+};
+module_pci_driver(mrvl_mhu_driver);
+
+MODULE_LICENSE("GPL");
+MODULE_DESCRIPTION("Marvell Message Handling Unit");
+MODULE_AUTHOR("Sujeet Baranwal <sbaranwal@marvell.com>");
+MODULE_AUTHOR("George Cherian <gcherian@marvell.com>");
-- 
2.47.3

