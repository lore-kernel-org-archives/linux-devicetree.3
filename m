Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798627399;
	b=DhItvKQFJFSf8VedDcYJJQZgPkBhZRVMFeCbShxpivhNm3iK94036xP16aXii/JzIqfE
	 FVvl7yY+Hmgyz6cLgonbGNb9NgnRti8nCXHWcM3rVPrfZwW7qGx6GMfWRCORykTnssNr0
	 d8t5xzRIm0sWcf6yU1wGAx9Z9SnaNSNDqkocwtP333bUZX2EuWzYlOo9td398nRHnkbOI
	 w5/cr+yyYHAhM2jOKG3RhFbzJcZjdXXYoCJX4w1kAQT1AfjgFYAeFiZLcECwC9cYZSYiK
	 KuLfhzxh5yiEan71A1ZykTEkdWFqFKDMU/tV4e05ER4rPaxWWdiGqRkGh2abDSPnXBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798627399;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=9zfghZ9cZoiaRsdXMn35wMmdksIKYUH7tG4PyUCun00=;
	b=jfELOvQhjVs1rr34BX+MFBodBwkW48ERZARpnxy/otjvLfU3DL062irOICmw/4Ffsb2b
	 WJBNBfw2lqCr+12GzGlpJhKzi3803stwaUQGr+2Y0M2s6eNgnkajGgy/3gW+dFrxZj5sY
	 +VfnSV7znLeBYVGuPpQJx5XfXZvvKcb3p6KpsLVhAxn4NFLDJVfnB2bN5s1Vuo5ZSwt3o
	 IfoFv3NqoWtRJh+9NShZHjRJoRWggYn+TpgvhVItZ0ODO8ij6m2uuGNXEf4A8vEauGZDb
	 vG0/fF36yArkEfxBffoeI8NkRD0ZQYfIQ7gqkM2KVFwVwL5shLNOGgiiCUzMxlKeR9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=GhgBDWhi;
	arc=none smtp.remote-ip=209.85.208.54
Received: from mail-ed1-f54.google.com (mail-ed1-f54.google.com [209.85.208.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A396606A698
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 10:43:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A396606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=GhgBDWhi
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6c2a323e1cbso11534345a12.1
        for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 02:43:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798627398; x=1799232198; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9zfghZ9cZoiaRsdXMn35wMmdksIKYUH7tG4PyUCun00=;
        b=GhgBDWhiznF/peD7ZXcagK77pADtqbvHdKbzmMabPQXhD6xW6msi2nJj2IbXjXNVZA
         a1M/ic/1Q+1BDFJFkWaQeGDPg5XGl9BcOtRnbV0N8K4bkMZgQ28AMypkBp65Z6UEBAGG
         p/bDhZ/PM8kYaufp7YSR1RoSmjOqduYGQJuQq8HjgF13WsyAYSCz775zG1Iwh3nHh67H
         mfHCn8FemRIWqCR1jZoY/+BRQqCLTKKO7V0le+TeBEkz3zmlOjlHtZiPO2E3novfPK9B
         /oh4chM6b3VOXnhCv5I5pCtLMPtZ9bld1WnwKdxxuAetQ65UcWywdZ0CV9YVLiagE/i1
         T3pg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798627398; x=1799232198;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9zfghZ9cZoiaRsdXMn35wMmdksIKYUH7tG4PyUCun00=;
        b=mQA1/UtlPg+fIfOx+dexD5UwteZDeUICa35k5xlrolhSMRcmtnQcOJVh7UwKXE/7ZW
         RLaAEp2rPvM6Cawh5hydGWPYEyhLfqJEfFL44DxEleBNfIxW2NZ0oukdtj4Iap1HSeXK
         2CGa4Q0H0UGarpJJv8j/zzioqE5I/sNgjYgkGTwTiOB73YllrTkCvoszrBFKrnbwyMHG
         o/r6Sb2liqddY9YqjiPRK9Tch+Qlahz83TWMLVLNFrUf2WHBS77ajNA1dJ4vW269/P+C
         SbX01fgJK5z++prt6I7eeaVas/xpNe7Zj3LHaVcDFXCNjLmu8XXSiDnWp9BTKAJOZIp6
         3XMg==
X-Forwarded-Encrypted: i=1; AL+hErF96UniEQ0gJfOI9mM9bXyZqAV/73G7Yqx0TTboaQ62kZjHb0Vuojr5h+vs890gX2kSKkKdQ7Ok/rP2@vger.kernel.org
X-Gm-Message-State: AB4q+uGv4c2GbOHFqXKAMSRS8XwysByksP22CEKH5dFEluqWitfQ2l+p
	LzxQq6GXAYqrhpPA2JAoLlap84ahf1S5/an1JIkmqr6OIFAkLCBaybkaAWRzCJZtWPg=
X-Gm-Gg: AZFdTZcAL3J/yIKm+lSHdG/aoTxmNDnlONstHwXIQqz2fNh6qZdGveZpkWlicU1IW9D
	ZTXmsodVL+X1iD/N/rkbggnHSs5jukAW7fkR5NReYdRm3KiI1ZBaKLI7KTiXd2Lk8csE0NLPrCw
	rq2f1i+bYNyYFHRbc4mVcmTZPk1hmBA18I6EOCUkiy4aPrKLGsj18nWYmOvdOP0oFqbAcNC5stq
	w0EA41q+JrZPczZXI1aECn838w5sKVh5XffbzadBxJbg9CSJ8kxvWn7towfpzvMkZZroKOCGB4L
	RSqlLQyLX9cZuZMP/6dd7hmsP4+YiUsZdV+ljSKQHX7TddfCW8GWf2aRclir8uIcodXZcG4YGVa
	ycYoOc/L/p/6LcJWQYWbMPZYO5NlPid1LFXUN8FI4dt95Z9FSYbkQIYs/SWqs9BHqnNNedMeRHr
	rT6EpR9PKLqyHyd2Z50+4FcEIF4t7Rl9jDVRFr8S3K0Lr+evgrD/WfHOA3zHILf5ylH38HCdiOy
	CYoSvR37HEembyM4Go3DzMqOBmGQ5x3TpqCNR5cm9phzaQlGGvk4pAEB/yyEdqBOHxm6CGIUZfZ
	fTZ5pExnHZ66w7RaCY0U3yutXcSu3lheXVzfaoFZ6WFwuI6pKpG8wE/QbGV+gceGEEr9vI4PFAN
	pu42S+Y+AxiDG7tdFv4QUKn3rIZAtSAj76o1UFnI=
X-Received: by 2002:a17:907:8694:b0:c59:e8cb:8680 with SMTP id a640c23a62f3a-c59e8cb8944mr1515874166b.7.1798627397908;
        Wed, 30 Dec 2026 02:43:17 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a6376ddsm939430466b.55.2026.12.30.02.43.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 02:43:17 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Wed, 30 Dec 2026 10:43:11 +0000
Subject: [PATCH v2 06/15] scsi: ufs: core: add UFSHCD_QUIRK_SET_IID_TO_ONE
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
Message-Id: <20261230-blazer-ufs-v2-6-e7a333deffb9@linaro.org>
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
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
 Konstantin Vyshetsky <vkon@google.com>
X-Mailer: b4 0.15.2

Some UFS host controllers mishandle requests whose UPIU has task tag,
LUN, and initiator ID all zero. In MCQ mode, the initial NOP OUT on
reserved tag 0 with LUN 0 hits this combination.

Add UFSHCD_QUIRK_SET_IID_TO_ONE so SCSI, query, NOP OUT, and task
management UPIUs built by the core use initiator ID 1 instead of 0. On
task management request UPIUs, update input_param3 alongside the basic
header IID field when both are zero, as JESD220 requires both fields to
indicate the same initiator ID and matches tasks by IID for QUERY TASK
and ABORT TASK.

Also replace a zero initiator ID with 1 on raw BSG and RPMB UPIUs, and
store the effective initiator ID in lrbp->iid so ufshcd_mcq_sq_cleanup()
programs the matching IID into REG_SQCTI.

Hosts that do not set the quirk continue using initiator ID 0 with no
functional change.

Co-developed-by: Konstantin Vyshetsky <vkon@google.com>
Signed-off-by: Konstantin Vyshetsky <vkon@google.com>
Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/ufs/core/ufshcd-priv.h |  5 +++++
 drivers/ufs/core/ufshcd.c      | 27 ++++++++++++++++++++++-----
 include/ufs/ufshcd.h           |  8 ++++++++
 3 files changed, 35 insertions(+), 5 deletions(-)

diff --git a/drivers/ufs/core/ufshcd-priv.h b/drivers/ufs/core/ufshcd-priv.h
index f94084f7c118..764d762a74a4 100644
--- a/drivers/ufs/core/ufshcd-priv.h
+++ b/drivers/ufs/core/ufshcd-priv.h
@@ -482,6 +482,11 @@ static inline void ufshcd_mcq_update_cq_head(struct ufs_hw_queue *q)
 	writel(q->cq_head_slot * sizeof(struct cq_entry), q->mcq_cq_head);
 }
 
+static inline u8 ufshcd_upiu_iid(const struct ufs_hba *hba)
+{
+	return hba->quirks & UFSHCD_QUIRK_SET_IID_TO_ONE ? 1 : 0;
+}
+
 static inline struct cq_entry *ufshcd_mcq_cur_cqe(struct ufs_hw_queue *q)
 {
 	struct cq_entry *cqe = q->cqe_base_addr;
diff --git a/drivers/ufs/core/ufshcd.c b/drivers/ufs/core/ufshcd.c
index e228fa2f7a03..8a145c14a08e 100644
--- a/drivers/ufs/core/ufshcd.c
+++ b/drivers/ufs/core/ufshcd.c
@@ -2840,10 +2840,12 @@ ufshcd_prepare_req_desc_hdr(struct ufs_hba *hba, struct ufshcd_lrb *lrbp,
 /**
  * ufshcd_prepare_utp_scsi_cmd_upiu() - fills the utp_transfer_req_desc,
  * for scsi commands
+ * @hba: per adapter instance
  * @cmd: SCSI command
  * @upiu_flags: flags
  */
-static void ufshcd_prepare_utp_scsi_cmd_upiu(struct scsi_cmnd *cmd,
+static void ufshcd_prepare_utp_scsi_cmd_upiu(struct ufs_hba *hba,
+					     struct scsi_cmnd *cmd,
 					     u8 upiu_flags)
 {
 	struct ufshcd_lrb *lrbp = scsi_cmd_priv(cmd);
@@ -2856,6 +2858,7 @@ static void ufshcd_prepare_utp_scsi_cmd_upiu(struct scsi_cmnd *cmd,
 		.flags = upiu_flags,
 		.lun = lrbp->lun,
 		.task_tag = tag,
+		.iid = ufshcd_upiu_iid(hba),
 		.command_set_type = UPIU_COMMAND_SET_TYPE_SCSI,
 	};
 
@@ -2890,6 +2893,7 @@ static void ufshcd_prepare_utp_query_req_upiu(struct ufs_hba *hba,
 		.flags = upiu_flags,
 		.lun = lrbp->lun,
 		.task_tag = tag,
+		.iid = ufshcd_upiu_iid(hba),
 		.query_function = query->request.query_func,
 		/* Data segment length only need for WRITE_DESC */
 		.data_segment_length =
@@ -2908,7 +2912,8 @@ static void ufshcd_prepare_utp_query_req_upiu(struct ufs_hba *hba,
 		memcpy(ucd_req_ptr + 1, query->descriptor, len);
 }
 
-static inline void ufshcd_prepare_utp_nop_upiu(struct scsi_cmnd *cmd)
+static inline void ufshcd_prepare_utp_nop_upiu(struct ufs_hba *hba,
+					       struct scsi_cmnd *cmd)
 {
 	struct ufshcd_lrb *lrbp = scsi_cmd_priv(cmd);
 	struct utp_upiu_req *ucd_req_ptr = lrbp->ucd_req_ptr;
@@ -2919,6 +2924,7 @@ static inline void ufshcd_prepare_utp_nop_upiu(struct scsi_cmnd *cmd)
 	ucd_req_ptr->header = (struct utp_upiu_header){
 		.transaction_code = UPIU_TRANSACTION_NOP_OUT,
 		.task_tag = tag,
+		.iid = ufshcd_upiu_iid(hba),
 	};
 }
 
@@ -2942,7 +2948,7 @@ static int ufshcd_compose_devman_upiu(struct ufs_hba *hba,
 	if (hba->dev_cmd.type == DEV_CMD_TYPE_QUERY)
 		ufshcd_prepare_utp_query_req_upiu(hba, cmd, upiu_flags);
 	else if (hba->dev_cmd.type == DEV_CMD_TYPE_NOP)
-		ufshcd_prepare_utp_nop_upiu(cmd);
+		ufshcd_prepare_utp_nop_upiu(hba, cmd);
 	else
 		ret = -EINVAL;
 
@@ -2968,7 +2974,7 @@ static void ufshcd_comp_scsi_upiu(struct ufs_hba *hba, struct scsi_cmnd *cmd)
 				    cmd->sc_data_direction, 0);
 	if (ioprio_class == IOPRIO_CLASS_RT)
 		upiu_flags |= UPIU_CMD_FLAGS_CP;
-	ufshcd_prepare_utp_scsi_cmd_upiu(cmd, upiu_flags);
+	ufshcd_prepare_utp_scsi_cmd_upiu(hba, cmd, upiu_flags);
 }
 
 static void ufshcd_init_lrb(struct ufs_hba *hba, struct scsi_cmnd *cmd)
@@ -3014,7 +3020,7 @@ static void __ufshcd_setup_cmd(struct ufs_hba *hba, struct scsi_cmnd *cmd,
 	memset(lrbp->ucd_req_ptr, 0, sizeof(*lrbp->ucd_req_ptr));
 
 	lrbp->lun = lun;
-	lrbp->iid = 0;
+	lrbp->iid = ufshcd_upiu_iid(hba);
 	ufshcd_prepare_lrbp_crypto(ufshcd_is_scsi_cmd(cmd) ?
 				   scsi_cmd_to_rq(cmd) : NULL, lrbp);
 }
@@ -7645,6 +7651,13 @@ static int __ufshcd_issue_tm_cmd(struct ufs_hba *hba,
 	task_tag = req->tag;
 	hba->tmf_rqs[req->tag] = req;
 	treq->upiu_req.req_header.task_tag = task_tag;
+	if (!treq->upiu_req.req_header.iid) {
+		u8 iid = ufshcd_upiu_iid(hba);
+
+		treq->upiu_req.req_header.iid = iid;
+		if (!treq->upiu_req.input_param3)
+			treq->upiu_req.input_param3 = cpu_to_be32(iid);
+	}
 
 	memcpy(hba->utmrdl_base_addr + task_tag, treq, sizeof(*treq));
 	ufshcd_vops_setup_task_mgmt(hba, task_tag, tm_function);
@@ -7780,6 +7793,8 @@ static int ufshcd_issue_devman_upiu_cmd(struct ufs_hba *hba,
 
 	/* update the task tag in the request upiu */
 	req_upiu->header.task_tag = tag;
+	if (!req_upiu->header.iid)
+		req_upiu->header.iid = ufshcd_upiu_iid(hba);
 	lrbp->iid = req_upiu->header.iid;
 
 	/* just copy the upiu request as it is */
@@ -7944,6 +7959,8 @@ int ufshcd_advanced_rpmb_req_handler(struct ufs_hba *hba, struct utp_upiu_req *r
 
 	/* update the task tag */
 	req_upiu->header.task_tag = tag;
+	if (!req_upiu->header.iid)
+		req_upiu->header.iid = ufshcd_upiu_iid(hba);
 	lrbp->iid = req_upiu->header.iid;
 
 	/* copy the UPIU(contains CDB) request as it is */
diff --git a/include/ufs/ufshcd.h b/include/ufs/ufshcd.h
index b5327dc1d021..63b79ebd1ea1 100644
--- a/include/ufs/ufshcd.h
+++ b/include/ufs/ufshcd.h
@@ -828,6 +828,14 @@ enum ufshcd_quirks {
 	 * allowed by M-PHY spec ver 6.0.
 	 */
 	UFSHCD_QUIRK_EXTENDED_TX_EQTR_ADAPT_LENGTH_L0L1L2L3	= BIT_ULL(28),
+
+	/*
+	 * This quirk indicates that the host controller mishandles requests
+	 * whose UPIU has task tag, LUN, and initiator ID all zero, so
+	 * initiator ID 1 is used when the UPIU initiator ID would otherwise
+	 * be zero.
+	 */
+	UFSHCD_QUIRK_SET_IID_TO_ONE			= BIT_ULL(29),
 };
 
 enum ufshcd_caps {

-- 
2.98.0.rc2.307.g244b56dba8-goog

