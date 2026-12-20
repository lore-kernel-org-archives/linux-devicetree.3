Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797808402;
	b=PsrnYtaWFHfcBZ/qCPskWmslxparly0VNGoj0k/z6f+Cprs7f/bcoh6VwT6PRa4yC/Bt
	 8yeXWJrCw6L/4CscS/CFlZJVYNFu52PHWegB9FgzybKMFSdlKy0fazCmv944g29GiT8OZ
	 2ChOofP/glqMLU9K9EWY3Yvw8MkV6JOR5O7b6Tb/373DZ+0wfR71ra0Si8Y/15A7yrtps
	 6fKEazhndYzNPlhkNQCaUwQtAQxqGX2MmeVejzvcBVFMPL2+OWwBSton2xYzYkJ8vkpqc
	 tHtmmYw4WaEL2f5b/DUlYKzYCdswK6qWy2S6fuiHQMGCDISjXNgrFzt8LBdANceBEww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797808402;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=A3LmPkauIlL/xbvu2wRrAzJfXmf94vjphxhpkNOSeYw=;
	b=Xj+0MxYGz9FRCVfXS0aVoI6AYFE3ArEvskTaedyNHs/kDfDF3DlIT9kqnLsBEK2ewU5R
	 UJIOvMz7630TX9VuBGxYSEyplNzT++JbGgFOFtfeX/kZWMsv3BDZXyw3Wwh2Fy6OLwLC3
	 JiiM9pyqzAsAbHGzA7MWVTIWfPSSZ7aw+81jUL9XLTYoIDsPDOGuk7odMsMB/wiTfUqDR
	 A5FnqoDvyTSi6Eu/uSiENdR+p3alDQfVjyJtCmTFlr9GAJTmmO8nxNfeTEpOIdMB2lzEl
	 drhfICeEGfrwyGXpsxafM6SHgqhY+jY3OuOCn87BvYwsg+yDlrgdgecqBTv9ivDMBMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hHao3uPa;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7858F606A6AC
	for <devicetree@vger.kernel.org>; Sun, 20 Dec 2026 23:13:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7858F606A6AC
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hHao3uPa
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4ec69f21c42so2559557f8f.2
        for <devicetree@vger.kernel.org>; Sun, 20 Dec 2026 15:13:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797808400; x=1798413200; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=A3LmPkauIlL/xbvu2wRrAzJfXmf94vjphxhpkNOSeYw=;
        b=hHao3uPa/eiirj0naSOxtoXFRIG98I7I9ak8cNN4iCrqWmPmGa+x2x3hA0gLPHdXp9
         UqSufuQnhl8GY5SjCTj4EtHg07/+KR1HCaVpSQA7JG5a39vAvYsN0vzxzGuzBPxAhH7g
         QVMvVwPI71rGmbnTe7/AlwW9N09z47e0Gm48VFpvcCf7/h5FpWz2w3i07BbHrsOW3a+B
         clpADfHzs3KkPzfVuZ2DtrF+McBJ/N1Qp9H8swCfAjTfm4LQwae/JBN2Ho0vYkUvealu
         LH8Bf/VFbTHo3CPnjKhf079DnoIG9QLYwGiQ0Awz2E5eWjW/vR5C+1+qz76qf1NZUStm
         AgjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797808400; x=1798413200;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=A3LmPkauIlL/xbvu2wRrAzJfXmf94vjphxhpkNOSeYw=;
        b=J5SJVf+cVMZoq8HN8tNicbzcNyAQuKqDZcJ2eGSpaqU25iVRMErmQBqXsILCgxjVPb
         rG0cdyScTwTahzixSyK2NQ4FpttqPiuvnXE3WX0d6JbtVNxBfpzN825QrOAlgdG1C6vc
         SeGN6Bo3VisrmL+PfwWQK8wRQsFjUe19kjLCKBIm4oa1peTv8J//GJgjNRKz2ajbhSHs
         VwNvytaIvh+5N9WPlTiVmoSS/tmyYHQT0Ew50m3DcBU3v9yF3q0XJYEHqx5gFTy6cpYd
         FlCJhTZiVI8wInSIDNhQMfZPs4m+kbMDSFTGGeJ2iaW7qXpUrZbRcGzzhNWOMTmxBqAR
         ZtDA==
X-Forwarded-Encrypted: i=1; AL+hErGEcXGKNZMSfAbb50VQ87ABi3ReOVeMlurtMxSV1IgOumdyVyG5tjiW/LLzHdVv8et9y0KXSwD3zt30@vger.kernel.org
X-Gm-Message-State: AB4q+uEe/LhV8WeyOFP/JzsC6O/HEyWp1I3r9BDLtUwyQcvJgS0okgJC
	8tspaQ2x6pmMjSAonynltMUTlRV2ONl3JjCXijswQNm6m0UjMJfWoZq7
X-Gm-Gg: AZFdTZd7BiD22fqHTxdloH9bzriidJ7b/28oH8H/+eP11CpLsfGJrQ/JZx6RnW9P0XW
	EKbbUNNOeiYxnG+hqZMXFpTR/9+GfWU7ZemADGWI1JCD1vogFruJCxpRRXaxskKbfubJoAGn4Dy
	zstL2VLA+a7T6BOutVHz37MUJ5xZRD/f3eEnL1GfL3z94t7EBUZKILM/O11VQuQfWi3oYx0WBfC
	PoaawOUXvQnvTH08wrANBHx39qjLdvh/YFyOBwwWIuhrY1Fxb5lMh6cUExzKDM/qwJdqtxy5Zg0
	KhL47hrHe45XhQGi9VGqZi12jSX7pSlir3wJDk3mJ6Wh1G2Si3TNSAM+NUmvyF1lFqY3C+GTFVu
	EB8chqSP7bU8uaPmYHLgyxNz+8OwPNAuEJUjWcKNC7uH4K8LuIUaoSS9yrwWyU3JtT0YKD0Tue8
	7Yc+DdU+bH9QuJgracPWqETJ7UByxkYyGPH3jKpyeOuOoud5tapINc+4ZkrC/Ie1iTgFNDnpxmP
	3gv5CpGnYH/igFsN/EX05i9474Gwj3ZdBwT7s4S0UvICjGTBwBS4m3aJjDVSW+jbGa+ABkN/oC8
	JpdhpKXn6ukmotZ08TYuxEsfz64UnRlID5y74fPtSVpdzlx1sZLw/MjEAx2F4EVoNd/SXJnFfoP
	0hTFJ8KCSwJHsGdM6Xm1HgF7NioXGPua+5nXXY/OzBB5JgA==
X-Received: by 2002:a05:6000:988:b0:4ef:ecf4:f6c1 with SMTP id ffacd0b85a97d-4efecf50034mr147322f8f.43.1797808399746;
        Sun, 20 Dec 2026 15:13:19 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([2a01:e0a:104a:4d80:14c0:9448:1c38:77df])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee238c2f9sm13629084f8f.57.2026.12.20.15.13.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 15:13:19 -0800 (PST)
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
Subject: [PATCH v9 11/13] accel: rocket: Keep GEM buffer pages below 4 GiB on 32-bit NPU SoCs
Date: Mon, 21 Dec 2026 00:13:06 +0100
Message-Id: <20261220231308.40951-12-midgy971@gmail.com>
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
 drivers/accel/rocket/rocket_drv.c    | 14 +++++++----
 drivers/accel/rocket/rocket_gem.c    | 37 +++++++++++++++++++++++++++-
 3 files changed, 47 insertions(+), 7 deletions(-)

diff --git a/drivers/accel/rocket/rocket_device.c b/drivers/accel/rocket/rocket_device.c
index a678f77da..c7d7389b1 100644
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
+	rdev->cores = drmm_kzalloc(ddev, array_size(soc_data->num_cores,
+					sizeof(*rdev->cores)), GFP_KERNEL);
 	if (!rdev->cores)
 		return ERR_PTR(-ENOMEM);
 
diff --git a/drivers/accel/rocket/rocket_drv.c b/drivers/accel/rocket/rocket_drv.c
index 64efd74a5..538ccc228 100644
--- a/drivers/accel/rocket/rocket_drv.c
+++ b/drivers/accel/rocket/rocket_drv.c
@@ -247,20 +247,24 @@ static int rocket_probe(struct platform_device *pdev)
 	rdev->cores[core].index = index;
 	rdev->cores[core].soc_data = soc_data;
 
-	rdev->num_cores++;
-
+	/*
+	 * Publish num_cores only once the core (and its locks) is fully
+	 * initialized, so the create_bo/postclose loops never see a
+	 * half-initialized core.
+	 */
 	ret = rocket_core_init(&rdev->cores[core]);
 	if (ret) {
-		rdev->num_cores--;
-
 		if (rdev->num_cores == 0) {
 			rocket_device_fini(rdev);
 			rdev = NULL;
 			devres_release_group(&drm_dev->dev, rdev_group);
 		}
+		return ret;
 	}
 
-	return ret;
+	rdev->num_cores++;
+
+	return 0;
 }
 
 static int find_core_for_dev(struct device *dev);
diff --git a/drivers/accel/rocket/rocket_gem.c b/drivers/accel/rocket/rocket_gem.c
index 995807250..947f092fa 100644
--- a/drivers/accel/rocket/rocket_gem.c
+++ b/drivers/accel/rocket/rocket_gem.c
@@ -6,7 +6,10 @@
 #include <drm/drm_timeout.h>
 #include <drm/rocket_accel.h>
 #include <linux/dma-mapping.h>
+#include <linux/fs.h>
 #include <linux/iommu.h>
+#include <linux/mm.h>
+#include <linux/pagemap.h>
 
 #include "rocket_drv.h"
 #include "rocket_gem.h"
@@ -91,6 +94,38 @@ int rocket_ioctl_create_bo(struct drm_device *dev, void *data, struct drm_file *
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
+	if (rdev->soc_data->dma_bits <= 32 &&
+	    totalram_pages() > (1ULL << (32 - PAGE_SHIFT))) {
+		struct address_space *mapping = shmem_obj->base.filp->f_mapping;
+		gfp_t mask = mapping_gfp_mask(mapping);
+
+		if (IS_ENABLED(CONFIG_ZONE_DMA32))
+			mask = (mask & ~(__GFP_DMA | __GFP_DMA32 | __GFP_HIGHMEM)) | GFP_DMA32;
+		else if (IS_ENABLED(CONFIG_ZONE_DMA))
+			mask = (mask & ~(__GFP_DMA | __GFP_DMA32 | __GFP_HIGHMEM)) | GFP_DMA;
+		else {
+			/* No low-memory zone, but RAM can exceed 4 GiB. */
+			drm_gem_object_put(&shmem_obj->base);
+			return -ENOMEM;
+		}
+
+		mapping_set_gfp_mask(mapping, mask);
+	}
+
 	gem_obj = &shmem_obj->base;
 	rkt_obj = to_rocket_bo(gem_obj);
 
@@ -167,7 +202,7 @@ int rocket_ioctl_create_bo(struct drm_device *dev, void *data, struct drm_file *
 err:
 	rocket_vm_put(rkt_obj->vm);
 	rkt_obj->vm = NULL;
-	drm_gem_shmem_object_free(gem_obj);
+	drm_gem_object_put(gem_obj);
 
 	return ret;
 }
-- 
2.39.5

