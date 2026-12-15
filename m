Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797331425;
	b=kpR7iSLrpraVsrUB2eIlHNiKeWkb6aX8GydcU11xG11q+c5lRy7L0wx+dgqttzTv+zIU
	 Xb5HzLCwvGe2SXd1n0IxUwc0w8P1LAKiEXgBNTGsbNhMJ2XhHHw51enjCqAEFvt5fiERJ
	 aoSvP+ZkKm7Go8rcLxlLBEGeFctZ4I8KDfU6Qu8HmN2ccW6kygTwGskRFVx7DtF+Nk7Mk
	 9gHbVMQ/JYRGrtyLMYbimS3+wWIyTxgetEEgDeJh5HyZ4Xl4FANhio4TGK+ferEl7zVzx
	 K+X7Til0mwyH1XOgwmrQFPgC3ABeyr5GPvJhFYJFZkDeFyBmGXjLCq8efSsGWGm39kw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797331425;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=urnfSyTQS6d3NPq6z9MAgRlfvpHqh2qxGmwa8edS3xo=;
	b=lFsRCXxhs0JLKaNBh3Vpjy8mHJelk0EP7TEYf709F/M+JQrE5+7xcGeYbTZA4RJO5dgQ
	 /YG5k3HuSDMaHnHCzXKzfi85gdVPTpaB90oPjvk/p6oekDOViRnvgNMpx5mgl4xe7pS92
	 bPKsL7TqQLrhZN2qGzCxn5DuxGQuoBwUZhk1E5q0q0ug4yAi25izGA/nF6Fv1+bwSf0HH
	 3/nddCtnsNSIggLI3JQ7iLC3lBXQEs2tDwbF4bGu+vyV3mVwZLrBfu/76IvVuyB2C2TKS
	 H+zF61X4xjga23ME/hwyX3YBinMIbeokDkx1xd5YF4cR6+Ju1RfzEw2Gi79HlSHD1EQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UiKn5EHr;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39FE860A262A
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 10:43:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39FE860A262A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UiKn5EHr
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4c84abcb7bdso369484f8f.1
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 02:43:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797331423; x=1797936223; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=urnfSyTQS6d3NPq6z9MAgRlfvpHqh2qxGmwa8edS3xo=;
        b=UiKn5EHrsjYRUwGpOEQb7FO8v2K8C0vz+dGpSWAWh0+zXkqs4nKN6BWhg4xR7URMoM
         y9/eeMgqMy8gkBnHdhxbp95UmHfmu5vvkKLnxQcQtgvaawz9Qb3p2T4lbizJUmh/S8nX
         lnFRevHGA3fU0qmbSpZM3JBlMwxKdIKYY8r7snPa76aFSchkwNQJbcRypiBKG7LPzpx7
         ANO+ZdOcutQyXLjRjP34GnLf0Uzld3SJt20OXWfeIgZYSNKKMdq9L1efPFwH4Q7qzcyZ
         DahTgv9Q9GJSDWG52T+OC5H4nSm7qKlQI1FOomLVOsOVMQAFY+DqByKyh/Z+t8EtyvKB
         higQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797331423; x=1797936223;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=urnfSyTQS6d3NPq6z9MAgRlfvpHqh2qxGmwa8edS3xo=;
        b=gTeqj1NdEn/xjc0igwnxwAX5184G0ixaAuWo3h96p39slE7LPGMElr9vGvxUL584nI
         /SfDM1ZjUwbFQp67+RLhVYxDAu5IjpQcA5L7e2Bd5IRtiQ0wg5Vq7sTvEikCxJZ1+xK/
         e0hbF5Ap3Wlcb3BxK4qnYmNkv+PvdHfAGYjuoOfi2YQUDTMZbPYmAFdgYctBGTXLfr20
         Idzgj+Np1jdOQVQAu0LjdTiQCwfDlDH3qll8eG/rgF0/JQ3khIRpnHkj3WL2PLfL3qI2
         GdR37NsDsgoHuRVEgNKysZrqJGic5WMZTZiXADsPZFfjl7jEKlRn5Jvm4GC/AmsaRrRB
         SFIQ==
X-Forwarded-Encrypted: i=1; AL+hErELRJqUCjJ89A6wxWrFS+9+xxGBsiYw+3J177cknL3/tlpmxTKBggQXPHhyI4IguEOkKzYd2awQcAvC@vger.kernel.org
X-Gm-Message-State: AB4q+uGicyGXsZsIJrXulEhUi9u4RyRFmZet4vwXW+0VhRduKCvFzHNJ
	EnDjphq4EaeKg+WghyqW1Lmrm+riBjABYoJZIosK9PiThDyoXl29F1sY
X-Gm-Gg: AZFdTZf93TCI2qzgeRMm8z2ZzuBp9ksXf9diOTfG+PcNrhtBEx9PR1I8L6Fy/tGjpGL
	ZfefO3O0T1YID09Pqow9qN13R2WkIpO5neTXMlXg2JgKDdhSe/wMtBtlrCpmaBPFs1pCn8AvSMd
	5ypHMOukcVmLq9SbfzkSxvUCIg513fcE6v+F7l/Kb/DV8F5WchvxmbDy8tMOa530VcTN/gM9McN
	IiklejlQ7gW7IAb9jsKEURCMQ28yKMbLSb6YtwQUuwptnl7XdZRVUW6OLCp37LulpH+IPRTKzAD
	iTI2Halnr468ThkDCTEqY4sko8n6swC/Y0Punpe9muNH5FVqclSdrcFI7IZ8N/Z3Zkt3JYEoN9g
	tDg5FEt3M1hnBBT++3Xe3tvTpkgnapq0pvGrY3Izp4A1dZ19vrm58OBgtEISTwsgB8fnBHL1s2L
	3oe1pwF2nQa7S9KEuAMAEdx5Wof3H2DYFWaHZ/FOpdTxYtBHwlvL17JkVSIDMqDJ7KpBLrww6q+
	uq4GO1Q3z4iqn4Y36e7qF4uyOJK/mK9FjJdKqURJyxhlSCasRQ7Rb9T1nuOXMEjS3vSVa7Y3aUX
	R9bq+aivf0UmNv/LIMB1Exr7JmlCBZTi4LgZ4iqOLEMWvgMbajS1QJMwJSjGA2pXIQaUyhSz+AY
	=
X-Received: by 2002:a05:6000:2c13:b0:4b7:7db4:2cd8 with SMTP id ffacd0b85a97d-4e5587fc6cbmr16360826f8f.35.1797331423520;
        Tue, 15 Dec 2026 02:43:43 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95e429b51sm2810436f8f.15.2026.12.15.02.43.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 02:43:43 -0800 (PST)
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
	Midgy BALON <midgy971@gmail.com>
Subject: [PATCH 13/15] accel: rocket: Keep GEM buffer pages below 4 GiB on 32-bit NPU SoCs
Date: Tue, 15 Dec 2026 11:43:30 +0100
Message-Id: <20261215104332.1959585-14-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261215104332.1959585-1-midgy971@gmail.com>
References: <20261215104332.1959585-1-midgy971@gmail.com>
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

Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 drivers/accel/rocket/rocket_gem.c | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/drivers/accel/rocket/rocket_gem.c b/drivers/accel/rocket/rocket_gem.c
index 8f802df3e..3a81ebf09 100644
--- a/drivers/accel/rocket/rocket_gem.c
+++ b/drivers/accel/rocket/rocket_gem.c
@@ -6,6 +6,8 @@
 #include <drm/drm_timeout.h>
 #include <drm/rocket_accel.h>
 #include <linux/dma-mapping.h>
+#include <linux/fs.h>
+#include <linux/pagemap.h>
 #include <linux/iommu.h>
 
 #include "rocket_drv.h"
@@ -72,6 +74,21 @@ int rocket_ioctl_create_bo(struct drm_device *dev, void *data, struct drm_file *
 	if (IS_ERR(shmem_obj))
 		return PTR_ERR(shmem_obj);
 
+	/*
+	 * On SoCs whose NPU AXI master is 32-bit (dma_bits <= 32), the
+	 * physical pages backing a GEM buffer must stay below 4 GiB:
+	 * the NPU fetches them through the IOMMU and truncates addresses
+	 * above 4 GiB.  Constrain the shmem allocation before the pages
+	 * are faulted in by drm_gem_shmem_get_pages_sgt() below.
+	 */
+	if (to_rocket_device(dev)->cores[0].soc_data->dma_bits <= 32) {
+		struct address_space *mapping = shmem_obj->base.filp->f_mapping;
+
+		mapping_set_gfp_mask(mapping,
+			(mapping_gfp_mask(mapping) &
+			 ~(__GFP_DMA | __GFP_DMA32 | __GFP_HIGHMEM)) | GFP_DMA32);
+	}
+
 	gem_obj = &shmem_obj->base;
 	rkt_obj = to_rocket_bo(gem_obj);
 
-- 
2.39.5

