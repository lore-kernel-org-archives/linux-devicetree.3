Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798273156;
	b=n3OGHPOUE9+3hXQBo+x+QBHBC1JSjzvUzR7o3DUUuDhO4aXsYRiIa3Rdz999Jd/IKTii
	 QyKOEOvwOcc6nqEKuai2JLKRnPbnGigNfLVVf1+ohL74monYL81ZznGJ9wa0mO0t5f7zh
	 3hX8GuURSrUMVPSOWKwbhBrxZ8pzrzmo7RzNiPgg7GNTe18JZ8vTQta9gpplYkg9J5YfN
	 gYBAGpjuzlC079+Nx/4tYEEzlYaakRKhae5mp87K5pe0QIdPJrmuITp/N9ddRWcxvO+eb
	 D1Eo3E3O80OGpGrnVo/h47IYTnPnxmqMrb/bhyFMpk17PerPQD5EFKhJTIEOZKfzgTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798273156;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=0VuOQSL263VSzD+FwqMNEef4NudviaY9w4Pg9QKX6j8=;
	b=T/SFkgQ7oKUqruSzWSfUMP1JL43x75aeIYMBJhLTL+pp8bcVb/KTa7/jSjG7oz5NFH5A
	 oE5i2vbPAFTi17vsSQnepRyTUzj9LPVvA+qOSbpPoE5zU9mdMC+LkZUTmnNUPu6OxP0WV
	 ReCzwrPN46+yck4pLHJR+ya/5M3+pR3uKy1kcNFeCi0czCveLZUNIBNWkJqTdRHPWpdMW
	 7kOUasGSockUcobkkFiVf/ELT5SVM3x50Gh+Pu4S/7id3LRFYRi+bG74CvknlyAMUgVVg
	 4tYRW3bRZ/5CKdcAbgKsNcISHTXUdLe+Sqj6ayXsRsDpCNNH4Emz+HM6P/wgc1JgtNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=TLK+2I58;
	arc=none smtp.remote-ip=209.85.208.54
Received: from mail-ed1-f54.google.com (mail-ed1-f54.google.com [209.85.208.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72291606A31F
	for <devicetree@vger.kernel.org>; Sat, 26 Dec 2026 08:19:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72291606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=TLK+2I58
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6c9883dbd62so4559498a12.0
        for <devicetree@vger.kernel.org>; Sat, 26 Dec 2026 00:19:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798273155; x=1798877955; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0VuOQSL263VSzD+FwqMNEef4NudviaY9w4Pg9QKX6j8=;
        b=TLK+2I58U/ss2E9kRcsL+Qq/Os7fMZicxnxEv2yqXykf64UQTEO5Kz/8Aa9xoxdF9U
         I3C0NdygvVatGOV7D2Cr0w2RRGuViU9fPgRjk0JShZcjE6MLkgYc8qM1IYH6UwEE7bbn
         Faofgjw6wKk4FieiH63ZFhf4+laLSWt3RqSOCUIW5vnfHDb3Nr7vK0wyFa/zLy0FEEgZ
         vh85wyEQ3dkAiJ9eOaunqIw5a6YLHBPlWyzhOMekjwoOJDG0p7XsXioAUkYHoDcG0rth
         R6AHCno3+5ZLFdvLjs7EtJLH9Iyi3mWJ62frq//ch94NESQUCOcjmdqOW0qQu9XPVA4M
         de+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798273155; x=1798877955;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0VuOQSL263VSzD+FwqMNEef4NudviaY9w4Pg9QKX6j8=;
        b=eHEfr6DCt0mDCPptdjZY7idF3HRm4aEq7ex0jLJksEa2ciS8VdnOKH6CfRgRtw2U14
         0cwherQkoZPi66NO9on16ZUj+2jibHFormqUDXWjahq39vUfhKJHd/5u3D0mkbamCoRh
         ex//O3ivt3UN+e0cLxBGfyPssDivuxF+9mR6HBoDq/W4yliZuso/SUPJyOEA/Wy0EnQc
         yenBvV/j28q3hT3sz/Gn/jol/xcu/D2Sw42ZqvN3GYmlApukeMSFIqy0kXC+QTrluscc
         YpSzMAdLsvES81ORy9QG3We8s3VwDLK3Usd9gg023ePgXw5CgvULUF6GJ+1RWEcnkvwK
         sK5g==
X-Forwarded-Encrypted: i=1; AL+hErGMjxBQejsVKxCGG6gGjG8HfoQj0oh8AS+UEhChqAYYV7GtCCc+bu5Vc1znea2GspwqkAOx1P26b5hc@vger.kernel.org
X-Gm-Message-State: AB4q+uFQK+k9BXsK8PswYctxYr9oM9s7BLCvFoVFOd95w021sb2WJpwi
	6v4MhAbHzkLcBTmsSTZFtI2LahAPm1r6ojuCWTTC96sqQkQRqLAV66eEuTo3G/x2gtM=
X-Gm-Gg: AZFdTZfZHjFY8Opc9AT0SvDvSc1zMHjxzEQjme5ekV/+WvgmDZSyVTM6Ev1jnvD8dJc
	j4tJDHbUVLVZryJQG8eH5/S25LhuxBigEE6ob2HUL+mCP6FV5TnF9zd2h3wVTnR2zze0yN30QHr
	e4nV23WLd9jCZE81SexPznKFnW5X6ZyiCP8qLb9Lk1zqb/WZ+lvMBmaiSya4UWpg3Xn22yqbKtc
	pKrxFw3y17lVcgPM+fkdOr9Xzt3qvWR7bz5XcZfJQw4nsaFd7Dmj6d+PSYf/bsQpwaezgn6c1xI
	ddt5TjXX6pMobO0bx/xEIge8kxkq1mcHYS3y//ZFsuiXMaCMqm8Q1zHZmezWvaYX9aIHG/t2WGm
	Q/6a/UO7NJ42DIgXOmJj2TaFTXfY+2DP6+FfCwlEgRRsBipJ5/7N/fHH6ZQ3aJmBd/Dz7uUnHdh
	Py6Bojr50A39910NceNFvkZbeuS33xmiaHYn823TGv8AxHXpdj0LCp93yth/QavC46JCGAf6s7q
	WeGZJOeHBr8yLiVc81qIul1esmwwgvJpnrwbedJG6+Z49mR+qBZf5Nk3aJr/fE/Vcfr5KImJBGc
	reTSndVB2cTmawYfR2dVH8nKyEi8xi8xvmmwdqknyr9DsYDrn/LGBd6rmYrwh8yfhKSZBF0dMni
	E1OKKnZxj0R10ePJ6t5ljbxbnP5OLi8C/L9bRaTQ=
X-Received: by 2002:a05:6402:a552:20b0:6d3:78fb:1967 with SMTP id 4fb4d7f45d1cf-6d378fb1ed3mr5560664a12.2.1798273154965;
        Sat, 26 Dec 2026 00:19:14 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d47381a24fsm3257975a12.22.2026.12.26.00.19.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 00:19:13 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Sat, 26 Dec 2026 08:19:01 +0000
Subject: [PATCH 03/15] scsi: ufs: core: mask MCQ IAG interrupt with quirk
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
Message-Id: <20261226-blazer-ufs-v1-3-b40144510d55@linaro.org>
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

ufshcd_mcq_make_queues_operational() masks only MCQ_CQ_EVENT_STATUS when
UFSHCD_QUIRK_MCQ_BROKEN_INTR is set, leaving MCQ_IAG_EVENT_STATUS
enabled on the legacy UFSHCI interrupt line.

Commit 98eff361647e ("scsi: ufs: core: Handle MCQ IAG events") added
MCQ_IAG_EVENT_STATUS to UFSHCD_ENABLE_MCQ_INTRS without updating the
UFSHCD_QUIRK_MCQ_BROKEN_INTR mask. Because ufshcd_config_mcq() calls
ufshcd_mcq_make_queues_operational() after vops->config_esi(), hosts
that route completions to dedicated per-queue wired IAG interrupts have
IAGES re-enabled on the main interrupt line, causing duplicate handling
on both lines.

Mask MCQ_IAG_EVENT_STATUS alongside MCQ_CQ_EVENT_STATUS when
UFSHCD_QUIRK_MCQ_BROKEN_INTR is set, and update the quirk comment.

Fixes: 98eff361647e ("scsi: ufs: core: Handle MCQ IAG events")
Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/ufs/core/ufs-mcq.c | 2 +-
 include/ufs/ufshcd.h       | 5 +++--
 2 files changed, 4 insertions(+), 3 deletions(-)

diff --git a/drivers/ufs/core/ufs-mcq.c b/drivers/ufs/core/ufs-mcq.c
index 5d3b30a30b6d..0cabb07a1259 100644
--- a/drivers/ufs/core/ufs-mcq.c
+++ b/drivers/ufs/core/ufs-mcq.c
@@ -384,7 +384,7 @@ void ufshcd_mcq_make_queues_operational(struct ufs_hba *hba)
 	/* Enable required interrupts */
 	intrs = UFSHCD_ENABLE_MCQ_INTRS;
 	if (hba->quirks & UFSHCD_QUIRK_MCQ_BROKEN_INTR)
-		intrs &= ~MCQ_CQ_EVENT_STATUS;
+		intrs &= ~(MCQ_CQ_EVENT_STATUS | MCQ_IAG_EVENT_STATUS);
 	ufshcd_enable_intr(hba, intrs);
 
 	for (i = 0; i < hba->nr_hw_queues; i++) {
diff --git a/include/ufs/ufshcd.h b/include/ufs/ufshcd.h
index fda437491eaa..c0f99c08e072 100644
--- a/include/ufs/ufshcd.h
+++ b/include/ufs/ufshcd.h
@@ -764,8 +764,9 @@ enum ufshcd_quirks {
 
 	/*
 	 * Some host raises interrupt (per queue) in addition to
-	 * CQES (traditional) when ESI is disabled.
-	 * Enable this quirk will disable CQES and use per queue interrupt.
+	 * CQES/IAGES (traditional) when ESI is disabled.
+	 * Enabling this quirk disables CQES and IAGES and uses per-queue
+	 * interrupts.
 	 */
 	UFSHCD_QUIRK_MCQ_BROKEN_INTR			= 1 << 20,
 

-- 
2.98.0.rc2.307.g244b56dba8-goog

