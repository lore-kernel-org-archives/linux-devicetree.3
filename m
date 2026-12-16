Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797414833;
	b=zYVY4orAq93673y8LaVWecr/qRQOtdp7swvg8fvtF66AECwXmbIqJp9Gn+ACaBqz2E2A
	 sV25t7ZFFRyog/YR4jSN4qvfpgKF9mwXFE7WNl6jd7HT5xAdrFptlrgV7rDlJMJwFKbPB
	 0RGw7Wv5zUHu4lZWFjZhNjrxbFbEAaZC85Z2+zQ2d7kZo4z1XHjoXgFdhsUEFrfvJNLKq
	 g5exFUakIvG4qj8LQwDLzpXxV1wRc/3kxRvj9Bmot7UUjLh/toB1q1TQGHaZA2fQFoQxv
	 b4KIfnFs//16uTdMPUl0AAHuTJht2o91alXukIyHiIYQIqCYFN9NOJBXvIUQnbIcWLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797414833;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=udRpzQlhpLNUJDq16NBl2IIiMBJznePpWHmLomm9V8Q=;
	b=Rxx6EBwqcG14Dm3amFUE16x+VKw9C8+CNyVM/M7AxxdazHMBRHh2VEb9+KIcPyZvG3qH
	 X2axMaKPEKoyRWSlelkUAUeLpT1/fh6p7BHoHXkJWW42zge00AMVEoAzfX6BNUJwWve9e
	 tedgtyMdzTi8ujDx2aDmMu+TY9wdDREyZJqm3muVqlNwSMUfPXTBcWqV0AtafUwkkzwxY
	 q9FUlIM/1bFcmmR3FtUd7iCngc8p0RDu5b6l372p4/HvzJaNtHagxSyRA1vXJ/DCBjMsB
	 CuCOa6WmBUuPEKUA6Yv/GLc5x2Zbd7k2fZYiYGPZ7c+0pXDkByLgrum+tH5va1WXMZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=efdqW25D;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52A9E60A2621
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 09:53:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52A9E60A2621
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=efdqW25D
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bd8d604435so12780975e9.3
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 01:53:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797414832; x=1798019632; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=udRpzQlhpLNUJDq16NBl2IIiMBJznePpWHmLomm9V8Q=;
        b=efdqW25DgdATpFUvH33Y4OXhKxI71jnntfT7Mb1xYZ2a99d+gwnXj0AxUQ0Kai5vBP
         dtANPXQzkXFfHYizy2GI552vtsS/qnRgzgvT48mrZCBlWY9h2fJMQyKtRjRkyGqIjvE0
         W8J2YHBM3cp4Ta+RaobjGO5FlSx9fwdKlTk+HUFtB5e1EeS+DFlWVju7XQDzVLK7oUbU
         WU4tps0jg+RnpFrHJmk6uIQipcHnRyG5Qh+YhMMizCEW5K88WR34jTHk5JwA4IJjmNyS
         FoEA3nw/Y0SKmbEJdr3Pwi9Tf97Pgma6UyfOp9/+20zQB66qWkFVULGiDwSSKK60AW55
         nfGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797414832; x=1798019632;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=udRpzQlhpLNUJDq16NBl2IIiMBJznePpWHmLomm9V8Q=;
        b=nkzzEY/5qbPo6Xh0rIPK1yS9sdQG9/zwBhSTCHlKdJdiGwyr1adYszPIusjvGwxNkO
         IwdAgv/BWWVrJ5BOQcPk+Q4V+5OlhNpxI14tGUSV+qnu6AYYBb2Cg5MX81LM2Akt97qI
         q7uWByaKk9UEF9HIChhYTsmXjFaeyI+6YE6bejuL7RMWRb84vBlE665zrL/Hib8LVVUT
         yRUkWRk2/5J1KmE/C951YiHcP77Ogm2dVZaJoWl6RY2VSM8CMkRfuALR5cYnwfdCqAKv
         It4wZSdlq3ayeeWhizNiriOXlmcjyWB9oHznPYZJE6rGllc7Zm8lkZ/3jSXw0H0vwucg
         pP0g==
X-Forwarded-Encrypted: i=1; AL+hErHuJXIfphOqIrNsXffTKyVZQuGNcfch5ZNakOb0uiG+4EF2upB/jNQKF9OkASfTZnJUikgzeKYP4Uux@vger.kernel.org
X-Gm-Message-State: AB4q+uFab8v2rLJe8Fb9DaS3npdUKNaCG64ZEoIUPYlTsDoNdQFYhgu+
	ZhBX7gKZzLGEEpeNjdrCdIqqBWqN3JIpYXEleeA3CH1G9pWQsmqsyRnq
X-Gm-Gg: AZFdTZfPq9p4jKQN/q5IsXDXdYVTszXXeoY6uMTR9VQAm8GAa2GoDSze4RIX/c02bA/
	+TsGPvunPiwI6QAh82iJoOPpZe/5d/5z1fk+tfmY+CJGS1RNeir3O/PsiZFfUmEz8x5FmEkZba+
	f3gtEGye5Ky58A/yZ71qolk2hiw05mJq0V8JapXTJMnYjJ11i7keR0pK14FFStjlTzxVQ8MZZvk
	s69SD2oN+8UU1esFUZaebXKxVLvdTNk94CkRvTf+a2NMkbjjOyh6xZhsktWu6A8cDKc/4jSIrjV
	Gy4uuCALE72gZBpxJk9Q6FIK/NfKGZDO2D3J5jf9FdCY9u189AQzm9kSu8SVhd4ZpVy1Iq71AXb
	h/Xbtc51z4XW1lA97ILt48B0yz/ATHyVaWe3kZB8DjJMYFJUSV+WHTlDtQVTzIpBXbgcfZ2ngbI
	s1UteGs4ve13NEITTO+wuIaTSZSly8kVNAYAqGI9eV65GFh4kkUsrvcGg7uUxYwuxYbUkZT3pQT
	NUlek3Z/f6/04mdjkdjvgld8AWy1gL6rOWWJDNLGNEB49ooGBO748Mki5NS6AFNrx7RdJuIqNhs
	BoOpYv0byKm4XRlDdKnXTJwGajNZybmJUaIZBge5D516otSyUV8P2hn1UpggRjX3/SBxCbuz0NZ
	v67TrNSbDbhsaQa6EyoqZ
X-Received: by 2002:a05:600c:83c9:b0:4bd:8348:62b2 with SMTP id 5b1f17b1804b1-4bd936c9588mr32112925e9.29.1797414831492;
        Wed, 16 Dec 2026 01:53:51 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd93488252sm38005115e9.3.2026.12.16.01.53.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 01:53:51 -0800 (PST)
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
Subject: [PATCH 11/13] accel: rocket: Keep GEM buffer pages below 4 GiB on 32-bit NPU SoCs
Date: Wed, 16 Dec 2026 10:53:41 +0100
Message-Id: <20261216095343.2504526-12-midgy971@gmail.com>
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

On RK3568 the NPU AXI master is 32-bit: physical addresses above 4 GiB
are truncated when the NPU fetches a buffer through the IOMMU, which
surfaces as DMA read errors and a wedged CNA on boards with more than
4 GiB of RAM. Constrain the shmem page allocation to low memory when
the SoC's dma_bits is 32.

Read dma_bits from the soc_data cached in the DRM device rather than
through the devm-allocated cores array: the latter is freed on unbind,
and create_bo can still run on an open fd at that point (the driver
uses drm_dev_unregister(), not drm_dev_unplug()), which would be a
use-after-free.

GFP_DMA32 requires CONFIG_ZONE_DMA32; without it the page allocator
BUG_ONs, so fall back to GFP_DMA when only ZONE_DMA exists, and fail
the ioctl with -ENOMEM when the kernel has no low-memory zone at all.

Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 drivers/accel/rocket/rocket_gem.c | 31 +++++++++++++++++++++++++++++++
 1 file changed, 31 insertions(+)

diff --git a/drivers/accel/rocket/rocket_gem.c b/drivers/accel/rocket/rocket_gem.c
index 7ce991771..09361f17d 100644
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
@@ -74,6 +76,35 @@ int rocket_ioctl_create_bo(struct drm_device *dev, void *data, struct drm_file *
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
+	 * freed on unbind.  GFP_DMA32 requires CONFIG_ZONE_DMA32 (the
+	 * allocator BUG_ONs otherwise): fall back to GFP_DMA when only
+	 * ZONE_DMA exists, and fail with -ENOMEM when there is no
+	 * low-memory zone at all.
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

