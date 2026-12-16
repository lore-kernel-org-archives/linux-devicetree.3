Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797391737;
	b=I7RFtoKHTiJSnDbX79afVR084Scm0jW0209LCnihANg7SgYDjxSA2a3B1ZNxZ95pMtcX
	 QqoZQN9cs+yScgOaKAajKNDQE6SCsnMFeXov+8aOf2v79SQBZZQYHz2tbqg/O8JYMw9R0
	 HZ96b8YxyGpkGldhGWTrNJbyfcJBRErPbVeGZIvZog7AlPvdXxWeaXaFwbdPybXFU3Eb0
	 nLKD5/HIITyPQPEabFqliZp6U/flmL9O01UFU1bpPfHUyInTq4reKIxPETmqcRrbqKd9E
	 ORQXi8ufx+jblRvB0Y+uoI8nZOsvAq1NBxCM3BC9qwYWORhv+7YyTXHR1jFMYl9nvAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797391737;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5yOYGW6RTt/GnfeESe7fCc/VX6XM0i6DZys6UAie7AQ=;
	b=JbN1m4IrCxpgRS3HNWJulutnmDNi9H7qWMH4ruMaWnyGPHZsRxrdSkDjGCrMEHCTEfda
	 BiPfp4UkVq6VkihuKLC+ZZlVj+JCLk738w57L5FBWJAEHIcFWf1jxpQDzA/b3yXsFjPWs
	 DmCykdZyXf2QNKxGdA6kmq0JMCjPFxeaIScwRUD/IfKkCQLxb1FwzUU7nbp6AVKI3l/UB
	 j1nHqEKGFCRQEs05yn5kOafhtxsbDHWsz+HvbxqaBN/c8kuDWcZvSoYIg9N9iaK8hivhP
	 FCcPDOPELx8cTKRt94Gx9KIi1HAsa6g2r3+u3xNO4d/wc8ZP1RM6eNej0RUy9sOShFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pOU4qwa6;
	arc=none smtp.remote-ip=209.85.210.179
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com [209.85.210.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBB3C606A321
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 03:28:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CBB3C606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pOU4qwa6
Received: by mail-pf1-f179.google.com with SMTP id d2e1a72fcca58-8b2382bf051so794436b3a.3
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 19:28:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797391736; x=1797996536; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5yOYGW6RTt/GnfeESe7fCc/VX6XM0i6DZys6UAie7AQ=;
        b=pOU4qwa6J9mat8uYSJyn0Ku7mpk+KzLnE3ZVP71szSsQ9Z+fse0BfyiuK5adfh/dAN
         ANaYl673BYpvPR1AjhrA6FwI+tBPSOrHH0VnUdE2+koA20CeJvLkk/Xbad2xwZbGYDxA
         tec9sZbjURq6LA1stU5ZtWF+iRa3m0Qqtg4DCvLYBWqrpWWwX5EIC0D35wuhgbDUxi2s
         gJCc8CcH5AQwan5BCiRWHqmJrkirbdINaQlHNJ0qcScji1MLJ/RPeqOAazIoxa2LejbZ
         a18le7lIhBSJpdlvvCkZCm0p3iq+OyRSQHnOJXX5ZxGCXqWmTPPppBP1zNYkmGrNjGpl
         0wWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797391736; x=1797996536;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5yOYGW6RTt/GnfeESe7fCc/VX6XM0i6DZys6UAie7AQ=;
        b=ACYo7N6Hc2dVWTdPJR2zqLM42rcqoSyiOB7JD6p84XmnzdnQ7yrc6gaas6CzmcD94H
         Te+HF68SRJpPWFxnaPZ9ZTubhEkLAdoFnMhwm6WVv5RxMfAuP/TOQ3thT1JWHvblQ92Z
         GdjVtuHTf8Po9/wUVFEWdVRN8nxQ29b8c8XGr5gUfHtOpsnhY+kS2aAc2B9LlNaas9x5
         uYp/HMzQnQUm71zyqDGV07VszShSHZtTBWqigTW0b+pGM57V5fzIBOJUwU1uU58O+TIm
         LItIBkjiDy4MdQLGwn1/TLcJOr1nb3Gjq4RcwrVe3tHNL0hL+kOtSCwLAsEEwIJbiZlW
         xknw==
X-Forwarded-Encrypted: i=1; AL+hErGV+feQtu7c4Cny+vomk60wUqu7J5cfZBpwZ8Fx2tgvAIYnLs4b+ys7YfyNnuIais94Hx4TpEPdz99F@vger.kernel.org
X-Gm-Message-State: AB4q+uG16wxgUzoZRuZ74taocxjeP27OEn/yB9uufpQVGDzG0o9xV1p8
	TD6b/O6EgNObc5npz2aEXBg+jgUJSfWEr0AfNKzESKaH4EFcHq8oalN8
X-Gm-Gg: AZFdTZfu/SK+4axqEAUdH5Kx/A5s++fnsN0OXBkHwLYYVW2Dpi/kAzXc89n53KclxdC
	3LVBjiwctdN/R5FTcWzCYTwlVoqC4+STyawd9iLv7j1v2pXlxU7jAmUPWfGX/I9uTSLMt8c1Jsk
	ZO7mgqP6H5IWoUq6pll+4uRP2FBVLmEGpNbxtrbyohSMshkx83OsAJv/Fg5RoEukJvHX+HW0uMo
	TmNSacRVh8Rd6P1YycYhSZq4/sc8GvX5mQDdUY5sOlkxr3MLGUXx4zF8lUeqx657aSmMAkqrDO5
	qPQrXPsexV9cb+2p706F1G6y5HXVtU3Ca9FPaH0cYrETT/SUs2LRLUEc5ft0TWepR1c2Ypr1kVo
	fDp7zaLQGx/1wjiNbBTaa6Yw8fbEne6yYLt/n5aKDP99BuXq4BygJ38mmfA+uqJvO6eyjLfhUqQ
	7B+gAGj11BqYMWsf67GGvCMEm/s1hd9lFfUM5Zyu6iXylEebZc87Su33/PVauv7d8c8wBx3xVDt
	m2SIXnrX1VKk44Ljfl+Aeubbgl3gWYOxYF7AlG9mMBY0JrUWJLPFbiRCOrPfB6by2pnx7LMzP6q
	Q895hhY8ad3vD5eLWEVl8rxMuMoGTVqEYQ7rJaSQgHrm6bVBdc3SL+597XjBtV2qcKuX
X-Received: by 2002:a05:6a00:92a9:b0:8e1:2adb:6357 with SMTP id d2e1a72fcca58-8f0a313aef0mr763615b3a.46.1797391735998;
        Tue, 15 Dec 2026 19:28:55 -0800 (PST)
Received: from debian.prasanth ([103.183.205.154])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef887666e9sm3570831b3a.22.2026.12.15.19.28.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 19:28:55 -0800 (PST)
From: Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
To: Jassi Brar <jassisinghbrar@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>
Cc: Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-aspeed@lists.ozlabs.org,
	linux-kernel@vger.kernel.org,
	Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
Subject: [PATCH v1 2/2] mailbox: Add ASPEED AST2600 SWVIC driver
Date: Wed, 16 Dec 2026 08:58:18 +0530
Message-ID: <20261216032818.40643-3-prasanth.padarthi10@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261216032818.40643-1-prasanth.padarthi10@gmail.com>
References: <20261216032818.40643-1-prasanth.padarthi10@gmail.com>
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

The AST2600 software interrupt controller latches doorbells sent between
the Cortex-A7 and Cortex-M3. The receiving processor clears the latched
bit. Use the latch as the transmit completion indication because the
controller has no separate transmit-complete interrupt.

Keep channel ownership in the mailbox controller so clients need only a
channel reference and can share the same controller without sharing
interrupt handlers or touching each other's pending bits.

Signed-off-by: Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
---
 drivers/mailbox/Kconfig        |  12 +++
 drivers/mailbox/Makefile       |   1 +
 drivers/mailbox/aspeed-swvic.c | 168 +++++++++++++++++++++++++++++++++
 3 files changed, 181 insertions(+)
 create mode 100644 drivers/mailbox/aspeed-swvic.c

diff --git a/drivers/mailbox/Kconfig b/drivers/mailbox/Kconfig
index ab869769e278..3fcf364df849 100644
--- a/drivers/mailbox/Kconfig
+++ b/drivers/mailbox/Kconfig
@@ -36,6 +36,18 @@ config ARM_MHU_V3
 	  that provides different means of transports: supported extensions
 	  will be discovered and possibly managed at probe-time.
 
+config ASPEED_SWVIC_MBOX
+	tristate "ASPEED AST2600 software interrupt mailbox"
+	depends on ARCH_ASPEED || COMPILE_TEST
+	depends on OF && HAS_IOMEM
+	help
+	  Enable software interrupts between the AST2600 Cortex-A7 and
+	  Cortex-M3 processors through the mailbox framework.
+
+	  This driver can also be built as a module, called aspeed-swvic.
+
+	  If unsure, say N.
+
 config AST2700_MBOX
 	tristate "ASPEED AST2700 IPC driver"
 	depends on ARCH_ASPEED || COMPILE_TEST
diff --git a/drivers/mailbox/Makefile b/drivers/mailbox/Makefile
index 45dc59bb3e7f..20e9c4e6e060 100644
--- a/drivers/mailbox/Makefile
+++ b/drivers/mailbox/Makefile
@@ -11,6 +11,7 @@ obj-$(CONFIG_ARM_MHU_V2)	+= arm_mhuv2.o
 
 obj-$(CONFIG_ARM_MHU_V3)	+= arm_mhuv3.o
 
+obj-$(CONFIG_ASPEED_SWVIC_MBOX)	+= aspeed-swvic.o
 obj-$(CONFIG_AST2700_MBOX)	+= ast2700-mailbox.o
 
 obj-$(CONFIG_CV1800_MBOX)	+= cv1800-mailbox.o
diff --git a/drivers/mailbox/aspeed-swvic.c b/drivers/mailbox/aspeed-swvic.c
new file mode 100644
index 000000000000..376e3eb3839a
--- /dev/null
+++ b/drivers/mailbox/aspeed-swvic.c
@@ -0,0 +1,168 @@
+// SPDX-License-Identifier: GPL-2.0-only
+#include <linux/array_size.h>
+#include <linux/bits.h>
+#include <linux/device.h>
+#include <linux/err.h>
+#include <linux/interrupt.h>
+#include <linux/io.h>
+#include <linux/mailbox_controller.h>
+#include <linux/module.h>
+#include <linux/platform_device.h>
+
+/* AST2600 A3 SWVIC software interrupt registers. */
+#define SWVIC_CA7_PENDING	0x18
+#define SWVIC_CA7_CLEAR		0x1c
+#define SWVIC_CM3_PENDING	0x28
+#define SWVIC_CM3_CLEAR		0x2c
+#define SWVIC_NUM_CHANNELS	15
+
+struct aspeed_swvic_chan {
+	void __iomem *base;
+	u32 mask;
+	int irq;
+};
+
+struct aspeed_swvic {
+	struct mbox_controller controller;
+	struct mbox_chan chans[SWVIC_NUM_CHANNELS];
+	struct aspeed_swvic_chan lines[SWVIC_NUM_CHANNELS];
+};
+
+static void aspeed_swvic_clear(struct aspeed_swvic_chan *line)
+{
+	writel(line->mask, line->base + SWVIC_CA7_CLEAR);
+	writel(line->mask, line->base + SWVIC_CM3_CLEAR);
+	/* Complete the clears before changing channel ownership. */
+	readl(line->base + SWVIC_CA7_PENDING);
+}
+
+static irqreturn_t aspeed_swvic_rx(int irq, void *data)
+{
+	struct mbox_chan *chan = data;
+	struct aspeed_swvic_chan *line = chan->con_priv;
+
+	if (!(readl(line->base + SWVIC_CA7_PENDING) & line->mask))
+		return IRQ_NONE;
+
+	/* Clear first so a new doorbell during the callback can retrigger. */
+	writel(line->mask, line->base + SWVIC_CA7_CLEAR);
+	readl(line->base + SWVIC_CA7_PENDING);
+	dev_dbg(chan->mbox->dev, "CA7 doorbell mask=%#x received on IRQ %d\n",
+		line->mask, irq);
+	mbox_chan_received_data(chan, NULL);
+
+	return IRQ_HANDLED;
+}
+
+static int aspeed_swvic_startup(struct mbox_chan *chan)
+{
+	struct aspeed_swvic_chan *line = chan->con_priv;
+	struct device *dev = chan->mbox->dev;
+	int ret;
+
+	aspeed_swvic_clear(line);
+	ret = request_irq(line->irq, aspeed_swvic_rx, 0, dev_name(dev), chan);
+	if (ret) {
+		if (ret != -ENOMEM)
+			dev_err(dev, "could not request SWVIC IRQ %d for mask %#x: %pe\n",
+				line->irq, line->mask, ERR_PTR(ret));
+		return ret;
+	}
+
+	return 0;
+}
+
+static void aspeed_swvic_shutdown(struct mbox_chan *chan)
+{
+	struct aspeed_swvic_chan *line = chan->con_priv;
+
+	free_irq(line->irq, chan);
+	aspeed_swvic_clear(line);
+}
+
+static int aspeed_swvic_send_data(struct mbox_chan *chan, void *data)
+{
+	struct aspeed_swvic_chan *line = chan->con_priv;
+
+	writel(line->mask, line->base + SWVIC_CM3_PENDING);
+
+	return 0;
+}
+
+static bool aspeed_swvic_last_tx_done(struct mbox_chan *chan)
+{
+	struct aspeed_swvic_chan *line = chan->con_priv;
+
+	/* The receiver acknowledges the doorbell by clearing its bit. */
+	return !(readl(line->base + SWVIC_CM3_PENDING) & line->mask);
+}
+
+static const struct mbox_chan_ops aspeed_swvic_ops = {
+	.startup = aspeed_swvic_startup,
+	.shutdown = aspeed_swvic_shutdown,
+	.send_data = aspeed_swvic_send_data,
+	.last_tx_done = aspeed_swvic_last_tx_done,
+};
+
+static int aspeed_swvic_probe(struct platform_device *pdev)
+{
+	struct device *dev = &pdev->dev;
+	struct aspeed_swvic *swvic;
+	void __iomem *base;
+	unsigned int i;
+	int irq, ret;
+
+	swvic = devm_kzalloc(dev, sizeof(*swvic), GFP_KERNEL);
+	if (!swvic)
+		return -ENOMEM;
+
+	base = devm_platform_ioremap_resource(pdev, 0);
+	if (IS_ERR(base))
+		return PTR_ERR(base);
+
+	for (i = 0; i < ARRAY_SIZE(swvic->chans); i++) {
+		struct aspeed_swvic_chan *line = &swvic->lines[i];
+
+		irq = platform_get_irq(pdev, i);
+		if (irq < 0)
+			return irq;
+
+		line->base = base;
+		line->mask = BIT(i);
+		line->irq = irq;
+		swvic->chans[i].con_priv = line;
+	}
+
+	swvic->controller.dev = dev;
+	swvic->controller.ops = &aspeed_swvic_ops;
+	swvic->controller.chans = swvic->chans;
+	swvic->controller.num_chans = ARRAY_SIZE(swvic->chans);
+	swvic->controller.txdone_poll = true;
+	swvic->controller.txpoll_period = 1;
+
+	ret = devm_mbox_controller_register(dev, &swvic->controller);
+	if (ret)
+		return dev_err_probe(dev, ret, "could not register SWVIC mailbox controller\n");
+
+	return 0;
+}
+
+static const struct of_device_id aspeed_swvic_of_match[] = {
+	{ .compatible = "aspeed,ast2600-swvic" },
+	{}
+};
+MODULE_DEVICE_TABLE(of, aspeed_swvic_of_match);
+
+static struct platform_driver aspeed_swvic_driver = {
+	.probe = aspeed_swvic_probe,
+	.driver = {
+		.name = "aspeed-swvic",
+		.of_match_table = aspeed_swvic_of_match,
+		.suppress_bind_attrs = true,
+	},
+};
+module_platform_driver(aspeed_swvic_driver);
+
+MODULE_AUTHOR("Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>");
+MODULE_DESCRIPTION("ASPEED AST2600 software interrupt mailbox");
+MODULE_LICENSE("GPL");
-- 
2.47.3

