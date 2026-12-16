Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797414831;
	b=SRBuVYPCLaC9d/3ITl+uTrbJNrdSOrBpi2StsA5t4XlLbXhfEixkD5wCPrmnAxYSm5VA
	 tPssVB2PMY1jREPSi9j9AMNXP5DHCo0VSznet4MG3iT6uHKi53xIZOJbS3vYrnZWB+Cqh
	 HKjWYN8SbFTGS63jMmjLNgjnB1C2Tz/+uTus4paGZcN7ehGM3FuANjbsMbUOmM+PX3ecr
	 ksBH64i4hF0aX3QSijRlK9Ho982pA5UteC6mIgnVUj908c/9XoSESTYtEW2B6AxwWj/Lg
	 5ZL5UeSbEIGFQa581gNyk4GsiINHDatdLpRVzQlkgOsgHFAF1djAkGq0bkPuycGYw7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797414831;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=qUuTTdbt6v7AoJO/OuRnTc9emB/FSUy0x2SrhixuOCg=;
	b=vI8NcQqS20+nrsQb/a8jiK2bmbP6DBDykAzalmzWGXexwEZp01u8VWYEm2GuCcTcRhx8
	 cCqq+ys45ya2TUnX55ZShxFIhbLhWGD85z73/VN8hQ3bkl4WbpnFxdDxsTAGFpt6syQL+
	 3+Pg0fnr4AGK6Sgn8V/K4QPrshU9JUp9Xi9Xo5Mi/rbAyIN5WvNUJbTrS7x7QHFxzPryB
	 ypOtJk9cQbt8EfAT4aTBssnSdkHudaV2uos0WqTzKviLkGnt2YdrNWUWvzeZA59kGbFaT
	 mGA71mvYjxH6Ki7p9DSmMu2rq22O9s3pBv0b+IXXc88J3vXpuD2bN1rc/jaSzt+6NFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Qk6UTDRj;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D147B60A2600
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 09:53:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D147B60A2600
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Qk6UTDRj
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4ac109a8a12so1277702f8f.3
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 01:53:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797414829; x=1798019629; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=qUuTTdbt6v7AoJO/OuRnTc9emB/FSUy0x2SrhixuOCg=;
        b=Qk6UTDRj1wEk5mh+odG0f5PhQ9VG4HGklI0PmXz8y65aniEZz7/XcCCKZVgKv+JeV/
         3z6BZSnfUXIOab/QlETn1vDrp+f2fp4WVuTq2kxExRcyRWegI/Uej++InZ5Hlese3npu
         Mi/PSpJoiy+8CeXkSnxfPitKOAifm0kR5N/RuhSmfuY16mHpmMCG6+BPzVKmAbXs6CjH
         xL7x7OM004HnwOb/BjAOPTTSvXkeuXYu6edCBs/rpcAMOn7jY5kiwY6Qc645RzaBnXEH
         g60PHp5NsfMf3pkO0V8kn8HAi4Kh/eAJ1ZRxnzLFpmxV39qajXgrPRCKxla3gnMEg4WT
         80uQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797414829; x=1798019629;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qUuTTdbt6v7AoJO/OuRnTc9emB/FSUy0x2SrhixuOCg=;
        b=AjQPdwKNUk03EFIf5PhGVpe7ihruwUMIFSs7pzbZXfr5/GMTYEAlgyXpnwD7fWOewM
         oaZCtzG/ti71/hOdO3zooobj3SSF67nak/GO/zNGsKbCOOYeeQrNmN7qApuPHP9EA5qR
         DBd5gWgFEyUW2GNnXQ2t4XXiviwSW8uggbgmW6io7YD2n1V6BPFuQt9h9960kUkoFHF4
         +4qBXoveqfuk+qIp316KnTs2uZC3M39nFbDVW5hbMkGKCrHn1NVETc34Lj3q8CtjxuhH
         Mt5E5DMuwmdDy3sYKqS/ZmX19Z5u2+bzX1oZlNc56/UCX+6xtLOEs3ymUkwo+eBcpCT7
         iIXg==
X-Forwarded-Encrypted: i=1; AL+hErESh+bzIb0zjvzAiFzjVY8r7G8sEJcdSEdJsUeLI5dpCBNs0Yw0wlMVS3iZzIcd1fp3nd3cQzfPxg0R@vger.kernel.org
X-Gm-Message-State: AB4q+uEfNZqZksMYfHjst4FnGzwqMJPEwGH4zTs6W9MUNFc9eFjDr8eD
	6B6VfKl7+cWOjs55Efbg6tKtMMaXjGq9ehYDJQ63FAaTS9K12frQjAgQ
X-Gm-Gg: AZFdTZeHDaij4BOP+R661XRHViCWYQTmuRFLWOd08yEo9Um/sAW8JKalvJyo7t3RhIa
	kPlYTWRM9udz1RMa/IgxlmJ4kjNhTmyeu7DvP+kDkaJo6pFwwNMKOkkYD+XrIPgBmsgcufsdv9R
	A4ogA0jMon5jFx3/PdCSj80xCRZJDRPCb3+WB39ZtNTDQTE7NX03bUjZFqlaoY3zLUW4Y+DxA+I
	1qdpnIqUJIcrAl3Ec3dSnsIAlcAJmaFL2nj9SgYR0Lv0y9P5b5ln1sVzxd/YyMyNvXuUlaH8W+T
	LZA4rUJgUM4+ivwwwssWGgXa9tBg3S/MtSDM9vpw4MXZZBjSVE8NC+ap3H+GnMsi+vFK1sx++yk
	/XCO5n/xpEk39KU+9FUXhxz2fG3DAonrclH4+vH+83+llPrtU8WlyuFkE6ztkwZMZ75E1Hlqmez
	smr2BSne9bkRb6B9xTGGY/PMNWAbiwkaZt83pxVaJraF2T12JBl4+UUjJZAKNi2L4nyb5RE2cr6
	lT6Vs/n1kIRw1XZp+xZhcIxNUll0ewlnCssGKz7ijpzV8/uw0OYLKBdzivVvEQ01k+dD5/uJX8v
	VYNozH4IhPAvoiZ5PTrfmMB0C/C92VrrDdM4eXLKqaWRXxyRWAAoCXyAdhZvk9tPIzcDxdsiWs0
	YQdMXDllb08/bFN7bwMiGkkMNFl/m7vzssIACo7SGNg==
X-Received: by 2002:a05:600c:4e14:b0:4bd:83a7:2ff4 with SMTP id 5b1f17b1804b1-4bd92cfd228mr38891585e9.11.1797414829232;
        Wed, 16 Dec 2026 01:53:49 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd93488252sm38005115e9.3.2026.12.16.01.53.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 01:53:48 -0800 (PST)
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
Subject: [PATCH 08/13] accel: rocket: Reset the NPU before detaching the IOMMU on timeout
Date: Wed, 16 Dec 2026 10:53:38 +0100
Message-Id: <20261216095343.2504526-9-midgy971@gmail.com>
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
clocks while the reset lines are asserted, and make
rocket_ioctl_create_bo() fail with -EAGAIN while a reset is pending on
any core, so a concurrent iommu_map_sgtable() cannot issue IOMMU MMIO
while the AHB/AXI reset is asserted.

Fixes: 0810d5ad88a1 ("accel/rocket: Add job submission IOCTL")
Reviewed-by: Chaoyi Chen <chaoyi.chen@rock-chips.com>
Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 drivers/accel/rocket/rocket_gem.c | 14 ++++++++++++++
 drivers/accel/rocket/rocket_job.c | 17 +++++++++++++----
 2 files changed, 27 insertions(+), 4 deletions(-)

diff --git a/drivers/accel/rocket/rocket_gem.c b/drivers/accel/rocket/rocket_gem.c
index 8f802df3e..7ce991771 100644
--- a/drivers/accel/rocket/rocket_gem.c
+++ b/drivers/accel/rocket/rocket_gem.c
@@ -65,7 +65,9 @@ int rocket_ioctl_create_bo(struct drm_device *dev, void *data, struct drm_file *
 	struct rocket_gem_object *rkt_obj;
 	struct drm_gem_object *gem_obj;
 	struct rocket_vm *vm;
+	struct rocket_device *rdev = to_rocket_device(dev);
 	struct sg_table *sgt;
+	unsigned int i;
 	int ret;
 
 	shmem_obj = drm_gem_shmem_create(dev, args->size);
@@ -94,6 +96,18 @@ int rocket_ioctl_create_bo(struct drm_device *dev, void *data, struct drm_file *
 	if (ret)
 		goto err;
 
+	/*
+	 * Don't program the IOMMU while a reset is pending on any core:
+	 * rocket_core_reset() asserts the AHB/AXI lines and concurrent IOMMU
+	 * MMIO can be lost.  Fail with -EAGAIN so userspace retries.
+	 */
+	for (i = 0; i < rdev->num_cores; i++) {
+		if (atomic_read(&rdev->cores[i].reset.pending)) {
+			ret = -EAGAIN;
+			goto err_remove_node;
+		}
+	}
+
 	ret = iommu_map_sgtable(vm->domain,
 				rkt_obj->mm.start,
 				shmem_obj->sgt,
diff --git a/drivers/accel/rocket/rocket_job.c b/drivers/accel/rocket/rocket_job.c
index 454d465a3..288bd6452 100644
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
@@ -424,13 +424,22 @@ rocket_reset(struct rocket_core *core, struct drm_sched_job *bad)
 	scoped_guard(mutex, &core->job_lock) {
 		put_job_ref = core->in_flight_job;
 
-		iommu_detach_group(NULL, core->iommu_group);
-
 		core->in_flight_job = NULL;
 	}
 
-	/* Proceed with reset now. */
+	/*
+	 * Reset first: a wedged AXI master would make the IOMMU detach stall
+	 * time out.  Hold a runtime PM reference while asserting the reset
+	 * lines so autosuspend cannot gate the clocks mid-reset.  The reset
+	 * also wipes the page-table base, so the domain is detached below to
+	 * force re-attach.
+	 */
+	pm_active = pm_runtime_get_if_active(core->dev) > 0;
 	rocket_core_reset(core);
+	if (pm_active)
+		pm_runtime_put_autosuspend(core->dev);
+
+	iommu_detach_group(NULL, core->iommu_group);
 
 	if (put_job_ref)
 		pm_runtime_put_autosuspend(core->dev);
-- 
2.39.5

