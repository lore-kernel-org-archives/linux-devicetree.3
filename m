Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796365478;
	b=giJt8k8d2fp9EvKTsdV5n3DgiLuz6Fef2vWVTSkD0pG3LxQHmIfn082O/EmCFJUwe3z2
	 m54/hU0Fe2z4rwbtb395RxbmRXfTjf36UWfPNzg2/VGmeMG/etEcWEl0tltwChN8WrAP8
	 e990UmpqZXtVuKfyNj8bEr+gd/BFjWGDs0XYJ6KPi65azNZZYg2NVD3MeiWaiMYivOybQ
	 Wot8Y1oie9hbuMYtxuLlFFqX5QvxPQOQA66Xo0vQwK8RoMeUKIPLj8iDT1ChEWT1PXVxH
	 WBAOxpwAuZXMhvyXa7iBpjhnPn6wHFrn7JxjdLlZ+vAPBfUyOJZBeTjG0UolU1Wf8+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796365478;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=LzrKsuoICXXoMgiZYQxYpQgPOdmNLCb3Hb+NSWDs8Ls=;
	b=pqXGvvKd8nc8Ckuly+l9Is/JwtJzoxNR6L6tHHbMrzSer4XCF7njMo/eGP5+tzYVFACX
	 tdhBGcuWIQcXp++RaJ1oGckfWZyOneJEQCucBt1i94aY8mf2YNSvklJmhcR5g+HImtAEp
	 OtLrC3adn9tew9XVvbny2OH1Ev4t+uvmbY4+OUdsInHT0iy3k/4vMnBYWDI5ZjWnO+Qtg
	 KcSb+UH0wnWNWl4rYB/cmNyn8qy77ZKGPnQ2TT8aYKtw2InZe9/RdmpYxtV/sk5Br1sn2
	 wr2n1X7+UbwoZKtVy7NbvKjMQUwNAUP1zj9DMtPM3s+0vEK2ieHR+EenGRZK6AJSMCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V6EyXz95;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38726606A330
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 06:24:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38726606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V6EyXz95
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4a2153c8525so3207135e9.3
        for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 22:24:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796365477; x=1796970277; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LzrKsuoICXXoMgiZYQxYpQgPOdmNLCb3Hb+NSWDs8Ls=;
        b=V6EyXz95p9e7xWLZvqxVfBtgXVVKvPfIunuD+xrWqzlYMOkycU/IdlOG56a2n31p58
         FQh4ZwDWeaCpUF6tAopz4BSm12TLZbz+X89kRrfCnUHEYx0aX7pMqA9Acvxsrbkst8yb
         OfaK8aY7smdfWAlK9vbn/zh+dcueXU3jTXWPKyP6qJBy9xtyXYHtMO9ViHI2A7+Yn6W3
         kW4+oRJnosTWyruVHjz0HkluScB7FBuNBjhtBJ13bw0JI4LNZZen7hfJ2QkF8OudC3BA
         SjLcvJPZzrEG8ac7HxJM1prlGC0ZTbOb/uJyQDsLn7VaLpDpLK34xXcJWVy0e1lE1MRe
         QLPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796365477; x=1796970277;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LzrKsuoICXXoMgiZYQxYpQgPOdmNLCb3Hb+NSWDs8Ls=;
        b=jiSXvyROv85yNcpuNN++dllcysl9Dv4jWm0jIN3Fw2VpwRYoZojOshTuW/QxJc49m2
         5rpuYoDoLyJdzahol0D1+vQc+mt282OaT34A1HyzQtw/cjAyj20KPQZPKjLR/xvfHz3g
         RE+Iujz59LR5aYQ8CLDLx3LqlpQKc3PLVhdystYLxYqrID5prsd0Z8vtKl1rlxHwi9tr
         g4Y2oPVOXBlDc9ChstEyhNw0slPJxhG1MHWIERpEQROQZIhNckt/mdFvbAVJB6CgcdI7
         zm9xsDZRih9idUXDflFvFWReA/FWehd4RoGCiGjx7t1KMguBxXzQxsfsYs85h98lNeoR
         0Rww==
X-Forwarded-Encrypted: i=1; AL+hErFpUE+LrFRAK/9gDZsftz4SgpX/l8DX7DHea20IlMfXnMpFrgtpxfQsF7p8l3zGhnEzHXRItd7GuFkp@vger.kernel.org
X-Gm-Message-State: APuU4Z/XferMALZAEgpR4nzT8wk5UoY48HjXPmNR8Ruh62le9+PA9gzj
	xUoynXqq5SNqfQiUFVudO0lPKGTQt5uGenpRvVCOy1iNZeKLN4J600c=
X-Gm-Gg: AZFdTZfRM4XomOFkiGebIO+68thtWPjkEcHzb5RjgiQZ6+LBoaC4E6FcC+J+5+BY+Kt
	ioyKN7IuK7GebVsuPIMDWRHfiAw6zTsoDDIrHv7WdWcQYyKc8ZFmGcTVZgwz6N5LoWQ6JfzSuDI
	d3dfg2MOxxq7xlqH+zn53lWIquSN332DLtZXCNFfQK4OjY264znjSWmJLk0z5pbdgkUTg7EXYVS
	/DG0L9SaE2rpgvoG+Ul8RxXY2YnEDhRBV5A3984G0DTBjooYPVFP+g+6VafNCz3GlSG6qvMvj3m
	aUuGFBX6Q/cWpRcBWvRiVFFFfVgV1F+jXfA5TLPhn1V+x+IHNPwPbw1Jz9sPIiMoD+vMIjCSqt/
	rlIdQCcRTmRIh5MsUEdyMtQBG2gqBDR+CIaEXGN85XRSrxoUadDgpDdSw2mBzKH2Ka5z2QFBTq1
	TlWSR6EVphMVXjRG+asWsLGu1DvAQZ2zb7ysQgfxfZ915i7ULfqiVYWJt7X7rQPzdMMAgC8SNgX
	at9UtOZCjsfWLH8hrl2rITTVRbt1W2WlcdVYihNHi3hL7pLT7mcBIlXO7l5mIazwNBthwkEhiSx
	7RY92nFlOiKBIZkhniqjEwlXDmRNefJfE9tAXIqTTq7uls7KPM8IFeBiMjXMAbQMo2idDSGZX6T
	pX7x5YSFzZ3pIfUKlieAU7RvBsizqLhfw
X-Received: by 2002:a05:600c:800e:b0:4ba:6d8:dfad with SMTP id 5b1f17b1804b1-4bbeb8cb08emr14793255e9.14.1796365476534;
        Thu, 03 Dec 2026 22:24:36 -0800 (PST)
Received: from localhost.localdomain ([151.43.68.108])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d174c08b17sm3271445f8f.54.2026.12.03.22.24.34
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 03 Dec 2026 22:24:36 -0800 (PST)
From: Francesco Saverio Pavone <pavone.lawyer@gmail.com>
To: Joerg Roedel <joro@8bytes.org>,
	Will Deacon <will@kernel.org>,
	Robin Murphy <robin.murphy@arm.com>,
	Sandy Huang <hjc@rock-chips.com>,
	Heiko Stuebner <heiko@sntech.de>,
	Andy Yan <andyshrk@163.com>,
	Chaoyi Chen <chaoyi.chen@rock-chips.com>
Cc: Damon Ding <damon.ding@rock-chips.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Jiaxing Hu <gahing@gahingwoo.com>,
	iommu@lists.linux.dev,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org
Subject: [RFC PATCH 3/3] drm/rockchip: Map the reserved regions 1:1 in the DRM IOMMU domain
Date: Fri,  4 Dec 2026 07:24:10 +0100
Message-ID: <43f9ba0b26794fc58762d4e3188796fbf92becd2.1796334467.git.pavone.lawyer@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1796334467.git.pavone.lawyer@gmail.com>
References: <cover.1796334467.git.pavone.lawyer@gmail.com>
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

The driver allocates its own IOMMU domain and attaches a VOP to it on
the first CRTC enable. If the bootloader left a window scanning out of
its own framebuffer, that buffer has no mapping in the new domain, and
the VOP reads it until the first new frame is latched. On a ROCK 5B+
started from EDK2, with the buffer mapped in the default domain only,
this shows at the first modeset as

  rk_iommu fdd97e00.iommu: Page fault at 0x00000000e6810400 of type read

and the two "Enable stall request timed out" lines come back later,
when the compositor takes over.

When the devicetree describes the buffer as a reserved region of the
VOP ("memory-region" with "iommu-addresses"), the iommu core maps it
1:1 in the default domain. Collect the direct-mapped regions of every
VOP when it is bound, then give them the same mapping in the DRM domain
before any device is attached, and reserve the range in the drm_mm so
that no GEM object is given those addresses.

A region that does not fit in the aperture of the domain is skipped
with a warning. The mappings are kept until the domain is freed: the
driver does not know when the last read of the old buffer happens.
Signed-off-by: Francesco Saverio Pavone <pavone.lawyer@gmail.com>
---
 drivers/gpu/drm/rockchip/rockchip_drm_drv.c | 121 ++++++++++++++++++++
 drivers/gpu/drm/rockchip/rockchip_drm_drv.h |   2 +
 2 files changed, 123 insertions(+)

diff --git a/drivers/gpu/drm/rockchip/rockchip_drm_drv.c b/drivers/gpu/drm/rockchip/rockchip_drm_drv.c
index ba417f7e9e474..aed22787c05e2 100644
--- a/drivers/gpu/drm/rockchip/rockchip_drm_drv.c
+++ b/drivers/gpu/drm/rockchip/rockchip_drm_drv.c
@@ -88,6 +88,121 @@ void rockchip_drm_dma_detach_device(struct drm_device *drm_dev,
 	iommu_detach_device(private->domain, dev);
 }
 
+struct rockchip_drm_resv {
+	struct list_head list;
+	struct drm_mm_node node;
+	int prot;
+};
+
+/*
+ * Remember the direct-mapped reserved regions of a VOP. The iommu core maps
+ * them 1:1 in the default domain of the device; rockchip_drm_init_iommu()
+ * gives them the same mapping in the DRM domain.
+ */
+static void rockchip_drm_collect_resv_regions(struct drm_device *drm_dev,
+					      struct device *dev)
+{
+	struct rockchip_drm_private *private = drm_dev->dev_private;
+	struct iommu_resv_region *region;
+	struct rockchip_drm_resv *resv;
+	LIST_HEAD(regions);
+
+	iommu_get_resv_regions(dev, &regions);
+
+	list_for_each_entry(region, &regions, list) {
+		if (region->type != IOMMU_RESV_DIRECT &&
+		    region->type != IOMMU_RESV_DIRECT_RELAXABLE)
+			continue;
+
+		resv = devm_kzalloc_obj(drm_dev->dev, *resv);
+		if (!resv)
+			break;
+
+		resv->node.start = region->start;
+		resv->node.size = region->length;
+		resv->prot = region->prot;
+		list_add_tail(&resv->list, &private->resv_list);
+	}
+
+	iommu_put_resv_regions(dev, &regions);
+}
+
+static void rockchip_drm_unmap_resv_regions(struct rockchip_drm_private *private)
+{
+	struct rockchip_drm_resv *resv;
+
+	list_for_each_entry(resv, &private->resv_list, list) {
+		if (!drm_mm_node_allocated(&resv->node))
+			continue;
+
+		iommu_unmap(private->domain, resv->node.start, resv->node.size);
+		drm_mm_remove_node(&resv->node);
+	}
+}
+
+/*
+ * Map the reserved regions of the VOPs 1:1 in the DRM domain and keep their
+ * addresses away from the GEM objects, so that a scanout left running by the
+ * bootloader keeps working when a VOP is moved over to this domain. The VOP
+ * reads the old buffer until the first new frame is latched, so the mappings
+ * stay for as long as the domain does.
+ */
+static void rockchip_drm_map_resv_regions(struct drm_device *drm_dev)
+{
+	struct rockchip_drm_private *private = drm_dev->dev_private;
+	struct iommu_domain_geometry *geometry = &private->domain->geometry;
+	unsigned long pgsz = 1UL << __ffs(private->domain->pgsize_bitmap);
+	struct rockchip_drm_resv *resv, *other;
+	u64 start, end;
+	int ret;
+
+	list_for_each_entry(resv, &private->resv_list, list) {
+		/* Same rounding as the direct mappings of the iommu core. */
+		start = ALIGN(resv->node.start, pgsz);
+		end = ALIGN(resv->node.start + resv->node.size, pgsz);
+		if (start >= end)
+			continue;
+
+		/* Two VOPs may point at the same region. */
+		ret = 0;
+		list_for_each_entry(other, &private->resv_list, list) {
+			if (other == resv)
+				break;
+			if (drm_mm_node_allocated(&other->node) &&
+			    other->node.start == start &&
+			    other->node.size == end - start)
+				ret = -EEXIST;
+		}
+		if (ret)
+			continue;
+
+		if (start < geometry->aperture_start ||
+		    end - 1 > geometry->aperture_end) {
+			drm_warn(drm_dev,
+				 "reserved region [%#llx-%#llx] is outside the IOMMU aperture\n",
+				 start, end - 1);
+			continue;
+		}
+
+		resv->node.start = start;
+		resv->node.size = end - start;
+		ret = drm_mm_reserve_node(&private->mm, &resv->node);
+		if (ret) {
+			drm_warn(drm_dev, "cannot reserve [%#llx-%#llx]: %d\n",
+				 start, end - 1, ret);
+			continue;
+		}
+
+		ret = iommu_map(private->domain, start, start, end - start,
+				resv->prot, GFP_KERNEL);
+		if (ret) {
+			drm_warn(drm_dev, "cannot map [%#llx-%#llx]: %d\n",
+				 start, end - 1, ret);
+			drm_mm_remove_node(&resv->node);
+		}
+	}
+}
+
 void rockchip_drm_dma_init_device(struct drm_device *drm_dev,
 				  struct device *dev)
 {
@@ -100,6 +215,9 @@ void rockchip_drm_dma_init_device(struct drm_device *drm_dev,
 
 	if (!IS_ERR(private->iommu_dev))
 		drm_dev_set_dma_dev(drm_dev, private->iommu_dev);
+
+	if (device_iommu_mapped(dev))
+		rockchip_drm_collect_resv_regions(drm_dev, dev);
 }
 
 static int rockchip_drm_init_iommu(struct drm_device *drm_dev)
@@ -127,6 +245,7 @@ static int rockchip_drm_init_iommu(struct drm_device *drm_dev)
 		  start, end);
 	drm_mm_init(&private->mm, start, end - start + 1);
 	mutex_init(&private->mm_lock);
+	rockchip_drm_map_resv_regions(drm_dev);
 
 	return 0;
 }
@@ -138,6 +257,7 @@ static void rockchip_iommu_cleanup(struct drm_device *drm_dev)
 	if (!private->domain)
 		return;
 
+	rockchip_drm_unmap_resv_regions(private);
 	drm_mm_takedown(&private->mm);
 	iommu_domain_free(private->domain);
 }
@@ -170,6 +290,7 @@ static int rockchip_drm_bind(struct device *dev)
 	}
 
 	drm_dev->dev_private = private;
+	INIT_LIST_HEAD(&private->resv_list);
 
 	ret = drmm_mode_config_init(drm_dev);
 	if (ret)
diff --git a/drivers/gpu/drm/rockchip/rockchip_drm_drv.h b/drivers/gpu/drm/rockchip/rockchip_drm_drv.h
index 4705dc6b8bd7d..f107342527c6d 100644
--- a/drivers/gpu/drm/rockchip/rockchip_drm_drv.h
+++ b/drivers/gpu/drm/rockchip/rockchip_drm_drv.h
@@ -67,12 +67,14 @@ struct rockchip_crtc_state {
  * @crtc: array of enabled CRTCs, used to map from "pipe" to drm_crtc.
  * @num_pipe: number of pipes for this device.
  * @mm_lock: protect drm_mm on multi-threads.
+ * @resv_list: reserved regions of the VOPs, mapped 1:1 in @domain.
  */
 struct rockchip_drm_private {
 	struct iommu_domain *domain;
 	struct device *iommu_dev;
 	struct mutex mm_lock;
 	struct drm_mm mm;
+	struct list_head resv_list;
 };
 
 struct rockchip_encoder {
-- 
2.54.0

