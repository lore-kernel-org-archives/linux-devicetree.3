Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795952252;
	b=DO+L5rQrPXSIlmpL5K7W3MHinaXI00AkZn4PyPtt6Ul81yR1jWDcn9LUhx7mjMzYxs8u
	 PICEmHNZtasegv2x5rK0V+CbKBWLTBDixtm+Oe+xfBQszfBQnpjHcXJB0SOI994WDZCdk
	 OUKyWVcgBrVTgOHQca8QjzBs6TMy3X7rGj2H08wvKfxUKQzCQxroy2tMj0iaXWxeAu2mb
	 LvFRDMwiVH1zHY5AIxlQvoo/Qpn8ESpFUcUt+cYRo/ViEzamkSKwKZuPIiBt3SlDeOGkV
	 jQXKn49SHotYiX9tWjTrYPvtNFDwB7JIZJeYDSeeNEwrYDrkdW79WrZ1NV7e7XCx/ow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795952252;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=TTxB6xZA+f0bNxqeSfNvud3pgZ1Zadzhx3VAgT+48Ak=;
	b=DosXPDy9H4GYDWkdSnqLBPcjndvOCadWulb3u+MYsczxXj0+/wPvR/QpNJMmIzmIGGjS
	 5buuJa4BjqYLH6RF7nMcSXLjnr2k1UiTZzz6+cMI0xLHcS94pKRKrpFiQCZgEkthDu2Lq
	 opZh5saaNUq70mKG+XArhT2UP/LBPdBrizX9Mm/9FjVOLS61qEgaUWPsrZfOfYQb4G3tC
	 wG5YdQg19MFbB9hKPNzBD/v6hy0A9RmYS7nhq2EaRW5L300xpvbeOW6Qgx74KGdwa3wx1
	 yj9rmSnxONo2daz2OrZWbOP/rNLuiBZIFMzutDRQdut9uBIX4APTZjCyOzqLMFJyuwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=tomeuvizoso.net;
	spf=pass smtp.mailfrom=tomeuvizoso.net;
	dkim=pass header.d=tomeuvizoso-net.20260707.gappssmtp.com header.i=@tomeuvizoso-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=CAAvV3YW;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9583F60A2620
	for <devicetree@vger.kernel.org>; Sun, 29 Nov 2026 11:37:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9583F60A2620
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=tomeuvizoso.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tomeuvizoso.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tomeuvizoso-net.20260707.gappssmtp.com header.i=@tomeuvizoso-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=CAAvV3YW
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so89791165e9.2
        for <devicetree@vger.kernel.org>; Sun, 29 Nov 2026 03:37:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tomeuvizoso-net.20260707.gappssmtp.com; s=20260707; t=1795952248; x=1796557048; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TTxB6xZA+f0bNxqeSfNvud3pgZ1Zadzhx3VAgT+48Ak=;
        b=CAAvV3YWgLn4YPcCKkGPz6WrS7eCyHbHkElLInLksjIcni6FznMawSmXg+Aie+NzCY
         /nS8SvC55H5KnmOZ8qktGYccHOcSDWcGHARRhdaIaTc5Q5phtIU72yBbUt7bR2dmbxrf
         SE/DL0DBb9gFK6l4EOR3Y1NRAcHflrdPNNSBKHyqZtAOrjJKDME4dXjz32h2O75+hg9W
         1p3D6ZssoeHX0gDfKql8jJhJnCy7xyKAndvAdOjp5IUQiTk9CM1ORtli8TlPPmJtzBCS
         NP+iZm3SDsUw2p0X+5SOcHhAijm/F1/3oTrHt0L3LPek2z9VwvzWpVR5+n+h+WgGoFom
         tuMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795952248; x=1796557048;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TTxB6xZA+f0bNxqeSfNvud3pgZ1Zadzhx3VAgT+48Ak=;
        b=OFpneTlFrVdksAur7uz9rmbC2DcrQfIA8E6PNC6Z7gV/tPoWgAYIHxYqNpWx1XIBGc
         zVP2ALcszGHpB0K3k1twt9gUb5Qep8XXkEUDd+yCJn8WX9/9y47zr7+xGxmrxBUkD+YK
         NUQ86njj6bA5q6jD5Wi73BQKMc+gCZQaVOxqwdLw8Dc3Eionb4vy2U/Wn2amUfwLEsJI
         nVltDu6eZ+f+sjor4qPgi+R9rkwIJeSlL+tjS8ca2RX6j9EqJHBOVZ7wdDA901Ujo9xd
         Z3dkyYrcI1rwwvII189KxFJhM130AtRvIq/s8wro4azl+PkmVJl+ZqecptoxpOFPmxMe
         TBog==
X-Forwarded-Encrypted: i=1; AL+hErHZhAxXJPUyqKmAHCnoZI+dN3Gw0HQ0NDFqqMs36ziMUZrGGVnkGCR6TDsLMpokQWiqrpehMHj9W5Ht@vger.kernel.org
X-Gm-Message-State: APuU4Z8Jg6mU60xmCSVDqnYzukVJOVEWILa3SyysycOUBd2FnwICIqIv
	r+P9ZJrQjg54SF5Qc5O9ZQk6i58PaAtJ96cyMPwRJZiapf+r4T4WCoe6H813AHW9MU0=
X-Gm-Gg: AZFdTZd+7pKXcM/zHzEEZjPnfW/ysqZlYJe1UivkkK2BweUBRCWn2L1Kgt4iJOcMOE9
	TsF4g36oUyR5Zw237exDB0aVQQ92sgP5EdiBBZZhkFq8gC26pOaPrxqGd78T3yCnPcZBxiKRZB4
	Y3wPs5z2HIPR5nMXVqNlNoO8Z0l7+gPebU30UJ7oiR97WKIhRmpCGUiVg7pdw1t2hahXJg2tInv
	Q5xYQIiI+Bj2v7d+9mI7c8Bo7lqpcc0Cujbpx1LtymwbeRnp7MqH5/HucQVN5FkxLPLNXyMDVjw
	FaF2Mdt9stC5zc1CZ8NhdIUWPmUjng8X/qREIdv6iZoZNmiu1YEOKsnAEJz9vhDEGf7OZS9dNzz
	nGGg1E8GzKLl9qNQCarPfVJIltk7X7mxKeCgOs7jjtOJtqSX91cngZSkN6R0Fq2ZQlJWkI8+wyt
	mP5wP18SpDo0yLM5aECa7qtQrKT/QFIRUWaFG6b/69+puMCjCMpObWwx5gxYcYirC5t2w+cTmDk
	ccIE1fhyn+VyJfW45JiYHD+zLaDOkwyXxjC+5+HrwQn3OxEKSt+yrGmB3m6zTm/PPlQX1YooKyM
	sK1tVGilMD23vMzOXsfgOOpsUqHBiF5Pppvz2dkxYKbOB46g50x99ddsXBqRkX4x9cMUKDHcm0a
	0IwGkqSDPu4ZJ8q2QwVPlmLvvc4P9hS4BSmyCf/SueomB5Z0psA==
X-Received: by 2002:a05:600c:4e0e:b0:4a1:da58:1ee with SMTP id 5b1f17b1804b1-4bb88938dc9mr633843655e9.31.1795952247989;
        Sun, 29 Nov 2026 03:37:27 -0800 (PST)
Received: from [192.168.1.22] (cst-prg-55-250.cust.vodafone.cz. [46.135.55.250])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4b34e9c3ffesm43301748f8f.19.2026.11.29.03.37.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 03:37:27 -0800 (PST)
From: Tomeu Vizoso <tomeu@tomeuvizoso.net>
Date: Sun, 29 Nov 2026 12:35:44 +0100
Subject: [PATCH v4 11/14] accel/thames: Install memory mappings populated
 and dirty
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261129-thames-v4-11-003b1e3365bf@tomeuvizoso.net>
References: <20261129-thames-v4-0-003b1e3365bf@tomeuvizoso.net>
In-Reply-To: <20261129-thames-v4-0-003b1e3365bf@tomeuvizoso.net>
To: Nishanth Menon <nm@ti.com>, "Andrew F. Davis" <afd@ti.com>, 
 Randolph Sapp <rs@ti.com>, Jonathan Humphreys <j-humphreys@ti.com>, 
 Andrei Aldea <a-aldea@ti.com>, Chirag Shilwant <c-shilwant@ti.com>, 
 Vignesh Raghavendra <vigneshr@ti.com>, Beleswar Padhi <b-padhi@ti.com>, 
 Tero Kristo <kristo@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Oded Gabbay <ogabbay@kernel.org>, 
 Jonathan Corbet <corbet@lwn.net>, Sumit Semwal <sumit.semwal@linaro.org>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 Robert Nelson <robertcnelson@gmail.com>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Jani Nikula <jani.nikula@linux.intel.com>, 
 Tvrtko Ursulin <tursulin@ursulin.net>, 
 Markus Elfring <Markus.Elfring@web.de>, 
 Bjorn Andersson <andersson@kernel.org>, 
 Mathieu Poirier <mathieu.poirier@linaro.org>, Suman Anna <s-anna@ti.com>, 
 Kees Cook <kees@kernel.org>, "Gustavo A. R. Silva" <gustavoars@kernel.org>, 
 Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, Philipp Stanner <phasta@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 linux-doc@vger.kernel.org, linux-media@vger.kernel.org, 
 linaro-mm-sig@lists.linaro.org, Tomeu Vizoso <tomeu@tomeuvizoso.net>, 
 linux-remoteproc@vger.kernel.org, linux-hardening@vger.kernel.org
X-Mailer: b4 0.15.2

The GEM shmem helper maps by page fault, one at each page's first touch
and another at its first write, which its write-notify needs. The driver
installs the pages of a page-backed buffer itself with
remap_pfn_range(), writable and dirty: the A53 in the J722S has no
hardware dirty-bit management, so a clean page would still fault on its
first write. Contiguous buffers keep the GEM DMA helper's mapping.

This saves those faults in the first invoke of a model.

Signed-off-by: Tomeu Vizoso <tomeu@tomeuvizoso.net>

---

v4:
- Install only the pages of page-backed buffers; contiguous buffers keep
  the GEM DMA helper's mapping.
---
 drivers/accel/thames/thames_gem.c | 48 +++++++++++++++++++++++++++++++++++++--
 1 file changed, 46 insertions(+), 2 deletions(-)

diff --git a/drivers/accel/thames/thames_gem.c b/drivers/accel/thames/thames_gem.c
index 3c2846bb5297..930444a732e7 100644
--- a/drivers/accel/thames/thames_gem.c
+++ b/drivers/accel/thames/thames_gem.c
@@ -834,6 +834,50 @@ static void thames_gem_shmem_bo_free(struct drm_gem_object *obj)
 	drm_gem_shmem_free(&bo->shmem);
 }
 
+/*
+ * Every page installed now, dirty and writable: they are pinned for the
+ * object's life, and the helper would take two faults on each.
+ */
+static int thames_gem_shmem_mmap(struct drm_gem_object *obj, struct vm_area_struct *vma)
+{
+	struct thames_gem_object *bo = to_thames_bo(obj);
+	unsigned long addr = vma->vm_start;
+	struct scatterlist *sg;
+	pgprot_t prot;
+	unsigned int i;
+	int ret;
+
+	if (vma_is_cow_mapping(vma))
+		return -EINVAL;
+
+	vm_flags_set(vma, VM_PFNMAP | VM_DONTEXPAND | VM_DONTDUMP);
+
+	prot = vm_get_page_prot(vma->vm_flags);
+	if (vma->vm_flags & VM_WRITE)
+		prot = pte_pgprot(pte_mkdirty(pte_mkwrite_novma(pfn_pte(0, prot))));
+	vma->vm_page_prot = prot;
+
+	for_each_sgtable_sg(bo->shmem.sgt, sg, i) {
+		unsigned long len = min_t(unsigned long, sg->length, vma->vm_end - addr);
+
+		ret = remap_pfn_range(vma, addr, page_to_pfn(sg_page(sg)), len, prot);
+		if (ret)
+			return ret;
+
+		addr += len;
+		if (addr == vma->vm_end)
+			break;
+	}
+
+	return 0;
+}
+
+/* Only the GEM reference: the pages are pinned for the object's life. */
+static const struct vm_operations_struct thames_gem_shmem_vm_ops = {
+	.open = drm_gem_vm_open,
+	.close = drm_gem_vm_close,
+};
+
 static const struct drm_gem_object_funcs thames_gem_funcs = {
 	.free = thames_gem_bo_free,
 	.close = thames_gem_close,
@@ -853,8 +897,8 @@ static const struct drm_gem_object_funcs thames_gem_shmem_funcs = {
 	.get_sg_table = drm_gem_shmem_object_get_sg_table,
 	.vmap = drm_gem_shmem_object_vmap,
 	.vunmap = drm_gem_shmem_object_vunmap,
-	.mmap = drm_gem_shmem_object_mmap,
-	.vm_ops = &drm_gem_shmem_vm_ops,
+	.mmap = thames_gem_shmem_mmap,
+	.vm_ops = &thames_gem_shmem_vm_ops,
 };
 
 int thames_ioctl_bo_create(struct drm_device *ddev, void *data, struct drm_file *file)

-- 
2.54.0

