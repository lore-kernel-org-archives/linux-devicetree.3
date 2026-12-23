Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797985073;
	b=fS0n4WfuC2VuGS+VZMHRBOnJ66NA/0l5u8YEPGjcRLQUb9VNtujfOMNYh0VKtojwb+O0
	 4E7hC0zn4EJOGsXTGkH8xd339uTThItgpOF429VmMGcai0HO4m90QAdhsAdcKrSs2IISq
	 bDsOJUw2f2cosPIsqzGue9FPRJl7Y7Umm3bEfxkkyy5JSev0q738Ek2VSef30p4D/PYGc
	 uFTM0Wc9+YTvBIIFxbz8lWLiVC2aMstW/rOXiMfC4VrczqlPTotzS3c5mT27jw5e+uWk1
	 6//ak4ryHM1tPqb1FTvn1gCV7NIrCoufThTc8HaR3NRtiAUBZat8gch46ytTxUjtJ9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797985073;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=QFHM5dwc3RfYhm0uUjZmIpxVBu1hWxfDiD/cfFhCYGU=;
	b=cWBzMWRsHK5Q9Tx/HR6FR7HZleRteEpFB25Q0Q9LQSCLoW0eQK9YHdOzrWVDYzaoD6PS
	 qc4rsj8dhJaR+weM6IdQVVmHXV/S5gP48HQHCZGvmnk1GFqfxhdh9WYdx9Yb1+QJD4IMv
	 Lo8mhfC09wHK7NyGXdRvF5QLy3T5c2WIK2Vqe8eNjRI8qoYPSq2BFfWDSUTMpjJzNjvL2
	 w4labdt7zBUX2xfq1U4RLMNN0NaaV5L52khMt3ob6cs+k6BLW8rLw36SmmVv0jrxWXPUx
	 /BGwqHsfe87xBqXOK2PmlpcAJsAWpsLiMRbxROUMOF78xZh1Vc9aLlssFL26BXuuYfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=A8yT5vXy;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EwPSo3Qz;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39B3F606A336
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 00:17:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39B3F606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=A8yT5vXy;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EwPSo3Qz
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMKaNxt133548
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 00:17:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	QFHM5dwc3RfYhm0uUjZmIpxVBu1hWxfDiD/cfFhCYGU=; b=A8yT5vXy9muXmVKg
	ypOaHB+3yFiutTI3UPaUV5YVAaElubKH4w8EA/Qvrzlq6H8yXebMzhfVb/Q1zUig
	Mo5E9RRom5m+lJRvzteAW9aJxXhiZSfhA4/9+iusUHWxINcw6AG1x0xBN/62wlk5
	wq/bWToYxj3A5FkkzBRsvBM2UzFCgnKhpPVDA2ruceppTafSZ548WGr3x1O4w3uH
	sZDn97PpsRWejg4xUMWcPARmfS7mOkK0Ca6d2atf3Kqz1FYZ9wTH9RxFkGfrz4sy
	rbQwhJmHCatWlp0otCHGLSah/bZnCZWuXphGqT8iPqp8HWOLohjcdfgUrN7t4Aoz
	MjH2qg==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqujb1qwe-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 00:17:52 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-95370f75e01so186369985a.3
        for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 16:17:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797985071; x=1798589871; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QFHM5dwc3RfYhm0uUjZmIpxVBu1hWxfDiD/cfFhCYGU=;
        b=EwPSo3Qzvculj6xwPwX7v/lkA0cpANA52o755QNTApE5c6TA5s9+dhc7NPET8fn5gg
         uw7m0KWozrnUtYWUd0QW4q9YmitBDOBTRDthvBDMhWDH3Ec65ZcRBwydHpkDkv9OXIiF
         tIPBoc7PgsiZ0MBVvTlflLwaxU7YPYJp8CVqiDpeLnOdNtVZnGFG3qDhX3MqPuLuf8Ad
         xY7o2Bkac4n28iYTiaXjULydnvu+5VqnDG5oqR8pU+eTo+U/Q+dADUuLoGTUw+PP1IVY
         YwoMlG8QrumD8+6T83Tabrj0P+Q+vdDg6SmwvlFfk1qgd16mDH707ORizksFFLoK2xlh
         STsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797985071; x=1798589871;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QFHM5dwc3RfYhm0uUjZmIpxVBu1hWxfDiD/cfFhCYGU=;
        b=fYAc2EEM+RwAvSWW2aubIVebM31bEDfBVGJ5s5zPu6PdzjNu7la+sNyv1WdVpdy4zb
         4nD2VlFcVpTKqpVX932WoGnGAOV4ZRUXbA0eJDZOhN90saA+OaoXmv0xcCqWxXN4k2Pf
         ij/tskCzZ7dqiLQIGTPfwkICY+GSlF3FSqn1xFT4L/l/VzvIxhClKy9dUv4rv5GxPtoj
         3HV8X68nZym1A9ysGTeiPisJM089J5Jgjg7Hop8HrqNWn4NZAmPTmwVneTy0tggu20ym
         7/5zCH8Uwqvj3NlPKsrhyNeruKjdXCMA0ftTh5m84pAQIptggl4z07MpI1/SI3V2fO7p
         6GzQ==
X-Forwarded-Encrypted: i=1; AL+hErF093Tqgop7OQV2xb9sqdEow+7aMmemHvtiinnXVz4CHuxk4ZLQwbl14YO+2x0FsAOFtbJni49CYNj/@vger.kernel.org
X-Gm-Message-State: AB4q+uFcacCBtfkwvEUnr9IRZtFWYeKFMwUKInUPip1Ifb7ksskj0Ay+
	MRqddQdE8CgQs9wTbF6b2rSwvvFVKNYppysQ8irHlk4AuCFK2rTmwOQjvnieCcIbsnNpd3DYD5u
	7vz/l+h8bEWyVrWuR1GH7YecyfKQwPSeNzOkk60xSCjgfCe7JtSni8SlZoaQlFt8R
X-Gm-Gg: AZFdTZfg988IDLrex4aXWfFBElYDjNoKvgX6rVncu3jEHrjPi2u7sj6AmLqusjYQN2h
	tig+lulUNll1oxUONE+77HYT6bvswK/WT1l6EPkhlAbIJIxMK2MpZL5ZprSLF6GyDeQbDxPBekT
	XX0bJUb41VCecaNRiskmzY5wp9INCd5TiGyZWgiPphXkYnRyRAqgk7g323PkQ2dPpr5rvShUHRp
	a4q0YGFPvggKrZPENC7irHzROQceRTdvhpE7HJXjMMJo/Obudzq/2dYOTqkxGOoxIFn9U+PuW4I
	wSSLL9ytv0vvdILw4WuNioph6eDCHvk5VZUZL/BA79W2hrqlWScF21F2fKiv4k8U3+0yJLsP0JP
	3Ps2YOwqMkgNwDEOtuJpOOrJkbybiW9BoSVMDzl8CSZJp0NM5ZXw5Hj4w1i+IxgWBGWZL6cZHQS
	Kv9mbvPhBxDRltdfukJ6EsGEftzhAfC0mI/R8ACPIBiV7Dkc8hHX6ErJeLATgkNiKTZvkff7ID
X-Received: by 2002:a05:620a:44ca:b0:955:4181:f2d1 with SMTP id af79cd13be357-9562e0f65b2mr642283085a.51.1797985071311;
        Tue, 22 Dec 2026 16:17:51 -0800 (PST)
X-Received: by 2002:a05:620a:44ca:b0:955:4181:f2d1 with SMTP id af79cd13be357-9562e0f65b2mr642278985a.51.1797985070794;
        Tue, 22 Dec 2026 16:17:50 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4b65e1bdsm28488521fa.22.2026.12.22.16.17.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 16:17:47 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 02:17:02 +0200
Subject: [PATCH v3 08/19] iommu/qcom: extract context bank programming into
 a helper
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
Message-Id: <20261223-msm8974-iommu-upstream-v3-8-4a3c5e71e61f@oss.qualcomm.com>
References: <20261223-msm8974-iommu-upstream-v3-0-4a3c5e71e61f@oss.qualcomm.com>
In-Reply-To: <20261223-msm8974-iommu-upstream-v3-0-4a3c5e71e61f@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=4311;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=MtwGIErnaMcN2DjHLxs79noRCoyd3Ilg4u642lqYiM4=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrKxMAufQ4LOz7rDhATJ5pFlaR5oVy8cHzCQHoo
 4Z00pi5hEaJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCaysTAAAKCRCLPIo+Aiko
 1anMB/42O8HHSraLRoGMAW9jpxGbac45MYRYmvO+VaMd4JlzlXCZhts4+T7OCYtqK1f4xp/n2Yf
 q1dx4iFl8jjl4O0rQxoiHhtMbSjLjACGyOyFbOChlhhLYek+Ho+EDLu2WRCM+Nipz7pDS/MDXD+
 jpT3bjpVDLOx0+NQXLrxAFoWi11SAlM/zsqDvYwfEuCavpoO1Ew1s5CmxiHk6SVBzQSe60t0i8K
 xrcm9dOXMUjhODukyu9KVAjMudKYCWlprMlmhzhWSdK0Bs3hu9X3EwxgiYdSzd8MdLXaEtlgiVh
 /8PnbuDC7RC0C3WNh05/ZcufJu50JEOlI9VHmElrFS2MnONH
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: rLK37PcqQzehUdlnJRMM55bOLOfVyIJN
X-Proofpoint-ORIG-GUID: rLK37PcqQzehUdlnJRMM55bOLOfVyIJN
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAwMCBTYWx0ZWRfX1qIB8yuX6kvd
 7Chj+nqS30rPdXrde3Px+mPxz0/SU2EnsGLLtcURrzzf8qOtTuhg04D0cFhWLs8fLn+ueJU+08g
 RgLZtSSnrO4IdR4S+5rsmmQ2G7YgqZI=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAwMCBTYWx0ZWRfX/ZC0Y8vxPtY+
 uszvwRQ94+qrulfpp5xtVrV1Zb0ii7qTADlnhDYH4FOE7aXVZ0l6FUbjOHhJ7DURYZhgYrNW8yf
 FNg5BqW2EqihsMwquO3oaqceG4eIA8LZz5SRugSp5GvXxaccjrjltIbG6c/nSagmOuuTDtqUpYk
 5Mifnr27pQ/f8+lWupoMR6XphL9ihdjsaUw9ZnmA6WuJk8cEYRFHj0HVAiYORbnjgU98/ItfBwq
 b6pv4XKIHxkAU82+Fiyb+SMXk3t2sR80JrE91bVa7mFvVZxbOocFrChUBnpuCQvk2kWUj3j3IpQ
 vvUrvSug3hU7s68sMAQKsjHc8TEpXBU1tqgdopgqyewcaAFOfHR2+i7IlrtVzfuLfmCWn3UlyIS
 BBJX2MkMDi4WgYfIKN1QpWDB/c07DgVcURtS7EY+0l1+oOiZd9EzUResByONcGhWV7Z29QUl+Dq
 Vm4eXmO5SZcIGR6qNpA==
X-Authority-Analysis: v=2.4 cv=KKrPn1Fo c=1 sm=1 tr=0 ts=6b2b1330 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=pGLkceISAAAA:8
 a=EUspDBNiAAAA:8 a=MSEd98K6oq7_lMZkQTgA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_07,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 clxscore=1015 malwarescore=0 suspectscore=0
 impostorscore=0 adultscore=0 spamscore=0 lowpriorityscore=0 phishscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612230000

qcom_iommu_init_domain() programs the context bank registers inline,
with values computed on the spot, so no record of the programmed state
is kept. The MSM8974 QSMMU instances about to be supported sit in MMSS
GDSCs and lose the context bank state whenever the power domain
collapses, which requires the driver to reprogram the banks at runtime
resume.

Stash the computed register values in struct qcom_iommu_ctx and move
the programming sequence into a new qcom_iommu_program_ctx() helper
that can later be replayed from the resume path. No functional change.

Tested-by: Michał Szczepaniak <m.szczepaniak.000@gmail.com> # Motorola Moto X 2014 (MSM8974PRO-AC)
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/iommu/arm/arm-smmu/qcom_iommu.c | 66 ++++++++++++++++++++-------------
 1 file changed, 40 insertions(+), 26 deletions(-)

diff --git a/drivers/iommu/arm/arm-smmu/qcom_iommu.c b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
index 841d09838c97..571e92f5de83 100644
--- a/drivers/iommu/arm/arm-smmu/qcom_iommu.c
+++ b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
@@ -66,6 +66,11 @@ struct qcom_iommu_ctx {
 	u8			 asid;      /* asid and ctx bank # are 1:1 */
 	int			 irq;
 	struct iommu_domain	*domain;
+	/* programmed context bank state */
+	u64			 ttbr0;
+	u32			 tcr[2];
+	u32			 mair[2];
+	u32			 sctlr;
 };
 
 struct qcom_iommu_domain {
@@ -234,6 +239,32 @@ static irqreturn_t qcom_iommu_fault(int irq, void *dev)
 	return ret;
 }
 
+static void qcom_iommu_program_ctx(struct qcom_iommu_dev *qcom_iommu,
+				   struct qcom_iommu_ctx *ctx)
+{
+	/* Disable context bank before programming */
+	iommu_writel(ctx, ARM_SMMU_CB_SCTLR, 0);
+
+	/* Clear context bank fault address fault status registers */
+	iommu_writel(ctx, ARM_SMMU_CB_FAR, 0);
+	iommu_writel(ctx, ARM_SMMU_CB_FSR, ARM_SMMU_CB_FSR_FAULT);
+
+	/* TTBRs */
+	iommu_writeq(ctx, ARM_SMMU_CB_TTBR0, ctx->ttbr0);
+	iommu_writeq(ctx, ARM_SMMU_CB_TTBR1, 0);
+
+	/* TCR */
+	iommu_writel(ctx, ARM_SMMU_CB_TCR2, ctx->tcr[1]);
+	iommu_writel(ctx, ARM_SMMU_CB_TCR, ctx->tcr[0]);
+
+	/* MAIRs (stage-1 only) */
+	iommu_writel(ctx, ARM_SMMU_CB_S1_MAIR0, ctx->mair[0]);
+	iommu_writel(ctx, ARM_SMMU_CB_S1_MAIR1, ctx->mair[1]);
+
+	/* SCTLR */
+	iommu_writel(ctx, ARM_SMMU_CB_SCTLR, ctx->sctlr);
+}
+
 static int qcom_iommu_init_domain(struct iommu_domain *domain,
 				  struct qcom_iommu_dev *qcom_iommu,
 				  struct device *dev)
@@ -293,32 +324,13 @@ static int qcom_iommu_init_domain(struct iommu_domain *domain,
 			continue;
 		}
 
-		/* Disable context bank before programming */
-		iommu_writel(ctx, ARM_SMMU_CB_SCTLR, 0);
+		ctx->ttbr0 = pgtbl_cfg.arm_lpae_s1_cfg.ttbr |
+			     FIELD_PREP(ARM_SMMU_TTBRn_ASID, ctx->asid);
+		ctx->tcr[0] = arm_smmu_lpae_tcr(&pgtbl_cfg) | ARM_SMMU_TCR_EAE;
+		ctx->tcr[1] = arm_smmu_lpae_tcr2(&pgtbl_cfg);
+		ctx->mair[0] = pgtbl_cfg.arm_lpae_s1_cfg.mair;
+		ctx->mair[1] = pgtbl_cfg.arm_lpae_s1_cfg.mair >> 32;
 
-		/* Clear context bank fault address fault status registers */
-		iommu_writel(ctx, ARM_SMMU_CB_FAR, 0);
-		iommu_writel(ctx, ARM_SMMU_CB_FSR, ARM_SMMU_CB_FSR_FAULT);
-
-		/* TTBRs */
-		iommu_writeq(ctx, ARM_SMMU_CB_TTBR0,
-				pgtbl_cfg.arm_lpae_s1_cfg.ttbr |
-				FIELD_PREP(ARM_SMMU_TTBRn_ASID, ctx->asid));
-		iommu_writeq(ctx, ARM_SMMU_CB_TTBR1, 0);
-
-		/* TCR */
-		iommu_writel(ctx, ARM_SMMU_CB_TCR2,
-				arm_smmu_lpae_tcr2(&pgtbl_cfg));
-		iommu_writel(ctx, ARM_SMMU_CB_TCR,
-			     arm_smmu_lpae_tcr(&pgtbl_cfg) | ARM_SMMU_TCR_EAE);
-
-		/* MAIRs (stage-1 only) */
-		iommu_writel(ctx, ARM_SMMU_CB_S1_MAIR0,
-				pgtbl_cfg.arm_lpae_s1_cfg.mair);
-		iommu_writel(ctx, ARM_SMMU_CB_S1_MAIR1,
-				pgtbl_cfg.arm_lpae_s1_cfg.mair >> 32);
-
-		/* SCTLR */
 		reg = ARM_SMMU_SCTLR_CFIE | ARM_SMMU_SCTLR_CFRE |
 		      ARM_SMMU_SCTLR_AFE | ARM_SMMU_SCTLR_TRE |
 		      ARM_SMMU_SCTLR_M | ARM_SMMU_SCTLR_S1_ASIDPNE |
@@ -327,7 +339,9 @@ static int qcom_iommu_init_domain(struct iommu_domain *domain,
 		if (IS_ENABLED(CONFIG_CPU_BIG_ENDIAN))
 			reg |= ARM_SMMU_SCTLR_E;
 
-		iommu_writel(ctx, ARM_SMMU_CB_SCTLR, reg);
+		ctx->sctlr = reg;
+
+		qcom_iommu_program_ctx(qcom_iommu, ctx);
 
 		WRITE_ONCE(ctx->domain, domain);
 	}

-- 
2.47.3

