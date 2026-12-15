Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797331419;
	b=WfRNlIlKAyhXKOE1/Wx3+3BJj6Me2GtnBcQoRsWxXaI0itQCbdse8VDwm7Kpti4yJDHh
	 tMtMv1ZTvPCNN6Xm64ZC1h02MtyoRUAP/VRvh31XWSHYl6YF523JhW+/Qed3IguRASMtN
	 xTPmmCyU/8xsRC1X8EpMD1+Re8AbzDr8WBc+dABBqGjqVc3VwSEVSjEowaQQrsKBxdzmS
	 TKozbo2muqJNsZidNsYCOtpFcW0GopbpB4pzTQ3ACVjvfLn/NNhRlnsj/ag0RPSJf4oHf
	 EdY/mkRgoK0CvaOvAWczwGEvg03hH517XxowL8KgEBND100GaxMuewAExQuuHfolA/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797331419;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=eOS1Sue4DxESdUxz/5j+ogCQMIWCM2nu8hRyJJxw9FE=;
	b=t0gKqOxJ5ZMriY5/L2J+cJ6sNfEEf7d7gGz1E864w4V2BVc4RwM66+LGlwOQR8+zvg6v
	 uLy80J4Rf5ZYQikX1VF5rxPnJDJv+n13o35fmf1FXDyvTtRA0A9xe6fdzs0hMhSrfGErM
	 GCZ0+F+5+laGDg3bs2XxC/ffxKvxXBdKeugagiyXD+iW21cTqMUGWqc3wx3fh0Txe1JJN
	 fwkSp7Vo14W+wzDe8GpWwEgL+54+VdxpBGK18/vG8+bj6EMyY+DaJiUn2S1B3JH4Jg72X
	 0+ZnDPljxkeVgLr10/9CiOAZ2WNYBpqg8OmbUk1JTEvgYXvvlpBQGZ73RwZMFuj2oUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OWZ8jNVN;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCB20606A6A1
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 10:43:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CCB20606A6A1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OWZ8jNVN
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4a357b1c649so426088f8f.3
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 02:43:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797331417; x=1797936217; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eOS1Sue4DxESdUxz/5j+ogCQMIWCM2nu8hRyJJxw9FE=;
        b=OWZ8jNVNtrXkavegJHS4Ks+7J29T+9Po9liVqo9/+SOIvutKRp+cn2XtXlcFwsb27o
         lqdeMIYXbCaevXKoETErNKQCSW0AXIV7vqyeZrkG+H7YmXcoy0JxMI5OCVax7k3vsRYu
         0jrQ32Nsx8XdCJSpNis9IGfoV8O+AxCl93XUnahMKL54kcYZC7UalFIe3Fqt+WFhCXsR
         711cqi97lmEao4L7vw9HYpn3uWTKYTtvs+fyOAYNJHHZuub0tkbmInkYh9YZfFc5qT9H
         7SyfJHV8EgcvPM3YQan6z7x/7ObGxy90pNPVtTrlNlmWHOc3uqVF2xauJCr9wIFPNS/n
         Dk6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797331417; x=1797936217;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=eOS1Sue4DxESdUxz/5j+ogCQMIWCM2nu8hRyJJxw9FE=;
        b=L1T2+zaMkFlULGHF70YfrvM9KjzmkcDsu1AA9vjDugXcOEb7Zd3PWrZFDkiQjbZTZN
         +o84aojb3wZLUuWFmX1rNynUgcOldFzD2BaqpV/qMn5mWkTf/8mYs96ZrlXqcxR+lPBd
         Im0C1kMo4FiAWRApxIspAX5L45ktwo3gDyAAPl5zw816A14usYWfoHST1qo9XbMos7kk
         vlVNTLeZILKqmZXiQG0l56ZHpX8y1JCmtpaUoxInOTkcddOcVYOeQMKH491cI5bCtKB6
         szbDoghywCeagNBwiKEloXlcVf6vUP8/zPQWZodiQeAp9nzNnFSoLubLaRalTw6Gewob
         pAgQ==
X-Forwarded-Encrypted: i=1; AL+hErEuVn1QZsH+LumXVf2so2kphsl64q0ta6L1fUbSnIjXeFKda6q8nhMHpldxsCkC5rAMB4NTqP8ZK6Vt@vger.kernel.org
X-Gm-Message-State: AB4q+uGFDBgcm4Cxdv1mIQiDQC6cIPuHKK/9hf39gfIugvEKhLUvIOKE
	yEg4KUlUFCSLfRy51+dEg9EvaanbQg1rxa/YHzhzLbNMI43QT162avHN
X-Gm-Gg: AZFdTZfGoXachfYLucl43QGlRqsmQVYmS9mFAiib1Ff1gqbDxYqtcVXSahbmHxi826J
	2sTuI+rTZgpQhhPTWmZfWgkAmBIW8Ed/THaiaflrzp9quXCi4CeOR+LnMzOUI3pGxq6IQU7Fgfd
	EQyV1RgpDYHZJc3RN4P+PvjMi2Jf1BixlY135A08Z2yonXe9P5XlOGxt4lecmVzkfdNRWB4Q43P
	KuHX5wCIH3QPoHAbyScxcviSSKKjbAJhRLZdPfDVmbHG/c9CCtdR5KeBhGDUtLMLblK9gkHfkWP
	piXk8geBAQBgfzn7+B7hQXZBiuDB7/SnihZBPyHDyRXkEgy7mUM9+UH92cIQnhJ63QlBjKzeEp6
	LB/rgRVHOMgSHYYhBNJNVn50csmu82yy5FdSe8ekOnTpR9SMTZkDtTzsHkcBRpxeH0f0ug7BVdl
	/apNHt6d3q9ZpF2mYzxo9eMKEGX2z7mnx9BkE5lryF82TROUE3OxSbl73c1SlgqhK1JPyJCv7k+
	WhrVN4Kz3SgXqbV6Bk9sv079nitFwewa45OgRH4/SnMFZbIKst86qMnN6IYLMhcUzhcRPPbqFuG
	WvvIrZhvN4aLHVXRoDOkTmqwVyVBmkgAqu7zaZGyju0tx+s+YcM7uQ6P1LMYpRNmF7Qv548X3JY
	=
X-Received: by 2002:a05:6000:27c5:10b0:4e2:a600:c3f9 with SMTP id ffacd0b85a97d-4e92530baa1mr2271308f8f.27.1797331417120;
        Tue, 15 Dec 2026 02:43:37 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95e429b51sm2810436f8f.15.2026.12.15.02.43.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 02:43:36 -0800 (PST)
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
Subject: [PATCH 05/15] accel: rocket: Keep the IOMMU domain attached across jobs
Date: Tue, 15 Dec 2026 11:43:22 +0100
Message-Id: <20261215104332.1959585-6-midgy971@gmail.com>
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

Attach the job's IOMMU domain only when it differs from the one already
attached. Re-attaching per job toggles the rk_iommu stall/reset
handshake on an idle NPU MMU, which is slow and noisy; keep the domain
attached across jobs instead. On reset, drop the attached domain to
force the next job to re-attach and reprogram the page-table base.

Adapted to v7.4-rc4's job->vm->domain (struct iommu_domain *) instead
of v4's rocket_iommu_domain wrapper.

Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 drivers/accel/rocket/rocket_core.c | 13 ++++++++++++-
 drivers/accel/rocket/rocket_core.h |  1 +
 drivers/accel/rocket/rocket_job.c  | 30 +++++++++++++++++++++++++-----
 3 files changed, 38 insertions(+), 6 deletions(-)

diff --git a/drivers/accel/rocket/rocket_core.c b/drivers/accel/rocket/rocket_core.c
index 336354524..c8cbb96e0 100644
--- a/drivers/accel/rocket/rocket_core.c
+++ b/drivers/accel/rocket/rocket_core.c
@@ -13,6 +13,7 @@
 #include <linux/reset.h>
 
 #include "rocket_core.h"
+#include "rocket_drv.h"
 #include "rocket_job.h"
 
 int rocket_core_init(struct rocket_core *core)
@@ -116,9 +117,19 @@ void rocket_core_fini(struct rocket_core *core)
 {
 	pm_runtime_dont_use_autosuspend(core->dev);
 	pm_runtime_disable(core->dev);
+
+	/*
+	 * Stop the scheduler before tearing down the IOMMU so an in-flight
+	 * job can no longer touch the (about to be detached) domain.
+	 */
+	rocket_job_fini(core);
+
+	if (core->attached_domain) {
+		iommu_detach_group(NULL, core->iommu_group);
+		core->attached_domain = NULL;
+	}
 	iommu_group_put(core->iommu_group);
 	core->iommu_group = NULL;
-	rocket_job_fini(core);
 }
 
 void rocket_core_reset(struct rocket_core *core)
diff --git a/drivers/accel/rocket/rocket_core.h b/drivers/accel/rocket/rocket_core.h
index db5f9a8a0..5a600bec2 100644
--- a/drivers/accel/rocket/rocket_core.h
+++ b/drivers/accel/rocket/rocket_core.h
@@ -68,6 +68,7 @@ struct rocket_core {
 	struct reset_control_bulk_data resets[2];
 
 	struct iommu_group *iommu_group;
+	struct iommu_domain *attached_domain;
 
 	struct mutex job_lock;
 	struct rocket_job *in_flight_job;
diff --git a/drivers/accel/rocket/rocket_job.c b/drivers/accel/rocket/rocket_job.c
index 10ed89725..ccd46ad59 100644
--- a/drivers/accel/rocket/rocket_job.c
+++ b/drivers/accel/rocket/rocket_job.c
@@ -11,6 +11,7 @@
 #include <linux/interrupt.h>
 #include <linux/overflow.h>
 #include <linux/iommu.h>
+#include <linux/kref.h>
 #include <linux/platform_device.h>
 #include <linux/pm_runtime.h>
 
@@ -349,9 +350,22 @@ static struct dma_fence *rocket_job_run(struct drm_sched_job *sched_job)
 	if (ret < 0)
 		goto err_put_fences;
 
-	ret = iommu_attach_group(job->vm->domain, core->iommu_group);
-	if (ret < 0)
-		goto err_put_pm;
+	/*
+	 * Attach the job's IOMMU domain only when it differs from the one
+	 * already attached. Re-attaching per job toggles the rk_iommu
+	 * stall/reset handshake on an idle NPU MMU, which is slow and
+	 * noisy; keep the domain attached across jobs instead.
+	 */
+	if (core->attached_domain != job->vm->domain) {
+		if (core->attached_domain)
+			iommu_detach_group(NULL, core->iommu_group);
+
+		ret = iommu_attach_group(job->vm->domain, core->iommu_group);
+		if (ret < 0)
+			goto err_put_pm;
+
+		core->attached_domain = job->vm->domain;
+	}
 
 	scoped_guard(mutex, &core->job_lock) {
 		core->in_flight_job = job;
@@ -388,7 +402,6 @@ static void rocket_job_handle_irq(struct rocket_core *core)
 				return;
 			}
 
-			iommu_detach_group(NULL, core->iommu_group);
 			dma_fence_signal(core->in_flight_job->done_fence);
 			pm_runtime_put_autosuspend(core->dev);
 			core->in_flight_job = NULL;
@@ -436,7 +449,14 @@ rocket_reset(struct rocket_core *core, struct drm_sched_job *bad)
 	 */
 	rocket_core_reset(core);
 
-	iommu_detach_group(NULL, core->iommu_group);
+	/*
+	 * The reset wipes the IOMMU page-table base, so drop the attached
+	 * domain to force the next job to re-attach and reprogram it.
+	 */
+	if (core->attached_domain) {
+		iommu_detach_group(NULL, core->iommu_group);
+		core->attached_domain = NULL;
+	}
 
 	if (put_job_ref)
 		pm_runtime_put_autosuspend(core->dev);
-- 
2.39.5

