Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796205612;
	b=M0ue57pzoaocUNxXNdcRUnLEtiaa3rCPI1EMC4QGG9Cn889SN6bUYX4nQZ/V2wh2Mc8/
	 5N/ZINvsiV51T89ftuy0OZJ4BisU24tyvywjSexjCz03VFQh76EHSLDub99J+vePWHAQT
	 XTiFrtXdtVV5ynhhXLgVt6gLS0XMcQTSZHs6R4JhHUvHiKL4HBZSCiHbi4wFIfb/r5RQ6
	 iVy3N6AeVLuwcwHonSt6qv9w3fJsMUIWpUZt47dzFGa8Lfc+8DXsM9vY9h6/ji1rNmT3A
	 Xp7jq9YFzd++fSlm4ZV6tkJ2b0ksKiRQPIvLmdCiNsRBXO+rW0h5bFWjQ/COaSI7AEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796205612;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=12itSJoNHZmXsOyz0pOfVHIA6BT8Max8dEVNK169yi4=;
	b=l1U7gCL4e4vssRe773c/S6etJaTTEOpfnw9vIachRPfyqlK8p7So/me0zcOMhgSNPjNK
	 Hgkr6Tf79X0QWhkyOVolrflQsdbtIv/StGAWawcYrxDGolRwRB871/EHAWi3TFpv9L2Mp
	 yVVwnjHTD5suvfHY8SrPGs6uyuE2gZsYYBfvCKmU9O2mB1GAE7Kgbk/xkwVuwgAExIoSt
	 d94YIhjGpqNUz7nng5DgpuuV73jpI2gydYNUej+EUZInNCg2qYPItnFAfUgDjfZsWpIFe
	 wewLXXLeDpgCNWF8m2ybZ16w7w2FiasSQpTKRpil2bAP1eBGHVohl6je0RGyUcHrolQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PjVhVkbS;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fvJkIdHO;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C010606A69A
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 10:00:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C010606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PjVhVkbS;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fvJkIdHO
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26pRHV4111147
	for <devicetree@vger.kernel.org>; Wed, 2 Dec 2026 10:00:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	12itSJoNHZmXsOyz0pOfVHIA6BT8Max8dEVNK169yi4=; b=PjVhVkbS1FgVSF8T
	iTWy46wuZEORJk45qD8FTioIzcgonnJjtHV0+tAcrhLR4rv/j9tBRI1Qu+gzDkMT
	dPdEZdCcsqt2WPu918o5spFCOreu5O5+Mj+AbjXfxR/4re+sZ+50HXQRA/sPbhqK
	Ssp974tjsCE0ZTPoUZAD9DkXTesc8SbgbyWHJNiJ4avJcNPyxsWn5/Au75ifTuLi
	LYdfUnC7RxN5q9LyPSFl3J+D2Q6DVkLd1LsWJR3PURcYaGy4Do3th8I0aLLKS9Y7
	ymJVZcSIH/PJgHSk9qZ8eYNa0I2Iq4bN2ey7DEDjmEnSTD3roHdV6Z5hawfXLZH2
	TR4ygw==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja29vkpxq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 10:00:11 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-3846d5f54c1so14097040eec.1
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 02:00:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796205611; x=1796810411; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=12itSJoNHZmXsOyz0pOfVHIA6BT8Max8dEVNK169yi4=;
        b=fvJkIdHOF5VIQSlnwfjZJtZvlQhMwK2Rk2LvEIdN7VVhwfpRWJuSirR1rzCh7n5FOe
         jeFyBbF71bsg0kemCTPu97fZIttvefWoY48aIiObfv8fpR2R4WR6OmIJTZqLa7Y4bGni
         yxiOm9acXZv0zwZPO0irpPJuDX2alBr2+zKMX3NNR8f33bLKq4L7OQdTA5YL6guhGmeC
         q+LXr6PLzF85WWZzXWXvS+Ks4pWBeJH7I06ngqOeZPkdYhqR1DcXE35cqSRRwSwulFAg
         AMpRlXOe1BkgYru5muo0JTs1CFH06Py4dSvvZspI0ch5eYi53kb8kh48Y6nCwNGWt8X9
         TZ6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796205611; x=1796810411;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=12itSJoNHZmXsOyz0pOfVHIA6BT8Max8dEVNK169yi4=;
        b=NuMGTbsr6CTEDv1tCpBr/usaRgMQSAilwoSbmRz2teIT5IO1gYFOrxB+V38pwQDRKH
         Oz0KRfOGqyLHtxnRKrgu18i+t3LOc7O+IOnTJkennVegziT8Pv3jUM62SOHFd2atTggD
         hEXPyZMbhUsjoGPxh8RTHCBUsJ4TT9unJLxt+XuOpAavuGoeFIP52xGsFqKaj1fBv0ZN
         I+iEH3eFLkFDnVe5EazA2pDLz8pcmHbepVl54+mkoMSmKMvncCInziHMmXZ/pOLT9qgc
         1tSVLDX0K8RDy9cvQK1ODVsM3SeaCy98PB14eIQVuAIp6u7Ju6+dGrn1zie1YnNmt6YO
         wSWg==
X-Forwarded-Encrypted: i=1; AL+hErE64mnOZgAwuAf8H9pgUIFKTTwYDEUduMvIR0gaQwcqi8bMi+d2H3Od3JJXe4ngap5ktQg1PPzWdXIT@vger.kernel.org
X-Gm-Message-State: APuU4Z+nFIi71LAUWRGKaPSxF3aM72Fa7FsVf1q8EjTiD0Gx62L3vxIm
	CXtMZDBcTZtPTWTt6EiHruaB64EEFfWlBNelnzond72ySzXc9nqnOTL6vqtzXtvvVJV+xSunKwQ
	Oxb5RYkTlidIbTpFjbjKezhlxEHCZ3yrV68egqrLmIjzZgTVUws16bx/SypoXa35r
X-Gm-Gg: AZFdTZfoKTrDyrGJGz15XxXrM/2NsOtMST/yY20cFJsiV+C/+QbeMPjGXVNmsDZ76BK
	64kZ344urC6rZ3wO3mYJuAwA/x1WIAwZi74oD0j0YJ+ZPPAz21V/LFAyWkl/9LHDnBRxpka/1ZR
	z85pMp1A8eMFpkY6sF9UVejuHk1xaLPbK+Hzr62z9C+lcHqKZ3QaltjoeSaiqEynidYeJPbAcns
	VKkjig7EtHdIKMqnoPRU2ZKrxlq95KJtKfY68rYvS86sA0srpcFEeX2evTaMr9H+1wKteJ3qC7h
	9nwYmoEm/2u6A3oJ/EByuHT/CNbZvJGFm+6VzkJJb2M6ONb/eN9c50M/kwX85rUCrSdx80tCxWA
	twvDx0UFTjdPCr8Gpzl64H9CjfaD4qRoHhn9r8KG/tXHBBSLaNOfEI6ytZzFz9Nx823Yww0u5z1
	xV2NZGOH2WC8EBsQVT0iE=
X-Received: by 2002:a05:7301:391c:b0:379:f7aa:1013 with SMTP id 5a478bee46e88-3856fd59fcemr38842115eec.15.1796205610694;
        Wed, 02 Dec 2026 02:00:10 -0800 (PST)
X-Received: by 2002:a05:7301:391c:b0:379:f7aa:1013 with SMTP id 5a478bee46e88-3856fd59fcemr38842049eec.15.1796205610001;
        Wed, 02 Dec 2026 02:00:10 -0800 (PST)
Received: from hu-qianyu-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386ffc4ab65sm30896170eec.22.2026.12.02.02.00.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:00:09 -0800 (PST)
From: Qiang Yu <qiang.yu@oss.qualcomm.com>
Date: Wed, 02 Dec 2026 02:00:04 -0800
Subject: [PATCH v5 2/3] phy: qcom: qmp-pcie: Add vdda-refgen supplies for
 Glymur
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
Message-Id: <20261202-phyrefgen_1202-v5-2-0b2b82abf684@oss.qualcomm.com>
References: <20261202-phyrefgen_1202-v5-0-0b2b82abf684@oss.qualcomm.com>
In-Reply-To: <20261202-phyrefgen_1202-v5-0-0b2b82abf684@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org, Qiang Yu <qiang.yu@oss.qualcomm.com>,
        Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796205607; l=2038;
 i=qiang.yu@oss.qualcomm.com; s=20250513; h=from:subject:message-id;
 bh=Ws2o6BOAQXaLQ+79iwlKvE/3u1Qm9pI680hmI/LxQtE=;
 b=c/RU7UzQvAOB8QqR9YyK+qMST4+o1r/giZjur3OIWKXTTNISZWJfFOTIqIfy+hkALiVshjlsG
 9ESwDhda4l+ArF3B7MzCcn408dys5rmqSXbAnu8lYkYpkJYzWDEsUwB
X-Developer-Key: i=qiang.yu@oss.qualcomm.com; a=ed25519;
 pk=Rr94t+fykoieF1ngg/bXxEfr5KoQxeXPtYxM8fBQTAI=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAzOSBTYWx0ZWRfXw1Ag6o50vaxR
 C7I7zP/OGsrBsJKAcSxd/gANYdVL+Uu2tESePmNRKIa6ufy2T2q3Bz9gRn3BjiyNx81e3IdidOs
 bpXneBMJUVC+PwnmdQhNMOF8QhS54KlYwHf9Lpi3sIv5K6Cuu1WFpxsERvR5RHgIbvKGdDGF/OZ
 7Pea/qsF4wPLVg8j6lJrP5x7aQWwPOJC90tcdXVpO77AM66XhTfm5eVNMFqw+QuJIeJw5+sf2yn
 1gSRe1HAEHllEX5LpC1JJZENd0gn1vSl/2kuTq3qzazypt6+TNHqZ1NtS4I/AftYjKM0bx93eSD
 On3zoyCroWXUIYrqAA3YYtW/nkLzvgPUOfrogvz3Vs/7GptbfAY0IBmlwjYCvWkKg7ciICUU8AL
 5qy1AMYosFW7yk6+ch/bt8ef0ZaUX+FqOtpmjB3isMl7B9c43QEUeMEFlk1asTaeagt5RjMwJMf
 fsZfFs+0dJUeC9ytknw==
X-Proofpoint-ORIG-GUID: 8BHhpSml72sii1n51lBVX3E_0vFLFymq
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAzOSBTYWx0ZWRfX21tVucY/+Znd
 O2aTbwayOn4OQOkanAy3L8f3F1S96kAs9x/GEiLr5lOYaokor7TsXnd0F3P0wKEtKA0EGSI7/J9
 jLUIRcrld/j0QmwAd1km464ajVCWAW0=
X-Proofpoint-GUID: 8BHhpSml72sii1n51lBVX3E_0vFLFymq
X-Authority-Analysis: v=2.4 cv=JvFkP84C c=1 sm=1 tr=0 ts=6b0fec2b cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=m2jQVEIWa0EwQwJFt7gA:9 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 adultscore=0 priorityscore=1501 spamscore=0
 lowpriorityscore=0 malwarescore=0 phishscore=0 impostorscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020039

The refgen providing reference voltage for PCIe QMP PHY on Glymur requires
two power supplies independent from the PHY's core and qref rails. Add
support for vdda-refgen0p9 and vdda-refgen1p2 supplies with a dedicated
glymur_qmp_phy_vreg_l list.

Update both Gen5x4 and Gen4x2 configurations to use the new supply list.

Reviewed-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Signed-off-by: Qiang Yu <qiang.yu@oss.qualcomm.com>
---
 drivers/phy/qualcomm/phy-qcom-qmp-pcie.c | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/drivers/phy/qualcomm/phy-qcom-qmp-pcie.c b/drivers/phy/qualcomm/phy-qcom-qmp-pcie.c
index 85c04c506743..e01791ab9267 100644
--- a/drivers/phy/qualcomm/phy-qcom-qmp-pcie.c
+++ b/drivers/phy/qualcomm/phy-qcom-qmp-pcie.c
@@ -4106,6 +4106,10 @@ static const char * const sm8550_qmp_phy_vreg_l[] = {
 	"vdda-phy", "vdda-pll", "vdda-qref",
 };
 
+static const char * const glymur_qmp_phy_vreg_l[] = {
+	"vdda-phy", "vdda-pll", "vdda-refgen0p9", "vdda-refgen1p2",
+};
+
 /* list of resets */
 static const char * const ipq8074_pciephy_reset_l[] = {
 	"phy", "common",
@@ -5555,8 +5559,8 @@ static const struct qmp_phy_cfg glymur_qmp_gen5x4_pciephy_cfg = {
 
 	.reset_list		= sdm845_pciephy_reset_l,
 	.num_resets		= ARRAY_SIZE(sdm845_pciephy_reset_l),
-	.vreg_list		= qmp_phy_vreg_l,
-	.num_vregs		= ARRAY_SIZE(qmp_phy_vreg_l),
+	.vreg_list		= glymur_qmp_phy_vreg_l,
+	.num_vregs		= ARRAY_SIZE(glymur_qmp_phy_vreg_l),
 
 	.regs			= pciephy_v8_50_regs_layout,
 
@@ -5571,8 +5575,8 @@ static const struct qmp_phy_cfg glymur_qmp_gen4x2_pciephy_cfg = {
 
 	.reset_list		= sdm845_pciephy_reset_l,
 	.num_resets		= ARRAY_SIZE(sdm845_pciephy_reset_l),
-	.vreg_list		= qmp_phy_vreg_l,
-	.num_vregs		= ARRAY_SIZE(qmp_phy_vreg_l),
+	.vreg_list		= glymur_qmp_phy_vreg_l,
+	.num_vregs		= ARRAY_SIZE(glymur_qmp_phy_vreg_l),
 
 	.regs			= pciephy_v8_regs_layout,
 

-- 
2.34.1

