Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797331419;
	b=N2rxtLG8Gf+ReBtHKvsD4iSiUf05J72pxx/7Ig3HRDX4k8fRddbl/1ygjJGS/R6DrgdE
	 +uRAcyO729QmT4UXm2FV5RJycNVYREKjPnYxs/pj+F2oPiMc/nSoFiKTvVTbJ0F6/PX7h
	 DricVlLMsAyRAJVb/yqGRte5QdPiFLitowCrDk+37ZKmqBEGgH4GM6WLCGpUB/+9A1M7a
	 BOhrw0eRdMmbKaOMggekVPAnMf9iRbxDsa/SReM1Eq9wPNXXNc02XyLKQhIJiWPEoSn11
	 ZaqH/Dvmck5OzY37NfBYtIPF3kGDfpN5eUSV1VjEOLQ6AaN8g8r8hiPDIouyNjWk+ww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797331419;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yuMrkVlZAd5rSzyrorVDxwag36lOENfbyCHtzLL/qVc=;
	b=oMHvnY51AeEYeUgJJtVjgmFcYhCd+y0o8Uh7jEQLokOFolf+o+oh3FRM2xdnHaaAP2yP
	 lLa7bQu+MBSSLYthEbq30PwJZK7ERYqfApGFLbfqvJsOE9wj8sGIl0nklX8ElR6GdOtYO
	 2jw9BNz4l4lezDl5y3uaUXg3kf5hqvZeIDCUOzQSvQubsbnDqdg8lRcCGsvU8dJh9TUXh
	 D8QEGeN19SNs6boUOmnO0/m2ZEFmdFl7a/AB4OQe+HXISB4tKY9kstFHDmpsreOja81zw
	 stn1fUnZw/eqpA23fto6LjrNa+oDPH1yXxUcKeFyok7lcwNkcL/SoxZquU0PJlO50Qg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YrhyVbFh;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE9A2606A33D
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 10:43:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE9A2606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YrhyVbFh
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bc2a925194so5037015e9.3
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 02:43:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797331414; x=1797936214; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yuMrkVlZAd5rSzyrorVDxwag36lOENfbyCHtzLL/qVc=;
        b=YrhyVbFhfZquqHTxKPoXeCGHtyy6JGb8CGg+dICoJy9AXvIN6UqAiIbDS4miBhpKxe
         VQRNU+RQG2/30FmBJvf/mPBXyYtayDK5EddNaQnPioLUMj3sf+ZU1oolVAhMMrjynol1
         Cya2gt8CIxn05TqS2eFvzbOC9N9uxHOmi2XZFWMypsUC6VhQmUUQVNdJ3x/T/XUL+aPY
         MOWQOzaeiTSgbCm225E+WtfrUvzQGK1ngJVUzuFdl9wGr+MtluxiMrbxKd5PRoDp91WO
         6V6sVSdqzUmZk5Hy9XYi/1QPL/mPpSkjWNQIbTxE2sKlqkjQnXWq1ZVO28fjb+uLs6CR
         OAhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797331414; x=1797936214;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yuMrkVlZAd5rSzyrorVDxwag36lOENfbyCHtzLL/qVc=;
        b=RIq3fVLT2CN/3QKr8ZIUBBOOT3upLQGYajXsBAUvmRw42DBmHlGp5PC2ffr8SwoMGy
         JJtOAns8QORd/mh6GvCDzkaCzQhVi/7E0hUYBUfpUi6r3Or85ztmbwhBmjDHQ70T2U5A
         VIpKym/fHX/n5+hDoGoI2z2NfjfS5DCNeTB3byZejq0G3fSMXAii8PmzcHa1bb502JBT
         NA4Dxxkur6jgdIrUZscPDdHPoMSRSp0bQsMVeblxN5xwmR2iYZ5gzJx9YD+/H610tipG
         6mmpgHXZY6O5Dr1UrW2vO/J/t1shasFxpTUADilD2ShTN9Wh4Y8zNJ3jD6tpvHaxzJor
         DpIQ==
X-Forwarded-Encrypted: i=1; AL+hErGPlcLh3wpQf0Qv2Ey7bUwJFPcLkDM1WR11hCVASJIxNyEBrnoux3R4TdIM0lpgVjvvipTOGIBKMyq6@vger.kernel.org
X-Gm-Message-State: APuU4Z9b3xGB4AWI/yHe0alV9/SHlQWLmjSMtiqxy8OK6krUNZoxdqgE
	BPBK/mt3UwYecYeS9WFiEx+HLcDjHNVP5otdw2OBZFyFGl8RKddl0Epu
X-Gm-Gg: AZFdTZd+StKUUNbwcDSvsHP7ChwRRyr2hJGj9xEI6J4Uz6eNzaDMS+w9zeZoOBsMiJA
	bd7Hkj5wnMRSDM8bU+T5jaXadSI9T6N7s6M+TN86SPOKWJiLyklEQ2cis9tt64HNv+fUgCDGVvt
	FYPOR+WCRMFIwz/oYzCoZTFnfyqp1WNcU1G7Vu0TtSxEJt1jyvQ52L+Ap9/w+oRtidlQgmZ0fWr
	2f2+r1E9Qxjv/ygqipJVZpgnxYW1V2kilpmTH+dBTNKnO5xFNtMFWFA0oYOSbM1/CFCJHWQ+Sns
	PFsFSs97txrDzAf9mJ2RRbFnj3ghmSueJTOeBFqxQp4xf2F1nxeKVFFyNABErTn6nivOaX6R89I
	ck0Bt6neNESTv3L0fUfycfevzM28gDoHL39qJPdMhN3NLbxRYiedg+TM1+sMrx+YPrfTZfVgyOt
	g0kMgUcUoRYfeAJDV/Q+cwiu6KXt9y12KSV2WHr/mSSCnsgILiy9+urhuBpjJbTnBr6hx85HYUx
	+Ok25r8jpzkXNucaWayieqKjyDY+gxknFU1sYvaTPobtn+025/VtX7FmXzJnoxSYTep5sF9gBuu
	QUR0+FJeJmmKSdHE+r9OqHXUaMaqkjQrKDsN0LGPNZH86wFM5K7wv51b0EoZiQwrQ+jS8SwLam8
	=
X-Received: by 2002:a05:600c:c167:b0:4bd:88e5:58aa with SMTP id 5b1f17b1804b1-4bd88e558cdmr64088445e9.15.1797331414240;
        Tue, 15 Dec 2026 02:43:34 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95e429b51sm2810436f8f.15.2026.12.15.02.43.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 02:43:33 -0800 (PST)
From: MidG971 <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Cc: tomeu@tomeuvizoso.net,
	heiko@sntech.de,
	ogabbay@kernel.org,
	joro@8bytes.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	Midgy BALON <midgy971@gmail.com>
Subject: [PATCH 01/15] accel: rocket: Introduce per-SoC rocket_soc_data
Date: Tue, 15 Dec 2026 11:43:18 +0100
Message-Id: <20261215104332.1959585-2-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261215104332.1959585-1-midgy971@gmail.com>
References: <20261215104332.1959585-1-midgy971@gmail.com>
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

From: Midgy BALON <midgy971@gmail.com>

Add a per-SoC data structure carried in the OF match table, currently
holding only the NPU AXI address width, and use it for the per-core DMA
mask instead of a hardcoded 40-bit value.  No functional change: the
RK3588 AXI master is 40-bit.  This prepares for SoCs with a narrower
address width.

Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 drivers/accel/rocket/rocket_core.c |  7 ++++++-
 drivers/accel/rocket/rocket_core.h | 11 +++++++++++
 drivers/accel/rocket/rocket_drv.c  |  6 +++++-
 3 files changed, 22 insertions(+), 2 deletions(-)

diff --git a/drivers/accel/rocket/rocket_core.c b/drivers/accel/rocket/rocket_core.c
index d4c06ad4b..bacd4456d 100644
--- a/drivers/accel/rocket/rocket_core.c
+++ b/drivers/accel/rocket/rocket_core.c
@@ -7,6 +7,7 @@
 #include <linux/dma-mapping.h>
 #include <linux/err.h>
 #include <linux/iommu.h>
+#include <linux/of.h>
 #include <linux/platform_device.h>
 #include <linux/pm_runtime.h>
 #include <linux/reset.h>
@@ -21,6 +22,10 @@ int rocket_core_init(struct rocket_core *core)
 	u32 version;
 	int err = 0;
 
+	core->soc_data = of_device_get_match_data(dev);
+	if (!core->soc_data)
+		return dev_err_probe(dev, -EINVAL, "missing SoC match data\n");
+
 	core->resets[0].id = "srst_a";
 	core->resets[1].id = "srst_h";
 	err = devm_reset_control_bulk_get_exclusive(&pdev->dev, ARRAY_SIZE(core->resets),
@@ -56,7 +61,7 @@ int rocket_core_init(struct rocket_core *core)
 
 	dma_set_max_seg_size(dev, UINT_MAX);
 
-	err = dma_set_mask_and_coherent(dev, DMA_BIT_MASK(40));
+	err = dma_set_mask_and_coherent(dev, DMA_BIT_MASK(core->soc_data->dma_bits));
 	if (err)
 		return err;
 
diff --git a/drivers/accel/rocket/rocket_core.h b/drivers/accel/rocket/rocket_core.h
index 0b7e82ae7..f9939cf24 100644
--- a/drivers/accel/rocket/rocket_core.h
+++ b/drivers/accel/rocket/rocket_core.h
@@ -12,6 +12,16 @@
 
 #include "rocket_registers.h"
 
+struct rocket_core;
+
+/**
+ * struct rocket_soc_data - per-SoC configuration data
+ * @dma_bits: Physical address width reachable by the NPU's AXI master.
+ */
+struct rocket_soc_data {
+	unsigned int dma_bits;
+};
+
 #define rocket_pc_readl(core, reg) \
 	readl((core)->pc_iomem + (REG_PC_##reg))
 #define rocket_pc_writel(core, reg, value) \
@@ -43,6 +53,7 @@ struct rocket_core {
 	 * the devicetree.
 	 */
 	unsigned int index;
+	const struct rocket_soc_data *soc_data;
 
 	int irq;
 	void __iomem *pc_iomem;
diff --git a/drivers/accel/rocket/rocket_drv.c b/drivers/accel/rocket/rocket_drv.c
index e62a20ede..306962f0c 100644
--- a/drivers/accel/rocket/rocket_drv.c
+++ b/drivers/accel/rocket/rocket_drv.c
@@ -242,8 +242,12 @@ static void rocket_remove(struct platform_device *pdev)
 	}
 }
 
+static const struct rocket_soc_data rk3588_soc_data = {
+	.dma_bits = 40,
+};
+
 static const struct of_device_id dt_match[] = {
-	{ .compatible = "rockchip,rk3588-rknn-core" },
+	{ .compatible = "rockchip,rk3588-rknn-core", .data = &rk3588_soc_data },
 	{}
 };
 MODULE_DEVICE_TABLE(of, dt_match);
-- 
2.39.5

