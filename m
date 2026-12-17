Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797466665;
	b=vj1TmMW3r93AS2EE8ZOR1wrK8ZOxPorupIBEUbr3FGqjfPUGpjN/ZxbwON4bLIQZDz+1
	 5Ou4h3tfaTNdUZMT1PdSDmzEBRy8MetTewUIhvALu9K1PepzARMHDkkvePPI6SA2qMXm2
	 X62tKDrLFuywTbEaX+W6SrCcLGnM/zEg5bruL/M6R1samA3dq08IgX8Th6hwJ1Y8Sezxk
	 uelX0eAqs/m0uloMDFHD31b0GeLAmUk05a74H2M0uBfeu6FwY6qCoIBcCF3bB25CDMkaS
	 L3c51KBH0A/P55ZUJchmvFrLUlthmWnEQKzf9h60mTpqXzfj7H3/3Ih60O7KCv6XHog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797466665;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=uzD21CSPx6gjjeqFYBqy0lE5bHsgNXfU0+D+TP1dd7k=;
	b=JMxeRBME3lLOBnqnCduqCkhLwEuuKFnl4vZyMq9bcd5sZmM8MyS7/Qpw8JBmWJAgW+yw
	 hek0Lrit6uNN6nWEn+xLgk+W9/IC8AkHlxJl/FIUocdJamHJI3jCBaqAFrJRovcRsuyZ+
	 KrzAG80mvZGz9IwYgE/pI9nNdPFOBiTZheRec3+64+V2sIOReFDh4VNdvlEdgtUB3q+kx
	 1GN76xVk+/5Yt3djWsj8Ele64yd875bw9IkB8TxETYGbv9tjc2kj9bJ5XUj+LL7QGNDId
	 hcQ5hm6L+yIXEEMA4GJinOYIWuldt1sKDUuXOfax0VE89YW2SbUmkJzksFH1XHBXJGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tX2MVx+V;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C4E4606A6AF
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 00:17:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C4E4606A6AF
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tX2MVx+V
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4c4b8e58c9aso80184f8f.0
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 16:17:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797466663; x=1798071463; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uzD21CSPx6gjjeqFYBqy0lE5bHsgNXfU0+D+TP1dd7k=;
        b=tX2MVx+VW5bH4hM+7VlkFkSl6GA11Mt4bNce3Uc3eR/8J7yfhK41bavTp9sIRF+W0u
         LT/t3mGBVp2Prg3Pu5T561dQi+neyhaZ+9PC8IrgqTEGzmk6HQbRdTeqMN6v3k3ziFG0
         IpezjcI6hRS/GRJGAYUT+DktI/5HT6e+SeZWEAeKHB5yGP0DBRulhAUN0DX2vcFSoXnq
         qoIVv4qqweE5HLezaatsR4g0GOGD6BZ38jEPHS/z2xOH9RBLfMO2PNY7934tA/IdDPwr
         VxVojDkCh5hsWgfHiLGh1ZbtzLPqvIv5xGEZ84ICSc6REYbdV3Cn34nRGE0vjy7Mxqtq
         9q5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797466663; x=1798071463;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uzD21CSPx6gjjeqFYBqy0lE5bHsgNXfU0+D+TP1dd7k=;
        b=iNzypHE1OXmmbKLcYRRAxCCMFAKmqTRPXKGHtTr45q6DPV91iPMseMmq2f4PZBRP1u
         d4zak8knZR8+jftiPCkwBqv59KbmjCke7u39Vl0032nYlN6aMH8K+aUYEDF9da0H0mRD
         u4iGAlpww1cObZr3JcxYWG5GjvkAoJZDeSCkrcGanCHqhN5W3Au0Ls07dAsc+COPTAvb
         rIY6CH8EDDrMtbgvdNw1Xa+eFd38mpowGLuGOgBEYs+tMAbUTyIqUaS+iA2ILSNoljsJ
         gfnGwtafZMQ7oVHsKzPt3nuZulhJYyvZsZTpe14Zwvms/ut1+7vpraZ1067pHKfmWHuw
         BpXQ==
X-Forwarded-Encrypted: i=1; AL+hErFsgNirIfYjVNHQhhxOxllnhp9b7CMueZLXAAZ2bDSVGva5cW6BZnebwn86COrwDjQjc3WJA4jWT49d@vger.kernel.org
X-Gm-Message-State: AB4q+uGj/EGnr7l7F3HixSDgk0Ng5dM0JToKVASewoei7oMtPvm2LAkz
	+asLq+p2+MfdGFBFxjlFWQJV9mvpkd++FldjOKho5oVmcD93liyakCtP
X-Gm-Gg: AZFdTZczlpVr+TR8Lbjr2tgIj70wRowo8zHMpP6QGfPe9gSmi87qxnMq5v4+HQlUm9F
	oG7acP/v9rxwqsGKYywfPmvbbTDiGs2R0O7eUWF9q/4tB/h0ZkuFEcswe70xIUMXL1Ut0v8JExf
	y5aGq/3jgeKptB9pNey9TKSSpV9uGFfHeXshy4d6aJZS4FPMDkocCbVCL9NyCfMQ6Ojg5IL5nPp
	vmQdnqp3m4ijkq8a83oZdkvBCXDtIr/yE7AvqmIRQzSnxv1fciiD3vvrIbtuGqq9XNady1Q/vrU
	SwuqX+MlhLU67pWnmngsr4ji5UC0Al/h2YwCHR2yyc+ThQgqvT6Q70VRmD0odsXEo+Dd2t6TqXJ
	iZdlGXX/KO+dPG2wu/B98jvc3ZDe1fEFflf7LK8g/da+DEX1VfjRDp0OHyv+3LXvHcrpq53Proh
	5DFAKgwpSqL8PA4dVztTEiKcHzQo5wWOafZC3j2I6ih9/j3uoRL15mq+MJLwArkpUem7qIpaATN
	L2UtXO6a5nW6oygi6476m5RZomBpGZ4V45lD5ALhw6oAN6ryztZcNQCwSnnqKzNWWAHG7ZI4MNo
	3PcRnAB9QdTcc1WINqT01SAfP05yY6KkLtnMAnb+8yi62+gdON4Rsoluxg3191Mn19KPtjkWmoP
	ztTrJBY0+Pa03McQdPl3jzLob
X-Received: by 2002:a05:6000:24c9:b0:4e8:9fe2:c825 with SMTP id ffacd0b85a97d-4ec1d5ab544mr226431f8f.37.1797466662940;
        Wed, 16 Dec 2026 16:17:42 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([2a01:e0a:104a:4d80:14c0:9448:1c38:77df])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89e530sm9327172f8f.10.2026.12.16.16.17.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 16:17:42 -0800 (PST)
From: Midgy BALON <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Cc: Tomeu Vizoso <tomeu@tomeuvizoso.net>,
	Heiko Stuebner <heiko@sntech.de>,
	Oded Gabbay <ogabbay@kernel.org>,
	Joerg Roedel <joro@8bytes.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chaoyi Chen <chaoyi.chen@rock-chips.com>,
	Simon Xue <xxm@rock-chips.com>,
	Jiaxing Hu <gahing@gahingwoo.com>,
	Midgy BALON <midgy971@gmail.com>
Subject: [PATCH v8 06/13] accel: rocket: Derive DMA width and core count from match data
Date: Thu, 17 Dec 2026 01:17:28 +0100
Message-Id: <20261217001735.3242899-7-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261217001735.3242899-1-midgy971@gmail.com>
References: <20261216095343.2504526-1-midgy971@gmail.com>
 <20261217001735.3242899-1-midgy971@gmail.com>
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

The probe already has the per-SoC match data, which now records the core
count and DMA width.  Use it for the cores array allocation and the
device DMA mask instead of re-scanning the device tree for available core
nodes, and cache it in both the rocket_device and the per-core struct
so later code does not have to re-do the match-data lookup.

While at it, reject a device tree that declares more NPU core nodes than
the SoC has (check against rdev->max_cores, the size of the allocated
cores array), so the array can never be overrun even if core nodes of
different SoCs are mixed in one DT.

Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 drivers/accel/rocket/rocket_core.c   |  5 -----
 drivers/accel/rocket/rocket_core.h   |  2 ++
 drivers/accel/rocket/rocket_device.c | 17 ++++++-----------
 drivers/accel/rocket/rocket_device.h |  4 +++-
 drivers/accel/rocket/rocket_drv.c    | 14 +++++++++++++-
 5 files changed, 24 insertions(+), 18 deletions(-)

diff --git a/drivers/accel/rocket/rocket_core.c b/drivers/accel/rocket/rocket_core.c
index bacd4456d..1d96db868 100644
--- a/drivers/accel/rocket/rocket_core.c
+++ b/drivers/accel/rocket/rocket_core.c
@@ -7,7 +7,6 @@
 #include <linux/dma-mapping.h>
 #include <linux/err.h>
 #include <linux/iommu.h>
-#include <linux/of.h>
 #include <linux/platform_device.h>
 #include <linux/pm_runtime.h>
 #include <linux/reset.h>
@@ -22,10 +21,6 @@ int rocket_core_init(struct rocket_core *core)
 	u32 version;
 	int err = 0;
 
-	core->soc_data = of_device_get_match_data(dev);
-	if (!core->soc_data)
-		return dev_err_probe(dev, -EINVAL, "missing SoC match data\n");
-
 	core->resets[0].id = "srst_a";
 	core->resets[1].id = "srst_h";
 	err = devm_reset_control_bulk_get_exclusive(&pdev->dev, ARRAY_SIZE(core->resets),
diff --git a/drivers/accel/rocket/rocket_core.h b/drivers/accel/rocket/rocket_core.h
index 97c028879..2fd114adb 100644
--- a/drivers/accel/rocket/rocket_core.h
+++ b/drivers/accel/rocket/rocket_core.h
@@ -14,9 +14,11 @@
 
 /**
  * struct rocket_soc_data - per-SoC configuration data
+ * @num_cores: Number of NPU cores in this SoC.
  * @dma_bits: Physical address width reachable by the NPU's AXI master.
  */
 struct rocket_soc_data {
+	unsigned int num_cores;
 	unsigned int dma_bits;
 };
 
diff --git a/drivers/accel/rocket/rocket_device.c b/drivers/accel/rocket/rocket_device.c
index db137e2ec..6753faca9 100644
--- a/drivers/accel/rocket/rocket_device.c
+++ b/drivers/accel/rocket/rocket_device.c
@@ -6,18 +6,16 @@
 #include <linux/clk.h>
 #include <linux/dma-mapping.h>
 #include <linux/platform_device.h>
-#include <linux/of.h>
 
 #include "rocket_device.h"
 
 struct rocket_device *rocket_device_init(struct platform_device *pdev,
-					 const struct drm_driver *rocket_drm_driver)
+					 const struct drm_driver *rocket_drm_driver,
+					 const struct rocket_soc_data *soc_data)
 {
 	struct device *dev = &pdev->dev;
-	struct device_node *core_node;
 	struct rocket_device *rdev;
 	struct drm_device *ddev;
-	unsigned int num_cores = 0;
 	int err;
 
 	rdev = devm_drm_dev_alloc(dev, rocket_drm_driver, struct rocket_device, ddev);
@@ -27,19 +25,16 @@ struct rocket_device *rocket_device_init(struct platform_device *pdev,
 	ddev = &rdev->ddev;
 	dev_set_drvdata(dev, rdev);
 
-	for_each_compatible_node(core_node, NULL, "rockchip,rk3588-rknn-core")
-		if (of_device_is_available(core_node))
-			num_cores++;
+	rdev->soc_data = soc_data;
+	rdev->max_cores = soc_data->num_cores;
 
-	rdev->max_cores = num_cores;
-
-	rdev->cores = devm_kzalloc_objs(dev, *rdev->cores, num_cores);
+	rdev->cores = devm_kzalloc_objs(dev, *rdev->cores, soc_data->num_cores);
 	if (!rdev->cores)
 		return ERR_PTR(-ENOMEM);
 
 	dma_set_max_seg_size(dev, UINT_MAX);
 
-	err = dma_set_mask_and_coherent(dev, DMA_BIT_MASK(40));
+	err = dma_set_mask_and_coherent(dev, DMA_BIT_MASK(soc_data->dma_bits));
 	if (err)
 		return ERR_PTR(err);
 
diff --git a/drivers/accel/rocket/rocket_device.h b/drivers/accel/rocket/rocket_device.h
index c62d56701..922d667cb 100644
--- a/drivers/accel/rocket/rocket_device.h
+++ b/drivers/accel/rocket/rocket_device.h
@@ -17,13 +17,15 @@ struct rocket_device {
 
 	struct mutex sched_lock;
 
+	const struct rocket_soc_data *soc_data;
 	struct rocket_core *cores;
 	unsigned int num_cores;
 	unsigned int max_cores;
 };
 
 struct rocket_device *rocket_device_init(struct platform_device *pdev,
-					 const struct drm_driver *rocket_drm_driver);
+					 const struct drm_driver *rocket_drm_driver,
+					 const struct rocket_soc_data *soc_data);
 void rocket_device_fini(struct rocket_device *rdev);
 #define to_rocket_device(drm_dev) \
 	((struct rocket_device *)(container_of((drm_dev), struct rocket_device, ddev)))
diff --git a/drivers/accel/rocket/rocket_drv.c b/drivers/accel/rocket/rocket_drv.c
index 306962f0c..c2de13f6f 100644
--- a/drivers/accel/rocket/rocket_drv.c
+++ b/drivers/accel/rocket/rocket_drv.c
@@ -174,9 +174,13 @@ static int rocket_core_hw_index(struct device *dev)
 
 static int rocket_probe(struct platform_device *pdev)
 {
+	const struct rocket_soc_data *soc_data = of_device_get_match_data(&pdev->dev);
 	int index = rocket_core_hw_index(&pdev->dev);
 	int ret;
 
+	if (!soc_data)
+		return -EINVAL;
+
 	if (index < 0)
 		return index;
 
@@ -185,7 +189,7 @@ static int rocket_probe(struct platform_device *pdev)
 		rdev_group = devres_open_group(&drm_dev->dev, NULL, GFP_KERNEL);
 		if (!rdev_group)
 			return -ENOMEM;
-		rdev = rocket_device_init(drm_dev, &rocket_drm_driver);
+		rdev = rocket_device_init(drm_dev, &rocket_drm_driver, soc_data);
 		if (IS_ERR(rdev)) {
 			int err = PTR_ERR(rdev);
 
@@ -199,11 +203,18 @@ static int rocket_probe(struct platform_device *pdev)
 
 	unsigned int core = rdev->num_cores;
 
+	if (core >= rdev->max_cores) {
+		dev_err(&pdev->dev, "too many NPU core nodes (max %u)\n",
+			rdev->max_cores);
+		return -EINVAL;
+	}
+
 	dev_set_drvdata(&pdev->dev, rdev);
 
 	rdev->cores[core].rdev = rdev;
 	rdev->cores[core].dev = &pdev->dev;
 	rdev->cores[core].index = index;
+	rdev->cores[core].soc_data = soc_data;
 
 	rdev->num_cores++;
 
@@ -243,6 +254,7 @@ static void rocket_remove(struct platform_device *pdev)
 }
 
 static const struct rocket_soc_data rk3588_soc_data = {
+	.num_cores = 3,
 	.dma_bits = 40,
 };
 
-- 
2.39.5

