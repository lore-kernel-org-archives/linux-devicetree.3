Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797808398;
	b=41a5MAegroj8ne9elTxBhZqj8IoL42btlO9Ue645S8rVfB3npLnxhLFZzNXyQ9XYufeb
	 DXl5V7W4cZv+MchAcmYmLY0phTXQLk254eXOu8LcrmoN50ylGUuT+tlKU60QzZD+O6bQR
	 C/3KdekI8mGtMWcZn2rPZHlQt7UQkDjYUhLjDxrNNffwe4lWgEC1BXNFf2L+aV8i4/nkf
	 V9oXnH5iUVw/Bc8tqWeDwCYt0xn4b5EOAOGCwp3fYZlW5VAX2J95UlkXOnAMwE/a49BZ5
	 qhXSMIeTqUX15mHYfkXFQQhXyqPWA+HpaxcAb9aV0rJ3DFqA+w2MXeBRfHjw3I2iydw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797808398;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=DuDdWxpju9hFK5r5NBkZjD18QYfrNuPwBhRF+Mm8a0w=;
	b=eT/9Q4tXvfmzRbqu0aIqzFgCA5Zmm9TjLpXFMr1lbh1ChuSrlVght+Wkve6yRShpQXSS
	 O15xBjVNV6FUBTr2VtgYfDK7qD2V1V4Hf0U8NiGPRhrjddqLwvoJvW3ZkTYkxQoHS9scq
	 wyE6mkLeuUqqsKXAPeGtDxBihfj7ZzV6IEqw9bYC2q+S4aikoe9AhYJ5mjQDfH85W2XKF
	 Yba+E/lSpjas2UsAaykVUSQ0em5qI63CnrHeZLyXB5gaeZY8ch3dZgVXiDzDAPaXLxV+g
	 FqoE2PRGj2iv0eNi+rQ7QKssY+bjL48soAAogCxrjXF6Ftw1oIYMg2OVUr8fh2TvjQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JdzqkDNq;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C5B6606A681
	for <devicetree@vger.kernel.org>; Sun, 20 Dec 2026 23:13:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C5B6606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JdzqkDNq
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4efdb556955so129509f8f.3
        for <devicetree@vger.kernel.org>; Sun, 20 Dec 2026 15:13:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797808397; x=1798413197; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DuDdWxpju9hFK5r5NBkZjD18QYfrNuPwBhRF+Mm8a0w=;
        b=JdzqkDNqzrxn2F0lMWfrHUX7kIGzVKCUr6zXNTmS69b59tbNODqrlgoaCTy+bK8BCE
         jPYpTL7Duc/zsgLau3H93czILEVkXGlDHmcwe589I8EklEaKXI5Nxh3DdEuUJ307P7xp
         L0ppn0uwTosHufaZZKSLU7kG73dow43qL8kzcZ8+NXhJp3xbHrwsO6e4DzJEFN7be81X
         T721samf2ypjlsjzOZxPhDKksrHR9100g9l/p+iN9yvS5+4d89CGZszFcQE7kxP6kp7i
         Xjt4+IZaD2p9gdNizXY4MLhypZVKUxcvjsL8VvMNG44cl18HHk6vUYf+1Ly6QM1GwaM0
         iYcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797808397; x=1798413197;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DuDdWxpju9hFK5r5NBkZjD18QYfrNuPwBhRF+Mm8a0w=;
        b=YNJafuPKuTqd5uk9w7ySs/fsNEdZgp+S/XyCjTN3tKfGZPLNzqloQsT1fI1TI0wwOJ
         Kt5sn25DV2kDdkvhNkOaZSXcwJvdB3OPYevmr+BCGYFbCzc56dg1CXDjEgsA3Ti1ZxoZ
         E0Nu1og6vs+dcGAlpYcRCJXCwSevTuN0YkGScWZNxsqx3PYQpfznZJDnLOIVmUj7HASW
         77WgCWo6og1S8XA/Tolr4EoSHJFTV+f1sdC81K2AocvajDADeuZGPXNN0ZZhI1WXciCr
         GtsmIvUD7GE8TUf1bLEBrHaGxNWqIsJ2BuLPMdDcPbOSK8OqoJRYjuWF11GSrRsHS5dw
         QmJA==
X-Forwarded-Encrypted: i=1; AL+hErHTO/aK8TYK3LAn9tSt0ic3x7Vb9gy7YX69aWgiidfi57bOPxoXtBilvNCXi/ivo2RDCcxWFChfMxQ8@vger.kernel.org
X-Gm-Message-State: AB4q+uFTZHLiCwg+pXL+EI6+xJeyANXnaH2iIufzJ+AbddEGfO+pI/xX
	qcl0VLaVHaGOxcF8OpugjAgPCMU3RlX81K5UhiSoR1/E5BRnD/9j7wDP
X-Gm-Gg: AZFdTZc/S80AoAO/Bl0TUzWMxC67yxlqU/zQdg4YAvdJOO+Ca6cQW/4O69GYIFekWmK
	OLyelYbrE68dFKMY4pYUcGBhob4mVnD6qq/hh1Sa9pcH0nE/ODC5Wuf8IEm3KVEj0nrdVEsnIFI
	OkM0ChKeZySkdo0N/+TlAQl2jwYw2fjAU6isY8qfoX+EwE5cP9Sl2isqYDN/CGWO1SGDJdHT5Oq
	p5xueP/8ubyokH8JTzSd9q0eMXOkspuplVabFCkulFB+FAQRUuUJPcB7pXqPvQb4KgJndnG6851
	jx+HB7Six2v7Wr1PeMY29FoQ1F3cCg3kND/aU8SJIukE9moIZrVBSHKntjojYrqOJxUgfcENSVU
	I04qmI4dMdg/SqSjPRh0AJaCwEQ6qq3vaqZoA26AAymNm0leG8USJPz5rBE72hcoXzlIKmceAga
	UnOqIvzfU6PTFGQrC0CSzk9slvAj3Cm9nXMIyNz9F5eNjzoKI6bk+rzFThiLB6FmIBRw35Y58rG
	VKAeEDR/CdtFPwU2rlaRT4jVFFTL0TiPqoPrX3T9ouRHhsIit+5IE5dHRjb4Ur/l5dTTP7O2jsX
	usOrqo8pYUP4/9s2TWmUstL249lnhRrqaomC1AOy6YtqlQ8fbhzgO8g2iIVo1vtC0I86GTqsE6A
	T0HRWsRRrxlXE39fZgJ9vGrqV
X-Received: by 2002:a05:6000:186b:b0:4aa:8da8:4bbc with SMTP id ffacd0b85a97d-4eee1ccd8d8mr10104166f8f.36.1797808396585;
        Sun, 20 Dec 2026 15:13:16 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([2a01:e0a:104a:4d80:14c0:9448:1c38:77df])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee238c2f9sm13629084f8f.57.2026.12.20.15.13.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 15:13:16 -0800 (PST)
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
Subject: [PATCH v9 08/13] accel: rocket: Reset the NPU before detaching the IOMMU on timeout
Date: Mon, 21 Dec 2026 00:13:03 +0100
Message-Id: <20261220231308.40951-9-midgy971@gmail.com>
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

On a job timeout the NPU AXI master can be left wedged with
outstanding transactions. rocket_reset() detached the IOMMU group
before resetting the hardware, so iommu_detach_group() ->
__iommu_group_set_core_domain() asked the rk_iommu to stall and wait
for the in-flight transactions to drain. They never did, the stall
request timed out (-ETIMEDOUT) and the IOMMU core WARNed:

  WARNING: drivers/iommu/iommu.c:157 __iommu_group_set_core_domain
    iommu_detach_group
    rocket_reset
    rocket_job_timedout

Assert the core reset first: it quiesces the AXI master so the
following IOMMU detach completes cleanly. Move the detach after
rocket_core_reset() and out of the job_lock (it does not touch
in_flight_job).

While at it, close two races around the reset: hold a runtime PM
reference across rocket_core_reset() so autosuspend cannot gate the
clocks while the reset lines are asserted, and serialize the reset
and the detach against BO map/unmap with a new per-device reset_lock,
held by rocket_reset() around the reset+detach and by
rocket_ioctl_create_bo() / rocket_gem_bo_free_object() around the
pending check plus iommu_map_sgtable()/iommu_unmap(), so no IOMMU MMIO
can be issued while the AHB/AXI reset lines are asserted.  create_bo
fails with -EAGAIN while a reset is pending on any core (checked
before allocating the shmem pages, and again under the lock together
with the map), so userspace retries.  The pending check loops over
max_cores, not num_cores, so a partially unbound multi-core device
cannot skip live cores.

The device mutexes are initialized with drmm_mutex_init() so their
lifetime follows the DRM device (open fds/GEM BOs can outlive the
platform devres group of the last unbound core).

Fixes: 0810d5ad88a1 ("accel/rocket: Add job submission IOCTL")
Reviewed-by: Chaoyi Chen <chaoyi.chen@rock-chips.com>
Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 drivers/accel/rocket/rocket_device.c | 11 +++++-
 drivers/accel/rocket/rocket_device.h |  1 +
 drivers/accel/rocket/rocket_gem.c    | 51 ++++++++++++++++++++++++----
 drivers/accel/rocket/rocket_job.c    | 21 +++++++++---
 4 files changed, 71 insertions(+), 13 deletions(-)

diff --git a/drivers/accel/rocket/rocket_device.c b/drivers/accel/rocket/rocket_device.c
index 6753faca9..a678f77da 100644
--- a/drivers/accel/rocket/rocket_device.c
+++ b/drivers/accel/rocket/rocket_device.c
@@ -38,7 +38,16 @@ struct rocket_device *rocket_device_init(struct platform_device *pdev,
 	if (err)
 		return ERR_PTR(err);
 
-	err = devm_mutex_init(dev, &rdev->sched_lock);
+	/*
+	 * Tie the mutex lifetimes to the DRM device, not the platform
+	 * device: the devres group is released when the last core unbinds,
+	 * while GEM BOs of still-open fds can outlive it.
+	 */
+	err = drmm_mutex_init(ddev, &rdev->sched_lock);
+	if (err)
+		return ERR_PTR(-ENOMEM);
+
+	err = drmm_mutex_init(ddev, &rdev->reset_lock);
 	if (err)
 		return ERR_PTR(-ENOMEM);
 
diff --git a/drivers/accel/rocket/rocket_device.h b/drivers/accel/rocket/rocket_device.h
index 922d667cb..5a60bfdfe 100644
--- a/drivers/accel/rocket/rocket_device.h
+++ b/drivers/accel/rocket/rocket_device.h
@@ -16,6 +16,7 @@ struct rocket_device {
 	struct drm_device ddev;
 
 	struct mutex sched_lock;
+	struct mutex reset_lock;
 
 	const struct rocket_soc_data *soc_data;
 	struct rocket_core *cores;
diff --git a/drivers/accel/rocket/rocket_gem.c b/drivers/accel/rocket/rocket_gem.c
index 8f802df3e..995807250 100644
--- a/drivers/accel/rocket/rocket_gem.c
+++ b/drivers/accel/rocket/rocket_gem.c
@@ -14,12 +14,16 @@
 static void rocket_gem_bo_free(struct drm_gem_object *obj)
 {
 	struct rocket_gem_object *bo = to_rocket_bo(obj);
+	struct rocket_device *rdev = to_rocket_device(obj->dev);
 	struct rocket_vm *vm = bo->vm;
 	size_t unmapped;
 
 	drm_WARN_ON(obj->dev, refcount_read(&bo->base.pages_use_count) > 1);
 
-	unmapped = iommu_unmap(vm->domain, bo->mm.start, bo->size);
+	/* Don't unmap while a core reset is asserting the AHB/AXI lines. */
+	scoped_guard(mutex, &rdev->reset_lock) {
+		unmapped = iommu_unmap(vm->domain, bo->mm.start, bo->size);
+	}
 	drm_WARN_ON(obj->dev, unmapped != bo->size);
 
 	mutex_lock(&vm->lock);
@@ -65,9 +69,24 @@ int rocket_ioctl_create_bo(struct drm_device *dev, void *data, struct drm_file *
 	struct rocket_gem_object *rkt_obj;
 	struct drm_gem_object *gem_obj;
 	struct rocket_vm *vm;
+	struct rocket_device *rdev = to_rocket_device(dev);
 	struct sg_table *sgt;
+	unsigned int i;
 	int ret;
 
+	/*
+	 * Fail fast while a reset is pending on any core, before allocating
+	 * and faulting in the shmem pages (they would be discarded on the
+	 * -EAGAIN retry anyway).  The definitive check is below, under the
+	 * reset lock together with the map.
+	 */
+	scoped_guard(mutex, &rdev->reset_lock) {
+		for (i = 0; i < rdev->max_cores; i++) {
+			if (atomic_read(&rdev->cores[i].reset.pending))
+				return -EAGAIN;
+		}
+	}
+
 	shmem_obj = drm_gem_shmem_create(dev, args->size);
 	if (IS_ERR(shmem_obj))
 		return PTR_ERR(shmem_obj);
@@ -94,10 +113,26 @@ int rocket_ioctl_create_bo(struct drm_device *dev, void *data, struct drm_file *
 	if (ret)
 		goto err;
 
-	ret = iommu_map_sgtable(vm->domain,
-				rkt_obj->mm.start,
-				shmem_obj->sgt,
-				IOMMU_READ | IOMMU_WRITE);
+	/*
+	 * Don't program the IOMMU while a core reset is in progress:
+	 * rocket_core_reset() asserts the AHB/AXI lines and concurrent IOMMU
+	 * MMIO can be lost.  Hold the reset lock across the check and the map
+	 * so the reset cannot start in between; fail with -EAGAIN so
+	 * userspace retries.
+	 */
+	scoped_guard(mutex, &rdev->reset_lock) {
+		for (i = 0; i < rdev->max_cores; i++) {
+			if (atomic_read(&rdev->cores[i].reset.pending)) {
+				ret = -EAGAIN;
+				goto err_remove_node;
+			}
+		}
+
+		ret = iommu_map_sgtable(vm->domain,
+					rkt_obj->mm.start,
+					shmem_obj->sgt,
+					IOMMU_READ | IOMMU_WRITE);
+	}
 	if (ret < 0 || ret < args->size) {
 		drm_err(dev, "failed to map buffer: size=%d request_size=%u\n",
 			ret, args->size);
@@ -119,8 +154,10 @@ int rocket_ioctl_create_bo(struct drm_device *dev, void *data, struct drm_file *
 	return 0;
 
 err_unmap:
-	iommu_unmap(vm->domain,
-		    rkt_obj->mm.start, rkt_obj->size);
+	scoped_guard(mutex, &rdev->reset_lock) {
+		iommu_unmap(vm->domain,
+			    rkt_obj->mm.start, rkt_obj->size);
+	}
 
 err_remove_node:
 	mutex_lock(&vm->lock);
diff --git a/drivers/accel/rocket/rocket_job.c b/drivers/accel/rocket/rocket_job.c
index 454d465a3..21d0094d6 100644
--- a/drivers/accel/rocket/rocket_job.c
+++ b/drivers/accel/rocket/rocket_job.c
@@ -399,7 +399,7 @@ static void rocket_job_handle_irq(struct rocket_core *core)
 static void
 rocket_reset(struct rocket_core *core, struct drm_sched_job *bad)
 {
-	bool put_job_ref;
+	bool put_job_ref, pm_active;
 
 	if (!atomic_read(&core->reset.pending))
 		return;
@@ -424,13 +424,24 @@ rocket_reset(struct rocket_core *core, struct drm_sched_job *bad)
 	scoped_guard(mutex, &core->job_lock) {
 		put_job_ref = core->in_flight_job;
 
-		iommu_detach_group(NULL, core->iommu_group);
-
 		core->in_flight_job = NULL;
 	}
 
-	/* Proceed with reset now. */
-	rocket_core_reset(core);
+	/*
+	 * Reset first: a wedged AXI master would make the IOMMU detach stall
+	 * time out.  Hold a runtime PM reference while asserting the reset
+	 * lines so autosuspend cannot gate the clocks mid-reset.  The reset
+	 * also wipes the page-table base, so the domain is detached below to
+	 * force re-attach.
+	 */
+	scoped_guard(mutex, &core->rdev->reset_lock) {
+		pm_active = pm_runtime_get_if_active(core->dev) > 0;
+		rocket_core_reset(core);
+		if (pm_active)
+			pm_runtime_put_autosuspend(core->dev);
+
+		iommu_detach_group(NULL, core->iommu_group);
+	}
 
 	if (put_job_ref)
 		pm_runtime_put_autosuspend(core->dev);
-- 
2.39.5

