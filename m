Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797414829;
	b=Y0+2AQA79RV4Vok3xHqFmo1Tw7xToMJNI0EZy70FshKiv9QHaXBaJ6nIx3F5+27hgozn
	 TrsUT/FZiJ5Cm7LKNAkxPsSeH9WpSeBjPcJ9G4alBxxwDOfzAa+UqfLzV9JB8xQEjnSNv
	 TqMDwOtBGnMKdn0vHwDNMSzIxsAJxnjDbaR+86GKVF7G3qi8GUFBGvza1MIdmsagFKBuv
	 Z9S552uZ+QQWlDwuYv8Kg1cnEiLHmDtQCQWJLw/3avtyPn6KwOcX7FO+V+LOVd8f+CW15
	 UVGYp0+WK1eybHhbphDIHT30JNkiU9hkRI+tUX6Ytc/dFmp2YxcONFrlDzcrZCu//8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797414829;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=EOe8gu7iOcwsuCmRbrUSuCTA0sIrkva34b1ZvqeEEVM=;
	b=EshFDQLTapTNIRdoY9m2V/fU+8feN60BiaPyTH+AIebPZrt+63V/4ZszAetmML0ULIjW
	 Dms8y2PmyVzYFgOy87/wu8IKwSEf5fOussWfBZxSMNPyurcXdVRRlWtFrgkp+kmxaDYVw
	 AEBrHj2Kf9zR11Sv75UtRbTBFSHfBZUHjWtmLIU25lETYAh+MdX32QZwYc7/zKH5JSLe7
	 a0dWi1ocQKGFFoFPnhPGf1y8ZYXNgeh8of9w853Hwer/v7vJCwHF1CcTFesgykqbaBCiG
	 ZFihZSGCd9RoCVfmj3CTGWgauOXrZXf91rPrUFGF293H6o4SWPkIn5eHJWu/t4qvOuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pt4F+jtx;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B240E606A690
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 09:53:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B240E606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pt4F+jtx
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bc37c1b6deso16818725e9.3
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 01:53:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797414827; x=1798019627; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=EOe8gu7iOcwsuCmRbrUSuCTA0sIrkva34b1ZvqeEEVM=;
        b=pt4F+jtxqNa8X0L/cyHQkKxY5I7Fn0U6qo54iwPw7UzBy7UqutL7TaH0UvtgrusqBN
         kTTtxqQrzUEHlnxYO74PBobDL0CeMvpUJ/DnywR2RN49xfyu9w/yBMIwyjYMxU7Ha0M3
         Lk12THcuygLvi+IKYg+BBVbQ5T9DlmA4xGP7pl9Xk02ASxadljTmVTyV83HWOD26b3Mc
         FvZohZD6HdK3FeE5H52ys9LqXQSiTAfHwhiE2TD+d8Xvh9x8GNCtd3PFvUQbUBzDa4CF
         goPNRtV3D7T1JIg8cFzRt1vY1tLqDg2a/4qL1SQvK8aeOG62mDCZ7fPv8zypFoSecmEc
         61ww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797414827; x=1798019627;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EOe8gu7iOcwsuCmRbrUSuCTA0sIrkva34b1ZvqeEEVM=;
        b=RNtWo+fMaGb5WTBK6vXnE+H8DAd4f6qiQuu141YRFd63t9wc8rcZsPpH/5eEZXqGfB
         FRF82FORK3Wxtaf5chyoZ8c7G3DUarluxvEyoCtnHA9OTIgaLcPHdfgckCzVREtuFjl3
         yEwi4QN+W3s9kpcUfri1zShhiw8lz18ZaOYJ28J4a2lssuf94xLjhH+akJhfhMPoJ2dp
         SeV7RiBu0m9h4GFOWm9EaRDul/JxyGKjoMh4cwdOK9QFUIthgxvcdax/0K/P/Bp7Y24j
         29dPYXq2tUFj4qyG+LByn4AIcJsxax31KM9a6kmamugi2Ve33CUs00sgXjNKwFhT24d4
         /REQ==
X-Forwarded-Encrypted: i=1; AL+hErEVRmLS3zsQ6q0UNw6Bej//ejD2GmSFkiB1ekYTm/w7vvMy/hAgEyVnretfWQCSV/mX0m8xvrxx6Q3C@vger.kernel.org
X-Gm-Message-State: AB4q+uECkWuDdMFhjVWYacE86OK3OBUGHI9ZCNVuhIIO/BSAgKSEwzSc
	nhVTmLg4s7lP0XhwaMOTKYOnsUjzZLQmNcJFVtd5BjX3P2LI9E0ChEVN
X-Gm-Gg: AZFdTZc76rQDBHNaXtWs8Ju5mWLl9VdEvTfSy41pb37K0gImoeFeTMP1aeNk76efOqN
	3AjSYUBn4vZVHJhPDMIpESHneKcbrZwZwSsyRnjydgf5POyEXO1jEkICfCdKyuTrEAxuRFb5Cu0
	xV5UPAkNoH24v80oW9b4o7pf9BU1mZKdNbltNl5sS7Ehs8PfFidKeAOO0I1WJ87r80s1GX+Ml4O
	z8wz+MOMDMO6QJgRJq2tPXkfVWfq+AuQb8aicn7NWa0Tb4n36/VUukCrxH/X8NO1Xg2qUZRebeT
	z9Lz4ikNxuGoLH5mGtlbP9tO54rweZG5i3jsJNogpE9qoES24/ge8oMEXsVZpJ6/psz+tu+y25K
	WdwQpppMllb+kJoqNFtO/CwSGKafz24hd5eSRFiukgOBEE2dVck3DrF5b10Vg2oOVykX6rtj2vH
	sMtgkzkPQpbSqnLfZbZn9gcHVndhdGokaZchyaN/kkRgRoLBrnv+vmBvNGTu2bSd+awJZNlXjrc
	4rj3WiqEV4883B6dIXy0hv+evWrlbGK+nViHgefz11Kr5d8SfAQ0L3s7njww+Bwu+cbW22tbPIw
	IBlnN2tiXo/m/KBv6WkRlLhF93B7jWhlCEzz796rfDXyIzGxOS2RFUjrw07TK3bKHb52CTkQ6hy
	o4vFYpFBau/3ZhIv2q6Y8
X-Received: by 2002:a05:600c:a00d:b0:4bd:8175:c4ea with SMTP id 5b1f17b1804b1-4bd92d06ba8mr35996665e9.7.1797414827152;
        Wed, 16 Dec 2026 01:53:47 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd93488252sm38005115e9.3.2026.12.16.01.53.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 01:53:46 -0800 (PST)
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
Subject: [PATCH 05/13] accel: rocket: Introduce per-SoC rocket_soc_data
Date: Wed, 16 Dec 2026 10:53:35 +0100
Message-Id: <20261216095343.2504526-6-midgy971@gmail.com>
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

