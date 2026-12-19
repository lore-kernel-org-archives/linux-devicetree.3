Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797680987;
	b=J8hvzwXIuUNhKE0fhD054ZNJmjlPot3tsVWJP3bc1wZKiVJbO/YJMuKP2xHteAGIClsa
	 3rI9ZCxs279a7tcrj43xgfdE/UMLC9pWRSptv3iURJCYKHF+QImJM0EPYz3w3Zuo2MfkZ
	 eF3Diouypy8S73L2UGEnuDToQpXhKlD+O92P5ZSjnpacCrKXnJa10qSHqSyL3L31YaM7U
	 fQNurLSTnsF9Rx75tSySiCOu094Ub8sAKq9AW3E2w9Dq7l5xpHg8SfPOqSGvYjVu4mRpq
	 1BPrK1ZndYWY/GgFeZeAVvk8R4WXNcYSgMwEvrGdJojZMenLYj3XP9SrcRmSckB1Qxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797680987;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=PHH+wwhLktvCWtDglrjzV3SQeiT/txUrZmScQAm90R0=;
	b=u6xWY98gmiDLovHrqJ/HE9FQF56Dd5u7ckvc7mwSssjPt1SLORVtzTvWDUk6uEZC8D3U
	 cUK1J2Dh9CxSVys0y/mz3YZtYHRhA+xeAOeraC/o59uHtl1VPXpwzjeyMx73RankPlncO
	 H6hiBN80ve3EeGDLqhXk3hgwyNS6UgS/o4iunP1mu4kCo11MqJjcqg3o9YmvQko63EKWW
	 iZ4HHM5HyiKPCr030ZsgI4gBoo+RFMh4WYVu7/Xe1WFgugwUkqw0+thHbCupRi5A2NrpQ
	 2WGe0h87p4Pg2vcp6kfPZ+zbUjvhwNrqM2KtzuIRiwzUCRPv2u2ayf2LR6SlVAkl8/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=o0Rz6ls5;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SgM267T1;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6041606A334
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 11:49:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6041606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=o0Rz6ls5;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SgM267T1
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ6tnLt3004136
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 11:49:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	PHH+wwhLktvCWtDglrjzV3SQeiT/txUrZmScQAm90R0=; b=o0Rz6ls5yoLBp+uv
	Wi7yGy3Nr2Ht0leS21qpjZcWZv1fbrSZ+MZvXpOc8xWHjOUex5CozUvzcRK9du6o
	BZET38B0bqqXfqHRc/t7XMXqxOUh9NK2LCxH0yj2NQ10kAu6ywjL0ly2op4sDfUV
	6tQtZ5OIKXPNYLgp0qZSJlNjyqtTdnzQjcHxV/pTUAsLZ/6sYWqAUEkt0GrCY7Hv
	X7hTCsqwch4n44NsUZiP9DKVwtwDRVRJlddbiWDJdMD9oIexYwNbloMk/1q1UyxC
	X3CqmVNUAWN3PglUFUFXZ7vTvWoJn9kNUQz5+0cLQ7JIoyeU38O/e7unmmGtmPEP
	D2Onng==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnk79rm5d-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 11:49:46 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94b075c37d7so676563285a.2
        for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 03:49:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797680985; x=1798285785; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PHH+wwhLktvCWtDglrjzV3SQeiT/txUrZmScQAm90R0=;
        b=SgM267T1pL69bG+dKnKW1oV8dDF+PgfYwN8bMeQinpvSPK1wsOiRTiV7m6fFRxcM0B
         +96Qb/Kj8ho8kFc69TVnhNVwQi86sjb03SVst7zkamA0fh6GeZMV6jfF98dLU4vbLZtj
         L432gpjj2iRtyFCD/tXW5TYF+nexZ+7PsVWcY+zdTT9rSq4nfjk/lqRfdSpy7dKslHso
         XZQvuVigEmt1UMsPs2DAifWdyD+eBJEqDmaVhgcTSiAukGR8Ncc0rnbHSi5hvsx2FYlx
         85rKXgb1c3vWrkootD4jOISYKntBzkaVpHUyFQDqeQElwupn5IQobr8qy5Dh5vfK3EGr
         jGWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797680985; x=1798285785;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PHH+wwhLktvCWtDglrjzV3SQeiT/txUrZmScQAm90R0=;
        b=Fi9UycdITxpcdwD+4z/nCDw4fDs9xdiGU3Kjp8M/sEy8z9y6gL6FLuZsDVpGaGwWsq
         ALO47XUviAT/jTi7lDtZOfclItxGd5ArzR+fQmmWeVYuaIkzrf6CzugBlPRjWYwPUDzY
         XZFTVihId4nm/B/44WNUCa0V2D8CWNHeWEjx0WN9SndyZuHPVIQYYSBMQ45z9FQaUqj/
         axBkdKMrZVqwjo4VgUx9+5ZOLJ68/HOsCAcb4f1vaePms+eFfvLjeimPHw1pnJc8Is/Q
         nOGLHEPM14gQhwcJFy87OOLzqa2YEdHmCvolV2MgwrzYqNlJ7gVqKeoLiqB7+PN+gudH
         9WNQ==
X-Forwarded-Encrypted: i=1; AL+hErGwytpcq9IGoTVUdgJbDxLCbcVshKSDT7+rwuf42u8ZBosp5ri1hTaNg/0KYd6pn38Uhmo2TJ7WIayK@vger.kernel.org
X-Gm-Message-State: AB4q+uFfDHFSWLd9h2iwofXZvx4XAAQLMOacwODU7QrDy4LrF7sf3c/k
	ZU3MDhpmjhUiXI7auNv1mgm2WoH8lv8rmkdRrBeKt+61DHDSEtaQmR1qjjvIIhcrClcR13GfFPK
	o84ilx8TmlTU6mBgnmtojmcGncOghbYciM2QYZB5YAQgHb9MKJb5bUh/wm9j/O+BL
X-Gm-Gg: AZFdTZe6iw6lCCiCjsM7Qs7qeEl3ldbTcNFMFuX6GTSwC2FZdcTtbRzysfqOwR0kjS7
	2ko6pnOqFP7SoN3FzQT/tr1b/mzv9hbIlgIWF7yUKX6PpmcICUK9DJNpoz52goKCL2DDGP/7UuY
	w4ppn7MdqS/4xKlTBkuy8g1pPQlNxqw1t3/ygdClUOdPJPwPBdiAurC1HVDc2QcJVhh1ditAwAM
	kc7MJ35Exlgm+JHkbUEGMoTiwN+TfEGVX60A+v2S2JdVLs4Hhx35/cB/0Ty/HhZQw3tlydMH9mI
	r9nT5mUTmPIWCvpdg+O2yS8cByNRegr66abtuC+NQJbqUn7HhSFjrtXmF7Uosz7KF4EoeaGoSdg
	og1cSxQLSAdgf02TW6FfD7tdWeMQA6+iQ6hBcjozwryUyFS8CxHDUSqqCmwsWEYHQzQVSJbzSz3
	3jAB1SL28VgP8z3bPFFSYSxs10SLPduND5zOolcb7ucubAA1Bo9CXD45db4l6WVXNOZVrGQNRf
X-Received: by 2002:a05:620a:6301:10b0:939:6de9:4cff with SMTP id af79cd13be357-951dd3c8431mr174465585a.45.1797680985164;
        Sat, 19 Dec 2026 03:49:45 -0800 (PST)
X-Received: by 2002:a05:620a:6301:10b0:939:6de9:4cff with SMTP id af79cd13be357-951dd3c8431mr174463885a.45.1797680984755;
        Sat, 19 Dec 2026 03:49:44 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4ada20a5sm4242891fa.7.2026.12.19.03.49.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 03:49:43 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 13:49:03 +0200
Subject: [PATCH v2 16/18] iommu/arm-smmu: add support for the MSM8974 GPU
 SMMU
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261219-msm8974-iommu-upstream-v2-16-12882002dc07@oss.qualcomm.com>
References: <20261219-msm8974-iommu-upstream-v2-0-12882002dc07@oss.qualcomm.com>
In-Reply-To: <20261219-msm8974-iommu-upstream-v2-0-12882002dc07@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>,
        Alex Williamson <alex@shazbot.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Ulf Hansson <ulfh@kernel.org>, Luca Weiss <luca.weiss@fairphone.com>
Cc: iommu@lists.linux.dev, linux-arm-msm@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org,
        linux-clk@vger.kernel.org,
        =?utf-8?q?Micha=C5=82_Szczepaniak?= <m.szczepaniak.000@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=7710;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=ZaYaC2Efp+PQaB2xscKJeb2OZSWyZFzdWQUX0Vwjf5E=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJm8vH5Roq//xqOUplcLwc0Bophxy7wdniCvn6
 2haii1ul+OJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayZvLwAKCRCLPIo+Aiko
 1brcCACCzfLILpxP/iCab43ERnW6PW468mzu3IaIPpWNcQEmLX6jAWXzFjexg9FeyMF/FApv7+S
 HuceK6wK4H70BhyeePplvLujJCmbVsdUXLEeczxpPtuYqCSRiEybDP2uik68ky0YpGZe0z2GQ2j
 MND/i8sAN+1NpUVaP1aJB4dYF7JVr1pW9pVKN2N1KCwURYz//g/0waRe9YIXJ8lDuyDtjq2oIxR
 +YERbibfzNOqlnSkk8ymLp6cB8J12yfLtG3smqFehK+qipt6AkK9BSyX6La6Jok8W8TYwgGljbj
 2qzUVIa3SsbP8iEtmJoXahXU5+a63NHqFkrlLs390mmMTJOQ
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDA0NiBTYWx0ZWRfXyQK4LP8Pe4QU
 804yS+vcQCSU6+d17DF8BqIiHxIhiETiRMmqter8uzXqgGGCOn5gn/DQRndHNp46oPSQyy1tUdd
 /bNuoZWBuohCEBjPLWI81Rht0CEMC78=
X-Proofpoint-GUID: PJrEyTFKqUHJraBJImw8RO_Dlx_LM8dE
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDA0NiBTYWx0ZWRfX2p1s5evzLpgw
 k/W0YNGFjtryR5xpS/ylTdFgLXdQBWNoolRG4FY/sfEpMowFynV5lozw1B4jnNMoBUl4ngu/BEA
 XXkxLvH7nREG1U12Iu2+5+3BDNgM3KHZ8d9aLbSYoofyOOmD5CphD9mfp59g95YqpSUB24aRyqh
 EWK0/v07ZCaQ/n/BkkiqJ/FSmHAtr4k5yU3Nt2DQM8FELQkdXif/Oz8q8UfpViIapXcB2qt4Knf
 wt0dRqP5jOl1JSCvyxgnZLr9YmRI/u0Dz9GCxYFACRXEFZ5tCxC+1/YxNm+yordFlnm/GlAaNsB
 7DKmQpH6Hnt2SxF6MwAwQap0motAea4CZrOYmM6snbf/ZzhxjZhnl2XijQ+KbIFqed+cehB4+Ab
 TDtdXu3IUPtc4RArW2wUJRv/QYhRObxWEVAxehUa3de41H8A8wvD1aqGz0Uzz+xZVWfFiXwh+oq
 IEk9KtWWgJBp9Vto54A==
X-Authority-Analysis: v=2.4 cv=ULJIjyfy c=1 sm=1 tr=0 ts=6b266f5a cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8
 a=IHufOSAsIvXSf21eMb8A:9 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-ORIG-GUID: PJrEyTFKqUHJraBJImw8RO_Dlx_LM8dE
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 impostorscore=0 spamscore=0 bulkscore=0 suspectscore=0
 malwarescore=0 priorityscore=1501 phishscore=0 adultscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190046

The GPU on MSM8974 has never been usable upstream because its SMMU
cannot be driven: unlike the display and video IOMMUs, it is not
managed by TZ at all, so qcom_iommu has no secure configuration to
restore, and nothing sets up its stream mapping. It is an SMMU v1
whose global register space the OS owns, so arm-smmu can drive it,
given a few implementation quirks:

- ID1.NUMPAGENDXB reports 4 global pages, but the context banks start
  32K into the region. The SMMU architecture places them right after
  the global space, so the hardware has 8 global pages and only the ID
  value is wrong: correct it when ID1 is read.
- sACR and sCR2 need to be cleared and the implementation-defined
  prefetch (BFB) registers programmed on every reset, with the values
  from the downstream kernel.
- Context faults are only signalled on context interrupt index 1.
- The table walker raises access flag faults even with the AF set in
  the descriptors, so SCTLR.AFE has to stay clear. This also rules out
  the LPAE format, where the access flag is always checked.

The short-descriptor format is what arm-smmu picks on non-LPAE
kernels, the only ones Krait can run, matching the downstream kernel,
which only used LPAE on the newer APQ8084 IP.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/iommu/arm/arm-smmu/Makefile           |   2 +-
 drivers/iommu/arm/arm-smmu/arm-smmu-impl.c    |   4 +
 drivers/iommu/arm/arm-smmu/arm-smmu-qcom-v1.c | 138 ++++++++++++++++++++++++++
 drivers/iommu/arm/arm-smmu/arm-smmu.h         |   3 +
 4 files changed, 146 insertions(+), 1 deletion(-)

diff --git a/drivers/iommu/arm/arm-smmu/Makefile b/drivers/iommu/arm/arm-smmu/Makefile
index 2a5a95e8e3f9..07c85d036ca1 100644
--- a/drivers/iommu/arm/arm-smmu/Makefile
+++ b/drivers/iommu/arm/arm-smmu/Makefile
@@ -2,5 +2,5 @@
 obj-$(CONFIG_QCOM_IOMMU) += qcom_iommu.o
 obj-$(CONFIG_ARM_SMMU) += arm_smmu.o
 arm_smmu-objs += arm-smmu.o arm-smmu-impl.o arm-smmu-nvidia.o
-arm_smmu-$(CONFIG_ARM_SMMU_QCOM) += arm-smmu-qcom.o
+arm_smmu-$(CONFIG_ARM_SMMU_QCOM) += arm-smmu-qcom.o arm-smmu-qcom-v1.o
 arm_smmu-$(CONFIG_ARM_SMMU_QCOM_DEBUG) += arm-smmu-qcom-debug.o
diff --git a/drivers/iommu/arm/arm-smmu/arm-smmu-impl.c b/drivers/iommu/arm/arm-smmu/arm-smmu-impl.c
index 4565a58bb213..4cfc18d0c2a6 100644
--- a/drivers/iommu/arm/arm-smmu/arm-smmu-impl.c
+++ b/drivers/iommu/arm/arm-smmu/arm-smmu-impl.c
@@ -220,6 +220,10 @@ struct arm_smmu_device *arm_smmu_impl_init(struct arm_smmu_device *smmu)
 	    of_device_is_compatible(np, "nvidia,tegra186-smmu"))
 		return nvidia_smmu_impl_init(smmu);
 
+	if (IS_ENABLED(CONFIG_ARM_SMMU_QCOM) &&
+	    of_device_is_compatible(np, "qcom,msm8974-gpu-smmu"))
+		return qcom_smmu_v1_impl_init(smmu);
+
 	if (IS_ENABLED(CONFIG_ARM_SMMU_QCOM))
 		smmu = qcom_smmu_impl_init(smmu);
 
diff --git a/drivers/iommu/arm/arm-smmu/arm-smmu-qcom-v1.c b/drivers/iommu/arm/arm-smmu/arm-smmu-qcom-v1.c
new file mode 100644
index 000000000000..8ec2998e8f16
--- /dev/null
+++ b/drivers/iommu/arm/arm-smmu/arm-smmu-qcom-v1.c
@@ -0,0 +1,138 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+#include <linux/bitfield.h>
+#include <linux/device.h>
+#include <linux/log2.h>
+#include <linux/of.h>
+#include <linux/sizes.h>
+
+#include "arm-smmu.h"
+
+#define QSMMU_V1_IMPL_DEF	0x2000
+#define QSMMU_V1_CB_OFFSET	SZ_32K
+#define QSMMU_V1_IRPTNDX	1
+
+struct qsmmu_v1_bfb {
+	u16 offset;
+	u32 value;
+};
+
+struct qsmmu_v1_data {
+	const struct qsmmu_v1_bfb *bfb;
+	unsigned int num_bfb;
+};
+
+struct qsmmu_v1_device {
+	struct arm_smmu_device smmu;
+	const struct qsmmu_v1_data *data;
+};
+
+static const struct qsmmu_v1_bfb msm8974_gpu_bfb[] = {
+	{ 0x04c, 0x00000003 },
+	{ 0x050, 0x00000000 },
+	{ 0x514, 0x00000004 },
+	{ 0x540, 0x00000010 },
+	{ 0x56c, 0x00000000 },
+	{ 0x0ac, 0x00000000 },
+	{ 0x15c, 0x00000000 },
+	{ 0x20c, 0x00000020 },
+	{ 0x314, 0x00000000 },
+	{ 0x394, 0x00000001 },
+	{ 0x414, 0x00000081 },
+	{ 0x008, 0x00000000 },
+};
+
+static const struct qsmmu_v1_data msm8974_gpu_data = {
+	.bfb = msm8974_gpu_bfb,
+	.num_bfb = ARRAY_SIZE(msm8974_gpu_bfb),
+};
+
+static const struct of_device_id qsmmu_v1_of_match[] = {
+	{ .compatible = "qcom,msm8974-gpu-smmu", .data = &msm8974_gpu_data },
+	{ }
+};
+
+static struct qsmmu_v1_device *to_qsmmu_v1(struct arm_smmu_device *smmu)
+{
+	return container_of(smmu, struct qsmmu_v1_device, smmu);
+}
+
+static u32 qsmmu_v1_read_reg(struct arm_smmu_device *smmu, int page,
+			     int offset)
+{
+	u32 val = readl_relaxed(arm_smmu_page(smmu, page) + offset);
+
+	/* ID1 claims a 16K global space, but the context banks start at 32K */
+	if (page == ARM_SMMU_GR0 && offset == ARM_SMMU_GR0_ID1)
+		val = u32_replace_bits(val, ilog2(QSMMU_V1_CB_OFFSET / SZ_4K) - 1,
+				       ARM_SMMU_ID1_NUMPAGENDXB);
+
+	return val;
+}
+
+static int qsmmu_v1_reset(struct arm_smmu_device *smmu)
+{
+	const struct qsmmu_v1_data *data = to_qsmmu_v1(smmu)->data;
+	unsigned int i;
+
+	arm_smmu_gr0_write(smmu, ARM_SMMU_GR0_sACR, 0);
+	arm_smmu_gr0_write(smmu, ARM_SMMU_GR0_sCR2, 0);
+
+	for (i = 0; i < data->num_bfb; i++)
+		arm_smmu_gr0_write(smmu, QSMMU_V1_IMPL_DEF + data->bfb[i].offset,
+				   data->bfb[i].value);
+
+	return 0;
+}
+
+static int qsmmu_v1_init_context(struct arm_smmu_domain *smmu_domain,
+				 struct io_pgtable_cfg *pgtbl_cfg,
+				 struct device *dev)
+{
+	struct arm_smmu_device *smmu = smmu_domain->smmu;
+
+	if (smmu->num_context_irqs <= QSMMU_V1_IRPTNDX)
+		return -EINVAL;
+
+	smmu_domain->cfg.irptndx = QSMMU_V1_IRPTNDX;
+
+	return 0;
+}
+
+static void qsmmu_v1_write_sctlr(struct arm_smmu_device *smmu, int idx,
+				 u32 reg)
+{
+	/* The walker faults on the access flag even when it is set */
+	arm_smmu_cb_write(smmu, idx, ARM_SMMU_CB_SCTLR,
+			  reg & ~ARM_SMMU_SCTLR_AFE);
+}
+
+static const struct arm_smmu_impl qsmmu_v1_impl = {
+	.read_reg = qsmmu_v1_read_reg,
+	.reset = qsmmu_v1_reset,
+	.init_context = qsmmu_v1_init_context,
+	.write_sctlr = qsmmu_v1_write_sctlr,
+};
+
+struct arm_smmu_device *qcom_smmu_v1_impl_init(struct arm_smmu_device *smmu)
+{
+	const struct of_device_id *match;
+	struct qsmmu_v1_device *qsmmu;
+
+	match = of_match_node(qsmmu_v1_of_match, smmu->dev->of_node);
+	if (!match)
+		return ERR_PTR(-ENODEV);
+
+	qsmmu = devm_krealloc(smmu->dev, smmu, sizeof(*qsmmu),
+			      GFP_KERNEL | __GFP_ZERO);
+	if (!qsmmu)
+		return ERR_PTR(-ENOMEM);
+
+	qsmmu->smmu.impl = &qsmmu_v1_impl;
+	qsmmu->data = match->data;
+
+	return &qsmmu->smmu;
+}
diff --git a/drivers/iommu/arm/arm-smmu/arm-smmu.h b/drivers/iommu/arm/arm-smmu/arm-smmu.h
index b9d0cbb94b63..fb97594acb37 100644
--- a/drivers/iommu/arm/arm-smmu/arm-smmu.h
+++ b/drivers/iommu/arm/arm-smmu/arm-smmu.h
@@ -38,6 +38,8 @@
 #define ARM_SMMU_sCR0_GFRE		BIT(1)
 #define ARM_SMMU_sCR0_CLIENTPD		BIT(0)
 
+#define ARM_SMMU_GR0_sCR2		0x8
+
 /* Auxiliary Configuration register */
 #define ARM_SMMU_GR0_sACR		0x10
 
@@ -542,6 +544,7 @@ static inline void arm_smmu_writeq(struct arm_smmu_device *smmu, int page,
 struct arm_smmu_device *arm_smmu_impl_init(struct arm_smmu_device *smmu);
 struct arm_smmu_device *nvidia_smmu_impl_init(struct arm_smmu_device *smmu);
 struct arm_smmu_device *qcom_smmu_impl_init(struct arm_smmu_device *smmu);
+struct arm_smmu_device *qcom_smmu_v1_impl_init(struct arm_smmu_device *smmu);
 
 int __init arm_smmu_impl_module_init(void);
 void __exit arm_smmu_impl_module_exit(void);

-- 
2.47.3

