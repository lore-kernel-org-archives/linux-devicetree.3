Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797574209;
	b=Y0eGoPBIpXQEuE8Jg8vt0XlkqHU8ORxdTlVCvfZLzPjqFH+v3jq9n+xKRuzdEaAGF2nr
	 b/kVns9I20je84pRvqxvxpOi+z3r1GEk0rZAt75OkWOo75IdNa9X/QeeNS+vjc/fx4nTv
	 0rDulA4pSiUYDiX92xOayC/20lB5eWXbmgFANyDGPiRS033lANJe/V56/QqRUFBrbNj16
	 SIhHpQk0Tx75NZSSjr7IMFfDF7c2ylPYLFU09PuAetTYdJrNzaGW8HjikDiELn9/GRCgp
	 BOs4+0Xx4Erwna6xe47d9d06OrqrzcX6zujxwbM4bpPGPC9hYZqwB36SeTZTXnWgvrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797574209;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=oKZ3p6VdaS5wHTLuqWRQdtwzqUGONg4yV5tOjiQ94/o=;
	b=XuPwEHL8pjMUA6n/u/mbxTjo2QJTTgATuN3Ofq+6NbW/5zsI8qV0U7LsIoTWrflHzT/R
	 Eyh7tWcNxGA/gN1/7EICD4M4iWLJ7zVgaKFkT8x2eFeJ1Fh8qTVzdQaZ7hiqQ56eceUtC
	 KjnhFYZ45F3XWlapWqfkJk4Atnw5OHgMHDM0amwOiPd77wEWAHxWc0bk7dCynlP89qbnL
	 Xdx9e5rEII6mgG9znWXDjoSeLEyhybSsb3Jmyv6d7509lNdUnyQ991PK35CdJkevsMuhl
	 /+KogZS8iFW5Y4o0pmoja4J2D7VYxT8NAgxua9H0wRcDW26J3G+r5QPZA4xgcZ/Z9aQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hcWsE+5o;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DAAHF30Y;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C82D606A31D
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 06:10:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C82D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hcWsE+5o;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DAAHF30Y
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI3bNkw2597786
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 06:10:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	oKZ3p6VdaS5wHTLuqWRQdtwzqUGONg4yV5tOjiQ94/o=; b=hcWsE+5o8RTA6snz
	1ST6w+PBY6i1lmNY7ONMlSQl1xT8dxGw64dfi6x7K3qkRmHrRnvkfhL+k23aCTXx
	Yn15vgeCzPnB+tWzFnXPCmXOiNrmhENwEL4FA1JGGM+e7CkUfeyjweotVxToS37M
	eZ/rOFLgBDykgA3nTS6LoOmU2ZoWWHmjnrmo4c2wHtTF1jWl+zufFjdopBBlLVtu
	3GvdljSYRvwFM3TPOwxQYRW5rnqbF61pX/9EQEy+UnPLA4CjcUa7J8HrrxzmXEGR
	tNRRrSsJQfxRXTA8XtDSAK0BzxD4SSJYich7SaL4RTJbCiEjwVR99m6DgWWgatph
	ayhYFg==
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com [209.85.219.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmdunvbyg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 06:10:08 +0000 (GMT)
Received: by mail-qv1-f69.google.com with SMTP id 6a1803df08f44-921dfb7ca12so28040186d6.1
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 22:10:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797574208; x=1798179008; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oKZ3p6VdaS5wHTLuqWRQdtwzqUGONg4yV5tOjiQ94/o=;
        b=DAAHF30YED6/W292JwybH4rP1eBgU0x8ckFIaV7QS1KpVp30oOPX4uVqphUT4uTYcT
         KTs1hoQeWBX+91fpruqQeW414k9DGvZSFM+/hOcc7QsfGL0m2UwfoaKEjEaeZyapUZlq
         ftleGVy+sgUIish04DyHeJqLoqcg8G2SDQF6sTfAJhe17BcyGId0yLy4+n353RLGH46I
         xJgLFPB1jqnoN++otuZlEF0Ukr8D2u4m8KJHA4QfCar0qCrsZoUqmfRVZMUZv9b3/PZi
         yR4dPotAlMdQ13bVFmItyhpdLC6Kyf+VMa9+0rT+1kb3JahOpqik4G5AAY8Y/m0ArMVE
         cJqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797574208; x=1798179008;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oKZ3p6VdaS5wHTLuqWRQdtwzqUGONg4yV5tOjiQ94/o=;
        b=rIuqw/lxi3NvSJf6omAzrKTylxoFrRdZI5KFYIY/nXUeb4cjmbgHsthZadtPuTISlG
         wBl9oBfRR7bZFolrZGHEr4XXm1JX/5EWVFOtcOaZvk4H5BsmsffSGDHvI2PlWHZXFgvt
         uBvdHO6iV6el7So4ov7hcq+BKCpVaNQH57mmHegcZxaT0CujT4K9jx03sJYf9TfeDE7k
         milYAu90eA22zUtWhdOM4LiPlaB7nBaXuKEOyDEKS9KlBAFYh38G0qtYeYipgSW+uSB8
         twTvDTYbNw1zak0aMYqLTX1VXFAGqTV3X9EjZqUfNdgJSuQox6s+/JFu7kK188zjuFjX
         fprw==
X-Forwarded-Encrypted: i=1; AL+hErENbHh94QGlBqwtTn/DB0Nk7i+3mQLjEDpUDJIA6tl9h+cQhYUT9gdp5AER6m1XMJnou3webjlH3h0x@vger.kernel.org
X-Gm-Message-State: AB4q+uH8fmEkGJCurEEm2sCK8PlanYgv7bXayfKTveK1vAPIUAQ2ZJLv
	2yIP7VCmIU/BO91smWUBb9ajsvv4003EVp/wKUyEoQAf18hB8QkYshYKSvFjYCq1T44eaa2xpP8
	iATtZhr4K/sw6Je5PJNTAP9SqwaCL3UbSCB666sfyM/zE34/V8OwSetoBHm9/j5/y
X-Gm-Gg: AZFdTZcSXFW/osMD4LwDrbN4Tt1GGmJhXykEGhLuRMM2IBce/c+32GyQjDzYcg3i3pz
	1iLVr9T9n4JbdjTTXsm5AsT0XBwaEDIWT0ATmN94g4TP/9VL/XK5ZllUYkEQNtMV3JhoagT49Lb
	JXtsAmA9BPUDYPSaC6gDwB3GzGTpBsIVCIzcJPyicsVKhnsGODXLA0w8aZ9O9JoVZU2TNzNOEml
	MohALB6NFjvNEG61mYp8WL5naumN6LpPvev0bRnG1QfEWExip2krBcozf9Ds6DOHsQoXkwwG3Ek
	m12ygVJSO/YQHEk/Q72RMcNLmN1u+W4SKQKWScJPy+WBjNCB/FE7okPoWhyNp/50ycMAJF0zvsq
	xfCY8hA5RsCpMWuEeZFjnD5Dk+BjWGzgC75tpqiY+JfLtZNtj32ESaPi2BFSwEuSI7TLTAApo6b
	yoDH0b81QwX90qPmPtptvgrw8QJvv33y16JDgmn/pGLogJJuNPj7IU8kSj90oAZfeE+duge2AE
X-Received: by 2002:a05:6214:328c:b0:921:3541:ed1a with SMTP id 6a1803df08f44-9245336feadmr88602076d6.32.1797574207466;
        Thu, 17 Dec 2026 22:10:07 -0800 (PST)
X-Received: by 2002:a05:6214:328c:b0:921:3541:ed1a with SMTP id 6a1803df08f44-9245336feadmr88601736d6.32.1797574206888;
        Thu, 17 Dec 2026 22:10:06 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54043ea42sm2219398e87.78.2026.12.17.22.10.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 22:10:05 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 08:09:33 +0200
Subject: [PATCH v4 12/17] phy: qcom-ipq806x-usb: support the MSM8974 SS PHY
 parameters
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
Message-Id: <20261218-msm8974-usb3-v4-12-c57330e55b5e@oss.qualcomm.com>
References: <20261218-msm8974-usb3-v4-0-c57330e55b5e@oss.qualcomm.com>
In-Reply-To: <20261218-msm8974-usb3-v4-0-c57330e55b5e@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Christian Marangi <ansuelsmth@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=5788;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=4IOo2dWdbFUjPQeoBAUy8xCm7Ydr3KyQZXy8uDNmhR4=;
 b=owEBbAGT/pANAwAKAYs8ij4CKSjVAcsmYgBrJM4i7DF1Wo5Hfq6v7ACRGPkB7YX2NVPTxZTeT
 n41hrA4s4KJATIEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayTOIgAKCRCLPIo+Aiko
 1QitB/jPRAsp6kSrQ5/2LJoObyisLseQEnAMijN/9dDoDM123GTwSTZ19S36PVsJn2EKPEmoXQc
 e+qlQgnjIxOB5GcmROETrDKhv5JQauYU6J8XHISsxXcFLtwJkqESGykuV1aRQUXpUomNmuLj5ND
 QuDdHqu9wBl5qn/e8AHPEJthqyGi8awoulYpgdwOfSW8CHKvC/CvtNOZk3PRqvbwzfjS75kOZJG
 6esjKlg6lTjRI5Y3+zzCeuaTUrVfmcTzyZd4AdkhyNy10KdP2aEj5eb0RwCww2yJmvMXmKMqF+Z
 ddmYi9Vz2pRCD746xaQ3zJGhGGPsc2FnoaQhSGh4cZTFs7s=
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAyNCBTYWx0ZWRfXxsmMu2aXRPj1
 LGFieONKkE2gcdiLcjl/6g6sZ7TA8bxSAnre1UECWCoS5n8NvhArniUOO0HOIk+UVnojWvUtQyj
 /sKR63pFevaxJzBat3FVEZgeCeR3BgY=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAyNCBTYWx0ZWRfX1H9qgXOXmVfk
 NaAo0aUmDgk0RncVvEMZGoSLvwgt/tHekXOh1KyrFUlgzpZvR+0bw8MWppKGLFWnLGTuY9fdGoE
 pvmA8IukwA8U5DnRP9gWenDpcRFTj1le36ehDr9HTIyinvIxYfSGecioBA7T7WSyeIU3LE/qZCZ
 R9ShWMMI4orqOZRwV9bK2U5uWbRU04toBPybjsKPCSbTsTuZ/yvtMRnh3KF8mTEI3Jww6ufIxdv
 2+0lach+zhLs0EvjDLubeOGk4BFW0N91/b9rgF2FQ1ljYYPSstVohFWBkWQRv+c/XtHroQDTknV
 zQzXdF3Ca8TIYqVgttqw4EtDvjyAEMGwVixPl0sKwiEDsO+YU0H+X8V+OsCkNTyHEc9AEa0a3CL
 LYrQppfYXsUHxD9lRD7UL1qDdJ2EPkMlv0caqtC7wjg0jRbzCsoPOsWioeKAfGN7YxcpuBi7C7K
 GoQh0+xX8DUTdwBLoOA==
X-Proofpoint-GUID: xCBkM7_h_UE8yme-5FP8vFAXBQFaCsoF
X-Proofpoint-ORIG-GUID: xCBkM7_h_UE8yme-5FP8vFAXBQFaCsoF
X-Authority-Analysis: v=2.4 cv=Aq97T+9P c=1 sm=1 tr=0 ts=6b24ce40 cx=c_pps
 a=wEM5vcRIz55oU/E2lInRtA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8
 a=zEc0H124mKIZqilqbD8A:9 a=QEXdDO2ut3YA:10 a=OIgjcC2v60KrkQgK7BGD:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 spamscore=0 suspectscore=0 lowpriorityscore=0
 phishscore=0 malwarescore=0 impostorscore=0 adultscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180024

For the MSM8974 SS PHY the vendor kernel programs analog parameters
different from those used for IPQ806x: a TX amplitude and full swing of
127 instead of 110, LOS_BIAS set to 5, while TX_DEEMPH_6DB and
LOS_LEVEL are kept at their power-on values.

The MSM8974 SS PHY always takes its reference from the pads, driven by
the PMIC differential XO buffer, which is described as its reference
clock. Select the pad reference from the platform data instead of from
the presence of the XO clock, and leave the reference rate alone.

Move the SoC-specific values to the platform data and add the MSM8974
compatible.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c | 57 ++++++++++++++++++-----------
 1 file changed, 36 insertions(+), 21 deletions(-)

diff --git a/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c b/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c
index 352b9fa29ab0..da4ce46ef61e 100644
--- a/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c
+++ b/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c
@@ -71,21 +71,12 @@
 #define PHY_PARAM_CTRL1_TX_DEEMPH_6DB_MASK	GENMASK(19, 14)
 #define PHY_PARAM_CTRL1_TX_DEEMPH_3_5DB_MASK	GENMASK(13, 8)
 #define PHY_PARAM_CTRL1_LOS_LEVEL_MASK		GENMASK(7, 3)
-
-#define PHY_PARAM_CTRL1_MASK				\
-		(PHY_PARAM_CTRL1_TX_FULL_SWING_MASK |	\
-		 PHY_PARAM_CTRL1_TX_DEEMPH_6DB_MASK |	\
-		 PHY_PARAM_CTRL1_TX_DEEMPH_3_5DB_MASK |	\
-		 PHY_PARAM_CTRL1_LOS_LEVEL_MASK)
+#define PHY_PARAM_CTRL1_LOS_BIAS_MASK		GENMASK(2, 0)
 
 #define PHY_PARAM_CTRL1_TX_FULL_SWING(x)	\
 		FIELD_PREP(PHY_PARAM_CTRL1_TX_FULL_SWING_MASK, (x))
-#define PHY_PARAM_CTRL1_TX_DEEMPH_6DB(x)	\
-		FIELD_PREP(PHY_PARAM_CTRL1_TX_DEEMPH_6DB_MASK, (x))
 #define PHY_PARAM_CTRL1_TX_DEEMPH_3_5DB(x)	\
 		FIELD_PREP(PHY_PARAM_CTRL1_TX_DEEMPH_3_5DB_MASK, x)
-#define PHY_PARAM_CTRL1_LOS_LEVEL(x)	\
-		FIELD_PREP(PHY_PARAM_CTRL1_LOS_LEVEL_MASK, (x))
 
 /* RX OVRD IN HI bits */
 #define RX_OVRD_IN_HI_RX_RESET_OVRD		BIT(13)
@@ -123,6 +114,10 @@ struct phy_drvdata {
 	struct phy_ops	ops;
 	u32		clk_rate;
 	u32		hs_tune_val;
+	u32		tx_swing;
+	u32		param_ctrl1_mask;
+	u32		param_ctrl1_val;
+	bool		ref_from_pads;
 };
 
 struct usb_phy {
@@ -381,8 +376,8 @@ static int qcom_ipq806x_usb_ss_phy_init(struct phy *phy)
 	usleep_range(2000, 2200);
 	writel(data, phy_dwc3->base + SSUSB_PHY_CTRL_REG);
 
-	/* clear REF_PAD if we don't have XO clk */
-	if (!phy_dwc3->xo_clk)
+	/* clear REF_PAD if the reference does not come from the pads */
+	if (!phy_dwc3->xo_clk && !phy_dwc3->drvdata->ref_from_pads)
 		data &= ~SSUSB_CTRL_REF_USE_PAD;
 	else
 		data |= SSUSB_CTRL_REF_USE_PAD;
@@ -443,7 +438,7 @@ static int qcom_ipq806x_usb_ss_phy_init(struct phy *phy)
 	/*
 	 * Set EQ and TX launch amplitudes as follows
 	 * LANE0.TX_OVRD_DRV_LO.PREEMPH set based on SoC version
-	 * LANE0.TX_OVRD_DRV_LO.AMPLITUDE set to 110
+	 * LANE0.TX_OVRD_DRV_LO.AMPLITUDE set based on SoC version
 	 * LANE0.TX_OVRD_DRV_LO.EN set to 1.
 	 */
 	ret = usb_ss_read_phycreg(phy_dwc3,
@@ -454,7 +449,7 @@ static int qcom_ipq806x_usb_ss_phy_init(struct phy *phy)
 	data &= ~TX_OVRD_DRV_LO_PREEMPH_MASK;
 	data |= TX_OVRD_DRV_LO_PREEMPH(phy_dwc3->tx_deamp_3_5db);
 	data &= ~TX_OVRD_DRV_LO_AMPLITUDE_MASK;
-	data |= 0x6E;
+	data |= phy_dwc3->drvdata->tx_swing;
 	data |= TX_OVRD_DRV_LO_EN;
 	ret = usb_ss_write_phycreg(phy_dwc3,
 				   SSPHY_CTRL_TX_OVRD_DRV_LO(0), data);
@@ -468,18 +463,19 @@ static int qcom_ipq806x_usb_ss_phy_init(struct phy *phy)
 
 	/*
 	 * Set the QSCRATCH PHY_PARAM_CTRL1 parameters as follows
-	 * TX_FULL_SWING [26:20] amplitude to 110
-	 * TX_DEEMPH_6DB [19:14] to 32
+	 * TX_FULL_SWING [26:20] to the TX amplitude
 	 * TX_DEEMPH_3_5DB [13:8] set based on SoC version
-	 * LOS_LEVEL [7:3] to 9
+	 * other fields set based on SoC version
 	 */
-	data = PHY_PARAM_CTRL1_TX_FULL_SWING(0x6e) |
-	       PHY_PARAM_CTRL1_TX_DEEMPH_6DB(0x20) |
+	data = PHY_PARAM_CTRL1_TX_FULL_SWING(phy_dwc3->drvdata->tx_swing) |
 	       PHY_PARAM_CTRL1_TX_DEEMPH_3_5DB(phy_dwc3->tx_deamp_3_5db) |
-	       PHY_PARAM_CTRL1_LOS_LEVEL(0x9);
+	       phy_dwc3->drvdata->param_ctrl1_val;
 
 	usb_phy_write_readback(phy_dwc3, SSUSB_PHY_PARAM_CTRL_1,
-			       PHY_PARAM_CTRL1_MASK, data);
+			       PHY_PARAM_CTRL1_TX_FULL_SWING_MASK |
+			       PHY_PARAM_CTRL1_TX_DEEMPH_3_5DB_MASK |
+			       phy_dwc3->drvdata->param_ctrl1_mask,
+			       data);
 
 	return 0;
 
@@ -514,6 +510,23 @@ static const struct phy_drvdata qcom_ipq806x_usb_ss_drvdata = {
 		.owner		= THIS_MODULE,
 	},
 	.clk_rate = 125000000,
+	.tx_swing = 0x6e,
+	.param_ctrl1_mask = PHY_PARAM_CTRL1_TX_DEEMPH_6DB_MASK |
+			    PHY_PARAM_CTRL1_LOS_LEVEL_MASK,
+	.param_ctrl1_val = FIELD_PREP_CONST(PHY_PARAM_CTRL1_TX_DEEMPH_6DB_MASK, 0x20) |
+			   FIELD_PREP_CONST(PHY_PARAM_CTRL1_LOS_LEVEL_MASK, 0x9),
+};
+
+static const struct phy_drvdata qcom_msm8974_usb_ss_drvdata = {
+	.ops = {
+		.init		= qcom_ipq806x_usb_ss_phy_init,
+		.exit		= qcom_ipq806x_usb_ss_phy_exit,
+		.owner		= THIS_MODULE,
+	},
+	.tx_swing = 0x7f,
+	.param_ctrl1_mask = PHY_PARAM_CTRL1_LOS_BIAS_MASK,
+	.param_ctrl1_val = FIELD_PREP_CONST(PHY_PARAM_CTRL1_LOS_BIAS_MASK, 0x5),
+	.ref_from_pads = true,
 };
 
 static const struct of_device_id qcom_ipq806x_usb_phy_table[] = {
@@ -523,6 +536,8 @@ static const struct of_device_id qcom_ipq806x_usb_phy_table[] = {
 	  .data = &qcom_ipq806x_usb_ss_drvdata },
 	{ .compatible = "qcom,msm8974-usb-phy-hs",
 	  .data = &qcom_msm8974_usb_hs_drvdata },
+	{ .compatible = "qcom,msm8974-usb-phy-ss",
+	  .data = &qcom_msm8974_usb_ss_drvdata },
 	{ /* Sentinel */ }
 };
 MODULE_DEVICE_TABLE(of, qcom_ipq806x_usb_phy_table);

-- 
2.47.3

