Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797414830;
	b=U0HogeDYaXZi7VLfARi6xxG9Zs9V9cwbDjjfVaKEp5KR9jk6fvGRz0lM/ey8VMI07fVF
	 Ad3YbOpHczxwHJN1RflBQJBtN7yHTSxeJq2h9veJtX3YVQzzsCZuDZmDTcLNgjkeXRxGa
	 KG4WQXx9Xox42Az1uFyRhY/IkEIOKt7ziAiky13pvpt1oSlUV6JuprcAfwH+rWaD619dL
	 7FY7ELs6EWK93ciARp+4xVRvzoqLz4MkOGvajeF46Kf/MokAJjNQm11ZZ4amQ5jwRFYzX
	 iOfBCJetYlngpywz6Aocy/c7dC1TSqUgI2gPLLL9T5ouB2xtQ33QK9Ym2ZaTj/oOHmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797414830;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=uzD21CSPx6gjjeqFYBqy0lE5bHsgNXfU0+D+TP1dd7k=;
	b=gUZX90rFfxPm3S/XamKHp6yvWYZE0m7NjxB7s0Y14PwXRFkOUJNovh2BLH84SaGIAgkK
	 Kv/RyetASfr4QPuxJxFPJ0iz1Fd4OPNy7z4Dkjm6SdeQx6ylWIteCwfAa1In0nHRCm4pB
	 WakvpcucOKUI6Z/ew3TgWzrcRWiCU7A5dB2cqLIiVXNzAf2hia2yQuZoccrlwo5N2eASg
	 xZiYgXgKaL9yS+SXG2/RxzB6t8OSRHCsA5kZKYa1qQkOpv5vFmuQfOseWeeXV2lpuV+8V
	 TYI1o5QhhRkYzTdoeb4tL8cSNxuDZcCBucER3gj/zjWXjj9uyeDgNMo3K3yVmPXWjAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z9jsG+wI;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF972606A6A6
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 09:53:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF972606A6A6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z9jsG+wI
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bd8159a322so14722195e9.1
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 01:53:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797414828; x=1798019628; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=uzD21CSPx6gjjeqFYBqy0lE5bHsgNXfU0+D+TP1dd7k=;
        b=z9jsG+wIiDD0iIzuAAJaq+J9sjWjF7+w8+fzuTuBG8llTt2fjS/P4XsFsCxOtNW8sV
         vnbymfV0H7si1/+tF1vlAj09CknjaI3nW04v4fs0KxNFH/S7KARKfOG9m/RXfWa0PvMN
         uhjvd5EAjSB1Q1802Jh2XhVoosfLJdpSwPKn/7PG49xSlZneuoq/pXvz9BMY+EYM2bRv
         EZhgMJ7lAnRj0QzxRpXEYMoLa5n3v9TurVtkoHuOHtDUUh1YD1K+dEpEDGkMZ3JnN3Si
         4rWnGeCIN7jSw2AXb3JL/1VLOgFlRh1pfIQbI3qyymJHTtUfzB6ZUkLXIBXFEnDYzuRr
         9bLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797414828; x=1798019628;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uzD21CSPx6gjjeqFYBqy0lE5bHsgNXfU0+D+TP1dd7k=;
        b=UmqvRkk1HAF1M1JRI5TISrqDKQ4hgDpJRzv3W0xAL7Q37jvWWOtA+bpGkk5PGQIQd1
         A5lW80PkAvpzpWYpg4nB1VSm8lMnZwIQY0TCSbmY3Su78SDMVix4NcdtkeUO84gVGE2S
         MbZni8V9oZN8Yhl1bl8aroPaiJkga1pMO64gntfG7v2nvMAMi+NV9FO4L0MPOwFKp4IA
         oOmZo3PCp5S7AW0DbRQBw7Cbc8Uq3JDcF+BhSoYqEC24PNqQLtJvAC4SJvw2dk/9f7Fs
         y8xfltij7OrW/tq9suY2rNR8baIprOUtgXhQlPIeAMf4fJZvV20YO7QV8+LC+Z67SaP9
         pUvQ==
X-Forwarded-Encrypted: i=1; AL+hErEjE2VxljTkJLpzkfKyBoaXoRwcB4E+maF0CuUOFGqjmRyrYowlNsAlNjVas1IYCD14Kg9iCNL/CjTg@vger.kernel.org
X-Gm-Message-State: AB4q+uEG72ErNURB0Bu/UiUj/hFgG/+y5Hddvg05SbCxxnXHnkATGZeH
	IvmD62EN6YcTtnRUWvnj/NZ0c5JR7sRh9ShlLfSZ18jm9FAOO/5QfPR+
X-Gm-Gg: AZFdTZes6l9Sc1mh9APyqbz8vTf1Cv2JogeqOuNjGr3ar+1jaU36G/Dw0x4dM+3VZSF
	Pnv6VB61eoykzvVmXM50Arx3kZ1dalF/IXSWVOdQKJh71/fP96IPU7f2z0UIXmd4ajfsBDEE8M6
	UsiMNEKKjReUefv4ieFCD96GGVI2qoSzzr45uptjrcjIoNckwpqw1uXW506clnkoubsusMaiyZz
	RZtupapLQrV5mRf6ZbV2Ib4XmsrM386Pn2NPKj7UQ5n/9OpOGLEdp5txnEEP1BSmbtwJ1eiMR1H
	G8QQBFX5INCOyq7hVcuPio3JW9gFSMROBjNqeNW4KUNidLC9En7K5xGV1ozCVsKSrw6N6J6IKLQ
	7zBmuLdGDeILjC2PIxY/Rvej+wyrcoeFHljY+piSookuvGzkI2bLMpph/WUwWZsqwjsWaqaFu2x
	8QE65yN07z2VkX9n//j3b0RAEofmpfTGs1UBmeBQjYHHhxnVx+zJNw31JPTPcXItl/IQoVKek+G
	4cmOtcvXMumAL6sh3/P/zN+1ZQfk71FMrkn1a3HO8kAOCByZ3BzZ8GPA5neDebveBSdqbzRxkxv
	NBxJM/o6l3uOpgC7JFWgq3gk1eoUyUJaGZ8v47dEG+Y1Cyw+AvmIR1S7KVFNyAAg5XxYAX8PM8M
	KZQRjODUON4tkDuvkpSFA
X-Received: by 2002:a05:600c:37c4:b0:4bc:3a74:5cda with SMTP id 5b1f17b1804b1-4bd936bf338mr30839545e9.10.1797414828012;
        Wed, 16 Dec 2026 01:53:48 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd93488252sm38005115e9.3.2026.12.16.01.53.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 01:53:47 -0800 (PST)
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
Subject: [PATCH 06/13] accel: rocket: Derive DMA width and core count from match data
Date: Wed, 16 Dec 2026 10:53:36 +0100
Message-Id: <20261216095343.2504526-7-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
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

