Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798627401;
	b=Bg49+i3ATqaINeBBLbL1lN2I0LofNHB5mf718hYQIb1KS+cc3Ors2I5OVby3+iWy/AG9
	 A3H1B14dKN9o6DDnWYMBDOWFhWlnv4zsBGB/EvtvxQqwhZ8Ww265QnPVs+exCpkQxH/59
	 EqeudXe7cLu2gcwdHq7EmT2NjmYpGrg0VV+heCkQWpmswpuv/shjTl3nou+k8kc2YOyNd
	 8KSwNbs3aFpf57mmvKTclnloWHZJE1+rNG5lNBeC/Cul3qG4CGF3cQmHi1Fud9wrFqdOY
	 2iruD05+8l4Iqv5ZaOuecSdCgQ6FbwXH4kpvTCcYO4EwEbngC/OwiOQeDr3jN8PAWew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798627401;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=mEaa/4vYAZFtEqF/ZRb4R2V+NfaX4uHwFAyeaMh/OlY=;
	b=3ITXFzDCzatW/VuTic/eP7IsMybrQ2qqz6kiHA2n308cv1B9hoHOAnYYjO0I4JMEyV/i
	 PW1Lqsj0wvVnnou7PhuN71hgZo6mXw3dVnSUbi5OC+gWk5mTgmy+EkueNiEO7apkjg+YD
	 qBVASR+LMJEuWhsueoujLA6gYTjAmOaA0v5Iy3gAWfTwxahrxpMAA0/eAEDh9dCYFPHPe
	 K88fbQf7FmP9sgkvlZ07zPg5c00CvWN2AVhUiRB3vTZ1nn+WgNRwE2g6RuJP0ntoCAhUR
	 sggUcy26cF14l6iIS0IYYgmmX+AVOTjHebW9btgHGyn0eDYqzSZT8iMTDG9ovKwdDPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=T37bbqlq;
	arc=none smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAAD1606A699
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 10:43:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CAAD1606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=T37bbqlq
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c559e9bf774so883376766b.2
        for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 02:43:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798627399; x=1799232199; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mEaa/4vYAZFtEqF/ZRb4R2V+NfaX4uHwFAyeaMh/OlY=;
        b=T37bbqlq6QpdMiw6NVMBTBvMVuaM0m66+ich6846ULKRUfezXUVx7REBCBMnukMH+3
         5UWvgRYRk+r6qJjpfdRmdnrtiYn8HRkmRi3UsH5eElby7GBTpEqWR2eoe6wbrRvpJyMq
         lUDfJMku7Ho7kFtT/IvuyCLq1Hf70FUHLc+vO2RyWtVxpAsJyMD3hg+TkSVj6DVLpTTv
         4mAeoSfWwhqZ8wzgk7R2r5juFYNeqW6JqaRArlBpua5Z+gK/zZZDJbwxIfcgkbiJg5LE
         AkFyUUMVQN0rwvS8+blGZqWNEd/whrjQyIWfH7y6ZrgJSqIe+JW831gejvsOV4WUwQ1E
         sVdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798627399; x=1799232199;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mEaa/4vYAZFtEqF/ZRb4R2V+NfaX4uHwFAyeaMh/OlY=;
        b=spsab6ydmX3Qa/Ni3SOSPTojDwzWVu8cWvzYVt/zFPVy1OGO5/RQaNHWf4GuBpzDwz
         sJuS0t6TQKZLf1FZlZTJj4fYnOijRa16QovCdgqMCjQyflACx99k7jziLipDB7LM7kQT
         oTum6SYiQDTgjDy/qeUzth3voX0gwQzsL2kia95EAB6IEFplSVC54ZzPHl6pLH6Q3pq+
         2dAKjVIUwimt5cwOD7bBKrTq10JNGPEl82+ANL8CiuBGYgAHSADmkIFkHDAS7f9LaFyD
         ZOYbf36Y8rg4QL1j4kqIDjX4vAOy+R8e6O5Z2C10cUxZoYK06jziMpAfWNpZQF1MECmI
         696Q==
X-Forwarded-Encrypted: i=1; AL+hErG/Xd8Du5tOiaNUucA8O0RYX1TGf8HtFCxVjCkEWZ1Sb4/etPo2zBez0YSai6FakyNikucxeTnT+McM@vger.kernel.org
X-Gm-Message-State: AB4q+uEWkFF6WOMbvo4Z+s2e/RVexqXSwZYuXJ2K3o1lmxBeIuTicZxX
	+udS3WABqRGbry6bxXY+MMLAy/ctFyM8BKQ8+fiOQUoeOhI6Q9S2cL8RckM89xDksSjPEZHtrLx
	Ub2gt320=
X-Gm-Gg: AZFdTZfffpngBMHAe8Qh4EEmTWfmsqDqr4yOfnVnUpI3wf05sFJTDbNw4xHHQGHUY1a
	OgiIvkkLK47DvTFQNf7nuhUkvavg/xCmcNn8XBySCLEpc94zDcmsG/hhgc+o+bImdKwcxaDbl2d
	Antn7smIfOts/+UxPI2kPs3ndIABghxJ7YbqSjYINhUj1vhsU8lUAyvJ4jShpMj/k+Wrpq1O2Aj
	iUJNHGij9GGTiKxRdM6rGs6z6ezO9ui711FqHEfiUEcEFTp8bW71g5gGSdW7b1xkvELJlYIt+kr
	5c006+FOToUtVFWNb+aUgRxOl+G9zseUe5ZWJ0Hv1hhjUX1fyDBIG9Br4MqGvE5x8xC550UUSoF
	kJPznNpJnhr+5SuuT7WnZ0R4s+dALTI88bNc1EWk8hL4gB8Kcv+cLxZKY2UA4Ry0mNJ6V+UIvel
	pYOY25bByMpzvezZrqYlaE55dFSI+vPdXAYlbSx0RGtsHwX4pWNMo+3PMidIGUoWw2QjWmrnEE9
	Uw69QV+PPtzTw81fK0OnbwT/brADcBTX/ub3RQ4LdOefZzAgjaTETr5QyaeG1tYMMd2KGMecJFl
	2uuGuzVJbLFuQhuABl2OP5YI/yNIYkjF8EmM/RD+p4I5mvUyh1rGCdBzk1sNLcRp7RwjVcA/6SX
	h3Mqd3MdMmH6OHNueXep7M/pda0yJdeGZZ6bH4ym5vBGLFpndTTkir8q8VX8i
X-Received: by 2002:a17:907:3e20:b0:c50:4b7a:de71 with SMTP id a640c23a62f3a-c59ea819692mr1518484666b.28.1798627399371;
        Wed, 30 Dec 2026 02:43:19 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a6376ddsm939430466b.55.2026.12.30.02.43.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 02:43:19 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Wed, 30 Dec 2026 10:43:14 +0000
Subject: [PATCH v2 09/15] scsi: ufs: core: add mcq_set_irq_state variant op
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
Message-Id: <20261230-blazer-ufs-v2-9-e7a333deffb9@linaro.org>
References: <20261230-blazer-ufs-v2-0-e7a333deffb9@linaro.org>
In-Reply-To: <20261230-blazer-ufs-v2-0-e7a333deffb9@linaro.org>
To: Alim Akhtar <alim.akhtar@samsung.com>, 
 Bart Van Assche <bvanassche@acm.org>, Bean Huo <beanhuo@micron.com>, 
 Stanley Jhu <stanleyjhu@google.com>, 
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
 "Martin K. Petersen" <mkp@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, 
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
it with enable=false in ufshcd_hba_stop() before clearing HCE so host
drivers can disable and synchronize their per-queue MCQ interrupts
before the controller stops, and on the ufshcd_init() out_release error
path before ufshcd_hba_exit() tears down the host.

Call it with enable=true in ufshcd_config_mcq() when ESI is enabled,
after ufshcd_mcq_make_queues_operational() and ufshcd_mcq_config_mac()
complete.

Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/ufs/core/ufshcd-priv.h | 7 +++++++
 drivers/ufs/core/ufshcd.c      | 4 ++++
 include/ufs/ufshcd.h           | 6 ++++++
 3 files changed, 17 insertions(+)

diff --git a/drivers/ufs/core/ufshcd-priv.h b/drivers/ufs/core/ufshcd-priv.h
index 764d762a74a4..25e40f0a519d 100644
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
index 6779a5c99295..ed12f3f75cc6 100644
--- a/drivers/ufs/core/ufshcd.c
+++ b/drivers/ufs/core/ufshcd.c
@@ -5214,6 +5214,7 @@ void ufshcd_hba_stop(struct ufs_hba *hba)
 	int err;
 
 	ufshcd_disable_irq(hba);
+	ufshcd_mcq_vops_set_irq_state(hba, false);
 	scoped_guard(mutex, &hba->ahit_mutex) {
 		ufshcd_writel(hba, CONTROLLER_DISABLE, REG_CONTROLLER_ENABLE);
 		err = ufshcd_wait_for_register(hba, REG_CONTROLLER_ENABLE,
@@ -9504,6 +9505,8 @@ static void ufshcd_config_mcq(struct ufs_hba *hba)
 
 	ufshcd_mcq_make_queues_operational(hba);
 	ufshcd_mcq_config_mac(hba, hba->nutrs);
+	if (hba->mcq_esi_enabled)
+		ufshcd_mcq_vops_set_irq_state(hba, true);
 
 	dev_info(hba->dev, "MCQ configured, nr_queues=%d, io_queues=%d, read_queue=%d, poll_queues=%d, queue_depth=%d\n",
 		 hba->nr_hw_queues, hba->nr_queues[HCTX_TYPE_DEFAULT],
@@ -11565,6 +11568,7 @@ int ufshcd_init(struct ufs_hba *hba, void __iomem *mmio_base, unsigned int irq)
 	return 0;
 
 out_release:
+	ufshcd_mcq_vops_set_irq_state(hba, false);
 	ufshcd_release(hba);
 out_disable:
 	hba->is_irq_enabled = false;
diff --git a/include/ufs/ufshcd.h b/include/ufs/ufshcd.h
index 2dd315bb00f6..20ead48c95c7 100644
--- a/include/ufs/ufshcd.h
+++ b/include/ufs/ufshcd.h
@@ -421,6 +421,11 @@ struct ufshcd_tx_eq_params {
  * @op_runtime_config: called to config Operation and runtime regs Pointers
  * @get_outstanding_cqs: called to get outstanding completion queues
  * @config_esi: called to config Event Specific Interrupt
+ * @mcq_set_irq_state: called from sleepable process context without spinlocks
+ *	to enable or disable host-managed MCQ interrupts around controller stop,
+ *	probe teardown, and MCQ queue setup. Must be idempotent, safe to call
+ *	before @config_esi, and serialized by the host driver because the core
+ *	may invoke it concurrently.
  * @config_scsi_dev: called to configure SCSI device parameters
  * @freq_to_gear_speed: called to map clock frequency to the max supported gear speed
  * @apply_tx_eqtr_settings: called to apply settings for TX Equalization
@@ -478,6 +483,7 @@ struct ufs_hba_variant_ops {
 	int	(*get_outstanding_cqs)(struct ufs_hba *hba,
 				       unsigned long *ocqs);
 	int	(*config_esi)(struct ufs_hba *hba);
+	void	(*mcq_set_irq_state)(struct ufs_hba *hba, bool enable);
 	void	(*config_scsi_dev)(struct scsi_device *sdev);
 	u32	(*freq_to_gear_speed)(struct ufs_hba *hba, unsigned long freq);
 	int	(*get_rx_fom)(struct ufs_hba *hba,

-- 
2.98.0.rc2.307.g244b56dba8-goog

