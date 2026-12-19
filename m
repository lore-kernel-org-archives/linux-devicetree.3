Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797680964;
	b=MBYmufQSipFLY2+xGwruz13u2Sy5eDEMJGSTJxP18RXNstx7UKJugk/K1x7eE4ZhfjTd
	 Ayocq/iITKWB2XTeo6iMD+icL5vzSLbRwzP9c5Unw+o9qtzhzg3Gb0cD+t0fYP5mFk2KL
	 C/VSAT8IxeY0nza+zAH6CRYnOKm954uQhHjC/FbF8aQHu+ttVFmrFY6/LAlNB7w1kDybj
	 s3MtjlkG5tO1LnJut+bQWmdOPIdPOaMgDLodDQ8uxCrYDPBStGuWM1ripFybhMd3wztLQ
	 omsdtRP24ekMaTHaZq6Z6/Wd3vbNJ9ZWhW8bf7A+8foaFY/7Vwn6oB+7rXFsK7j5Izg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797680964;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=9I9sWMH1Px3GeYIT2K1YQMxAl2wAJe5JNIoXRkRWQ7c=;
	b=VyyU/Uai0gXdemhszcJ4lxs64aVxu0cPn69pIYO8hH20ceYf3xK58Y51Ea/Wr8qUM69C
	 9DMC3yRn0X70yNXBySXvyTCqcRS1IluoNIF/tdgAj0WT3gp6mmQMi0wKN3r6aBFrEZPyn
	 JnFYsAcB4EXN2kK8g0IyOlMae4r6bArJdXEHmLiqi/dDtvn8W6dJI7N+kn9sMCDtyPOEs
	 nGTr92TzJHiwQzx6wJLsPDKEeywr1sCEDJ4nnoqQlC3DMAF5qcr+uj9WHLLjMwEc4NCVo
	 GuWflHU3fh48kPM25st8aaH9W7gI0NJ5eXMTt56Mz/euw9TVN7c1ikWGLWgSKMPo5nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EGqmShMl;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=B5G0V+Iy;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D0DC606A338
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 11:49:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D0DC606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EGqmShMl;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=B5G0V+Iy
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ6tuLG771838
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 11:49:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	9I9sWMH1Px3GeYIT2K1YQMxAl2wAJe5JNIoXRkRWQ7c=; b=EGqmShMlh7XIcAJC
	qHxPlmF6NedP//KKH4o5DsT0Usn02Pf8VUqRsUdGMpDEHbBG0CRGMaK4/b3YWIRA
	bzxpbmRTgwdFvSUAc5swZN1UiF2p4Fwu2Q0xPr0kYXEK+32nE896EFqWIBdR7D6r
	+N7A+dyM9M31EbMcdBgeCZWhiPAoZXcpPlIxWKWLUTISQTdinCkUgSkNrYnotZiG
	FXPngAW4ChNatewmgkaZTq8qPZqxJYPl14XPcWtgBY9TE7RoRhOP83MehQX1EqJ7
	moGa6Tp9QEXYS5RBJvRdzqWXAKeoGTlNewSZV2uhQaan+Q7ltaq2a4IrfrWTL9at
	Fy+slA==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnfmes6sd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 11:49:23 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-949b0d322fbso454992585a.3
        for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 03:49:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797680963; x=1798285763; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9I9sWMH1Px3GeYIT2K1YQMxAl2wAJe5JNIoXRkRWQ7c=;
        b=B5G0V+IyIhUsYHJsgnVy+8z1N/r71smXguIMnQfKqjvlUFkmgiF3Xmo5oXmP3jL8UB
         9tDcNsjnwjHqUZZvikPfzgXTffAiUuickrEN47/fGooz06rSfU/Nn/VLFlcyohSd3x7v
         zmb1JOe0nbE5Ssibx3dIQnmgoJofXlEAGYNQHrFgUJViv3va4Mymq9e1UVlxhdmToO7Z
         gRYt03YjDUqCrDZYKcE8t4YDXmEVVIQtNfDD+3pMosPwg05mT0IkURk/ernGZbNpYRDs
         TxAVoaNPe0pr2I0FmjQ3lYcsKZpk62TVlxED0giLk8A6v8ltMIbKzk86xhy41VlMS/RQ
         de6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797680963; x=1798285763;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9I9sWMH1Px3GeYIT2K1YQMxAl2wAJe5JNIoXRkRWQ7c=;
        b=1OaSo/DP+c0ER6B1tcqdaURuc2w1f1xG5w8j3byTjcYfrT/MUOeffDDa2Y6V/ueGIk
         XI22Gs6IeN6ErWPNNoHkye8LSCpYQqDabqNOXmrvQnvMDMF+iJURFdnPg0HMDJ+1/1Tq
         xFzJ2dxGA2B3Z49XVXWhjOwqSeWNrI9l5Za1jrsAH/JocZiNZG0r6wjjrnvxdq2rInl1
         1Dh1yEFyh44CM5MZZqgPdhiZGtepz0paCSfWavzUo+PB94tmCVzEAr2WKyNVSyhIs3D5
         nM61Azya/jSlt9Wkkz672l31Hp+pqJa2duXfq8ATUZPZry8BJ3uc5qAaGoEvDVWnuCo7
         JAMQ==
X-Forwarded-Encrypted: i=1; AL+hErFdu2aZw1w3Y5qKiGYphZw5I2PH4EKr/iDFVIngN/7BN/Z3DoqAm6oddl6YGGPPxfvyKM5xX22C1pXg@vger.kernel.org
X-Gm-Message-State: AB4q+uHO6rmcPdgihYhgmSjeoJxoixSPK1HTPqO2EJRluvXUHL/VcaQh
	bu+XEesOYLfsEM5BKIeEU5gzMcMi7OsUMI9ySg0UsRw0vR9AIjEPpnsDjJs534q38Npc+KFe328
	hlxFBkc97/iXQ7FaiagYslffqQVj4tHMDwGrjPdxEzZlVuVZxBfzCJc8M8zfGuZxj
X-Gm-Gg: AZFdTZf5oo2E0FIkdqY05B500tzM51fqkw/BtnbHtttORjJQDENbD19JNY8+bwVVXK4
	Icug71BkEd+GQ5ZbEKFAtYIO8E3m5n41sDBsovHtFKxoK9zbr0BPk8kU9s9kAMYdnFWgS+DpsFN
	Q6kop2phxvHUsuuy02FVcgEvO2NukdiKLe0PiotJ6OjZvWJAwhhWqPDqgN5RdIvEhYFKLmzz475
	XTB4gs/Ci5hx3BgMhTXb8Xei8kENhYl3dA+0KVE7oWBbJet3vn00TDJT/laie/YudXQKF/k1VDf
	ycarzNgPNgMX9fAlItbbcJbEiROCtR8/Lep7kFwnFsEFgXr4j2EIp29y92K8L371PfVjxxYzsY5
	I1W6As+4yDM89/GHjXlE1/RG784HIsRD5gjjrmPJc6ay8f9gVt1k3WC5rblu81NTem37274Q6tD
	s3gXNDCHSBGkudxM4+XvGwAlArQjTOf5xM1To9SFOMCAR8VzD9gkBKGf+MGoEoClJFCq0lXHlZ
X-Received: by 2002:a05:620a:4444:b0:94c:a194:bf1 with SMTP id af79cd13be357-9520abe4dcfmr182715285a.23.1797680962695;
        Sat, 19 Dec 2026 03:49:22 -0800 (PST)
X-Received: by 2002:a05:620a:4444:b0:94c:a194:bf1 with SMTP id af79cd13be357-9520abe4dcfmr182708285a.23.1797680961902;
        Sat, 19 Dec 2026 03:49:21 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4ada20a5sm4242891fa.7.2026.12.19.03.49.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 03:49:19 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 13:48:54 +0200
Subject: [PATCH v2 07/18] iommu/qcom: extract context bank programming into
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
Message-Id: <20261219-msm8974-iommu-upstream-v2-7-12882002dc07@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=4309;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=ZGElO7PEYO8bMWOXBzhPCzXjZ2LHGJmZNOVM8SA75Ms=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJm8qH+91zIO9DZUpoTkfIJsoix4knZtzaAplk
 t8bRE7v+wyJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayZvKgAKCRCLPIo+Aiko
 1XXOCACWaXA46ekl/k3u2mp76TGXY4v5wiNjcySL1yi43tjHsDDhoDJ//rk17kdixLX1MawQjTC
 mmdrioBfIIWtqt/biEBcdoU85mqID/SOgkH4paWFor5I/T59wDagE5w5GdCzzpVPa+GTi5xe9p8
 U6lAQio/QxafHE3F6jCogLAmfhCEGps61irj0dx+Q3myZ06SxjlcfsAxFvtJKLwmrPOtUo5FNjZ
 2CP/Jmx75KpJMd2acQl6dvP/dC2tZjDbsBad84vkOuoIrPrpN8cf0Sd6uZSgAU06iEb8V8zc+vZ
 nyW2dBrJMToo2UVrLK6rVNlB42hCTbN3VIJK7bJMUrMERxJ6
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: xd8-NBK8fZzIGzDnFDS0Vn3sU0WU8eNj
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDA0NiBTYWx0ZWRfX9X60vjLwyuoR
 ts7BQ+j0ip80FvmMwB5VMu5Qa4W/WGytbfTYfYWO4goN9ra+kzTzPqZALn0iX2c7PhAc0Htn36B
 IbURqJRHZnOrI/154MR+h0T2mnzPigRYpNNECYWRLkRRWoq+yrzju3/Tu6IKzyAkMxlZypWnXB6
 x8xhqurr6uzRnB/R0UNjwkPhaSQkLey1BeesSQp+PrFTIonKiruR7ll9RNq48FXz59YHDbHOdRN
 NWqkW44K5zkSLXtjttBGXHFzcWgfUWxjS7hkcJgX1m+IpDyxttv8EbX+c5U79RBG4JaYI4u1NV/
 639kzFHApsNqmoJnSJ6k+g8OfOwsYHFSvAk+IMEPsHDi0tXCuy4ZGetlQHP7vOirVqIK8LyhF1M
 YRVyp19WDwSI5ySjZ7z5j6RjQjfzbSHuea8AjhHTXN67E6pyTI80WJV4NuRAB/fHY2QopFvSkpw
 g5635nFn6wsVJHLGzTg==
X-Authority-Analysis: v=2.4 cv=V9noQuni c=1 sm=1 tr=0 ts=6b266f43 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=pGLkceISAAAA:8
 a=EUspDBNiAAAA:8 a=GTiPovFEgKA3HYAQ8hUA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-ORIG-GUID: xd8-NBK8fZzIGzDnFDS0Vn3sU0WU8eNj
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDA0NiBTYWx0ZWRfX+DNA7IUQWIb+
 u7qGae6c5l6GiG5ViXfTS/IcSZufWO67T+GxLOWRhqbx60NfQ8ixfBNeL0yQw+WgtbOTU/1eBeV
 2vMyghiSOCsPUWLn//7+SXh5T39FSGU=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 spamscore=0 lowpriorityscore=0 clxscore=1015 impostorscore=0
 bulkscore=0 priorityscore=1501 suspectscore=0 malwarescore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190046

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
index 745750856ae8..2baca66ffc20 100644
--- a/drivers/iommu/arm/arm-smmu/qcom_iommu.c
+++ b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
@@ -62,6 +62,11 @@ struct qcom_iommu_ctx {
 	bool			 secured_ctx;
 	u8			 asid;      /* asid and ctx bank # are 1:1 */
 	struct iommu_domain	*domain;
+	/* programmed context bank state */
+	u64			 ttbr0;
+	u32			 tcr[2];
+	u32			 mair[2];
+	u32			 sctlr;
 };
 
 struct qcom_iommu_domain {
@@ -226,6 +231,32 @@ static irqreturn_t qcom_iommu_fault(int irq, void *dev)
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
@@ -280,32 +311,13 @@ static int qcom_iommu_init_domain(struct iommu_domain *domain,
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
@@ -314,7 +326,9 @@ static int qcom_iommu_init_domain(struct iommu_domain *domain,
 		if (IS_ENABLED(CONFIG_CPU_BIG_ENDIAN))
 			reg |= ARM_SMMU_SCTLR_E;
 
-		iommu_writel(ctx, ARM_SMMU_CB_SCTLR, reg);
+		ctx->sctlr = reg;
+
+		qcom_iommu_program_ctx(qcom_iommu, ctx);
 
 		ctx->domain = domain;
 	}

-- 
2.47.3

