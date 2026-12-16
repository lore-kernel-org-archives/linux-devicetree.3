Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797408712;
	b=gwpmF6yMDLt/F1CY7cpzkK3NM1uI3Ql0GftEz/kNsuVjLsTGhvutX24UfLl+z8/62PlJ
	 rRTuOPJp7qCb37GWjK1lSYGLI+ZWHyb0WIlUYg0bPdp8jYbgTlilcLctJBZ+8ILJT+Hg/
	 v8Bm8q/LFmmQ4PMy1knbBb8PBPn6GBAlj4nD+0W0g/MPxeIp/J9oQxDKPGfKotyYNv8It
	 ff7GHlBphNk9gYvHFTZ94Ddc8ciIGKYQj/t5HsBzNufr2AOvLZZIc4G+AOCkNXe7Ox6e7
	 A4hnX5zfrXJkPv36nw2f0RJn3uwJ88vvb+q+IfO7X/UhP2wqMXNu1qo7XLuf0agIfKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797408712;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=NIe4TrKch2bOuuwdh7FcnBdkqJnpC8eqWJGdl2XSjq0=;
	b=r4lWh1jT4aY3bjWt5yHKw9Vpl2x9RaNQlNMbXNcecDdXHuiTpf+M8soIa3NSn7pmxGvI
	 AFtmEb1mX5vkVu+EXKDOdJVa3DkhfdQra0GfDaB0IysyM0WrlW8ci+W/uVraOQnxcYPgI
	 J6jMvJq431KxpIoCLy+aCALCusC2JwrPiulq7TNViJ/z98wHB/8nc3sgSssWGk47D0eXr
	 F99OfXXT5mvQ3V7NPVu27xBoC1VYnyuQsDF4x92mXc9VROuigKp+CyXRKpIx/UMS9m15o
	 hSWwi0lhOxkvxu6mSzgOcOfgDvBKmwD7I12tURRTotqtXDyAuwIh/iX0UjKc2MeGQIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UpE2d+w2;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A75D606A338
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 08:11:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A75D606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UpE2d+w2
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4ea2128ddc9so535534f8f.1
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 00:11:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797408710; x=1798013510; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NIe4TrKch2bOuuwdh7FcnBdkqJnpC8eqWJGdl2XSjq0=;
        b=UpE2d+w2NHHQNb+pbx53hzTHVWA3FHAx1dNytBdYZsGi7DOsw1/R2rRi2uWZlKkT8O
         uBnwey0YcQEzCEq1eXDPPLI+IfkezYWx5q1n8j6u1m3oe2/tphkg9gwOEQnAz5EfCz6m
         lPLeNa7ib0xyvoxiU5K1AUTTeNOwsNS/Az0D6Mdje7FHgg+icua30RE1lcucTG1t9uLC
         6h/vyqAuV9hTgeU1FxLNPrTa7ikmY/4GkKqG9dLmBsiWMLfown37Jy66BLGbLHpP3lLX
         XQoyEqS9m8CHVVIV/rs3sXH0vhFlW45IXSh/LUhJSRWLoLakVIyfr7LL0T+fH+x8UW3+
         tozw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797408710; x=1798013510;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NIe4TrKch2bOuuwdh7FcnBdkqJnpC8eqWJGdl2XSjq0=;
        b=jIBBXkLt9TT269HxM7uS5lsrF+8o8DNB9GtG1ovnxddWwYUy02pxnQHVC6lAHrJoTW
         pZ2JEq2j+Ir6RfkuQUfA1vJxLtdZv1luTkoHwr64sXqaxUIWmNF6erRw6tQCpqj6Ji41
         RtOa8uEQPHa4if2npiI8AfsYcBgh035H7EdQqRd5IUplDqnYS5TPo+HAcvN3VfxOfHIW
         An/lrnN4qsePh/IugWr5Lfb3wd2BfgluwYIZ6XH7BZqdjci/hYm8AQQCv1EnPBQyh6Ly
         sIb24O2xBJVi8sZpGYAea3nFQr9CZwcRf+KKKMZP+EhfueqbqOkoTOmff54iJb4vfHX9
         58ew==
X-Forwarded-Encrypted: i=1; AL+hErH1AYF9YHjCAcF4Wes61ksw4FM7T1hBxw1H4tO+Hy8Drd+tXrszW9fKcWXFR4zBM36zBDudo4PW07S/@vger.kernel.org
X-Gm-Message-State: AB4q+uGqXPHjRK7QOK7fY75WYsRNIeimrGiWIhu6mtk3apuBMaB0snwk
	wJSUW9Agm9AOm0w8Tj4eMW/34Hvb74vdHLaSWvFGyD9Z6vzfMDYr5+ob
X-Gm-Gg: AZFdTZc0h29NERvLaRBok5g4N9ba3TtVqInpkfHUi71MuYbqLZ4szgtj0BGsadspdTP
	lE513J9DxzL1LT3vLBpQDW3dG1TDqcBvEv4KECvPXIeSPRC9Acj6od/8KI7ByEfyjFGRuSUGVa0
	E3GQ+RDItBVeD0oYCVExhcOyoqcHBydflfAYEhQtS4dpn9n73NDq/XvYHzzgJB8ImOVZQiuSuqO
	QaIvbN2ItClf06oaFOcnx+pf/yLswQh0aB2z7hbV6ZwFFLSvJ79oIFioVUrgQ7lSkds3fRKCAGo
	QBJWZL+9tvUq/ctEh/DlP6h8DLYpoNVrTtFGg+O/ECDzhIgzERI6O/m0R2UTyPeT8iXgU9Uecb3
	ui16jmitTyhz5eq/C+gjx0ZlfiEUhIQ15gda3CxODXgLvj5au5mbFUu3CMRfcPtlqyv0ZDJTKCK
	CUgEHGdrQpqdulGPdicVRFjHFTNPzodfmo5BBlR16AblngZ5oRXAk9ORJkmMYNl2I9RsqsFH8r3
	Fj+ootoy8t+00Ecry/KI1uvtgtI3L8/5yvScY1Jo+FdPsYhioMbNNEVVzQIPqtjWqxsmHn5nfDi
	+rrlrWKVFTDB1mPeMp6bxFKHE8HVCddED4jxKChMrmaqnWLACtz7SO6NNDU+tv6v3p4C7rkN/u1
	aUBHC/3bODFyejoM7zYfP
X-Received: by 2002:a05:6000:2303:b0:4eb:d1b:e52a with SMTP id ffacd0b85a97d-4eb0d1be76dmr511774f8f.6.1797408710455;
        Wed, 16 Dec 2026 00:11:50 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c76csm3789773f8f.28.2026.12.16.00.11.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 00:11:49 -0800 (PST)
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
	chaoyi.chen@rock-chips.com,
	xxm@rock-chips.com,
	gahing@gahingwoo.com,
	Midgy BALON <midgy971@gmail.com>
Subject: [PATCH 06/13] accel: rocket: Derive DMA width and core count from match data
Date: Wed, 16 Dec 2026 09:11:36 +0100
Message-Id: <20261216081143.2332759-8-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261216081143.2332759-1-midgy971@gmail.com>
References: <20261216081143.2332759-1-midgy971@gmail.com>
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

