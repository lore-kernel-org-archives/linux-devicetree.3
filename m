Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797808400;
	b=NsvQj4aowlLLkAI529uiFR5LW4XoxYmxWX2nx15Wo7cWVkg3+77y9z96sZul44resTeF
	 LvUwiMNI0CL9RPogAQqs/ORYYt3xvWDrb09FbFW1U64g9KvuPxLsYou0W1NL0Hc2qocW0
	 Vo3L542rVJks0S/Obq62lnszAHQjNEHcYE9wHqckJXmb11XyABVvz4OQFB9qDra6wu/a6
	 JeK5t7S1gKnYYzh5r/AiPQX3N62xAGt4iVsUCRq1ZlkMVkpfujt/D6ViphZ1QlJlUu1Nw
	 kkFK1MMdusS14LOupD6HL0oZJZ5wCORm4ignadfvaAkyl+C36K022tv2RdrRT391O0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797808400;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=JElX+jm7wo92ncwRWNj+qRK65UZ0KhCiyhbBek01QME=;
	b=tymxHAprCBh8xbJSMsaZSXv029KKUoOmygs7x9INAOHTp2To9qS+vEiwjFRzG1eotW63
	 IYkL2iRtXyFfpfxsiTRXqk7pBHHyleJXbNtfkZScbPawlabx/eFGy6M+lL7BcXhcddyb2
	 2uIv5zvVdSRXCyI7l4kix7CMGQ4TG9o2xf4hxrNNtldhwtxI9njmTyLhKXkHIm/GCBK4A
	 hhsJ52MYmXecvEilLbV0tWMDAtqbdQDty/WEMbseFWCVlmBkEGp3OqSOuE5IjZN9JIZ6I
	 8LA5xilL1bzFALKWzdEJ36JJ1md8h5ND5n5rYuW5ab6NfXpg9EduzugpSzp1QxRTF3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xGzhNaXw;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43F27606A6A3
	for <devicetree@vger.kernel.org>; Sun, 20 Dec 2026 23:13:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43F27606A6A3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xGzhNaXw
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4efa36da9ccso434087f8f.0
        for <devicetree@vger.kernel.org>; Sun, 20 Dec 2026 15:13:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797808398; x=1798413198; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JElX+jm7wo92ncwRWNj+qRK65UZ0KhCiyhbBek01QME=;
        b=xGzhNaXw68nLaUd2W/rohzmmSj7BUyvOmptVBduxoQi1+OAA2VfRO7hciF5TyTuZex
         viPch7IQU64o98pxPQvjDpLX5igqeUa3Vz1x981oO2nf5nyhdmBfmKguT0+MQAguQdRw
         pM4YVdZDWvo+qFMNDGgVphfeFQA7mJY/4mYZldgJmHFG480Gr0g0sU4o4aFzGG2vvfhw
         oajBOZrXS4upFIAUKBooKiIObWCmevzMWKxXknSZQCdMzyHFAp3JgWW7knpb/gCptgFh
         L8bom1ReB/65zuMI8BkpspILLbYo+spttdqvcQ3z9sNp8zTjkaVW+IG47Tuhbtp3MmSr
         tHjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797808398; x=1798413198;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JElX+jm7wo92ncwRWNj+qRK65UZ0KhCiyhbBek01QME=;
        b=SKtBhoX3azdMwplUx206iTb5q/GlAuY2EVZGe9PI1mkiUkwUEWk7SaBK6ZrOJWOtSN
         YwsnFKdTcjjOKpKkfVm8K++Z2S5KXrORX9DJcy7WbW8lflmcfwaB9ckzGP/eF+L4GQwW
         SISgaOl2QDUJvRF5ZZvIRhsTQv7ZvpQHlgDC6RAn7kcbJRGQvhfWGYMejLaSrWyJ8Lva
         DLSpu31Vd9aZYoL46TY1GhiyjG/QrTEzxPvUtYcg2RmNVBfjkJibM5Dah47316t6yRDe
         ynF50KSZQ8Fyx9nIM6aCBiWZAgv3goHlX0zkK3RolXxoUrVs+V5+FZfw1ehceF52Pbxw
         /DNg==
X-Forwarded-Encrypted: i=1; AL+hErESLpPh9y6BlLNjCUl2IkVvmFMBF7c/MTskBISoWerRh6/rr3J9k5XbN3DKZf1400TbnVt4dH9qPR/Q@vger.kernel.org
X-Gm-Message-State: AB4q+uFTTikvZtoDdk9+RbeoC9upDnKR66pkPw5jTr49bWmSDCkN/u7U
	CGuvA0KLTP2M2ebmSTl/keR6RhnzVyr+wf34hz/rhp7EUDywLr3zOYGc
X-Gm-Gg: AZFdTZeNa29MF2rAF323mWyIDmqdT6c6BV4r/qRK+poLkSIdF0UnzhLEeZFjeH30+Ql
	lUtGxp8ZV0juvpiYj0xqdQ+zRZwx+lpS+CCWbyFRjAJ2akmafgP4F2Ih12PAt2gYoFRlAkIgLQ1
	71p24xj1xhkUU2aWbL55NLw1NosjmXrLccyHW+PHQW3ZaWySUdSOw52oKubLkrnmuUOL5NU/mNM
	s9krkTQF5rnVrCkwaCanttFOIV1W/8sRUXsn1eZLN9UQ7bHm4Ga4H5yOcSfXfZQlsZZVn2LsXPI
	SaEnNHzKwyfB6tqaIb4zX7dZ7nb+7rgHtVfWfEcM0m0PDFf2JgeFwP+gHphBUIolPtzbhNhnH0F
	O5rmOEbM+Xnc844j/Z1sR2cn9v6Ha57+QfOCREBO1UoxXbbxxlehqfkZH+j2IJAUWvfpJJlcTS0
	u+DS46AvAp9zApI5WnIsCSqxZyOImjso1L0poR5l/qjQW6AiCo/rWzhDsIam4EilOm2S8F6lMfF
	KOXbW9f7Wey7FN8CkfDYbw52CzUT8zhiCE4BF4XVkwmxFWDZcHeqMiK+CxuIep/hhtkkbR+3KPr
	vY4CgfiTb5hrWzPWHW6RQztS9/rdCn2Va6y338oEsdXWUqudbFnY7YhanTibc9JxVCwN248P3X7
	P15S5Tiq0exiWSfakn1HEUdv/
X-Received: by 2002:a05:6000:2383:b0:4ef:21d8:f25d with SMTP id ffacd0b85a97d-4ef21d8f470mr8186107f8f.50.1797808397587;
        Sun, 20 Dec 2026 15:13:17 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([2a01:e0a:104a:4d80:14c0:9448:1c38:77df])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee238c2f9sm13629084f8f.57.2026.12.20.15.13.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 15:13:17 -0800 (PST)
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
	Midgy BALON <midgy971@gmail.com>,
	Weihong Guan <weihong.guan@gmail.com>
Subject: [PATCH v9 09/13] accel: rocket: Keep the IOMMU domain attached across jobs
Date: Mon, 21 Dec 2026 00:13:04 +0100
Message-Id: <20261220231308.40951-10-midgy971@gmail.com>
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

rocket_core_detach_vm() additionally waits for any in-progress
runtime resume of the core (which runs rk_iommu_resume() ->
rk_iommu_enable() on the attached domain through the device link)
before detaching, so the domain cannot be freed while the IOMMU is
still reading it.

All accesses to core->attached_vm (job run, reset, core fini,
postclose) are serialized with a new per-core vm_lock, so concurrent
fd close and job submission cannot double-put the VM.
rocket_postclose() detaches the closing fd's VM from any core still
holding it -- unless a job is in flight on that core, in which case
the detach is deferred (the next job or reset switches VMs anyway), so
we never detach mid-DMA.  The postclose loop holds the device
reset_lock (so the detach cannot race a core reset), iterates over
max_cores, and never uses continue inside a scoped_guard (it would
bind to the guard's own loop and fall through to the detach).

Tear down in the opposite order in rocket_core_fini(): stop the
scheduler first, then take a runtime PM reference (which also resumes
the IOMMU through the device link), mask and clear the NPU interrupts
and synchronize the IRQ, quiesce the AXI master with a core reset
under the reset lock, then detach under the VM lock, and put the PM
reference synchronously so the clocks are really off before
pm_runtime_disable().  (No disable_irq(): the IRQ line is shared
between cores, and disabling it here would unbalance the disable
count for the next user.)

Signed-off-by: Midgy BALON <midgy971@gmail.com>

Tested-by: Weihong Guan <weihong.guan@gmail.com> # RK3588, on the v8 version of this patch
---
 drivers/accel/rocket/rocket_core.c | 66 +++++++++++++++++++++++++++++-
 drivers/accel/rocket/rocket_core.h | 12 ++++++
 drivers/accel/rocket/rocket_drv.c  | 31 ++++++++++++++
 drivers/accel/rocket/rocket_drv.h  |  6 +++
 drivers/accel/rocket/rocket_job.c  | 32 ++++++++++++---
 5 files changed, 141 insertions(+), 6 deletions(-)

diff --git a/drivers/accel/rocket/rocket_core.c b/drivers/accel/rocket/rocket_core.c
index 1d96db868..42ce3fe29 100644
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
@@ -98,13 +100,75 @@ int rocket_core_init(struct rocket_core *core)
 	return 0;
 }
 
+/* Caller must hold core->vm_lock. */
+void rocket_core_detach_vm(struct rocket_core *core)
+{
+	struct rocket_vm *vm = core->attached_vm;
+	bool pm_held = false;
+
+	if (!vm)
+		return;
+
+	/*
+	 * Serialize with rk_iommu_resume()/rk_iommu_enable(), which run as
+	 * part of core->dev's runtime resume chain and dereference the
+	 * attached domain: wait for any in-progress resume to finish before
+	 * detaching and dropping the VM reference, or the domain could be
+	 * freed while the IOMMU is still reading it.
+	 */
+	if (pm_runtime_enabled(core->dev))
+		pm_held = pm_runtime_get_sync(core->dev) == 0;
+
+	iommu_detach_group(NULL, core->iommu_group);
+
+	if (pm_held)
+		pm_runtime_put_autosuspend(core->dev);
+
+	rocket_vm_put(vm);
+	core->attached_vm = NULL;
+}
+
 void rocket_core_fini(struct rocket_core *core)
 {
+	bool pm_held;
+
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
+	pm_held = pm_runtime_enabled(core->dev) &&
+		  pm_runtime_resume_and_get(core->dev) == 0;
+
+	/* Mask and clear the NPU interrupts so no IRQ fires mid-teardown. */
+	scoped_guard(mutex, &core->job_lock) {
+		rocket_pc_writel(core, INTERRUPT_MASK, 0x0);
+		rocket_pc_writel(core, INTERRUPT_CLEAR, 0x1ffff);
+	}
+	synchronize_irq(core->irq);
+	scoped_guard(mutex, &core->rdev->reset_lock) {
+		rocket_core_reset(core);
+	}
+	scoped_guard(mutex, &core->vm_lock) {
+		rocket_core_detach_vm(core);
+	}
+	if (pm_held)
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
index ac38dcde7..39c5f43d8 100644
--- a/drivers/accel/rocket/rocket_drv.c
+++ b/drivers/accel/rocket/rocket_drv.c
@@ -121,8 +121,39 @@ static void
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
+	 * Take the reset lock around the detach so it cannot race a core
+	 * reset, and loop over max_cores so a partially unbound multi-core
+	 * device cannot skip live cores.  (No continue inside the scoped
+	 * guards: it would bind to the guard's own loop and fall through
+	 * to the detach.)
+	 */
+	scoped_guard(mutex, &rdev->reset_lock) {
+		for (i = 0; i < rdev->max_cores; i++) {
+			struct rocket_core *core = &rdev->cores[i];
+			bool detach = false;
+
+			scoped_guard(mutex, &core->vm_lock) {
+				if (core->attached_vm == rocket_priv->vm) {
+					scoped_guard(mutex, &core->job_lock) {
+						detach = !core->in_flight_job;
+					}
+					if (detach)
+						rocket_core_detach_vm(core);
+				}
+			}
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
index 21d0094d6..83b74aff2 100644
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
@@ -440,7 +455,14 @@ rocket_reset(struct rocket_core *core, struct drm_sched_job *bad)
 		if (pm_active)
 			pm_runtime_put_autosuspend(core->dev);
 
-		iommu_detach_group(NULL, core->iommu_group);
+		/*
+		 * The reset wipes the IOMMU page-table base, so drop the
+		 * attached VM to force the next job to re-attach and
+		 * reprogram it.
+		 */
+		scoped_guard(mutex, &core->vm_lock) {
+			rocket_core_detach_vm(core);
+		}
 	}
 
 	if (put_job_ref)
-- 
2.39.5

