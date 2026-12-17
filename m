Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797466663;
	b=sT/trSSu0kRm1zuuWVtAUjoN/KaOwyqmDxHHfRo+482ioe2VeAyxHTrAgekmypA79EDI
	 X+tS6z7aGUIoAf0pvjLDHFFns4Bu46GPi44ldMW9YQu3B8fn2AGp1BOpkrAbdTZ+Jw2iu
	 m7NrqUC1uJuXAXHB/VoClRG6aAuqJ8+eVizR/eNuG5OdZorTWpygj8Kejv9JDD1EEgdOO
	 e0yBiKoumy80INRPx1HISgtRauCIWziOnDGIlTGtJiXh1V80snifTOSMFX3197QyQgHQl
	 JaiOxjXo4iycxQFJrwgL6Z8IidPlWEWmx//ab0jWEAzyzfxRMpXpq+oG73LQNC1A/CQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797466663;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=EOe8gu7iOcwsuCmRbrUSuCTA0sIrkva34b1ZvqeEEVM=;
	b=IxXX2/vuQtQQhcue5l0Q6FzUx5d6CaSI2ceXXRQ0S/MqtzAc5kC5gSVFVVJ0bIpFBiEi
	 U9sF8sX+f+OjtDViohYCtZPVv2KZXFllW+rz+ukqovH+07KuUMsP9efzuXzs7NN7qhlSj
	 bN/oWs2pAmTYqh7Lpx0CF8E1jIJbmM0uvVPClGYttXAo7zUUknHQ/v2gbaOQFgSJwUTHD
	 5WZ16P1X5jjcpkFBDsXEtDIA0SvRyZ4bCifYZA8vuLgS0tGW7nt3klG7jxmLTRR0H9JQ5
	 rfaawNQxEhiL3idYbazON4jHvoVuSpoUdKB46dgsDtZWkh9xEsLkH8ZMp+ZrWoJmO3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MOHVsQGr;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55448606A69A
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 00:17:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55448606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MOHVsQGr
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4a32576da88so61725f8f.3
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 16:17:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797466662; x=1798071462; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EOe8gu7iOcwsuCmRbrUSuCTA0sIrkva34b1ZvqeEEVM=;
        b=MOHVsQGr6sQcSQ1tNDqyxGU7mG0skhw85OPdpNMvWTcluOVjTnC5dOJfbai3WGVE1L
         hrWcfVJJ7zhCfsZM/JnimfDJRLo1fVQxEhU4kTGJUqhw7GOXA+bGA5uB5KJc0tiM6VIT
         8X4V5PWm+T5ILyhy4MeJ0c1Ze1UVapAJHKy5vcJQiv2Nr2TNIsFD0RdjLCDznRfZPTrV
         Mu70Ee2YagozNHjWdizSc4A+CA0pfyvi2/GTd3N5JDDlw/jZKyslUP7RE3VLFth+LaH2
         MYeYdV4uKzL/P3NATEtikim9J41LifMrMzqaMLOlM2+simuMRGgGoaHsCjjNmmS1QTpf
         iseQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797466662; x=1798071462;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=EOe8gu7iOcwsuCmRbrUSuCTA0sIrkva34b1ZvqeEEVM=;
        b=maVOaPuNCujVBy/1XzDU74K7S8d22vDJ5A9QlvzjO/MseNFmQsiChfgSl6k4wl8nGp
         kQym7KLrPM3IOw6WmehDprw9/wa/QAY2qsxJVsFnkJkPGhUH/H/llgxV9IgnxkJ1URl1
         PsagPVw28JmWNnK96vxMJargskJJ6FJRpLn8hJnYRMalzg+FlxgtcK0uRcTLuu7e36nu
         sXckvuhFdFmOjXdBGwNAdcw0KOKUhJdOMs1qQ4Nrck5l/OWsZ2iI7M6gRL6j1Uhb/4ML
         j7x7BCwIbXHTqybtgPO4sEf4QO8yr5vtKcILB4BfYsEW5Dqdic6k/Y4iq60Z0Wyhuoow
         hZkA==
X-Forwarded-Encrypted: i=1; AL+hErFCtJlojg365s/YBuvKPxGLGG4OYCi9yTlUiXDo7WGcqSZ6vCoxNezBpPsLzt0dv+9SS6FCa4brLLZB@vger.kernel.org
X-Gm-Message-State: AB4q+uEM01L7Hya1hjDh3WOU0bG1P6j7ZPY91NFKE8iHdk9pqtD6Qo4n
	qZ12xu2TjTmGTctERLfSwnyR/vdH034sLxxFtmSlTdLJ5A3Ul01hsVHS
X-Gm-Gg: AZFdTZdAt+b1qwzjnz8VyhoZSt7tYJVKojR3sOB6SnLL5/Bi7eMOluZO9rumD/gY4vQ
	X55lgnzQ18fU5E69apW2M9zm6z2h4Xd6rm9DXtSmLttuqF1eHVL0sRbAgSD4po8w30bpIvfifpa
	EtgsgPIXH50aAcWSS9ym1bcBb1WAqpQv4jvDjzrTJu5y5UBDey7uhbDmvDc2qVDycJGDGvx459L
	fGPOwFQEWU5oR6MVO/ZcDQmuOALyAeXQfTbeBX/1XRyELYvaw15MJMJYB2Wdflv8jkXE0OnaUTY
	ouHlrJsXNLyx8m2tHhxv+GVFDob9lBAf/GT0AuwLbCZDDysHXlxk0qfNN00E4A8dJLOC7CU/YDW
	7IoU9In5HDS8/k/1TdpslV5W/46xCnablhHvJ3+0b0Rv0opIyZ0YDcB0LEwtmgF2BVZqJxZLG88
	0eBwDmSR9EWH2ilQBIWSQBELxv++JaaMZO+/LAmiDJO3SkcK5hYcffEWghaGHHFiseewgSz7JVe
	Ei0849AEjAEozyqSJmAfg2o+ixuRBLXvlplUV1TbLkZAGOTk6oK57YsJflUlZqYulcVtjrsUhOQ
	dU/xGP0djm5ES/4zsMFHuIPQtr+BLinH1QwKHP2C8S9VWIqIz7nnZwZaCvyOdVtIi8NOaSHxwPA
	VSRuOFCMomb+aliBN9OhP+Fh3
X-Received: by 2002:a5d:5d82:0:b0:4e7:365e:2819 with SMTP id ffacd0b85a97d-4ec1cfe4e69mr239146f8f.26.1797466661775;
        Wed, 16 Dec 2026 16:17:41 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([2a01:e0a:104a:4d80:14c0:9448:1c38:77df])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89e530sm9327172f8f.10.2026.12.16.16.17.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 16:17:41 -0800 (PST)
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
Subject: [PATCH v8 05/13] accel: rocket: Introduce per-SoC rocket_soc_data
Date: Thu, 17 Dec 2026 01:17:27 +0100
Message-Id: <20261217001735.3242899-6-midgy971@gmail.com>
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

