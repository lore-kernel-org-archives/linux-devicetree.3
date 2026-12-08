Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796705352;
	b=ztfntk3Qfc+BKkm0l46x28vHKljRr8uU2fbQvhh6gXg4ogZ8ef1Pg0o4RTEMhe6g8zV1
	 POX30yNwhaH1G7d3zjxr9kk0n1glELeenzK5fWkMFfuuj2NFeR1wYTpaioq1dqeRkSPTe
	 WJm0Qltfq8wTzsvtZxyYdSR+bFG6n+MNbgdrDAeWHqag4JsFJMQv+FzfdCxvgntMXvrNm
	 U5tQUs9IumMVFZhrRUs5+Vl92k/wjhl+pBmOcg8gyU6hFmpfU66iFzYmrQBPXNirLo0QF
	 4WcElVUA2oaDjk/G/7v9TdR0PMwKhmmmqjLRrLLLx4a6GAyR6lA1Lm/cRXMPNaosm2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796705352;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=szfvk/Rb5IRTiUjCVcYNxMSMjS51cEv+arId+4wHrJg=;
	b=bX4hGI2NlSZSgjneLpLD4HfrBauosYD30InXjg1/KOQ4yjsRajx4gwGBjUALupN/tprM
	 V02lyg2bRlpSlTukWeQtEw+X4c+SMUMSYk2FQvuDVAIINUGeCmFJQDRHsxP7rowPAUJcn
	 xymmPQe1Gc7K++F7T4TN/hCMj1XtmDPvTKxyFaGJiAujOWgfQAaxOZjChB04UPmGfK/+c
	 p6WHFBqntDRuNxFebCKb9qyCqpa864u8FUpuqVJ5FSeAE+RAqqZ9h/i7vylFDZQcWfdDG
	 XCPRdwF/BJ0tHSrN8tLDjB5BiDEUF3Rg88I7JkC0XmY/8cJXjIQqloT8epmMYc4Q13g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nz7BVjjK;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HVUvCA2i;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A87D5606A32F
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 04:49:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A87D5606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nz7BVjjK;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HVUvCA2i
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7NDKEs4098349
	for <devicetree@vger.kernel.org>; Tue, 8 Dec 2026 04:49:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	szfvk/Rb5IRTiUjCVcYNxMSMjS51cEv+arId+4wHrJg=; b=nz7BVjjKSuGmc6tQ
	QJpI45BVa+1heKrNN+TaqeZFqTMXv30T9Z+HH/N9UGw6oCoLY2QGJSX3e3hMOZVr
	XNvFXFceflHCxb3mKFZV3e0S+RYax8DY85RY2fvJl4yliFDlsvQakJaaiwlRFxJT
	3CBpYbBbUXwjbsG+oBcWwuIKYlw24rZUS5HcRrmWRq8Z8xWMvTO3j32Rp2iXcAiO
	R+xA2Tvt0de3Dl6/NmFf8ePi970xLZRXptzzxPF7o8xSCyAK9IeWNiJVrz1qj6lm
	GocEwlFq3RKCiqyw8kBs5BNoRI48hsD1sW3sn1tamo4hR6EHIeXJ8eN5fcwHQyiF
	apIpbw==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4je58fh93p-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 08 Dec 2026 04:49:11 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-341eff9e381so8056997eec.1
        for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 20:49:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796705350; x=1797310150; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=szfvk/Rb5IRTiUjCVcYNxMSMjS51cEv+arId+4wHrJg=;
        b=HVUvCA2igDUNZYBeDh8of+vkFXuv227KrYI5n2EqxV5JFSVBP5FQiWhrDKfWolRjbS
         dzeLpAUMhLKqZy5BoLwDUETk06zskzV3Q5z6GzxBz7cjq/2qU88jJV4gI4ycvRKNGoiy
         t0thMXvH7Vk1mOxjLXcgFp1wSaYEd1FbBr6zW9lLeUoI5NUjXCCtq/4+NN7NALJO2kyn
         agl3GAgaHQN3k3PVb7cFRtS718YUs+Mv8Q0oNNJqqOqfccrnln8Nl44EESR+PLTMHZQr
         x3sALPiLFiCuIltZC+pLQcg/cUTd3haHa5qa6DXTjiZkl9EdrcGk3tszrvrmPa5MDZt7
         aqDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796705350; x=1797310150;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=szfvk/Rb5IRTiUjCVcYNxMSMjS51cEv+arId+4wHrJg=;
        b=as/5hjTCJngNZVCvBZ0Ho6yXEJiQOxKPsJm86lKianY9ywfi3gTQYK25fdOO2ajA9J
         x6rE5+JQl+xf8ZusOJoaplmF20C8BhjVB8iWVe+W5m180WlPvpkdfuvlyhw9nu585JJ2
         Tw9Ohv2DHheYFerguueUYLEbgejWSdH1jsxFn0MWAA6L4Gotg5WC3GlQLDtk/h0boIpo
         pcAx3jwWHT/ofHPVQu/FBM300pILiUQO+sAp5RHlOMJrQJWPeOcBu2gVg+iYp1ofzca9
         cdj5zB+JTr3dtriVRtVKrXLd76HeSHom9ukm94ObyP10OqH8r+uUY6/jB+A2QVEh7LBX
         Km7A==
X-Forwarded-Encrypted: i=1; AL+hErHyEeB2Rfyj+twNxGIAk7ATn4os1lOldxlk3swB2C4DCsubvRd/qgf+3L5s9qAIwwGFywMUzVGqhJ5P@vger.kernel.org
X-Gm-Message-State: AB4q+uHNbCpIqtHpGAIyoO1kQjr1aAEIQ2GXkDRsMGPqcicl7EpmKy7O
	kVC9/MEnbwax9xhxT8rpyYiPfE68b2eHY/sFz1MPXviqdWUZykAG+PLkEbkIaG0Puo+lKHNR/Ey
	YIsb617/Z1BoLykd3h84kPRDABX85xpKGGXssiaEeisH4OW6up1oyIHn2eVkOyfB9tk2nVGQD
X-Gm-Gg: AZFdTZdi8/+zHvfx+3PXSx7SCmGpgVHoZDbDPJWAvK10b2W9h5DGrnI+lRa4h+9BtUs
	CtEjnmAAHdNNUPBy0Ylz54NfQbEfb609EYABYSn06q+ia+Et5MtByYap8QFYF8ehkogz02c4qOx
	pf6EYxXqz7azDiSsQdIcTX+GBAGRiY13EksNTSUB7WtfeSpnpv9Y9LOB2kwuQVDgNuR+ucsPvK/
	QW8Swd51ET0d56zXpSCr5C99pjcFMX6x8v3wi2MCTindtMd8dveNXmwPTRGYUx2fl9JrI4JcgRZ
	g5CwyRUJciYbR7ce9B04fWiEPTTGkV1Pfc1EaA+FiPLY2tK8TyIrEy1hllAuQE8SwAAcD9kVPUi
	4cY3siYYHt+gmuSXEbs0GMrG7rb4mMhT454AKdzZhOkewL3wX/1YdoXmK0+3LB0r9bg9+z7LvfG
	vinc7IhQOy1xCobpePUlSrG//ZxBbrx4Kn5EvQZNFJqwX1wtDjBk07Chzt5TFuZOOCcgNTjPtSS
	cBANIFOLvst
X-Received: by 2002:a05:693c:42d9:b0:386:b08e:4b7b with SMTP id 5a478bee46e88-387521cb325mr12648007eec.29.1796705350448;
        Mon, 07 Dec 2026 20:49:10 -0800 (PST)
X-Received: by 2002:a05:693c:42d9:b0:386:b08e:4b7b with SMTP id 5a478bee46e88-387521cb325mr12647977eec.29.1796705349948;
        Mon, 07 Dec 2026 20:49:09 -0800 (PST)
Received: from hu-kathirav-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218bd23sm49525446eec.8.2026.12.07.20.49.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 20:49:09 -0800 (PST)
From: Kathiravan Thirumoorthy <kathiravan.thirumoorthy@oss.qualcomm.com>
Date: Tue, 08 Dec 2026 10:18:43 +0530
Subject: [PATCH v2 2/2] clk: qcom: apss-ipq5424: fix 'ipa' typos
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
Message-Id: <20261208-ipq_clk_changes-v2-2-0af7caf96086@oss.qualcomm.com>
References: <20261208-ipq_clk_changes-v2-0-0af7caf96086@oss.qualcomm.com>
In-Reply-To: <20261208-ipq_clk_changes-v2-0-0af7caf96086@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Georgi Djakov <djakov@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Varadarajan Narayanan <quic_varada@quicinc.com>,
        Dmitry Baryshkov <lumag@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Gokul Sriram Palanisamy <quic_gokulsri@quicinc.com>,
        Sricharan Ramabadhran <quic_srichara@quicinc.com>,
        Kathiravan T <quic_kathirav@quicinc.com>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
        linux-pm@vger.kernel.org,
        Kathiravan Thirumoorthy <kathiravan.thirumoorthy@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Proofpoint-GUID: tBqpB9vwU58wrYEMEIGGhW4CF3UHqelo
X-Authority-Analysis: v=2.4 cv=bKyDs/+Z c=1 sm=1 tr=0 ts=6b178c47 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=G9kK3WARaQJXF0m7GhYA:9 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAxOCBTYWx0ZWRfX51xaKxIINBlP
 pQBNNkP5S+4LDM997an36uY0taEUe5Q8PH+JRyjSt7R7v1XY0xPASR/ucsyLo+Rv8UtwXp4BTlL
 VJ1sK9NFwL2wvdGyY5dTOP5Vn3j24rE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAxOCBTYWx0ZWRfX9UWvqFsv+kXL
 a8gdCc59EGD72GBB31U7TrVMWQkneOMzph7BlJUQ9NAwYp3WisiSCuycoNfejninc6Fiyobf+Zt
 T0fpljpk5TStrZSPQ/X/DwvddpbuRRCSoYHaNxnAlE/a/8GlNi1ruoT65fLSvpPkmXKWywFngvA
 PlJFk27OCAyZQ6pLvvaCxaur008JEoOGdmSkyeQWlMmbtDTdVTQMphar2d6EwzCsjTpEegj4URS
 gd01yEKk2Ln2XkRcLs3xaZDRKJSLNM0VKjB50fk3jKsa7Bkq9qmiS2m33bVDT5ZlPGUD+w+Tn3j
 6pbfv84MZZvkg9cKBslLWxKpY0LK3zS2Wgm43hFe3VGANKIHA0wLJkHwMXU6iqkBXRkbsgYOqIX
 zS2yD/qZVYDI1fDeHuoklGfrEW28Fk/Req5YIfBvwZquMKT2U0k/i9LjpKO6CkPeGkWNh7fHtvM
 HXHOBX1zitoPU153QUg==
X-Proofpoint-ORIG-GUID: tBqpB9vwU58wrYEMEIGGhW4CF3UHqelo
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 phishscore=0 priorityscore=1501 adultscore=0
 malwarescore=0 clxscore=1015 suspectscore=0 spamscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080018

Replace incorrect occurrences of "ipa" with "ipq".

Compile-tested only.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Signed-off-by: Kathiravan Thirumoorthy <kathiravan.thirumoorthy@oss.qualcomm.com>
---
 drivers/clk/qcom/apss-ipq5424.c | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/drivers/clk/qcom/apss-ipq5424.c b/drivers/clk/qcom/apss-ipq5424.c
index efc9e08614b3..403ecd91981f 100644
--- a/drivers/clk/qcom/apss-ipq5424.c
+++ b/drivers/clk/qcom/apss-ipq5424.c
@@ -205,14 +205,14 @@ static struct clk_regmap *apss_ipq5424_clks[] = {
 	[L3_CORE_CLK] = &l3_core_clk.clkr,
 };
 
-static struct clk_alpha_pll *ipa5424_apss_plls[] = {
+static struct clk_alpha_pll *ipq5424_apss_plls[] = {
 	&ipq5424_l3_pll,
 	&ipq5424_apss_pll,
 };
 
-static const struct qcom_cc_driver_data ipa5424_apss_driver_data = {
-	.alpha_plls = ipa5424_apss_plls,
-	.num_alpha_plls = ARRAY_SIZE(ipa5424_apss_plls),
+static const struct qcom_cc_driver_data ipq5424_apss_driver_data = {
+	.alpha_plls = ipq5424_apss_plls,
+	.num_alpha_plls = ARRAY_SIZE(ipq5424_apss_plls),
 };
 
 #define IPQ_APPS_PLL_ID			(5424 * 3)	/* some unique value */
@@ -228,7 +228,7 @@ static const struct qcom_cc_desc apss_ipq5424_desc = {
 	.icc_hws = icc_ipq5424_cpu_l3,
 	.num_icc_hws = ARRAY_SIZE(icc_ipq5424_cpu_l3),
 	.icc_first_node_id = IPQ_APPS_PLL_ID,
-	.driver_data = &ipa5424_apss_driver_data,
+	.driver_data = &ipq5424_apss_driver_data,
 };
 
 static int apss_ipq5424_probe(struct platform_device *pdev)

-- 
2.34.1

