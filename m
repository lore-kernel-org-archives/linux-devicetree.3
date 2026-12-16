Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797408711;
	b=syFXhSggLAzcfcKPeB6nu5uRPrMgssr+KFETlB9d4mK/83azUeIOC0SWfZeRBYsgD0oE
	 J8muMg6ic+rKlx5MFn4FSygF0jTPGs6PJPb4zeIIEg1gaiVqPEKeDsxWsqOc8/Ii7HrOx
	 ldPu4VqyhhLDd5o9Uuwv3aboK9Y8PLZ4j1+cIz07ZzRHCvezQK/1ZbP9eYwBUBhcc06h9
	 QJR21XfrwDFKYQCg844t2XKORuDsmzvobWJxzOXZOLeNvyrpDII+0BZsqaPCH7qFeYvqR
	 iMlqWlkWEHgCZAr/+okzTCS4WH1vfkofbP11RDGgC0eVeX0dARZljV3WLXuYkVhA1dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797408711;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=LZHPq4msvvMQcXeWuSf8jiT4EycUSgoRdoeTiM7Cs40=;
	b=EDTAGHl2zBNSzWNCzh282I+Ygf6wHdD972JXuNDHHeoCnfuwEzdBP22ssPz8Lc2G08zm
	 9Sia4wgPNJyo9unEn0F4BYPxyKhFawTvr8YY1xHMH5cj59Tt8G4TO65CviTGsGptBDQTe
	 dMjn8w152LUrquiRdhgrp5ipu3bDNzgv4P3txsLpn40nobkc3Azw1OO6ypGK5WKZrtEAz
	 EgCgKLit0q4kuxDWhCz3ljCQztK76kpgw0EyzIR/rVv8EAXsQWdhfGvsvvp2KMrUBYu5K
	 0Q2oP/SZf5f240eJUPA/cmyTK3RNuNSDiT7fm+5SAA3/Fjzj3wpIiV+NCMEFjvDPw3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KWMMIDzd;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36CBD606A326
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 08:11:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36CBD606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KWMMIDzd
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4eb2bb4c578so15389f8f.0
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 00:11:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797408709; x=1798013509; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LZHPq4msvvMQcXeWuSf8jiT4EycUSgoRdoeTiM7Cs40=;
        b=KWMMIDzdUoWhvnSqE1qsuDuvbDdPPcPGQ/fadiNIQ4o2EumBq6Xc7Zaw9DJAroCqZn
         IcODYONtVNS0qw3pQBHHPR2I/Bg//zo7AnppqjSqN6KVYo4WW72ZE5zC2S3QDcCKeCXh
         S1E7J6EeJFkmzdE0Y4JN08tPpfvzgq1/0dWNCAOB+mL49aYn+g48sp5EgpP2UOuHemDq
         282vf/8FC8ypnwX9mKanhTbo7s+1QLyrBJSDfVtAZIdeZPNkpX/3azgZ7fcMgr86JWSF
         H6MTGVzGs76nkSfLuxJFGr7MUampoerJG+05NK2CPKf9oZAmWGkQv5cUba1kdWzGb71x
         hWGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797408709; x=1798013509;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LZHPq4msvvMQcXeWuSf8jiT4EycUSgoRdoeTiM7Cs40=;
        b=efMssJ6S+Sp6jpim3P0tYiWiaNxC5V2s4RCUrm/WqszGzk78lpSICdVtcfxVGDmpTU
         R4XaBuLj1Z1p0SEYifFUzmJAfcOvJpYt1rIDFqEauvvaaRngDWFnaQ6Wz68eNJGr6neE
         Q1gUWHL0YwV3mqBudqB1O6haFG11mb8lWYw47BK5ArCpBIHC8PfuCUa9UkSDfkEeZMOv
         t7eQMPfvvTj57VDKFZuWJQDxZsRkgcoLd/wVHyyIN06y2eaOrBgden0QqXTvTo/OPMzL
         ZiMT6UkdDfmxjcLjrPs67joR/zzCRLkPUEbp6uWpwwqtC/We4GnR0mWzGDoZr5x2OARG
         AZqA==
X-Forwarded-Encrypted: i=1; AL+hErHFqvnJSgKLixOsbDLgU/JbUiIvXGnz4OPA/YISRzPdq7foSC0uhJM+jmhS6znUSXhqXb5jP82hFuRy@vger.kernel.org
X-Gm-Message-State: AB4q+uFhxYjfosCuPNvp2yBRgFcDas8U4PHX4TB4u4GtPVQrh8d5cPHi
	/KUFLc4PRQYantQW5EMnmO3wDre/4dM3aEww3O1fID0XA/+LS1X2fJFr
X-Gm-Gg: AZFdTZeOFrPmyK0iVdPMpbMl6wZZwFsBXPCjzLhc0hbFH7Eu/hkbuR5S6G5z+kFEeTH
	nM/MfvcoyzxveXvIX//VT141Rg9ApFxDo/QdqDifP0HO1OoeWMrFLWtdie5QcWjHCIsGzsEzYIi
	ARMsNBQzc5bmaWL4sK4Y5fNHQN51XNBcg3JvujBcBkIrrnjFRSX1bnG0fOt7VG+Td0/qXrQHZ/E
	NDP0MA6A69YMj9Hqo3Jekc5WMlIVQhdxSUtFXWEydXc6E+44P0MlR1BiKJtgc+s6zvbNfyPEmPd
	wqN8ZuoyyYxY7G6hcP6krsIPJYsEpHZkviP/sXM7/fEANScjIK7q1Xfx/3HpZln68zpWfjTBwTU
	18KpMS1ZPljFSwzpgmKKk3qLg9E3rtcVtGiJcOVJI5F1r3ohKvz1nQ0PAlLLbriNSu3AtCdHpTR
	vtf9dzArp6PC+crKaO4VGjJwt57kxT1/AuxIvjuV5ldEb/tOQ/XOWTgrNDfzl1aU5GInlq2k9VY
	ffdzlxuOUMdeuBqvMBBn8MqmbhZXJfP3gF93/OKjnnK/jtzss480aI6UVTt4TRhsMto4B7rBvqf
	FpG3XqT1JWVl4oWPe2ACNumixmGbPSCza6Yzo0HycifS0mpHrHJ79qRYwxwENqEyH43zPSwsj8D
	eQ/1L/W6bX3++XHpjWfsxpIPTGVOpHnlodkt7z2ao0A==
X-Received: by 2002:a05:6000:2011:b0:4b7:66fb:b15d with SMTP id ffacd0b85a97d-4ea7f47eeb5mr2540509f8f.11.1797408709441;
        Wed, 16 Dec 2026 00:11:49 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c76csm3789773f8f.28.2026.12.16.00.11.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 00:11:48 -0800 (PST)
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
Subject: [PATCH 05/13] accel: rocket: Introduce per-SoC rocket_soc_data
Date: Wed, 16 Dec 2026 09:11:35 +0100
Message-Id: <20261216081143.2332759-7-midgy971@gmail.com>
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

