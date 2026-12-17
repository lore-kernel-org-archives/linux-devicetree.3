Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797466670;
	b=RU1+bYlfATwNtfnL40Z2Nh0odFYcQJV/XweMGg4cphcMtk+IVSwUY2bWaw/mHRy4M8zf
	 gIOQZ3Il2txICtIBmDDIv/suK6fLs4A7mibTh3qF8QEXlIeFSBUOMPdijlDFJXMbV5LI9
	 0NjqMokb6ZfgHOhMlYJNsLhDpEJNyjDE2f958x6XgPVIniDbBkUVE59nfmaZl/o4HVnm/
	 zGb7CAmKygK4yi/3URCmJHwsOZhL26wK0UjRyNjY0kTxxUn6OdXBvKbXguD0NgqYpWGSB
	 2Tt3R4OJcrNbYrrDSSiV8rWrRg7r6rvk9g45aNUUicRUbqED60vx9dUDQibzISZEw7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797466670;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ooaKmZCzf7sYLyD7IcAb+yyTzIQRxF7PQ0Cjfytzf8w=;
	b=yT2tsAayJ4n9ErJj6D888IyUU87kTjWq9PhmBPQl+o30L6P2KZLUwNE2IXcz2PZg9vw0
	 cQph2na0u8Tp0PDXXHsaHUhZ/qaakJpefFiFQznHGFN8k344VPVMj188pW2loPRsugt49
	 C446D4g6+XRRWYFcn9PQWwIsGT1Buo+nBg1Dzlbv2vm7Mu2GSV/LvRY2ysNb154Ke4pVH
	 L7VCcXv1TwJ6KylrvLQ6FhNKWlE1QqCdD4Qhc3NE/QGCNkeHrM/h9ugXKuofbg1/zwX7g
	 ON6fXSc/H/zpD8dp4jE2gjkmvWx6QhPk6zp0Ng4Cs+9l5O/RtnAICjMAdfjReH88vDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lW2j3rBd;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2846460A2627
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 00:17:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2846460A2627
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lW2j3rBd
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-498f5fa4f70so107895f8f.0
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 16:17:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797466668; x=1798071468; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ooaKmZCzf7sYLyD7IcAb+yyTzIQRxF7PQ0Cjfytzf8w=;
        b=lW2j3rBdJoGgfp5/8XlChjaeYD24IoKI7PgWbm2ISfQUrsCawM2ZkIGeTy0El/bT6l
         Hulw98wUMzlccYGxyYIC+8tko+GlgBdpC9YeyNbblLpJSFYj/ys1xfVrHkksqEyFjtuv
         4Wk0oSJR1/pMS6VIldHRKJcYNGTJPjgeS1tKqOIyGafB7dIFuUdLZxO4yaR38jITG9lB
         8tt1EiJGaYqPy/I+nA+nTkeEm0Q2+byfW6oTyyvnc4LAcRjYliDYeOn7useOo8bXR5Vq
         8Afwi9xt6oUkXXZxjGj6GCWGwrMabfKz0JSsYA7c6YDa9QBx9GXBTBcvDWlt712AhoBu
         xJMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797466668; x=1798071468;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ooaKmZCzf7sYLyD7IcAb+yyTzIQRxF7PQ0Cjfytzf8w=;
        b=rFCvzAlFwjR+QduoJvq5iz9Z1A3uaJaGTL7GhG8JjNPIEsuZFO950OOM+nrCkqgx18
         OIvcW7EFdJbVCMBto01nRKpp6kQZlBEfP9OgxNmrnCUqDG4mN6WTQrcgFdzMR7cSGIQy
         eZFfmDsAMegKNRemDy4XAuCca4nEWZG8cu4WRMGjLPh2wCa3J58mNswzNgvzoonl7e2X
         AAb0eQw6PDYLlLVjWB0U/yC1WJ+rVLll3EplUFBR1C3PMTcVrpotDUqyvgCtapfzZO9o
         4kIb6LSYK1AiVyfnzKkxy12Smj3sJIf67FFuSSkPMWlVQfDdgS8NYx//hbSvRzDMjmqs
         A0/w==
X-Forwarded-Encrypted: i=1; AL+hErGZJh0bVjgy8+tmMcC7WSF1EtGj0Dh+vkqClPDDdjkiCAS2M6xaVo866e/S/9uwouu10deoKYdT6aQC@vger.kernel.org
X-Gm-Message-State: AB4q+uFEAkxnDZdOs3Lo+BGRWyQDySgQ923wC35Kj2KaQVvWosMlbLDt
	BmEot8yUsTxFx2ha+JQVCZLVOg7FSOVqMEAZKEZqdBbI+HoFxx9WpOvv
X-Gm-Gg: AZFdTZdpvGNrsedCOeeyVJddTzXRMueXC/X7WbSNV0L334mSTfU97QUrRJNpS63/qmW
	ZqtC/rl4+W+UcM1jZ8mpPZaDWkTd3oeQPAzVlj3hbaw94omEjXTD3cqMvff9JqaNk6MOiTGzI6X
	N1DyhBDOV/E5zq8jOM0ErMM3Ulv5NNowrW45AqolgqyBpIeL8xufap4PASX0opb8SOJd+xJKbQt
	EhULJQqFSttq6GBYgVTrvvjZfMZdWVIghCD1CG3sPXuL3uie35YqDyYAqCpWDl6La7j3JSvUopb
	CytKtrgZ6TBetRJYc9k6xnI6nfNChpCnvgD6LqFFIaFiiPrkcNabw4qe9xBfGvgEvRsAopkrFK4
	Ns6ZBDWJM1bsO24Qbvu4KWpzEidpIfehaYTQf9LpSmrwbURYafUilPFzvv6k7tVcFMvDYjabavY
	J2tqU1doYj6wjGRqdh1RrNSG6OutI4MRiAj2SopzyX86h9nwsux0/Cp3+mL95fkdlqKGs+tqj7z
	05YRg+2thVK2Z/c9sV5ofqAyO5Su/weBRJGfxLKpwclORNqbCbJvZu/hR1PpwCl6OnoSpSxrZ7l
	QEmoxAVvwiAM5xE4XNjGMA9wJzb3xZwWYkpx95WYy1HNO6hrthpYbC/ptAf+tZ7Df78djJ9trSD
	/JFXX9vwM00W7j17wmcD7Lvnc
X-Received: by 2002:a05:6000:2f8a:b0:4ea:2b86:78a with SMTP id ffacd0b85a97d-4ec209bcde1mr215950f8f.56.1797466668380;
        Wed, 16 Dec 2026 16:17:48 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([2a01:e0a:104a:4d80:14c0:9448:1c38:77df])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89e530sm9327172f8f.10.2026.12.16.16.17.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 16:17:47 -0800 (PST)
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
Subject: [PATCH v8 11/13] accel: rocket: Keep GEM buffer pages below 4 GiB on 32-bit NPU SoCs
Date: Thu, 17 Dec 2026 01:17:33 +0100
Message-Id: <20261217001735.3242899-12-midgy971@gmail.com>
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

On RK3568 the NPU AXI master is 32-bit: physical addresses above 4 GiB
are truncated when the NPU fetches a buffer through the IOMMU, which
surfaces as DMA read errors and a wedged CNA on boards with more than
4 GiB of RAM. Constrain the shmem page allocation to low memory when
the SoC's dma_bits is 32.

Read dma_bits from the soc_data cached in the DRM device rather than
through the cores array.  The cores array is now drmm-allocated, so it
stays valid for as long as the DRM device (i.e. while any fd is open),
which also makes the reset-pending check in create_bo and the
postclose detach loop safe against unbind.

Without CONFIG_ZONE_DMA32, GFP_DMA32 maps to ZONE_NORMAL and pages can
land above 4 GiB, which drm_gem_get_pages() BUG_ONs on when faulting
them in; fall back to GFP_DMA when only ZONE_DMA exists, and fail with
-ENOMEM when the kernel has no low-memory zone at all.

Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 drivers/accel/rocket/rocket_device.c |  3 ++-
 drivers/accel/rocket/rocket_gem.c    | 32 ++++++++++++++++++++++++++++
 2 files changed, 34 insertions(+), 1 deletion(-)

diff --git a/drivers/accel/rocket/rocket_device.c b/drivers/accel/rocket/rocket_device.c
index 82e796ea3..1c7beef43 100644
--- a/drivers/accel/rocket/rocket_device.c
+++ b/drivers/accel/rocket/rocket_device.c
@@ -2,6 +2,7 @@
 /* Copyright 2024-2025 Tomeu Vizoso <tomeu@tomeuvizoso.net> */
 
 #include <drm/drm_drv.h>
+#include <drm/drm_managed.h>
 #include <linux/array_size.h>
 #include <linux/clk.h>
 #include <linux/dma-mapping.h>
@@ -28,7 +29,7 @@ struct rocket_device *rocket_device_init(struct platform_device *pdev,
 	rdev->soc_data = soc_data;
 	rdev->max_cores = soc_data->num_cores;
 
-	rdev->cores = devm_kzalloc_objs(dev, *rdev->cores, soc_data->num_cores);
+	rdev->cores = drmm_kzalloc(ddev, array_size(soc_data->num_cores, sizeof(*rdev->cores)), GFP_KERNEL);
 	if (!rdev->cores)
 		return ERR_PTR(-ENOMEM);
 
diff --git a/drivers/accel/rocket/rocket_gem.c b/drivers/accel/rocket/rocket_gem.c
index 5443e4c16..edd3c83ba 100644
--- a/drivers/accel/rocket/rocket_gem.c
+++ b/drivers/accel/rocket/rocket_gem.c
@@ -6,7 +6,9 @@
 #include <drm/drm_timeout.h>
 #include <drm/rocket_accel.h>
 #include <linux/dma-mapping.h>
+#include <linux/fs.h>
 #include <linux/iommu.h>
+#include <linux/pagemap.h>
 
 #include "rocket_drv.h"
 #include "rocket_gem.h"
@@ -78,6 +80,36 @@ int rocket_ioctl_create_bo(struct drm_device *dev, void *data, struct drm_file *
 	if (IS_ERR(shmem_obj))
 		return PTR_ERR(shmem_obj);
 
+	/*
+	 * On SoCs whose NPU AXI master is 32-bit (dma_bits <= 32), the
+	 * physical pages backing a GEM buffer must stay below 4 GiB:
+	 * the NPU fetches them through the IOMMU and truncates addresses
+	 * above 4 GiB.  Constrain the shmem allocation before the pages
+	 * are faulted in by drm_gem_shmem_get_pages_sgt() below.  Use the
+	 * soc_data cached in the DRM device (refcounted, alive while any
+	 * fd is open).  The cores array is drmm-allocated for the same reason,
+	 * so the reset-pending check below is also safe against unbind.
+	 * Without CONFIG_ZONE_DMA32, GFP_DMA32 maps to ZONE_NORMAL and pages
+	 * can land above 4 GiB, which drm_gem_get_pages() BUG_ONs on when
+	 * faulting them in; fall back to GFP_DMA when only ZONE_DMA exists,
+	 * and fail with -ENOMEM when there is no low-memory zone at all.
+	 */
+	if (to_rocket_device(dev)->soc_data->dma_bits <= 32) {
+		struct address_space *mapping = shmem_obj->base.filp->f_mapping;
+		gfp_t mask = mapping_gfp_mask(mapping);
+
+		if (IS_ENABLED(CONFIG_ZONE_DMA32))
+			mask = (mask & ~(__GFP_DMA | __GFP_DMA32 | __GFP_HIGHMEM)) | GFP_DMA32;
+		else if (IS_ENABLED(CONFIG_ZONE_DMA))
+			mask = (mask & ~(__GFP_DMA | __GFP_DMA32 | __GFP_HIGHMEM)) | GFP_DMA;
+		else {
+			drm_gem_shmem_object_free(&shmem_obj->base);
+			return -ENOMEM;
+		}
+
+		mapping_set_gfp_mask(mapping, mask);
+	}
+
 	gem_obj = &shmem_obj->base;
 	rkt_obj = to_rocket_bo(gem_obj);
 
-- 
2.39.5

