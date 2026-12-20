Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797808395;
	b=Dc+1XXBynlglMK2CCRxLN4V1YEe2OFU1H0dI6uyDnJ1/697y62wAo8d2tslsAACvh1kC
	 Cr5yD5XDnmXPyRqRa/Qdumrhhr6kII47oYdR8AbApk4ePXXqDWoknaRNQI9AzGMc4m8gx
	 CvWevTTOFdxqvfDbhjY90fvmqm8VflmBqg0dkurq3mAOl9txNSIQVbviwqXGsizWpVfVl
	 9qR27B6eeIkKSzXHPv4o4HlKvBTq88udMYN6SVZheGO0SDNtE2g1jnRzLYzSKExifTAbS
	 MmUtXTlR/ZwLvGY2k/a7DQxDcVk11w6RJT/WCsSTFOXPUgtFw1ejg80bTETibhT/rJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797808395;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=EOe8gu7iOcwsuCmRbrUSuCTA0sIrkva34b1ZvqeEEVM=;
	b=2dduluSruAGQPyugx8Hn1Lhd90bM4E2kLloWL/OApiZWah/JokmTKZxEcst2/7V/ygBd
	 NIN7FVkBTBFq5h0FnpQvQSIMiFyd1ougWlTAx+F/wcMuUm7gshVmbIqvwCn2DbAwyA+lH
	 K2eWXuk7dakv2e5Ye5BA/je5qQsJJCj0HzddaPoG/2wpGhnspCpC4+e1M58Hkl4uh0LTS
	 cqHqzxypM8NfyzdQmEhzMgksEfuPVOOH8PqqZ3SIe1DK5GAixHpQCH8h4fyom2R8MbOGI
	 wduVXUTSZp+XD+xUul9j2pM6GDT184suouJeQ3N0W+3L1mzV3CPXBRQBJyusRGd4TXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y309vpqY;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60518606A6A2
	for <devicetree@vger.kernel.org>; Sun, 20 Dec 2026 23:13:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60518606A6A2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y309vpqY
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bdb779be7fso5179915e9.1
        for <devicetree@vger.kernel.org>; Sun, 20 Dec 2026 15:13:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797808394; x=1798413194; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EOe8gu7iOcwsuCmRbrUSuCTA0sIrkva34b1ZvqeEEVM=;
        b=Y309vpqYMEQRdpoBw+2Lnoz8rLnYdTST6Mqnc8OOq4JHIC1Y9vpGWn7gBs+kq/ggzw
         Rvi49PkQwESVlpNYmFqYgG7WuN3SanvIJiKA9Akpj+/96y1PDWwmS4aIpveFKxYFeh7f
         oD150JhaooP63oXo7meYQ9XrHcPjjUpL+hejjjiGb9u02+Oc6AGVUj4wcDd/67KpSddO
         cdZIXTQi8jsbNKRHYaMtUJXZpT3VJW7WARBvbmpqy0WOezIvAMjDD1lznuxGYXQArCpu
         KSzONnmfrw1Ks5exudpYEj98heRCJdbcocWls/NIwhiVdQTiu7siaY0H+r3s3lbSsgfV
         GAAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797808394; x=1798413194;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=EOe8gu7iOcwsuCmRbrUSuCTA0sIrkva34b1ZvqeEEVM=;
        b=XDsss0EQuRIXZiEp4fAXgerM4m8h2QGOEr13lMyd0XVJbDX/Yrx0wB3SxaIhOnxh25
         DyVKeODLX/D1o5CCZPCI/qU4nmJji3gX3kzJD+sF8HoTvz/8ZCiFi9Inc1WjgyiwmU3O
         wsRCeOCqSgubxfFIV8d4Rbfc47ui/7/51qR15/bDFjbNz/YrHF0yYT6385bHIuiekfRy
         Yjw0z5GPRozv3llSWd05tiY9cfQnZlwMpG8W9dUCd9+wBrj7fdzbqCyj8l+/rls1Izrn
         pxcQ9cM92C2MlucmwYCLi6qqfTZM/qLxrA2bHb/tg1WA0fv49vynTcA8jFUxjfzjjst4
         RW+A==
X-Forwarded-Encrypted: i=1; AL+hErFyLgQ7bsmjLVjvq+toDNSSxM6LjWOk1Dna05rERgAKXS+m/A4wEatAvHJfnTGKy3N40Lhml1LWgPQT@vger.kernel.org
X-Gm-Message-State: AB4q+uERsuk0G9IkIjUigOkT1Yy37uimcVQt+mxd08mxysrsD32zP33x
	YMEHSNvmnfmaQn1ZfOF6908YVzBlKSZJzpY3wE9kFNxwwesIGyWkF/xe
X-Gm-Gg: AZFdTZft4B4WxmGQFkicMAjj0OtQpSNoV94yKIv+HO0/xYTHjjligiQ1MkF1ClL4Wjy
	2vggqj6EtSd0Wr2bm4ic0InI9eK3gF6q0RrJmLtdJchyFPEHhxwvLebvufyj7XXWv7p0TRFLNjz
	ihyaFvvkSENcoml9/kdu4USlFPjJrKMkk9gHEIkFkwxyJTQTNDjT2yuMDStWqCvo/ryFHO8nMzF
	HHDojubfB8opKXLdsIF7EQv1vIcVGO1Bg9yFgYUrU0Z02DM0Q+ezoQHSOMD4/Vuri94pMOwdKCl
	WS3n4Ld72HfqxLpzPfuByT+3BGW1jmRS/zrGm7EZh5rIsYUWnNJYOV65JNq5UEyIiSPlkgb0902
	ET/5KKzKTbIVeDh18VWqJs9hQl9i54mgZ7kt0jdlzDvIs2Q8t/9NF5yPeM3TFjYTuof9qgRA4Y3
	LYGXc6kDAgt5hytmBj8z8kEcrJxVEYxX+YaroA0WRtqGQ7Q3JZYep7CeHnZR6o/xAlX3LH84JKt
	//VZsZRVEV7+2yiMfIf8uvx4vWzVqyWGLzkqzTINX5eR3ae3tJyv0Yvry93fxfvTuDbJ7lj7rX8
	Q5sRghy3mgCcJ0qQHAUH8ti84h3TzgCfDDpumTfD5LRqd5odKhUimMuxHNMfnCqg+y69Vjk5djS
	+uqNoi/odhfahY9Kar0qin1gg
X-Received: by 2002:a05:600c:6212:b0:4bd:a1a5:ec5e with SMTP id 5b1f17b1804b1-4bdb2571d42mr82470225e9.29.1797808393720;
        Sun, 20 Dec 2026 15:13:13 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([2a01:e0a:104a:4d80:14c0:9448:1c38:77df])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee238c2f9sm13629084f8f.57.2026.12.20.15.13.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 15:13:13 -0800 (PST)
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
Subject: [PATCH v9 05/13] accel: rocket: Introduce per-SoC rocket_soc_data
Date: Mon, 21 Dec 2026 00:13:00 +0100
Message-Id: <20261220231308.40951-6-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261220231308.40951-1-midgy971@gmail.com>
References: <20261217001735.3242899-1-midgy971@gmail.com>
 <20261220231308.40951-1-midgy971@gmail.com>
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

Add a per-SoC data structure carried in the OF match table, currently
holding only the NPU AXI address width, and use it for the per-core DMA
mask instead of a hardcoded 40-bit value.  No functional change: the
RK3588 AXI master is 40-bit.  This prepares for SoCs with a narrower
address width.

Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 drivers/accel/rocket/rocket_core.c | 7 ++++++-
 drivers/accel/rocket/rocket_core.h | 9 +++++++++
 drivers/accel/rocket/rocket_drv.c  | 6 +++++-
 3 files changed, 20 insertions(+), 2 deletions(-)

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
index 0b7e82ae7..97c028879 100644
--- a/drivers/accel/rocket/rocket_core.h
+++ b/drivers/accel/rocket/rocket_core.h
@@ -12,6 +12,14 @@
 
 #include "rocket_registers.h"
 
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
@@ -43,6 +51,7 @@ struct rocket_core {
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

