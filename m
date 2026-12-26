Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798273159;
	b=AxebC9HWbRML2W7jB01TD2EkIZcSW7/W9oVnO7UD95d0frNE66MRz/RfSDOmFqO9ah+x
	 K4TRzDU9lgRjUYM4PR9jULYMLe5SSj3fEybG+tR4wfB2VMEVbyu9u9JbVTjOwYOZsAkbu
	 rvXfs7BQLwRFDxrnTUo2Xv0JKc8WASyc7cd3qHWL3zATXsS3ixlqPqrAWvAyv0UlqC7Nz
	 Z9Bi9WrC/j+TB/IBsiqRYDflP+Jnd9pfRURAufXrVomj4dl3odFdn9F5mEqqbIWouGv2V
	 XjuqE19JGQt6NTuNZRxKnj1jElf+ybZq51ceAGhSikyvaQuR0RKS8Z7rH2/bGIErrKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798273159;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=YsnELRTUoqm16yn+k6a455miKQIijJvbY8acBuJuwog=;
	b=l++aTbjwnjMEHlulglmvNk11kcNsGja7rtFKzBR5M/cFTH2fwsv/z1Sdr7nk/sLbvfOc
	 87WPRmj2IUBW12Z7IXP98KdW8amQ17c9wepRmU+viPeQXFuL+NMxedz4qTK97781ZF+Ab
	 dAfqzHbxdCzO1eSRnkLVOSTJObUOhDgs5hydFrZBu1iYlwbkaBaR2bcDz8Vik+0wHJA/K
	 TPt5HD69qi2gVdI+g9PZBK/aQ0ftAQAbTGjrQio43LjFwI6W4VjEjJsPz6UHmBBuHclGM
	 /foH73zVzJ2EP/ySKWj9EPsTV9m5DQzoOXqt6McWbcGxPQceA7f8oqoAvYZoPMsNKFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=E21xOxO8;
	arc=none smtp.remote-ip=209.85.208.52
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A147606A322
	for <devicetree@vger.kernel.org>; Sat, 26 Dec 2026 08:19:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A147606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=E21xOxO8
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6d1cbe8fcb0so4353867a12.1
        for <devicetree@vger.kernel.org>; Sat, 26 Dec 2026 00:19:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798273157; x=1798877957; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YsnELRTUoqm16yn+k6a455miKQIijJvbY8acBuJuwog=;
        b=E21xOxO8f+lEqZ2MN5PNDnBlLeJaroxvhx7/eyXUFneK1mmX4ONKhJWt9QwPuiXRT0
         U8vAuVhGHZdSPmUbA3pAJRxUVyhMzhpOgCoCJElPjCKd9OsQ8+Sq+XVFXZQZH1cPvBJz
         Hz1JLLpgnAitQCfbEcx1DkNZ5uSddh9mEbO+C2VCvpf3C7gAELipJ+stqgnhXC1qPATX
         63Gozt9Rlj08R7O+3Ocg01NDJ6ryy5OL2Hk1kXE3Aolt/smNVomGmcIxKHPF5CJdX+qA
         5yBPKLYD4btsStcxs7ZjV4njzj8edhYAmLs8UMIe7/JieVYaLmQ3yjVsa5KrPOs6r0PH
         R/dA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798273157; x=1798877957;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YsnELRTUoqm16yn+k6a455miKQIijJvbY8acBuJuwog=;
        b=JEYz6ON9F3g1+xiuvuWJDFuVhLKTXR3muLNeGd8iHlv8jeoazgWl1l9Nd/zGgwZNL7
         n/vmbwObtfPMfEIJJf62U0Iu0PLHQpbBy82LgMPlykJ2ZKgmIz9TjhTfs+sQrsyLWZ1X
         TtP8Ba8FgSfSh2I1hpkDwuecuQY/2p9mTmfj9N/3oh04/ovY2i+sDJmrfaymktWQ+TmM
         tNGkNuzucLOyHZwcl/4W8lK9MwPvuSdsbT/5XzpH1ch3tTbk3vftN7ha4OSuxEUHrzuH
         ycahEHQdadv8z3d06wyGIAAQma6+YMe6S1j8FFnpNfyUI432EE+o5dneL7shNQoeiEtN
         n/9Q==
X-Forwarded-Encrypted: i=1; AL+hErHVHz5Ic/+JpS0xO7ntKn2g7VFmG/W4nqG77pt3FuO1xd+vT0URURm8nUw6Qwb+XnYtqoVJsm86+otV@vger.kernel.org
X-Gm-Message-State: AB4q+uF98LjaiZiDS6uo0sZ5PDc1RoolpemhDyosgx0Kd0omueaLRyd5
	hWI0waSPDI75aW4cOhFX2Tkyk+LDTGPZtRX76oKX5Us+tHOnyEVX6HLZn8oIHX7/i7I=
X-Gm-Gg: AZFdTZcxo65S0Frmm2Nxjp2i68a3tTT71Agzisa9Aju2MO7mj7oUrJiYnINpNEMMD6y
	hOJxES/16lJjLXgSouVf20vS1LU1eXdxaO1bPGrH5la7S0uS9hMdMFkfaZ8RC8SNuvMcYZhg+v1
	qU1+bglQIGhHLkozz2wzzJANo5Ju0BukcNYi7iZgsnfTUJ6amREDpWhxPqJ9CVzQZ3tKxl94SwC
	mhiCuAgNjvddiJDSNEeqzvVv2S4cTu/ou0OQeIp5D+wtaDEl9k4K25orirBRGOOVU/YBvVKNHiZ
	/WdJQlwiiESyVleBNnuUrxbAlvGVy/YmGjeNqxdQ6cEO5fKsg6oCBia5ilz/HZSI/BWdi3grrDc
	ujFPfkk+ZElKUFi+sdB3F/oXV10eTS/s+axQrasiUA/bytYiT2VUqRMqEfE92IGMto4pprLzGgs
	MWO5LOvslHpYxOPEfS2mKcPUfq91zhbHm6H4cpAT8UpeNJVJFlxIgv12y47GuN5lolSYf7FZDpR
	hyaju8lfGFDwPXZ5xhF3cTmS7KLg9vZrf2JuKTVcxQIeyma0VUzc0gyXqU7sOJTlE8kMU227sTs
	S6/LWWe9WI3AtGmHTs1sqAq6raf52k5VRByDjfMjoPdzmHI410FzLRDc7LQDmeAhMtAYa6jSmXE
	qDL/0uQogCOEpReAqto2mWPqulJgmAT6CwVGUaFU=
X-Received: by 2002:a05:6402:4518:b0:6c6:2dec:7017 with SMTP id 4fb4d7f45d1cf-6d2ff20be1emr7236061a12.14.1798273156790;
        Sat, 26 Dec 2026 00:19:16 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d47381a24fsm3257975a12.22.2026.12.26.00.19.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 00:19:15 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Sat, 26 Dec 2026 08:19:02 +0000
Subject: [PATCH 04/15] scsi: ufs: core: export MCQ IAG register helpers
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
Message-Id: <20261226-blazer-ufs-v1-4-b40144510d55@linaro.org>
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

ufshcd_mcq_read_mcqiacr() and ufshcd_mcq_write_mcqiacr() are kept
private to ufshcd-core and ufshci.h does not define the UFSHCI 4.0
CQxCFG register (offset 0x34) or its IAG assignment fields, forcing
modular host drivers that wire per-queue interrupt aggregation groups
to duplicate those definitions and MMIO helpers.

Define REG_CQCFG, CQCFG_IAG_MASK, and CQCFG_IAGVLD in ufshci.h, move
the ufshcd_mcq_read_mcqiacr() and ufshcd_mcq_write_mcqiacr()
declarations to ufshcd.h alongside the CQIS helpers, and export both
functions.

Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/ufs/core/ufs-mcq.c     | 2 ++
 drivers/ufs/core/ufshcd-priv.h | 2 --
 include/ufs/ufshcd.h           | 2 ++
 include/ufs/ufshci.h           | 6 ++++++
 4 files changed, 10 insertions(+), 2 deletions(-)

diff --git a/drivers/ufs/core/ufs-mcq.c b/drivers/ufs/core/ufs-mcq.c
index 0cabb07a1259..9cc8664baf42 100644
--- a/drivers/ufs/core/ufs-mcq.c
+++ b/drivers/ufs/core/ufs-mcq.c
@@ -277,11 +277,13 @@ u32 ufshcd_mcq_read_mcqiacr(struct ufs_hba *hba, int i)
 {
 	return readl(mcq_opr_base(hba, OPR_CQIS, i) + REG_MCQIACR);
 }
+EXPORT_SYMBOL_GPL(ufshcd_mcq_read_mcqiacr);
 
 void ufshcd_mcq_write_mcqiacr(struct ufs_hba *hba, u32 val, int i)
 {
 	writel(val, mcq_opr_base(hba, OPR_CQIS, i) + REG_MCQIACR);
 }
+EXPORT_SYMBOL_GPL(ufshcd_mcq_write_mcqiacr);
 
 /*
  * UFSHCI 4.0 MCQ specification doesn't provide a Task Tag or its equivalent in
diff --git a/drivers/ufs/core/ufshcd-priv.h b/drivers/ufs/core/ufshcd-priv.h
index 99f654b79035..f94084f7c118 100644
--- a/drivers/ufs/core/ufshcd-priv.h
+++ b/drivers/ufs/core/ufshcd-priv.h
@@ -78,8 +78,6 @@ void ufshcd_mcq_compl_all_cqes_lock(struct ufs_hba *hba,
 bool ufshcd_cmd_inflight(struct scsi_cmnd *cmd);
 int ufshcd_mcq_sq_cleanup(struct ufs_hba *hba, int task_tag);
 int ufshcd_mcq_abort(struct scsi_cmnd *cmd);
-u32 ufshcd_mcq_read_mcqiacr(struct ufs_hba *hba, int i);
-void ufshcd_mcq_write_mcqiacr(struct ufs_hba *hba, u32 val, int i);
 int ufshcd_try_to_abort_task(struct ufs_hba *hba, int tag);
 void ufshcd_release_scsi_cmd(struct ufs_hba *hba, struct scsi_cmnd *cmd);
 int ufshcd_pause_command_processing(struct ufs_hba *hba, u64 timeout_us);
diff --git a/include/ufs/ufshcd.h b/include/ufs/ufshcd.h
index c0f99c08e072..41431b4c690e 100644
--- a/include/ufs/ufshcd.h
+++ b/include/ufs/ufshcd.h
@@ -1524,6 +1524,8 @@ void ufshcd_mcq_config_mac(struct ufs_hba *hba, u32 max_active_cmds);
 unsigned int ufshcd_mcq_queue_cfg_addr(struct ufs_hba *hba);
 u32 ufshcd_mcq_read_cqis(struct ufs_hba *hba, int i);
 void ufshcd_mcq_write_cqis(struct ufs_hba *hba, u32 val, int i);
+u32 ufshcd_mcq_read_mcqiacr(struct ufs_hba *hba, int i);
+void ufshcd_mcq_write_mcqiacr(struct ufs_hba *hba, u32 val, int i);
 unsigned long ufshcd_mcq_poll_cqe_lock(struct ufs_hba *hba,
 					 struct ufs_hw_queue *hwq);
 void ufshcd_mcq_make_queues_operational(struct ufs_hba *hba);
diff --git a/include/ufs/ufshci.h b/include/ufs/ufshci.h
index c3537bb544ae..c3d6c3961e61 100644
--- a/include/ufs/ufshci.h
+++ b/include/ufs/ufshci.h
@@ -11,6 +11,7 @@
 #ifndef _UFSHCI_H
 #define _UFSHCI_H
 
+#include <linux/bits.h>
 #include <linux/types.h>
 #include <ufs/ufs.h>
 
@@ -98,8 +99,13 @@ enum {
 	REG_CQUBA		= 0x28,
 	REG_CQDAO		= 0x2C,
 	REG_CQISAO		= 0x30,
+	REG_CQCFG		= 0x34,
 };
 
+/* CQxCFG - Completion Queue Configuration Register */
+#define CQCFG_IAG_MASK		GENMASK(4, 0)
+#define CQCFG_IAGVLD		BIT(8)
+
 /* Operation and Runtime Registers - Submission Queues and Completion Queues */
 enum {
 	REG_SQHP		= 0x0,

-- 
2.98.0.rc2.307.g244b56dba8-goog

