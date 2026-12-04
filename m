Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796380098;
	b=mwod2UvlztKh1cuB/DrXqRpI87pi9naK05VTiVs1roIG1LleQoluZswhMrHIgCLi7C+G
	 0I+iW6ZlT2zkujFrt/h88nTko+5n+mE95W/j4NJ/HERI6x+HVLvzvA9eGv/u3qPXeYSby
	 dTruD4ktUOY5weYH+jkRZIog/DNMjOURIwUBdqYRv2in97FIK83OP9MkFiso+7AJApTYa
	 eX0QvQ3kwgnpQLz+cF2urZ+3Pp5PcxnNTWnesT03wqplHLDY93uhWADkEfzSLIV6v0pId
	 eT2SlzD8ZwR30KUzWB8sJv/RzRJszU++LbUx8bAU8JQR5pviHxCPWdionYEDUJRDdGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796380098;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=s3DDp37ACVyZrqZArjBDJO1FV/TkF6+w+0R1EYBFMdE=;
	b=l6rChJSLPaT8jJEyZt89JNb5CHHheBIQiITQWgMWfh124oOs9KfidUqUtmaO706BexF0
	 bObBbCvk1pS23YAbAej3V1ZeYT+sNF71gbR64L2J502btOYmrkDl+MxhGOxFsmw0g3TGm
	 foqz55OjuZlOqxEg7bCmbEIO297BkyEkaJ4D6B0FYPtzp4tlisFStNMacyUG89baq6/hC
	 LVkl0znmD8vGSOFL8q/o5jXr4YNmSwkMuqyxVxv9FPXIM3wyRqLn+1B3LB1HwAGlCY7nf
	 QSNAGFx1XFauAHQaYo3KsOdI3vL2VR5MHaBmtqgOjZA73ywWer5N6CjNbz/5Au0Ui5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JyxDuwtl;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 143D1606A32C
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 10:28:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 143D1606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JyxDuwtl
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-498f5fa5103so483640f8f.2
        for <devicetree@vger.kernel.org>; Fri, 04 Dec 2026 02:28:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796380096; x=1796984896; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=s3DDp37ACVyZrqZArjBDJO1FV/TkF6+w+0R1EYBFMdE=;
        b=JyxDuwtlaWyyW0OoQTFndVusN/BDMt1yy2gRYxpzAMejRA2dNM5w+rjkYyebqOC1vB
         XqqRl1loMZ9TirFP9rOCxekoSZzOjqEFgBcbRIgsCeCsYqgvlNpEC8/MR4s33dh5fqc4
         b2GlB9D/0RxO706UFumH+nczED8F9OtA0h/xaz1gTvzSsk74EcW7tE5Doc8zusbW5Qpo
         okOeOEvmhwXIuSG6WH8xpqyXNJrEeDvitDHHBHt9GKctAX90OY0gzhbMRDIU9UBKT4p8
         LeK292Kq6PwQU6X5xUgj/FY2OWtVunbFnpxk8UZnMBX79vRDfr20NGmOr7otYOAeGhUL
         7C0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796380096; x=1796984896;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=s3DDp37ACVyZrqZArjBDJO1FV/TkF6+w+0R1EYBFMdE=;
        b=CfysdRFXgN4T1InWEZlTDqTWs4tfw9I2kcW8q2C88zPPC33Y7aRLoYT0xrL7V4FQ+Z
         cvD4Wb3QR611BT91b7wjxU2xd4npX5EGP2EUuYg11PQyBFsX7eZH4K4P8c6zPJa+yCjS
         W7lkSTq3GNKoK/nFvKPST4WFjzP78Rut8340tCfn0l629kBHS8WjSgrMnozPfHGFhYIQ
         /pxzD7y108oQSGoLKoGXP4/zwT9NCO5RZ+lqd5b2RXAsB6OZKPJFtKx76+jR/9CXjSqf
         0U+eSVVpV0Jjl6I5h6haOR4oUe9t7+8ZKzxqzGiwC3chzMHvdkzyMATNegd7kbl811uv
         whIg==
X-Forwarded-Encrypted: i=1; AL+hErHVh761HGUJDmegGKmCBtLRfOQegbZo78Ba56c2bSkOj7E6Cbpb1w0uC3m9QKaoBnfl2MCEaDuk/vC0@vger.kernel.org
X-Gm-Message-State: APuU4Z/MRDorcfcSL0Jw/+YkFZm3C/VEFxooW4sgC4ZXHd0FD8+Ysb3O
	7A4oDOrnhPpnaPPsI9JwI3cXTG1Z2kHiqHZJk9/MjUVph67diPYx75k=
X-Gm-Gg: AZFdTZeF3p/AAdDn15MHHkl5WwSWokvB/BE3lmTHaJvnvDa2Cw9053GJjKvzR/bMljN
	G2J4ccz34VLtfpNtL3nvFV+M/zBOO6Ioa7hywczD3t7V4ZbBBGqJTwfzO4f8so6+AlQsAM99gI5
	LsfJPwYHq3T2Lb10DU6K31hiTJXXPmcK0xiFloChfNJhLL2oiLDU+stGQVP98IuV1xtOGSCtrrH
	aspJUuMwA+LQIpLhhSzIwDKCKFijFobj6xQmImSPgYGCOEW4PrhC6zzTLkC1aNu2foOE0r1gBfI
	GvasTMPDhNIRz70OLzw4R/VGSvBEkWaqnrDSBUcEfjc5/XQewK3USMC69tgjJp1mskU5rPiFaAK
	4uTGHUyjoZKaHMcGO+pVF+p3FCm2ONlNof3fucaJblwKSabLlGon7u7U+pg7x/Fx+0hC2tmc3tB
	vLAgeQLNLcs66DCD2nv0s40rfPeuSsJPepo96LiE3pFA8euWJ/GGF8aJY9YnPbpoV+MxQf0x40f
	gZ/WNddeYCl+EmQELJGFGddtbLMkyiyEDPLXOVDGQJYRjHpQjEHOpCfn/q1+KGhzq/BHMlF0J53
	2ssdwAbY3UXvSD6ZrqN3RNatCNw9+0vb2ThCusp4fyTafGEHAjNJMHgJzg7S1pBolotyZbEWzbE
	SKvx9lQPyq1z8Z2Nm
X-Received: by 2002:a05:600c:8b70:b0:4bb:680f:9a3 with SMTP id 5b1f17b1804b1-4bbeb6fcb33mr27137665e9.2.1796380096339;
        Fri, 04 Dec 2026 02:28:16 -0800 (PST)
Received: from localhost.localdomain ([151.57.87.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00df154sm157625515e9.14.2026.12.04.02.28.14
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 04 Dec 2026 02:28:15 -0800 (PST)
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
Subject: [RFC PATCH v2 3/3] drm/rockchip: Map the reserved regions 1:1 in the DRM IOMMU domain
Date: Fri,  4 Dec 2026 11:27:53 +0100
Message-ID: <20261204102757.47697-4-pavone.lawyer@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204102757.47697-1-pavone.lawyer@gmail.com>
References: <20261204102757.47697-1-pavone.lawyer@gmail.com>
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

The driver attaches the VOPs to its own IOMMU domain. A framebuffer
left scanning out by the bootloader has no mapping there, and the VOP
faults on it until the first new frame is latched.

Collect the reserved regions of each VOP at bind. Before any VOP is
attached, merge overlapping regions, keep the result out of the drm_mm,
rounded out to whole IOMMU pages, so that no GEM object gets those
addresses, and map the direct ones 1:1 in the DRM domain, with the same
rounding as the iommu core.

A direct region outside the aperture, or overlapping one with a
different prot, is not mapped, with a warning. The mappings stay until
the domain is freed, because the driver does not know when the old
buffer is read for the last time.
Signed-off-by: Francesco Saverio Pavone <pavone.lawyer@gmail.com>
---
 drivers/gpu/drm/rockchip/rockchip_drm_drv.c | 227 ++++++++++++++++++++
 drivers/gpu/drm/rockchip/rockchip_drm_drv.h |   6 +
 2 files changed, 233 insertions(+)

diff --git a/drivers/gpu/drm/rockchip/rockchip_drm_drv.c b/drivers/gpu/drm/rockchip/rockchip_drm_drv.c
index ba417f7e9e474..95eebd2d3e060 100644
--- a/drivers/gpu/drm/rockchip/rockchip_drm_drv.c
+++ b/drivers/gpu/drm/rockchip/rockchip_drm_drv.c
@@ -13,6 +13,7 @@
 #include <linux/module.h>
 #include <linux/of_graph.h>
 #include <linux/of_platform.h>
+#include <linux/overflow.h>
 #include <linux/component.h>
 #include <linux/console.h>
 #include <linux/iommu.h>
@@ -88,6 +89,224 @@ void rockchip_drm_dma_detach_device(struct drm_device *drm_dev,
 	iommu_detach_device(private->domain, dev);
 }
 
+struct rockchip_drm_resv {
+	struct list_head list;
+	u64 start;
+	u64 length;
+	int prot;
+	bool direct;
+};
+
+/* A merged range, kept out of the drm_mm or mapped 1:1 */
+struct rockchip_drm_range {
+	struct list_head list;
+	struct drm_mm_node node;
+	u64 start;
+	u64 end;
+	int prot;
+	bool mapped;
+};
+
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
+		    region->type != IOMMU_RESV_DIRECT_RELAXABLE &&
+		    region->type != IOMMU_RESV_RESERVED)
+			continue;
+
+		resv = devm_kzalloc_obj(drm_dev->dev, *resv);
+		if (!resv) {
+			drm_warn(drm_dev, "cannot record the reserved regions of %s\n",
+				 dev_name(dev));
+			break;
+		}
+
+		resv->start = region->start;
+		resv->length = region->length;
+		resv->prot = region->prot;
+		resv->direct = region->type != IOMMU_RESV_RESERVED;
+		list_add_tail(&resv->list, &private->resv_list);
+	}
+
+	iommu_put_resv_regions(dev, &regions);
+}
+
+/*
+ * The range kept out of the drm_mm is rounded out, so that no partly
+ * reserved page is handed out. The range mapped for a direct region is
+ * rounded like iommu_create_device_direct_mappings() does, so that it gets
+ * the same mapping as in the default domain; it may be empty.
+ */
+static int rockchip_drm_resv_range(const struct rockchip_drm_resv *resv,
+				   u64 pgsz, u64 *start, u64 *end,
+				   u64 *map_start)
+{
+	u64 end_excl;
+
+	if (check_add_overflow(resv->start, resv->length, &end_excl))
+		return -EOVERFLOW;
+
+	*start = ALIGN_DOWN(resv->start, pgsz);
+	*end = ALIGN(end_excl, pgsz);
+	if (*end < end_excl)
+		return -EOVERFLOW;
+	if (*start >= *end)
+		return -EINVAL;
+
+	*map_start = ALIGN(resv->start, pgsz);
+
+	return 0;
+}
+
+/*
+ * Add [start, end) to a sorted list of disjoint ranges, merging it with the
+ * ranges of the same prot that it overlaps or touches. An overlap with a
+ * range of another prot is refused.
+ */
+static int rockchip_drm_add_range(struct list_head *head, u64 start, u64 end,
+				  int prot)
+{
+	struct rockchip_drm_range *range, *tmp, *new;
+	struct list_head *pos = head;
+
+	list_for_each_entry(range, head, list)
+		if (range->prot != prot && range->start < end &&
+		    start < range->end)
+			return -EBUSY;
+
+	new = kzalloc_obj(*new);
+	if (!new)
+		return -ENOMEM;
+
+	list_for_each_entry_safe(range, tmp, head, list) {
+		if (range->end < start ||
+		    (range->end == start && range->prot != prot)) {
+			pos = &range->list;
+			continue;
+		}
+		if (range->start > end ||
+		    (range->start == end && range->prot != prot))
+			break;
+
+		start = min(start, range->start);
+		end = max(end, range->end);
+		list_del(&range->list);
+		kfree(range);
+	}
+
+	new->start = start;
+	new->end = end;
+	new->prot = prot;
+	list_add(&new->list, pos);
+
+	return 0;
+}
+
+static void rockchip_drm_unmap_resv_regions(struct rockchip_drm_private *private)
+{
+	struct rockchip_drm_range *range, *tmp;
+
+	list_for_each_entry_safe(range, tmp, &private->resv_maps, list) {
+		if (range->mapped)
+			iommu_unmap(private->domain, range->start,
+				    range->end - range->start);
+		list_del(&range->list);
+		kfree(range);
+	}
+
+	list_for_each_entry_safe(range, tmp, &private->resv_holes, list) {
+		if (drm_mm_node_allocated(&range->node))
+			drm_mm_remove_node(&range->node);
+		list_del(&range->list);
+		kfree(range);
+	}
+}
+
+/*
+ * Keep the reserved regions of the VOPs out of the drm_mm, and map the
+ * direct ones 1:1, for as long as the domain exists.
+ */
+static void rockchip_drm_map_resv_regions(struct drm_device *drm_dev)
+{
+	struct rockchip_drm_private *private = drm_dev->dev_private;
+	struct iommu_domain_geometry *geometry = &private->domain->geometry;
+	u64 pgsz = 1ULL << __ffs(private->domain->pgsize_bitmap);
+	struct rockchip_drm_range *range;
+	struct rockchip_drm_resv *resv;
+	u64 start, end, map_start;
+	int ret;
+
+	list_for_each_entry(resv, &private->resv_list, list) {
+		ret = rockchip_drm_resv_range(resv, pgsz, &start, &end,
+					      &map_start);
+		if (!ret)
+			ret = rockchip_drm_add_range(&private->resv_holes,
+						     start, end, 0);
+		if (ret) {
+			drm_warn(drm_dev, "ignoring reserved region %#llx+%#llx: %d\n",
+				 resv->start, resv->length, ret);
+			continue;
+		}
+
+		if (!resv->direct || map_start >= end)
+			continue;
+
+		ret = rockchip_drm_add_range(&private->resv_maps, map_start,
+					     end, resv->prot);
+		if (ret)
+			drm_warn(drm_dev, "reserved region %#llx+%#llx not mapped: %d\n",
+				 resv->start, resv->length, ret);
+	}
+
+	list_for_each_entry(range, &private->resv_holes, list) {
+		start = max(range->start, geometry->aperture_start);
+		end = min(range->end - 1, geometry->aperture_end);
+		if (start > end)
+			continue;
+
+		range->node.start = start;
+		range->node.size = end - start + 1;
+		ret = drm_mm_reserve_node(&private->mm, &range->node);
+		if (ret)
+			drm_warn(drm_dev, "cannot reserve [%#llx-%#llx]: %d\n",
+				 start, end, ret);
+	}
+
+	list_for_each_entry(range, &private->resv_maps, list) {
+		start = range->start;
+		end = range->end;
+		if (start < geometry->aperture_start ||
+		    end - 1 > geometry->aperture_end) {
+			drm_warn(drm_dev,
+				 "reserved region [%#llx-%#llx] is outside the IOMMU aperture\n",
+				 start, end - 1);
+			continue;
+		}
+		if (end - start > SIZE_MAX) {
+			drm_warn(drm_dev, "reserved region [%#llx-%#llx] is too large to map\n",
+				 start, end - 1);
+			continue;
+		}
+
+		ret = iommu_map(private->domain, start, start, end - start,
+				range->prot, GFP_KERNEL);
+		if (ret)
+			drm_warn(drm_dev, "cannot map [%#llx-%#llx]: %d\n",
+				 start, end - 1, ret);
+		else
+			range->mapped = true;
+	}
+}
+
 void rockchip_drm_dma_init_device(struct drm_device *drm_dev,
 				  struct device *dev)
 {
@@ -100,6 +319,9 @@ void rockchip_drm_dma_init_device(struct drm_device *drm_dev,
 
 	if (!IS_ERR(private->iommu_dev))
 		drm_dev_set_dma_dev(drm_dev, private->iommu_dev);
+
+	if (device_iommu_mapped(dev))
+		rockchip_drm_collect_resv_regions(drm_dev, dev);
 }
 
 static int rockchip_drm_init_iommu(struct drm_device *drm_dev)
@@ -127,6 +349,7 @@ static int rockchip_drm_init_iommu(struct drm_device *drm_dev)
 		  start, end);
 	drm_mm_init(&private->mm, start, end - start + 1);
 	mutex_init(&private->mm_lock);
+	rockchip_drm_map_resv_regions(drm_dev);
 
 	return 0;
 }
@@ -138,6 +361,7 @@ static void rockchip_iommu_cleanup(struct drm_device *drm_dev)
 	if (!private->domain)
 		return;
 
+	rockchip_drm_unmap_resv_regions(private);
 	drm_mm_takedown(&private->mm);
 	iommu_domain_free(private->domain);
 }
@@ -170,6 +394,9 @@ static int rockchip_drm_bind(struct device *dev)
 	}
 
 	drm_dev->dev_private = private;
+	INIT_LIST_HEAD(&private->resv_list);
+	INIT_LIST_HEAD(&private->resv_holes);
+	INIT_LIST_HEAD(&private->resv_maps);
 
 	ret = drmm_mode_config_init(drm_dev);
 	if (ret)
diff --git a/drivers/gpu/drm/rockchip/rockchip_drm_drv.h b/drivers/gpu/drm/rockchip/rockchip_drm_drv.h
index 4705dc6b8bd7d..42e0c0de93006 100644
--- a/drivers/gpu/drm/rockchip/rockchip_drm_drv.h
+++ b/drivers/gpu/drm/rockchip/rockchip_drm_drv.h
@@ -67,12 +67,18 @@ struct rockchip_crtc_state {
  * @crtc: array of enabled CRTCs, used to map from "pipe" to drm_crtc.
  * @num_pipe: number of pipes for this device.
  * @mm_lock: protect drm_mm on multi-threads.
+ * @resv_list: reserved regions of the VOPs, as reported by the IOMMU.
+ * @resv_holes: merged reserved ranges, kept out of @mm.
+ * @resv_maps: merged direct ranges, mapped 1:1 in @domain.
  */
 struct rockchip_drm_private {
 	struct iommu_domain *domain;
 	struct device *iommu_dev;
 	struct mutex mm_lock;
 	struct drm_mm mm;
+	struct list_head resv_list;
+	struct list_head resv_holes;
+	struct list_head resv_maps;
 };
 
 struct rockchip_encoder {
-- 
2.54.0

