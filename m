Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797680955;
	b=tmAev0XnaXjanljk9tnyY/5iRWIrmrPqOrug5Oeeb32/xNL3blsKam/Pf7ABl++QQWbL
	 GZzEPRWnMS03dxN6qMAs8t+0CVrzeyp+EJt2aWQ/RCvkeniVlQxnY1+jRnaWo/g7dg6NH
	 vijW4XncWWTPHBcgh4GuwA0Gl3jWAWwPTTpG+ZvFDKOacflJDJ5S0mCp6Np1rNwZ81HIY
	 NifaGKS3dV7422oyWBgM69VdfjkyBSFYeHsZMFN7BskOisTo7I5bzIc46yZkrcuDzd6rW
	 L3gFNadGScrJ0u12efWY9/q9ePMi5WN8Ivx4L3JjFDCKJxq9dPtNBwK5SP5Stv95Kig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797680955;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Pc0kGlYZn0/lQojLwunClhrOsGvncM4Pd+e0JP4Mv2M=;
	b=LgMy4p3GexTRANU9fr5hAw5NlhMyP6pHMKzcC/qSpFgSfKhMwG5psJbQWuo+ZleDSzsO
	 3HM2Ku4zj1GO3TMMoLx8o5G/KQtkcaOI6FPeEZxm+fQCUTbsvEMkwp+VzOIxWbFJNZDxQ
	 IjRM1RHdiwrAMR8Zwn+maECI64cFr5QiRd7ARx+9ys6nFurmy9BRMqZN+9zgNR3sBmAz5
	 GH+SibSCiO5ApYdYCXLMqKT4aGdoYtxBAf/6xYDkXfLqc97cUY172RlHIcS/trKMyUquL
	 o2d27S4iVPZ0f2BTPT389aktp3V2oPPnXzjh09ArckIg9ljC4tzIA+wm1pTmzsUCwJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ukbv0AOb;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=J8JH62AE;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58912606A333
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 11:49:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58912606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ukbv0AOb;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=J8JH62AE
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ6tvrp771841
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 11:49:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Pc0kGlYZn0/lQojLwunClhrOsGvncM4Pd+e0JP4Mv2M=; b=Ukbv0AOb1evVbPAo
	Xw9HFpkgXknnwb7c/C25OYso834QZ5BOfpeTVVwnxkmbqePgOl5PmT0eFSPHOjgc
	4i/a11IvFukgYZelKEsMhA5U4oeaz9XuChhZYc0fLEiKp3ybTJPZgZJejjLzHp48
	LoLMsY1p5aYKFf2HYfAjo6u1UMNH4CeucCW2zcyXP8wPrtJ/irzgHNr7/yvIalKd
	5Z9SJarPkMt7KDemv5oxmAnAQ3uTy3AG84y2FDxKnEngKlib8pAFgL9APBjfgRRU
	nTkg9Tji/4/AFEn8pCP7lWVD8/26ZQz0HvnV8nHQt8t6WAqzKIfcylnHVu6cKZPP
	GpUgcg==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnfmes6rq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 11:49:14 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94b0b5cdadfso419594985a.1
        for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 03:49:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797680954; x=1798285754; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Pc0kGlYZn0/lQojLwunClhrOsGvncM4Pd+e0JP4Mv2M=;
        b=J8JH62AEaeZso5C4lexpkKRqNAM+q1nbkFKPY5JL+3+TXyzGExhuVyXtLsRGQ2r8dI
         Ab46wdeDr2d4uSb44dlWFQOYZbrUqZrHWeT7oIbmAJJOm/qhRv0xHFbxZMS7B0IrZBVF
         Ot6B6tWiVEoxumaYHeV2/ZiQyeVtra/5FJ/1mNEjs7sRBWhboptsvRYbcbK7AWwgicLj
         66bvMFIPdZ/3Ih9ZlDpFmSn/27cRaDZwLjxhYzJbPhnv6c8J9zJo5m0xhc/GO+vuJ2xe
         Ht5d0iGrSFPz5lA8s5sHdSajmrmsvVYcIugdk0+eR4Xzl+qwWK+W7Td4t4mrqf9qB0GK
         /5ig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797680954; x=1798285754;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Pc0kGlYZn0/lQojLwunClhrOsGvncM4Pd+e0JP4Mv2M=;
        b=c5BKYs138/K0uK3SCUil4tBaQstk8m2a8XUjhhRuVRHGKQ3JeVvT4ighrN1A+p8g/+
         KVPWZc8hYJZRXyG2KpulaMqskhJY4FPfmTFeH74rOJAi1MNVtgZg9NB8aM1kqXeWVFrd
         SnSEuVyvv5NlO/j+XTXwu2FNg41UTc6yY5S4wvzJiDlBduJRZL8VE7L9MMXwF6tfLVVq
         aQH4vRICYI6gEI8GDQmcgWHY4/W33p1gFmfubooWxIb/9fl3iLHhIReYNYjLnT74aB+L
         T2RK5xjst1WSHhd9EBEx9tHEXCzTFP1znQ7YgQji2kmuOXtNLemz4SWZmaAt0du66u0S
         Ybxg==
X-Forwarded-Encrypted: i=1; AL+hErF5rgLsl00xUJUTZ8vPGpytIJtGVcuX2hMu/GN0BK0iUJ2eyoE7rl99ImDYR+yeovK11vBzMFfR0cDF@vger.kernel.org
X-Gm-Message-State: AB4q+uHD3AGajuhWy2QREC55FtA0ZO0q1Q3pwv1sMUw6QVlYeapaCzyo
	nF7l6gW64rG4XvV6MlFyTa5gbKu36mYKezCiAKtq2nFBcFXI3KxQ/W9Kwn9UexyysKS/8u+S29x
	4JHQsxZI1NoiP2R/KdipWscVYQEVWDkheSD8tDJOTPpf4xhLAF74W8oyxAx5yR5uD
X-Gm-Gg: AZFdTZdkRXxgibyXb4FeWTDffkrZ/HlSJnOVON/wFJiRkFKN1BekcBQDjWaPgmYGOSo
	/Og/NOMvKxDx3kNb/Ws5Rbw16InLTxSFrYPObwZzBOoRsiKlgc56ibaiD9k4RvbN+P6tucSjtwr
	m7yXY9H3S+V+0ReBt2z40tF82DsgUtZ7hUx1nW2wE4lv+b4d+lnEczu0g0iTl/PIUQ6+hgblwfC
	+Yik4O/sWxJ0MhVxB+dAG2pFujOyY8XcMXwCwfIdR/J9vXvIsXumChR5xIbFdwJmkbbcfwH4c+t
	2faIt6yT6lCGC1RXjPmyprOc1HJSt5uZ+vhvQyI+wAjLHATeek19r4TMiv9ISuYpnUxYPad1GVn
	QC5L3juOrlTTwSUmOHWQ6GzrEOdrsax0HY8lZEcDd4PqOnkc9YUxCx5TH4DlexuQR1TmMJ09mCp
	shVI7pSeXKn1K4PygrGNkhW6Z07ESV6RaAeeWcptuPQmciAlQC1HcBrT7dAetZjp2wJ0G0fQo7
X-Received: by 2002:a05:620a:688c:b0:94a:cd97:52d5 with SMTP id af79cd13be357-9515c439b6emr452766585a.21.1797680953729;
        Sat, 19 Dec 2026 03:49:13 -0800 (PST)
X-Received: by 2002:a05:620a:688c:b0:94a:cd97:52d5 with SMTP id af79cd13be357-9515c439b6emr452764185a.21.1797680953268;
        Sat, 19 Dec 2026 03:49:13 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4ada20a5sm4242891fa.7.2026.12.19.03.49.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 03:49:12 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 13:48:50 +0200
Subject: [PATCH v2 03/18] iommu/qcom: disable the programmed context banks
 if domain init fails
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
Message-Id: <20261219-msm8974-iommu-upstream-v2-3-12882002dc07@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1761;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=x2+ca7aiWuYf7YCm/fbRb+Nl0eS3axxs6sXvmgy2qJc=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJm8o3d+EgMSlJsXHFH2CY4woqeiBpczSz+0Lx
 7AJY5ELaRqJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayZvKAAKCRCLPIo+Aiko
 1bJRB/9/XGdvEINyZOx3MXZ9QhJalpFgS4rXO59SrBpPSuB5i50r3Po4FY+aWTVcpn/kXLmiJc2
 OwU8HmCSm1vOcInEhtVvUzpCur+6DNddi6KciQUMXxLs71qjR0KspvtIJsJDzJ679Sp03lcOj/x
 DacfOgxyBto3PgG+ivpfQe/WHAUTHeoDB+KT+IisArlzoc7dYh9HaF1VLAcAMSh/EpCsPxkbu3p
 BV7P7BQHgmQp/Fo7AmEr7BD53d/yIChAyzVHZEqSalIROZ9IzAwN+29nAt+jEfgqZbZ3itA2f4p
 g7oPwrpgMMqr6vmZlEzd9FDH17jm2X4ll10gNVMS7yrMfacK
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: ET5kaPb669Q23gT3vXcqFOisMwkKuQB2
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDA0NiBTYWx0ZWRfXwj95m/WbTiUl
 mVabuoKO7Kpz2v+7BNKu+wWpfioVS+FyAlfMCecg5gfinztkTfNY1YAvwQsMcw/VWzHSCqXQ++T
 WcizDaimQlCp/L3vvEZbawRODQl591syykbGHloZIKCVJOsrxRujTKO2F+BbkQJw6O2KT1OvR9/
 Pt9ncfMfIs2RAaAHE6Mr0XQRqtDi0sa/LWkfgkN8l6VMXadS+AssxYhTk+nY289kdZMyxqVnO2s
 3INc4i0jEQZBhyaIr6fkIY5haqPeqhHCMRGS2qlG3gmYgzOITdnGyQo60+zp3MW+i7L4a9AxIoC
 hyddKxtiAdErT4trIskOSAQZcjlz45p0IVhpt6EQ3+I6kT2gy/9c9wCFZnuH3rw91bmKvmSDmBg
 d25MniOyht2qB8DCRDHPd8rT4sID8MnmgXTXRRkl7EymPFR9JmoN0WaHZO8CxgdNCt8GkXl/bhL
 Q+4PrZeGEBpRmykEIzg==
X-Authority-Analysis: v=2.4 cv=V9noQuni c=1 sm=1 tr=0 ts=6b266f3a cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8
 a=X2gUxwXE-2zO49gu0tgA:9 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-ORIG-GUID: ET5kaPb669Q23gT3vXcqFOisMwkKuQB2
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDA0NiBTYWx0ZWRfXzqfRCMBjfFSP
 5bhQZTvxC+mL7FvrAtibOrx+Y5bOeYJIV1VkKJPZJRz1PmvbOKizfZhiVXgnCEEBMazhtmG+MsS
 XEndBUhkFRktLLOb6xBUgYTOdWRJTJM=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 spamscore=0 lowpriorityscore=0 clxscore=1015 impostorscore=0
 bulkscore=0 priorityscore=1501 suspectscore=0 malwarescore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190046

If qcom_scm_restore_sec_cfg() fails for one of the context banks of a
device, qcom_iommu_init_domain() frees the page tables, but the context
banks programmed by the earlier loop iterations are left enabled,
translating through the freed tables, with ctx->domain pointing at a
domain which the core is about to free. A fault on such a context bank
then passes the stale domain to report_iommu_fault().

Disable the already programmed context banks and clear their domain
pointer on the error path.

Fixes: 0ae349a0f33f ("iommu/qcom: Add qcom_iommu")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/iommu/arm/arm-smmu/qcom_iommu.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/drivers/iommu/arm/arm-smmu/qcom_iommu.c b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
index 7ecbf659c626..8e602732d9f1 100644
--- a/drivers/iommu/arm/arm-smmu/qcom_iommu.c
+++ b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
@@ -258,7 +258,7 @@ static int qcom_iommu_init_domain(struct iommu_domain *domain,
 			ret = qcom_scm_restore_sec_cfg(qcom_iommu->sec_id, ctx->asid);
 			if (ret) {
 				dev_err(qcom_iommu->dev, "secure init failed: %d\n", ret);
-				goto out_clear_iommu;
+				goto out_disable_ctx;
 			}
 			ctx->secure_init = true;
 		}
@@ -314,6 +314,14 @@ static int qcom_iommu_init_domain(struct iommu_domain *domain,
 	mutex_unlock(&qcom_domain->init_mutex);
 
 	return 0;
+out_disable_ctx:
+	while (i--) {
+		struct qcom_iommu_ctx *ctx = to_ctx(qcom_domain, fwspec->ids[i]);
+
+		if (!ctx->secured_ctx)
+			iommu_writel(ctx, ARM_SMMU_CB_SCTLR, 0);
+		ctx->domain = NULL;
+	}
 out_clear_iommu:
 	free_io_pgtable_ops(pgtbl_ops);
 	qcom_domain->iommu = NULL;

-- 
2.47.3

