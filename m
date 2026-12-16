Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797408717;
	b=Ej90++etGOvmaP/W2RFbRop2yfF//C4wUWTUvGIWGk7ne6qKigeNZ1lTzxykzFfX/lv3
	 xk/kjDis5GQAIHB62yONvMETh1tvOY7LsUv3fpmKXChsspQ2zn7fsd7Akea8IZetfQrZW
	 RDpocjgKwVERLbElXqXZlk583Ds5J+uy8i5CBwE1+CUBtrlOD9MRRznxcj2ozzJ0gguVW
	 7QkwDT24TqE6tjUYaaDUTG8cK2hDHJmazqQXUezPhcty4BEkq7LsC3wTL0YGmyuHTBPn3
	 6vsFIco/vYe7y5w/dq0tck1kPmOM+OTnD5PCZpwMOQQYqGi8hbvYS0MEeuvK9U5ISbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797408717;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=c4MVddnAUAOD2RcM98JX5zQGSOk/nkYDkKKAEQcCVRM=;
	b=zfynQB8OT0gCwmaebd6Lykgh/tKbkSeC6q7QvVuGEN4osHL9qE1WHO857Owv+9A2DTYk
	 WH8hLfbix82nmZIbQOa5Jn51l1YhwgMT5L8qAnka1NYL3FKS4m0Fdt6U9axwI6ozIRx2/
	 wjoKAfJvM2GT0dm7yaN5gAT7j/qc15d+sBzBdygLvWIs5DbAnh4ymPRGRBbT80uZP9q+V
	 vGdK5pRQRaQ/6xo3/yy1HW+9a2eaXSMv5C8xtXu5vbA18xEyULt+OQvAjJqTGvjUJG+YM
	 zRoxrO9HTKNwULHXFso9Mpwgvr2qfZIfozo0aBMHrYQh+17mnYIwyT7XdSnH7aoTPJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qXKT8f3e;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6248E60A382A
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 08:11:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6248E60A382A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qXKT8f3e
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bc36889656so11731585e9.0
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 00:11:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797408715; x=1798013515; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=c4MVddnAUAOD2RcM98JX5zQGSOk/nkYDkKKAEQcCVRM=;
        b=qXKT8f3eOwQwBSWq7UYuV51RsEklaQnr2Jeo8VZyYLg21eavnwlMFJfgZwo1cwazEk
         EJO6gCXAPt/kqFGY98c6DF9kGtqH3tbyWEFvHZ6KGqNQtkd1dX6SePMC/s2Ki+K8+jmW
         cQvw8ZLxFHAkLpP3QeNa2LDy6jjEPZVOFAFjt+ckrMaE4hCVqO20r7UIcg2591PbkjsJ
         BFmBRoycpaH4vHa2DSAXpSD9RO3IIu5A5zKt6iAqA8bst9zSu8EJcPQlUH2f8KbxRKLP
         ItY3PgVFs38w+IbNyzVfX7T3qSMIBP4iL6welWl9nFu+pfIZ9ceLZYSf9g582QDhtyES
         lWcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797408715; x=1798013515;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=c4MVddnAUAOD2RcM98JX5zQGSOk/nkYDkKKAEQcCVRM=;
        b=HEo2IyHRa9p+3TRgN2grYhhK26DXILIV7DHfyv9b+AXkjwDiID7MSaI6RMhQhNVwsp
         veJnwgOWMWS52witdRtBJ0rhGITGP2twaSU0XhCZHzfUNMqI3jLxpvW1G25U2DQcSkhu
         oOMjpTWhuKp2jL7bPXNvH2rAMG+ULrVDsQQfdnCnwH4VQLlujuc5NlHIcizmAPj3eSz1
         yOVjOHtJnoJTv7L4dLafTB+kBhr68PxK52LewCMxYOY9M/8y5A55nMF+UkOWtBLXsm+c
         +VMa9VHKgl66UTPN1zN+Go6rKSfwpD0MqI3BBrz2gAl0FkJBFqR8WW25KB3tQip27gk0
         3Xlw==
X-Forwarded-Encrypted: i=1; AL+hErH2aI5hzNYbzEwyhXUd1Rj19NgW9lNqRqt0psl1YwY1A7Dv6aw/WtvZUQNNtSIjl+zBOFK4ndxMUOsm@vger.kernel.org
X-Gm-Message-State: AB4q+uGaDCAsz7bp7TsCOj3UyYb9hzRDZcv57sC0jbDUZqbDD7/s3VD0
	35++jMUiZBqLwNVrHFPcXdCodGY/axO/2yuwauKelmpmwi90VSLL8bU6
X-Gm-Gg: AZFdTZebthCCv9REnOf0lYuTnhs8iyUNSvc03F0W8XUtOfwLoPJQUB0Y1mU/sgFxB05
	Yh6Yat5zuPbEcvI2vwmJju8jJVQhuvfUnsxmVFn9QuU6sOHACXfSP818dro91IU291hkDJsGoAc
	3PoJB1Y1QCM+BZf4B8nT0KuFXMgXcXLQJjj05hWomNX+xqSyUFCnUv+q3d2ov2BDriFBJslLAqJ
	CS+fwzdVE0bf6C/CI4EScl//poJeDDxe6E6oPZWgY/xJ/gnnsqhb77DTK2+2+3HoOEZMh/pa8on
	0C34i0Ln83r9H7XoawipULl5zE990hlOgUGzT4MQZ9bbz8wvgS0bRYzHa7u7pLClVQ2QQXAYsXB
	ActH6BiPKh+oJlntwfjWX861UtVcGQ8mljn0YrAC1niMrxOcnE7lbDyZLEkYEynQthqhVr7Izrw
	sDt7j1dNUYW+D2KcbDMFvwomXjDEXpGAo1bnmgwbdNhoOhpT4LnJLFQIBojtNtvjj6vJnsXshUV
	4Yee1bDAhQeVljNSoF0wY5K3xm0gMAKbsWUMi7Vq2SolevvqpdjJMsQsx5/Kalw23/I4VgWmS+N
	qC98a1l9ja5tDvhKAVSN8jX2HXIbEEuH4WX9eVK4ylTdsGj9wFf0bDoelHyn5peExStYUoO96uw
	BD3nqBn4d4gcZjLUdeVrg
X-Received: by 2002:a05:600c:524f:b0:4bd:95e5:da5b with SMTP id 5b1f17b1804b1-4bd95e5dcd4mr7885065e9.18.1797408714550;
        Wed, 16 Dec 2026 00:11:54 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c76csm3789773f8f.28.2026.12.16.00.11.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 00:11:54 -0800 (PST)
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
Subject: [PATCH 11/13] accel: rocket: Keep GEM buffer pages below 4 GiB on 32-bit NPU SoCs
Date: Wed, 16 Dec 2026 09:11:41 +0100
Message-Id: <20261216081143.2332759-13-midgy971@gmail.com>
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

On RK3568 the NPU AXI master is 32-bit: physical addresses above 4 GiB
are truncated when the NPU fetches a buffer through the IOMMU, which
surfaces as DMA read errors and a wedged CNA on boards with more than
4 GiB of RAM. Constrain the shmem page allocation to GFP_DMA32 when
the SoC's dma_bits is 32.

Read dma_bits from the soc_data cached in the DRM device rather than
through the devm-allocated cores array: the latter is freed on unbind,
and create_bo can still run on an open fd at that point (the driver
uses drm_dev_unregister(), not drm_dev_unplug()), which would be a
use-after-free.

Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 drivers/accel/rocket/rocket_gem.c | 23 +++++++++++++++++++++++
 1 file changed, 23 insertions(+)

diff --git a/drivers/accel/rocket/rocket_gem.c b/drivers/accel/rocket/rocket_gem.c
index 8f802df3e..5debe6755 100644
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
@@ -72,6 +74,27 @@ int rocket_ioctl_create_bo(struct drm_device *dev, void *data, struct drm_file *
 	if (IS_ERR(shmem_obj))
 		return PTR_ERR(shmem_obj);
 
+	/*
+	 * On SoCs whose NPU AXI master is 32-bit (dma_bits <= 32), the
+	 * physical pages backing a GEM buffer must stay below 4 GiB:
+	 * the NPU fetches them through the IOMMU and truncates addresses
+	 * above 4 GiB.  Constrain the shmem allocation before the pages
+	 * are faulted in by drm_gem_shmem_get_pages_sgt() below.  Use the
+	 * soc_data cached in the DRM device (refcounted, alive while any
+	 * fd is open) rather than the devm-allocated cores array, which is
+	 * freed on unbind.  Note that on kernels without ZONE_DMA32 the
+	 * GFP_DMA32 flag is dropped by the page allocator; arm64 always
+	 * provides ZONE_DMA32, so this is safe there.
+	 */
+	if (to_rocket_device(dev)->soc_data->dma_bits <= 32) {
+		struct address_space *mapping = shmem_obj->base.filp->f_mapping;
+
+		gfp_t mask = mapping_gfp_mask(mapping);
+
+		mask = (mask & ~(__GFP_DMA | __GFP_DMA32 | __GFP_HIGHMEM)) | GFP_DMA32;
+		mapping_set_gfp_mask(mapping, mask);
+	}
+
 	gem_obj = &shmem_obj->base;
 	rkt_obj = to_rocket_bo(gem_obj);
 
-- 
2.39.5

