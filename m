Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798273162;
	b=2oB9IfsWAtg/002/1ItiKUSjvA0KC5RNEAT919HHwt5bAPKhHL+5CuCWarm69AwRLvTM
	 I6RdLvdCYVgTd5zKDAfRXOtcIk6qmd+Fp2Db3NAaNbfuIgA3LDenz84ERzwiaID9zv0Ya
	 ETsM4mmYT2V13lRqFRjb1KUYD9f9evFp0nsGU/nfP6d9cYI0vbhpx6glNWSPKDjtUuZRZ
	 XeqVKOwahfWuMwMLeLBefu+zbsjw4jeQZyXignLL64p6ATWc0BBLCCVkNtcl3Wa3QV0HB
	 VOiRY49RvPnANxSX1B+bFSjvGHnqjk2iXgZKsbI1TKSCJTGFEBx7c4jo5ATMve90w1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798273162;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=BCWPl49qFYcW0Md2E1C99ScZMMqlVL0gkw4NJkfFkng=;
	b=m9vPo8VV2p0YIT5ZxHiumsSrYc6GNSXSNhNuBMlN5jvHjsiRwZJeVPCgX6VktRxW7EXJ
	 UseYAfuu337r3Xc5zA5xvLgsabGRbJ9aZXmZcZTnrSTGkmHB+BGRsq1SvSn3iXgqtxI1E
	 08BIJnJDlgD4FeMiyNxKSduE5MeyUhp8dL7H7oRRpFzQRT37g8yQMnBQpv58Sy/lvpHID
	 EDRYPZyFLLtA7qyShRa+E1oS0TZi4oKa4QhjRXwCZwz4JJrduT57HH2xh/6+L/45kItZ3
	 LVg9utx+g8e4dikTwbWerV3s4bARlh7cchume5wLQqAPMAXWuTCEbW9adAA71e2pT3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=NCFfp8WF;
	arc=none smtp.remote-ip=209.85.208.41
Received: from mail-ed1-f41.google.com (mail-ed1-f41.google.com [209.85.208.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9B3C606A324
	for <devicetree@vger.kernel.org>; Sat, 26 Dec 2026 08:19:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9B3C606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=NCFfp8WF
Received: by mail-ed1-f41.google.com with SMTP id 4fb4d7f45d1cf-6c30ea07359so5510724a12.2
        for <devicetree@vger.kernel.org>; Sat, 26 Dec 2026 00:19:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798273160; x=1798877960; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BCWPl49qFYcW0Md2E1C99ScZMMqlVL0gkw4NJkfFkng=;
        b=NCFfp8WF3/AgwEfjRfTO2Oi1DkrhlFc9Gv3hhIdsB8enMusebjY9WVY7SlRZspnggZ
         /qkWzoqxUGZXb487U5UNj+ij1h7YqvtYZXOdY8u8x7sWgipGBTl3JHNlRXavcbyuAUI1
         +5qrQSWrxY+EOmXaE+Z9zDbLeurr497UXCi8x5u5D6+JxtBlpYy3+tmiuORKm2d5zLdm
         QrsWSqaf6SwWc5NyxftDjW1KpicrETKWwx2iYd3FrGieUUlRwWFc2SuUsdXLj7AlF3dq
         10prl8R1LiRoUup8JX66hVlYXlT3I/bTMSvcvdmd0bH25hdXawFE3wdFkgIt2DkBoXZx
         YMlQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798273160; x=1798877960;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BCWPl49qFYcW0Md2E1C99ScZMMqlVL0gkw4NJkfFkng=;
        b=mpR/bD37U/YpkBFKMGbCkei5G4NUl05nbmZGmdmZ996hxIEjqv08hjdqwbLkPaFBF3
         U6lLU5Sv0NYVcBy6ap9TMlXsjjyDmKs93H/g/1xEDhKCE9aWSZAOLuEvGaSeBrZZSIPV
         qoo7b1zLPbJ2tlS7TvoXYLKOwPRjCFaLsmamW5wMdJjl+NX8IO/Xr3K39mkLp4v8DNqk
         mvg8IS5R2KMxpYDWifBkGgFKjHsjXJhj1oOJnsGU8UwYseioEuvZZQlkgC0U+A46l4aH
         di4LxSbd9AnZZ/4OOxlwsZEcwd9aUIWao/Dxdzf4hv/9UM5bx9LSmhA/39XfFocCQfAe
         m35g==
X-Forwarded-Encrypted: i=1; AL+hErF5/KpIqlUjOgVx/LpVN2ajjqQJbnERJ3WZq1JMasECeDCqItDux4cuGjIfmIjbjLAr35NcoSExskFW@vger.kernel.org
X-Gm-Message-State: AB4q+uET3rdj3RbOLdvMDFhLclr6vfLxlz8JeTMdoEgaFoMzdE1KPksv
	w1cDc0hldBT3Z7Tmo83gxqxFJH7X8VS9lNZiJVmu3OtOt1vvg51kIEEKijtEpjhTuzI=
X-Gm-Gg: AZFdTZdsZ38dlh4QR7ZwCT7hx5tOzmdN+GIY4NPijRT8t32B8cW8qANzC5kgyJY5ERf
	ttDmG09bYgxlupQOc7ekN/Fe6vHv3I5EO3MsN1sSYk/hmviOtZvl9DkuXk7QPwDRro1B8ZUCa3/
	qEg10D9YY4Cr202n6MWOf6xZkfWlFEKhnWXb80hF15bkr9oR4MDpRRzpfG6K9dA+AW3aMSX4IfA
	kPDX0Sq7GMusyL1Y7V6L6bOFEM1hDBSIyoYFpHj+vAATHj7I2Ms2hodpmz79IZ2sL9p8kVIsheF
	UV2hug+BfoA6sy/27u7prUYc5ISEGQz1njC7WdKsskIQSM7UWDNJsmzsz4FuI2MKrLt9yUbBtXe
	OT3UpWwQne1WQZtzhHQgydGYxUnFAK+hUpNycIT2LV6ACpczzJZkVLpRcS7gnsHknx4sorJTIbn
	W6ofjHIwmYCrSjGiNgwQRygfOfA4OE0OTbFLoH+7NdN7ZAzlS2YUIc1JZklQ8CZSiIv1VScsUId
	L7kVKjvGfXHMbd7uZCn1ZI1QcK7pZ8eiIBEZubtVuTjcAscXgVywTCeMT6Faj6NVtQ0za3LNswU
	WcM8hfLlyKfbH9ywRkMTyjnvEF6gJ9YoDpSJIFyIVUKcKtWyCzMwnP0U0z7CU3+42WsPI8Qftd+
	g/zb1xVtiSScbfa9WY62pfj0K0Ie5l3+w8zDUkd8=
X-Received: by 2002:a05:6402:5106:b0:6b7:8ace:4be0 with SMTP id 4fb4d7f45d1cf-6d2fed37720mr7088956a12.15.1798273160331;
        Sat, 26 Dec 2026 00:19:20 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d47381a24fsm3257975a12.22.2026.12.26.00.19.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 00:19:19 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Sat, 26 Dec 2026 08:19:04 +0000
Subject: [PATCH 06/15] scsi: ufs: core: add UFSHCD_QUIRK_SET_IID_TO_ONE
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
Message-Id: <20261226-blazer-ufs-v1-6-b40144510d55@linaro.org>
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

Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/ufs/core/ufshcd-priv.h |  5 +++++
 drivers/ufs/core/ufshcd.c      | 27 ++++++++++++++++++++++-----
 include/ufs/ufshcd.h           |  8 ++++++++
 3 files changed, 35 insertions(+), 5 deletions(-)

diff --git a/drivers/ufs/core/ufshcd-priv.h b/drivers/ufs/core/ufshcd-priv.h
index f94084f7c118..8352c0dbda2e 100644
--- a/drivers/ufs/core/ufshcd-priv.h
+++ b/drivers/ufs/core/ufshcd-priv.h
@@ -482,6 +482,11 @@ static inline void ufshcd_mcq_update_cq_head(struct ufs_hw_queue *q)
 	writel(q->cq_head_slot * sizeof(struct cq_entry), q->mcq_cq_head);
 }
 
+static inline u8 ufshcd_upiu_iid(const struct ufs_hba *hba)
+{
+	return (hba->quirks & UFSHCD_QUIRK_SET_IID_TO_ONE) ? 1 : 0;
+}
+
 static inline struct cq_entry *ufshcd_mcq_cur_cqe(struct ufs_hw_queue *q)
 {
 	struct cq_entry *cqe = q->cqe_base_addr;
diff --git a/drivers/ufs/core/ufshcd.c b/drivers/ufs/core/ufshcd.c
index 81bdc7f66f57..0278d1f4de5a 100644
--- a/drivers/ufs/core/ufshcd.c
+++ b/drivers/ufs/core/ufshcd.c
@@ -2843,10 +2843,12 @@ ufshcd_prepare_req_desc_hdr(struct ufs_hba *hba, struct ufshcd_lrb *lrbp,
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
@@ -2859,6 +2861,7 @@ static void ufshcd_prepare_utp_scsi_cmd_upiu(struct scsi_cmnd *cmd,
 		.flags = upiu_flags,
 		.lun = lrbp->lun,
 		.task_tag = tag,
+		.iid = ufshcd_upiu_iid(hba),
 		.command_set_type = UPIU_COMMAND_SET_TYPE_SCSI,
 	};
 
@@ -2893,6 +2896,7 @@ static void ufshcd_prepare_utp_query_req_upiu(struct ufs_hba *hba,
 		.flags = upiu_flags,
 		.lun = lrbp->lun,
 		.task_tag = tag,
+		.iid = ufshcd_upiu_iid(hba),
 		.query_function = query->request.query_func,
 		/* Data segment length only need for WRITE_DESC */
 		.data_segment_length =
@@ -2911,7 +2915,8 @@ static void ufshcd_prepare_utp_query_req_upiu(struct ufs_hba *hba,
 		memcpy(ucd_req_ptr + 1, query->descriptor, len);
 }
 
-static inline void ufshcd_prepare_utp_nop_upiu(struct scsi_cmnd *cmd)
+static inline void ufshcd_prepare_utp_nop_upiu(struct ufs_hba *hba,
+					       struct scsi_cmnd *cmd)
 {
 	struct ufshcd_lrb *lrbp = scsi_cmd_priv(cmd);
 	struct utp_upiu_req *ucd_req_ptr = lrbp->ucd_req_ptr;
@@ -2922,6 +2927,7 @@ static inline void ufshcd_prepare_utp_nop_upiu(struct scsi_cmnd *cmd)
 	ucd_req_ptr->header = (struct utp_upiu_header){
 		.transaction_code = UPIU_TRANSACTION_NOP_OUT,
 		.task_tag = tag,
+		.iid = ufshcd_upiu_iid(hba),
 	};
 }
 
@@ -2945,7 +2951,7 @@ static int ufshcd_compose_devman_upiu(struct ufs_hba *hba,
 	if (hba->dev_cmd.type == DEV_CMD_TYPE_QUERY)
 		ufshcd_prepare_utp_query_req_upiu(hba, cmd, upiu_flags);
 	else if (hba->dev_cmd.type == DEV_CMD_TYPE_NOP)
-		ufshcd_prepare_utp_nop_upiu(cmd);
+		ufshcd_prepare_utp_nop_upiu(hba, cmd);
 	else
 		ret = -EINVAL;
 
@@ -2971,7 +2977,7 @@ static void ufshcd_comp_scsi_upiu(struct ufs_hba *hba, struct scsi_cmnd *cmd)
 				    cmd->sc_data_direction, 0);
 	if (ioprio_class == IOPRIO_CLASS_RT)
 		upiu_flags |= UPIU_CMD_FLAGS_CP;
-	ufshcd_prepare_utp_scsi_cmd_upiu(cmd, upiu_flags);
+	ufshcd_prepare_utp_scsi_cmd_upiu(hba, cmd, upiu_flags);
 }
 
 static void ufshcd_init_lrb(struct ufs_hba *hba, struct scsi_cmnd *cmd)
@@ -3017,7 +3023,7 @@ static void __ufshcd_setup_cmd(struct ufs_hba *hba, struct scsi_cmnd *cmd,
 	memset(lrbp->ucd_req_ptr, 0, sizeof(*lrbp->ucd_req_ptr));
 
 	lrbp->lun = lun;
-	lrbp->iid = 0;
+	lrbp->iid = ufshcd_upiu_iid(hba);
 	ufshcd_prepare_lrbp_crypto(ufshcd_is_scsi_cmd(cmd) ?
 				   scsi_cmd_to_rq(cmd) : NULL, lrbp);
 }
@@ -7646,6 +7652,13 @@ static int __ufshcd_issue_tm_cmd(struct ufs_hba *hba,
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
@@ -7781,6 +7794,8 @@ static int ufshcd_issue_devman_upiu_cmd(struct ufs_hba *hba,
 
 	/* update the task tag in the request upiu */
 	req_upiu->header.task_tag = tag;
+	if (!req_upiu->header.iid)
+		req_upiu->header.iid = ufshcd_upiu_iid(hba);
 	lrbp->iid = req_upiu->header.iid;
 
 	/* just copy the upiu request as it is */
@@ -7945,6 +7960,8 @@ int ufshcd_advanced_rpmb_req_handler(struct ufs_hba *hba, struct utp_upiu_req *r
 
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

