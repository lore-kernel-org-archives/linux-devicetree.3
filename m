Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797466668;
	b=3luvHP+81NVMvjhHtSGOyGTpkhqELdIDvPFdA1+DE5ge+5gsCR4D6jZ8h7wegGIGtViH
	 DxcxoVvZHAabP5oSjg1zg4Q0d3QS+uz9s74EPptTFzNC9c3+U8kuKqs8R/EOsQ66e47y1
	 fPD7xWhTrsalbS1yCrGjoeqNlUoI2CBtBerMJmgr5xd6NSPZi+CuHJvamohwjDg4eLolO
	 6kuD8SzOwt1qZ9Yj2K3lToyZU5CnrBboyzOkU7j+f7IM3Ie995q9wplFIP1nhA7c0lsVL
	 R0ctr5u/b8QEPFmy9Cq4dZyK/mz3ETU+ClaM9ARQ1jTz9EGxKv+phzvZS1/JOMcDC5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797466668;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=WtDohrwlHgpd76BcdRsyLbh+BbyaJRgVCMv6Wt+X/fo=;
	b=1O0bjAmEKHMU+kkCO8+Gg5blC38DBYIXxuSuQIEdP+YfxeDs84uuZbiLhXkEqIsUOeg2
	 rCVAGxkp5hFOG9WF+IWmEiFIPlD/F79Ib0j5Nbv3npW49G+EJd6F9btTy4lo5nI/u+mAJ
	 rrD/53uu6a/Ywiyvz8tQ6e9u8w2LfyqNeDDab6Mlx4eDYRBH9/InobkLJpkLUuguUVoUp
	 g40A2nKMx/88b+VlCBa1k3sauD8SvOsb81A9ZLCHMwVtVr24fT49aJzn3urlji0vdqsHO
	 ApMAEmagXV+3dTQ4UEnVA54qIPE0cpoK9HVvdd9GhO883cSMOIq+GsfOVuiTIC3go1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dmG8GUzr;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CC9B606A6B2
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 00:17:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4CC9B606A6B2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dmG8GUzr
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so1632535e9.2
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 16:17:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797466667; x=1798071467; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WtDohrwlHgpd76BcdRsyLbh+BbyaJRgVCMv6Wt+X/fo=;
        b=dmG8GUzrYKD6M+n1ESI5ntGZTBpJXxO17VmgRS3p037k0ElPm7g3nUXadu/GXzO2JD
         sCPicLYMCVZugN3uLy6Dz7Bl25pk7OobKm0GlAJsXeFfsfV9Xs5OMmK26hD+EZH+n46k
         PcUhu+6WPM4b3idgtTnXf6avHshVdOItQVsvRKQqf3H+EQ+SMw2TsZcNcb7EhUGZnN5Z
         Z8ghjQxi1kI2mtMIG5yjvx4my5K3MntCck17MRWqACmqwW1AE6J/CfgyNiHLTIwxL9HD
         g1ADBpxOghf6ahAZkqkgcmaUwMFjnupZpQgZoedZSzVyUikNdSG5Km4g+LEOxANZ/RmC
         p8BA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797466667; x=1798071467;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WtDohrwlHgpd76BcdRsyLbh+BbyaJRgVCMv6Wt+X/fo=;
        b=j6jjGKuiaT77vpKVnzeFj9dK/i5jJZ3Bq20K22yZIGywlBNLgf4GIey/NVZers1vOX
         D/O+SeBMyYOnuMcR90uATNfjCsNWlyo0RHbghKdoJleJWBQ5ejfujVAsyHquwQ8w6kX3
         PdxAFk2UOJmAHYf7y+gwQdeQfwxNwA3vUYAZAthPKDAzSmjOU3YyRWnDatuVzZ3ztqa5
         BS/wXhieF5LCyd0avu2U3P7a/jYaHwY4pMRGgpyXHCN/OqA+KN2jCwGFxIT4bmhzkZ8y
         a9tqM8iur2Uo6N1R4P6+UPgk+rP+7IEnCATKAOhvMjrycsFW7e76PybEdiJKHS1R/h28
         rYlA==
X-Forwarded-Encrypted: i=1; AL+hErFg00xeJ61hYxQY/vBr6CS31oxDWiPykXi4CuJQM9IOy0z/wqc8itrWwJ/5T1R1a7Zj4BLuRUVb3Pvl@vger.kernel.org
X-Gm-Message-State: AB4q+uEY4Crwe4BipkBE7FkjPy1kt7aiBk4FoDeisEdq1c+scEN71I+P
	K48Bp+ub3/cmgtdGaRGW7QCGVE3ovBR6ILDUP8IvdFiN9gDpvkvQAbUq
X-Gm-Gg: AZFdTZftO3V0TWJZFUdHzVw0rnx+TJYBazmSwE8AM9lMKTCA279GPhe+plIQvg81Oef
	6bWuP43zYPfGU0HwhOROstQr2cOtcSUhlF94bMYU3cjT3cSyEAMLw/ormZmFdRP40bdRZwld5Ce
	kLYuo1aueSt16xrek53YTJENQIWuq3Vqg+7ilKd/ZrTJ6XDHaCQWcseHo6BGauk7pWSvsRVylLL
	MKx78sHy/WaIdo7MFREx0/17kxAzcTOqyzi5+X81gfJpVCiJl7aFyMe3PSf4uDulyHzhA2YY3JI
	SXRQrZplgdg+7PfGoW/4DcOYYkV+ajBKlKazHTowhz2K61lohCjH0teR3sKXnt7vRxd8fYR7md3
	a3e3ZBReul7edMTlgBPTDEfoFGmuXN5ovJknQ0qHCsce515ffS+7p7tSbo6q7JfMW0rjMuGnoMi
	U3tMjDCVc/jD0Eka+I5tcXOISACWDLO0KEZ/SfQmw3BlHMeD+AI23h2lMlHXodB4fk7r7nxgkr4
	R5v56GSsMqnlTcDTXf1oJHvjMwi76ugF+ex5n2ER0bYS3bQ9A6E+FueLCl1EfXhKvAJfd7bPNEP
	3g5jzdALPHvVvcrIBphxIt3NXvU8qUrWln+H/2VXdz/y5wYll2Vv+KWrA/TibZ2HHZrsmMkc0/X
	dOQ7qClqdlej6GFt4nSHiRqbP
X-Received: by 2002:a05:600c:8010:b0:4bd:8131:517f with SMTP id 5b1f17b1804b1-4bd9e0c00camr2246525e9.21.1797466666608;
        Wed, 16 Dec 2026 16:17:46 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([2a01:e0a:104a:4d80:14c0:9448:1c38:77df])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89e530sm9327172f8f.10.2026.12.16.16.17.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 16:17:46 -0800 (PST)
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
Subject: [PATCH v8 09/13] accel: rocket: Keep the IOMMU domain attached across jobs
Date: Thu, 17 Dec 2026 01:17:31 +0100
Message-Id: <20261217001735.3242899-10-midgy971@gmail.com>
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

Re-attaching the IOMMU domain on every job toggles the rk_iommu
stall/reset handshake on an idle NPU MMU, which is slow and noisy, so
attach the job's domain only when it differs from the one already
attached, and keep it attached across jobs.

Caching the raw struct iommu_domain pointer is not safe, though: the
domain is freed by rocket_vm_destroy() when the last reference on the
VM goes away (typically when the client closes its DRM fd), which can
happen while the core still has the domain attached, leaving a
dangling pointer in the core and in the rk_iommu (use-after-free on
the next attach/detach, plus the WARN_ON in rk_iommu_domain_free()).

So cache the struct rocket_vm pointer instead and hold a kref
reference on it for as long as its domain is attached: take the
reference after a successful iommu_attach_group() and drop it right
after every detach via rocket_core_detach_vm() (domain switch, job
timeout reset, and core teardown), clearing the cached pointer at
the same time so a failed re-attach cannot leave a stale entry.

All accesses to core->attached_vm (job run, reset, core fini,
postclose) are serialized with a new per-core vm_lock, so concurrent
fd close and job submission cannot double-put the VM.
rocket_postclose() detaches the closing fd's VM from any core still
holding it -- unless a job is in flight on that core, in which case
the detach is deferred (the next job or reset switches VMs anyway), so
we never detach mid-DMA.

Tear down in the opposite order in rocket_core_fini(): stop the
scheduler first, then take a runtime PM reference (which also resumes
the IOMMU through the device link), synchronize the IRQ and quiesce the
AXI master with a core reset under the reset lock, then detach under the
VM lock, and put the PM reference synchronously so the clocks are
really off before pm_runtime_disable().  (No disable_irq(): the IRQ
line is shared between cores, and disabling it here would unbalance
the disable count for the next user.)

Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 drivers/accel/rocket/rocket_core.c | 41 +++++++++++++++++++++++++++-
 drivers/accel/rocket/rocket_core.h | 12 +++++++++
 drivers/accel/rocket/rocket_drv.c  | 23 ++++++++++++++++
 drivers/accel/rocket/rocket_drv.h  |  6 +++++
 drivers/accel/rocket/rocket_job.c  | 43 +++++++++++++++++++++++-------
 5 files changed, 115 insertions(+), 10 deletions(-)

diff --git a/drivers/accel/rocket/rocket_core.c b/drivers/accel/rocket/rocket_core.c
index 1d96db868..85e532c1e 100644
--- a/drivers/accel/rocket/rocket_core.c
+++ b/drivers/accel/rocket/rocket_core.c
@@ -6,12 +6,14 @@
 #include <linux/dev_printk.h>
 #include <linux/dma-mapping.h>
 #include <linux/err.h>
+#include <linux/interrupt.h>
 #include <linux/iommu.h>
 #include <linux/platform_device.h>
 #include <linux/pm_runtime.h>
 #include <linux/reset.h>
 
 #include "rocket_core.h"
+#include "rocket_drv.h"
 #include "rocket_job.h"
 
 int rocket_core_init(struct rocket_core *core)
@@ -98,13 +100,50 @@ int rocket_core_init(struct rocket_core *core)
 	return 0;
 }
 
+/* Caller must hold core->vm_lock. */
+void rocket_core_detach_vm(struct rocket_core *core)
+{
+	if (!core->attached_vm)
+		return;
+
+	iommu_detach_group(NULL, core->iommu_group);
+	rocket_vm_put(core->attached_vm);
+	core->attached_vm = NULL;
+}
+
 void rocket_core_fini(struct rocket_core *core)
 {
+	/*
+	 * Stop the scheduler before tearing down the IOMMU so an in-flight
+	 * job can no longer touch the (about to be detached) domain.
+	 */
+	rocket_job_fini(core);
+
+	/*
+	 * Quiesce the core under the reset lock so no BO map/unmap can race
+	 * the reset, then detach under the VM lock.  Take a runtime PM
+	 * reference first (which also resumes the IOMMU through the device
+	 * link), synchronize the IRQ, and put the reference synchronously so
+	 * the clocks are really off before pm_runtime_disable().  The IRQ is
+	 * not disabled here: the line is shared between cores and that would
+	 * unbalance the disable count for the next user.
+	 */
+	if (pm_runtime_enabled(core->dev))
+		pm_runtime_resume_and_get(core->dev);
+	synchronize_irq(core->irq);
+	scoped_guard(mutex, &core->rdev->reset_lock) {
+		rocket_core_reset(core);
+	}
+	scoped_guard(mutex, &core->vm_lock) {
+		rocket_core_detach_vm(core);
+	}
+	if (pm_runtime_enabled(core->dev))
+		pm_runtime_put_sync(core->dev);
+
 	pm_runtime_dont_use_autosuspend(core->dev);
 	pm_runtime_disable(core->dev);
 	iommu_group_put(core->iommu_group);
 	core->iommu_group = NULL;
-	rocket_job_fini(core);
 }
 
 void rocket_core_reset(struct rocket_core *core)
diff --git a/drivers/accel/rocket/rocket_core.h b/drivers/accel/rocket/rocket_core.h
index 2fd114adb..6ab62b08d 100644
--- a/drivers/accel/rocket/rocket_core.h
+++ b/drivers/accel/rocket/rocket_core.h
@@ -12,6 +12,8 @@
 
 #include "rocket_registers.h"
 
+struct rocket_vm;
+
 /**
  * struct rocket_soc_data - per-SoC configuration data
  * @num_cores: Number of NPU cores in this SoC.
@@ -63,10 +65,19 @@ struct rocket_core {
 	struct reset_control_bulk_data resets[2];
 
 	struct iommu_group *iommu_group;
+	/*
+	 * VM whose IOMMU domain is currently attached to this core.  A
+	 * reference on the VM is held for as long as its domain is attached,
+	 * so the domain cannot be freed under us when a client closes its fd.
+	 */
+	struct rocket_vm *attached_vm;
 
 	struct mutex job_lock;
 	struct rocket_job *in_flight_job;
 
+	/* Serializes accesses to @attached_vm. */
+	struct mutex vm_lock;
+
 	spinlock_t fence_lock;
 
 	struct {
@@ -83,5 +94,6 @@ struct rocket_core {
 int rocket_core_init(struct rocket_core *core);
 void rocket_core_fini(struct rocket_core *core);
 void rocket_core_reset(struct rocket_core *core);
+void rocket_core_detach_vm(struct rocket_core *core);
 
 #endif
diff --git a/drivers/accel/rocket/rocket_drv.c b/drivers/accel/rocket/rocket_drv.c
index ac38dcde7..a90342fec 100644
--- a/drivers/accel/rocket/rocket_drv.c
+++ b/drivers/accel/rocket/rocket_drv.c
@@ -121,8 +121,31 @@ static void
 rocket_postclose(struct drm_device *dev, struct drm_file *file)
 {
 	struct rocket_file_priv *rocket_priv = file->driver_priv;
+	struct rocket_device *rdev = to_rocket_device(dev);
+	unsigned int i;
 
 	rocket_job_close(rocket_priv);
+
+	/*
+	 * Detach the closing fd's VM from any core still holding it, so the
+	 * domain's page tables are not pinned until the next job on that
+	 * core.  Skip cores with an in-flight job: detaching mid-DMA would
+	 * fault the walker; the next job or reset switches VMs anyway.
+	 */
+	for (i = 0; i < rdev->num_cores; i++) {
+		struct rocket_core *core = &rdev->cores[i];
+
+		scoped_guard(mutex, &core->vm_lock) {
+			if (core->attached_vm != rocket_priv->vm)
+				continue;
+			scoped_guard(mutex, &core->job_lock) {
+				if (core->in_flight_job)
+					continue;
+			}
+			rocket_core_detach_vm(core);
+		}
+	}
+
 	rocket_vm_put(rocket_priv->vm);
 	kfree(rocket_priv);
 	module_put(THIS_MODULE);
diff --git a/drivers/accel/rocket/rocket_drv.h b/drivers/accel/rocket/rocket_drv.h
index 7069ececf..9dc11227b 100644
--- a/drivers/accel/rocket/rocket_drv.h
+++ b/drivers/accel/rocket/rocket_drv.h
@@ -6,6 +6,7 @@
 
 #include <drm/drm_mm.h>
 #include <drm/gpu_scheduler.h>
+#include <linux/kref.h>
 
 #include "rocket_device.h"
 
@@ -31,4 +32,9 @@ struct rocket_file_priv {
 struct rocket_vm *rocket_vm_get(struct rocket_file_priv *rocket_priv);
 void rocket_vm_put(struct rocket_vm *vm);
 
+static inline void rocket_vm_hold(struct rocket_vm *vm)
+{
+	kref_get(&vm->kref);
+}
+
 #endif
diff --git a/drivers/accel/rocket/rocket_job.c b/drivers/accel/rocket/rocket_job.c
index 288bd6452..6a4cc1f58 100644
--- a/drivers/accel/rocket/rocket_job.c
+++ b/drivers/accel/rocket/rocket_job.c
@@ -11,6 +11,7 @@
 #include <linux/interrupt.h>
 #include <linux/overflow.h>
 #include <linux/iommu.h>
+#include <linux/kref.h>
 #include <linux/platform_device.h>
 #include <linux/pm_runtime.h>
 
@@ -349,9 +350,24 @@ static struct dma_fence *rocket_job_run(struct drm_sched_job *sched_job)
 	if (ret < 0)
 		goto err_put_fences;
 
-	ret = iommu_attach_group(job->vm->domain, core->iommu_group);
-	if (ret < 0)
-		goto err_put_pm;
+	/*
+	 * Keep the domain attached across jobs; re-attach only on change,
+	 * to avoid the rk_iommu stall handshake on every job.  Hold a VM
+	 * reference while attached so fd close cannot free the domain
+	 * underneath us.
+	 */
+	scoped_guard(mutex, &core->vm_lock) {
+		if (core->attached_vm != job->vm) {
+			rocket_core_detach_vm(core);
+
+			ret = iommu_attach_group(job->vm->domain, core->iommu_group);
+			if (ret < 0)
+				goto err_put_pm;
+
+			rocket_vm_hold(job->vm);
+			core->attached_vm = job->vm;
+		}
+	}
 
 	scoped_guard(mutex, &core->job_lock) {
 		core->in_flight_job = job;
@@ -388,7 +404,6 @@ static void rocket_job_handle_irq(struct rocket_core *core)
 				return;
 			}
 
-			iommu_detach_group(NULL, core->iommu_group);
 			dma_fence_signal(core->in_flight_job->done_fence);
 			pm_runtime_put_autosuspend(core->dev);
 			core->in_flight_job = NULL;
@@ -434,12 +449,21 @@ rocket_reset(struct rocket_core *core, struct drm_sched_job *bad)
 	 * also wipes the page-table base, so the domain is detached below to
 	 * force re-attach.
 	 */
-	pm_active = pm_runtime_get_if_active(core->dev) > 0;
-	rocket_core_reset(core);
-	if (pm_active)
-		pm_runtime_put_autosuspend(core->dev);
+	scoped_guard(mutex, &core->rdev->reset_lock) {
+		pm_active = pm_runtime_get_if_active(core->dev) > 0;
+		rocket_core_reset(core);
+		if (pm_active)
+			pm_runtime_put_autosuspend(core->dev);
 
-	iommu_detach_group(NULL, core->iommu_group);
+		/*
+		 * The reset wipes the IOMMU page-table base, so drop the
+		 * attached domain to force the next job to re-attach and
+		 * reprogram it.
+		 */
+		scoped_guard(mutex, &core->vm_lock) {
+			rocket_core_detach_vm(core);
+		}
+	}
 
 	if (put_job_ref)
 		pm_runtime_put_autosuspend(core->dev);
@@ -520,6 +544,7 @@ int rocket_job_init(struct rocket_core *core)
 	INIT_WORK(&core->reset.work, rocket_reset_work);
 	spin_lock_init(&core->fence_lock);
 	mutex_init(&core->job_lock);
+	mutex_init(&core->vm_lock);
 
 	core->irq = platform_get_irq(to_platform_device(core->dev), 0);
 	if (core->irq < 0)
-- 
2.39.5

