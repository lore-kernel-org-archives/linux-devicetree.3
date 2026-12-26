Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798273168;
	b=jpErsKT/lcgULq+/xDOJukizZyebIUAAhod/ZJrYUWoVUpmvDA5TLIgu+yoJ4Bw0SINR
	 NF4p19Wz/RyzGTuuE2JUY/LX0ZxLdAKNUCD35N3DcsV2f+LFT/ZmYVHAvjnwCEaGfqZhY
	 9PVqhp5uXzAwyxrGEF9+AFNCRs0V56j+k9EDWhiXBVHTpLaXftsxiAgmbSR7GGB9kQ9Aq
	 ouwzx95drtfdaPen4ic1mBUyJdII+lJPcGQbA/W1PIsF1C+C2Z3QqIFhjpbSZ8Apf0gA+
	 IgPdLbESHIf+CFIK2ci1StjBOVXU/7wHQiC2orMKXxOzMJMQmNl9ZcL601M3mFpbU8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798273168;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=yJvv6nWr8ljWNymLrmFjcp2+4TRm1yCKynez6xKcvbw=;
	b=KD1IZgl5tbTORjHpi6Pm9kJlyQZRw3sYX7S86Is4pGDuBG5vEC+L5eiqYYNuemDJrCdF
	 Ci637dw93HW/3WCURwSYlX+tyEMMePCknOcxsf+vFkU6xYpiOqaM4F2XRnp7jEXo9exCI
	 a5IiIEtrLIG4k8ZoGdtFw2Y4uuDQ4alEdlibMnHBjYz9U1mJp64gZ5MjIhjuWDKP2QKoh
	 u6yIYoKVrFWtvL7H+Xkpu/frK9s7ICxoZ0+P5Huf3CS1KToFDTstQS10iFsFSLG/opFrF
	 pvCMXignfSU0hkkjnkkDY6DLi3FsZtc3AFce1auWWyqn8+3xQg76VPJPPS7HzxJfYWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=CPh+QckH;
	arc=none smtp.remote-ip=209.85.208.51
Received: from mail-ed1-f51.google.com (mail-ed1-f51.google.com [209.85.208.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30B91606A324
	for <devicetree@vger.kernel.org>; Sat, 26 Dec 2026 08:19:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30B91606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=CPh+QckH
Received: by mail-ed1-f51.google.com with SMTP id 4fb4d7f45d1cf-6b7ddb99db4so4920791a12.0
        for <devicetree@vger.kernel.org>; Sat, 26 Dec 2026 00:19:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798273165; x=1798877965; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yJvv6nWr8ljWNymLrmFjcp2+4TRm1yCKynez6xKcvbw=;
        b=CPh+QckHbd2mz3T5KAtkNW2PldoKEkbL+bulJkMGPk16aO3Y2sZKuKTedDKK0gO4YN
         MXDMQbFor10sG4ZLrR52FyBiXFtrPWdDic7KRRN2t7Vyw6ALngVEOon1iSEtOWEvSOSp
         +n5bH6jgBkee8ycfgnESvti/eWTdgMPJte/4L8kI9jA4xk5VUJz1cfHxwNdo4lU8oMK0
         ZhfOhFrWBddtXDWosPzcFpvM32WzhHuu2KEA4QvRemvhJtrFyLOiv4cldUnb+Ne9oBpg
         BYb3Et6QCg7JrNSKRZ1kSj4KJ4kG+vWwgsgUcZskGSUb5MuhNuEYJAQQ1KJ5jgErcBze
         iN6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798273165; x=1798877965;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yJvv6nWr8ljWNymLrmFjcp2+4TRm1yCKynez6xKcvbw=;
        b=HUqCM2XLW6XOHeYd/pvHzrN3wUytaHBs3zlbrNmIxc6a3gsTO2aG3zZ5Yd2usPI7Wd
         f2dVEPar9LRUCFmL8kpaAANlazkjT3BwIPKX5dwYIFlOwV97rjeAYcneqNoStz810wij
         56/FIumuJ+wus7d5Qu3yzlq48LVdyhhzXyZJ2TUbB4Qjk6JrCmZPvbRYt/zIR85mXVs1
         GqMTZSNYATfQXOQLQWYAPcLwvR/aWmUbRU/DuTCECfWDcndU/B4tYyvl4PV2htUizmfr
         KXjPP5NkVf5Df82kVW4rfXAkdpUWk+67Y8yu0AgJWWEMXojVR3hUKKEbiQgB3nOTGnYj
         BQ2g==
X-Forwarded-Encrypted: i=1; AL+hErGztrQwLuneaSXz2WVke0h6kaWmdpgmehpqUxHvVs1NPWIuVaDSA20Bg3T78/O6AiIKuBuyfwawudTG@vger.kernel.org
X-Gm-Message-State: AB4q+uGaI8E1vLuntNBgE0dX/cV16JvfVkjV5nmJba8xU5bGarjMHHFv
	tx4Fsi0cOz+hYNrW367WHlG5dYP+hydW5C8lyMSixBv6LGsfoqiG6HddditIt4Gvet8=
X-Gm-Gg: AZFdTZcKS/PhXDKukrYVgsh1Gi3EQ5kN/xnMbKBQpEkEOXsfo173Thhdv5q1wXGmtoh
	2rTArbnetXMMTyloAqn5AANwlfQQ/7OPXZYKTvk2FEGz81BOMMU/Tw12tFHwDXwaQXTN7XzPSsR
	5VPuWgPDZufhYznI5G9Ep5SeiwyG9SV2S6DWXcOohohGFS6eFMkCz0nlXx9Ues0XQoz/OgGz6xJ
	V0+JNT9xUqtigQuoc1qmz4L1gNSyb9M2CjcugHb1NrLWq+g3s18Wlcms0Wo1MHJZ1bfzoLEJRkA
	GE13Eyi6aRlftqVP7gPtw7IrL/gvdqt+rR3Fz/c25EE5f5wdimhBDUITKlcLe037z9hAepywB4h
	YOOi1fYXj7GAEo5dQYDs+ZZyz1bivaEaDoE+VKn2KD5X/bA9CZfVMMNCAc6f+BYiiNycPWyPFq/
	mHVJi6d9hPeFMm8PQ+BN8GA1Xt9jHZZ3yB4eWLJ0mdG1MtYpfVqNlIoNiFxhr6jerj+xZFMPs95
	6aGQamOYv5r4Nyt5DnZ74ZT0vgPn5s5mdHgd9z5M+6jbL0CAUS8Za6htYuNgn5P03hsD6LASFxH
	IPEZUTgIWDs1enVgisC55o4o4ESS5y7RwvcIF+gGwFFAvZ4l13yBQiYI827r0Us0qPynlS1TRJp
	qei185Wi5JM0i44fOoMPZfyQu1aSN2cioyzZpM6E=
X-Received: by 2002:a05:6402:5113:b0:6ba:9d0c:cca4 with SMTP id 4fb4d7f45d1cf-6d2ff8cc12fmr7731168a12.33.1798273165639;
        Sat, 26 Dec 2026 00:19:25 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d47381a24fsm3257975a12.22.2026.12.26.00.19.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 00:19:24 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Sat, 26 Dec 2026 08:19:07 +0000
Subject: [PATCH 09/15] scsi: ufs: core: add mcq_set_irq_state variant op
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261226-blazer-ufs-v1-9-b40144510d55@linaro.org>
References: <20261226-blazer-ufs-v1-0-b40144510d55@linaro.org>
In-Reply-To: <20261226-blazer-ufs-v1-0-b40144510d55@linaro.org>
To: Alim Akhtar <alim.akhtar@samsung.com>, 
 Bart Van Assche <bvanassche@acm.org>, Bean Huo <beanhuo@micron.com>, 
 Stanley Jhu <stanleyjhu@google.com>, 
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
 "Martin K. Petersen" <mkp@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, 
 Pedro Sousa <pedrom.sousa@synopsys.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>
Cc: Juan Yescas <jyescas@google.com>, kernel-team@android.com, 
 google-soc@lists.linux.dev, linux-scsi@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
X-Mailer: b4 0.15.2

Host drivers with per-queue MCQ interrupts enabled in vops->config_esi()
can run their completion queue handlers while the controller or queues
are not ready.

This happens during probe before queue initialization, on probe failure
after ufshcd_config_mcq(), when HCE is cleared on reset, remove,
shutdown, or link-off suspend, and while
ufshcd_mcq_make_queues_operational() resets queue state without holding
cq_lock.

The core triggers these gaps because ufshcd_hba_stop() disables only the
main hba->irq before clearing HCE, ufshcd_init() does not disable
host-managed MCQ interrupts on its error path, and ufshcd_config_mcq()
calls vops->config_esi() before ufshcd_mcq_make_queues_operational().

Add an mcq_set_irq_state() callback to struct ufs_hba_variant_ops. Call
it with enable=false in ufshcd_hba_stop() before clearing HCE and in the
ufshcd_init() error path before ufshcd_hba_exit() so host drivers can
disable and synchronize their per-queue MCQ interrupts while the
controller is stopped.

Call it with enable=true in ufshcd_config_mcq() when ESI is enabled,
after ufshcd_mcq_make_queues_operational() and ufshcd_mcq_config_mac()
complete.

Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/ufs/core/ufshcd-priv.h | 7 +++++++
 drivers/ufs/core/ufshcd.c      | 4 ++++
 include/ufs/ufshcd.h           | 5 +++++
 3 files changed, 16 insertions(+)

diff --git a/drivers/ufs/core/ufshcd-priv.h b/drivers/ufs/core/ufshcd-priv.h
index 8352c0dbda2e..33dbdd03d0aa 100644
--- a/drivers/ufs/core/ufshcd-priv.h
+++ b/drivers/ufs/core/ufshcd-priv.h
@@ -305,6 +305,13 @@ static inline int ufshcd_mcq_vops_config_esi(struct ufs_hba *hba)
 	return -EOPNOTSUPP;
 }
 
+static inline void ufshcd_mcq_vops_set_irq_state(struct ufs_hba *hba,
+						 bool enable)
+{
+	if (hba->vops && hba->vops->mcq_set_irq_state)
+		hba->vops->mcq_set_irq_state(hba, enable);
+}
+
 static inline u32 ufshcd_vops_freq_to_gear_speed(struct ufs_hba *hba, unsigned long freq)
 {
 	if (hba->vops && hba->vops->freq_to_gear_speed)
diff --git a/drivers/ufs/core/ufshcd.c b/drivers/ufs/core/ufshcd.c
index fe1719826a3d..ed9b748fb558 100644
--- a/drivers/ufs/core/ufshcd.c
+++ b/drivers/ufs/core/ufshcd.c
@@ -5217,6 +5217,7 @@ void ufshcd_hba_stop(struct ufs_hba *hba)
 	int err;
 
 	ufshcd_disable_irq(hba);
+	ufshcd_mcq_vops_set_irq_state(hba, false);
 	ufshcd_writel(hba, CONTROLLER_DISABLE,  REG_CONTROLLER_ENABLE);
 	err = ufshcd_wait_for_register(hba, REG_CONTROLLER_ENABLE,
 					CONTROLLER_ENABLE, CONTROLLER_DISABLE,
@@ -9502,6 +9503,8 @@ static void ufshcd_config_mcq(struct ufs_hba *hba)
 
 	ufshcd_mcq_make_queues_operational(hba);
 	ufshcd_mcq_config_mac(hba, hba->nutrs);
+	if (hba->mcq_esi_enabled)
+		ufshcd_mcq_vops_set_irq_state(hba, true);
 
 	dev_info(hba->dev, "MCQ configured, nr_queues=%d, io_queues=%d, read_queue=%d, poll_queues=%d, queue_depth=%d\n",
 		 hba->nr_hw_queues, hba->nr_queues[HCTX_TYPE_DEFAULT],
@@ -11563,6 +11566,7 @@ int ufshcd_init(struct ufs_hba *hba, void __iomem *mmio_base, unsigned int irq)
 	return 0;
 
 out_release:
+	ufshcd_mcq_vops_set_irq_state(hba, false);
 	ufshcd_release(hba);
 out_disable:
 	hba->is_irq_enabled = false;
diff --git a/include/ufs/ufshcd.h b/include/ufs/ufshcd.h
index c0eb33845360..f94fe6a1c20a 100644
--- a/include/ufs/ufshcd.h
+++ b/include/ufs/ufshcd.h
@@ -421,6 +421,10 @@ struct ufshcd_tx_eq_params {
  * @op_runtime_config: called to config Operation and runtime regs Pointers
  * @get_outstanding_cqs: called to get outstanding completion queues
  * @config_esi: called to config Event Specific Interrupt
+ * @mcq_set_irq_state: called from sleepable process context without spinlocks
+ *	to enable or disable host-managed MCQ interrupts around controller stop,
+ *	probe teardown, and MCQ queue setup. Must be idempotent and safe to call
+ *	before @config_esi.
  * @config_scsi_dev: called to configure SCSI device parameters
  * @freq_to_gear_speed: called to map clock frequency to the max supported gear speed
  * @apply_tx_eqtr_settings: called to apply settings for TX Equalization
@@ -478,6 +482,7 @@ struct ufs_hba_variant_ops {
 	int	(*get_outstanding_cqs)(struct ufs_hba *hba,
 				       unsigned long *ocqs);
 	int	(*config_esi)(struct ufs_hba *hba);
+	void	(*mcq_set_irq_state)(struct ufs_hba *hba, bool enable);
 	void	(*config_scsi_dev)(struct scsi_device *sdev);
 	u32	(*freq_to_gear_speed)(struct ufs_hba *hba, unsigned long freq);
 	int	(*get_rx_fom)(struct ufs_hba *hba,

-- 
2.98.0.rc2.307.g244b56dba8-goog

