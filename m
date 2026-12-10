Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910053;
	b=mmtAjhDKO5rBiOQFrfTa7+eUWA+I1BNmlU2weP+z0glJeeG89uDPb+gzrlbBwdzankgG
	 2PfAPZWIU8BePOTAAfhR2MVyCKFtn6Ain0nzOtP0Mmlo8AVK/gaK/okyTcfHSX4dj1kr0
	 kXCTfbV/gisr9mUhYhGAao1UqrzJMxwfGnxEToSy8LkJjfr3z8il+UzyZISSXD1jJPVl0
	 bt522pMs/CclD7R76D+WYiIHA4Uo2wv4CwYbzc4ZAfsmA1ZQsgOv/u/7QCqV0rQiUpxdY
	 Hbn7U6h2a+b6bKYp0lmwhFA2ULIVv0u4IiwM/ZlY78aNcyNc7DJ80AGSDG3yw47eWHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910053;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=y0AcmW9vGAj/kV0QCs2K3qP5wAVpMyW+sRs96LegKQ0=;
	b=RNvF4iaGdWwj/tX645HfLxeTqpJOIHqRBg3W0I+y2BSeFEuwmZG8YInNiHl5nJhg7BI9
	 /zVvMvllWmgReEdFl66S/XpsF53AN5E3EVWu2nJoSMoFPNR1UqKc56txTtiwBhLWeXP7B
	 EFGsm3C93N/MkKHXWdxl1qMs6WLOXmLIat4DY/GCp02F8cE5MQnqAAXbgM3P1TkmHa6LH
	 gIjXkOJNAujKCvWsV4rOZ1sqzXm0w7ZxaPnVGYOPfDaUA7Z/E8FAzZZw3U6HcgYOqquKf
	 G4rOVo/MAGgeVOsLhPN9AWMOTSU6Tom9McrfJpMyq2BoDXEYxHkGtOwwqZcdIRdFvrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MnNxUuiG;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VX5913bp;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 108DD606A32E
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 13:40:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 108DD606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MnNxUuiG;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VX5913bp
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA858PJ513244
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 13:40:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	y0AcmW9vGAj/kV0QCs2K3qP5wAVpMyW+sRs96LegKQ0=; b=MnNxUuiGvs7tOWoo
	sc38gvVKBNg1HVyGwtuwiy3I//RN+EVcRVLpyniO92bSxu2uDCGYhc7l4J6SBG5k
	jIqFn93wxBZoVzPi1wfBwB1sbkq8qOYfJo8MxcQd7MsM9WG4q75MiHWjBzVUb0ux
	nKT+c3LkaIK6UImbJ8PjFSsjr80vVuDthXjfQw+fkN5fl3ywOwoA0oTO2c7yH8tm
	8zhTl24GqK1msAWyou+RqOiZQHzOwyiobZCS5vCvsqir4WWhEhqWpCBnapt7KMWw
	x26ssZdgj5WIeXAPcfBUlPfEyej57kKKmzqVW3VJsp25e8qzO0WTtOp2XFWeo/7L
	jdP9Ww==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfc0k3yk1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 13:40:51 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2efe8f2bdc0so8411465ad.0
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 05:40:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796910050; x=1797514850; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=y0AcmW9vGAj/kV0QCs2K3qP5wAVpMyW+sRs96LegKQ0=;
        b=VX5913bpVtRcxFxyPeQp5Qcjk1zlzLETM01uxjsZdKAn03y7AYcNkkHkra+QkEvUjH
         Jh/JaWkG1Uu3t1qeNWzkDpnXjAe2XVHMExk/z4sF2VcGYqvwJbtg0KjK7QYOlDvtzqRh
         9R2Z2Xkh3kZvWzCpU4m9SVkPTW3HQYOxctb8Bpw6GppjAiajUAVTm/SkEBjT1G3WN5Ry
         Oez9jI8Z/SwgEDoQF8XGTkd48AxS8gicjTtZX6FCPw7KwvChJAMYJdkaShdqxXmBAO37
         JCwwQDP1+WvXpd8nV1dBSD3zvnwMvqIx54gCuIDylizHxiljbJzIahGzhFMUJBPR2mkP
         ON4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796910050; x=1797514850;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=y0AcmW9vGAj/kV0QCs2K3qP5wAVpMyW+sRs96LegKQ0=;
        b=IU/6OMQgWq4ZwQ8soIUVVtuFem60EIgXgmiOITSEHJQqtScX1nRH26/l6pkqVRLKmD
         mk22ZCDKRtl/VBaGj1kumORYp0H5gD+gijqecAU33m63JtzAQbNwxD8wnDQ8CJXYoBNk
         Hh/keAjERiIMTVJUhLF4IMB1Y6NrpK7P89DWnUJGE9SsNemCSAItbGWrDoSnXmDneCrR
         RcRye32HewjDgbVHhZxfBW8rMsJJnolXHwr/UFe3Vnar3na55w0ln3dQOmp6VhOzx4aR
         Bck+pQtK29LRI+b9YbqCGtSIGNDNjQDv2yoVRNzhnwepreJOTyqPAXBaAs/Jq61I+xiR
         x7NA==
X-Forwarded-Encrypted: i=1; AL+hErGLs8/xPev3ODaq0Fp2KlVIMIUn06vk+37R3+8SH56G0SoahbzbZkAI1tJqK2hHwaonhdBx/gYIyUAh@vger.kernel.org
X-Gm-Message-State: AB4q+uFubwXbcY4qr1CITVtTYjeg4zmpcunvxGHlPlW48Y5CdUgreWpZ
	Ht8D9PDeb/7emrjiLOcKz1ZB68VHnyFm1x5IXKEhb4mNfbGGp38A6Hc7Q2hSI+nsZ0vxAvop1Ub
	S21OeNDiIwdKMRMm5D3z7FM55VwQvLe02R+OhEprW21+X5RZEERJE0J1fIC8jWccd
X-Gm-Gg: AZFdTZfk8Vxqla7pF+GLiINQ7QLD1yn7T/EGL7h/hIDYToe+Fc0jhE80tIdKf31Dug5
	ZRZzshAQBRCgVdOA4geh6fC5EgTMrw0BDCIi8fJHUh3pO0R+w7vAdYhSqwdJp1ZR3kekKpwdMBw
	eNftuSEEnnnzgNC3JW42bFvYJ2KNHrMLwbPA/MDFJO+r0QtO7bbYr8NMPc8iyVAxVKJfn0ZIs7J
	8JV8n8WTvBISXdUd4NBZ653/pFqY/h5YBxe9MgXlhEQ2OH4NrDw8rrJsFWdG9Ri0GkLmFVrrcLc
	PnN6SymraS6dbza9qLNKc4WkpC0xvTAyKGzuiOaLsi/ltGwPc7SxrLepv03ZQRUGqE/cHnEW93N
	q9QAmwg5ifcDOfJo+GSuo2gZm15a8MMz7eMY9BKrYZA3j9CFFySgTVc1A+f/tppVM1Lu3+WJlZA
	matg==
X-Received: by 2002:a17:903:22c3:b0:2e8:18ca:5f46 with SMTP id d9443c01a7336-2f42c559480mr61128105ad.14.1796910050381;
        Thu, 10 Dec 2026 05:40:50 -0800 (PST)
X-Received: by 2002:a17:903:22c3:b0:2e8:18ca:5f46 with SMTP id d9443c01a7336-2f42c559480mr61127705ad.14.1796910049789;
        Thu, 10 Dec 2026 05:40:49 -0800 (PST)
Received: from hu-mohdayaa-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3c58eesm40394045ad.34.2026.12.10.05.40.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 05:40:49 -0800 (PST)
From: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 19:10:24 +0530
Subject: [PATCH v3 2/5] phy: qcom: sgmii-eth: rename QMP v5 initialization
 functions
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
Message-Id: <20261210-nord_ethernet_serdes-v3-2-ea7a25e2b89a@oss.qualcomm.com>
References: <20261210-nord_ethernet_serdes-v3-0-ea7a25e2b89a@oss.qualcomm.com>
In-Reply-To: <20261210-nord_ethernet_serdes-v3-0-ea7a25e2b89a@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org,
        Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796910036; l=2240;
 i=mohd.anwar@oss.qualcomm.com; s=20250907; h=from:subject:message-id;
 bh=VmGWo3Dlmc8JcJoLpY9irmW9KslYEHkDodxI/FJfoB4=;
 b=DkXBimsfRQ/1OtcO2iti8y8GhYKpIr+n3TGFGcigJH4pF+zFr5MQPTNTJL+IzRpJgwCWAFC5m
 yJq8UpV+XY0DO1/mDbaOvDiPgiA4Gq3AvB7/oBz7S9zvfHIzvuiwMsW
X-Developer-Key: i=mohd.anwar@oss.qualcomm.com; a=ed25519;
 pk=7JNY72mz7r6hQstsamPYlUbLhQ5+W64pY4LgfSh9DJU=
X-Proofpoint-GUID: 7htkSu7L7C5NDvLHqCC5amjdsGCNDxmR
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA1NCBTYWx0ZWRfX4h+KDspifPHy
 OmBT0MWsgbVKedDIwuP3gumEkT420RZD0ZaD/5Zb2XIiCJ364eBbO2Pej6Q8pG2Ix2Mx1SbFDyG
 YiSs9JqzoLjoucOc/l7Ox44CZFJr75Q=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA1NCBTYWx0ZWRfX43o16LghDbmN
 OFAkr1lP9xXbLME0jPh19woefhfqO3SDZp1y93geuAhfiFSB5rKgBBnt/3rPO1A4A2Sqw/rn+zv
 mr3Ew7yDx2D2PO85L9eXL+jxk36oxttd8mBwEoPR0gZV0Nzh94kxjBfR/Gjyqf/X3xB11JD/2Xi
 kYX4exPukMAp+MlJLWyeW0+b4WVKg87vA6ljIxAhgWGF2h+oK2YdrLTrAgJf1Y9GlaAPk68u8DF
 wAlQoX4KtSlLFtgPzMlHRF2esp6196DhyPEvpxPy3w7E8QjQ4c+OGK+OGHAl0f3Bwffi3IkAPMe
 eN26Z74H/ZBqz39+lktr/AG/Z29DKiPWn0WLQMzOssQWoxk3Li8atnkm0FzxndqbZJQRpNEMly/
 SXq15KEqPydXB3pOVUGLoJGVRrRO4l2xmpftfYutzQ5wI4Sun0qaFhuDireaJSuPPWTX5TFvaub
 BCpKS3z1Xv1rLVo8G4A==
X-Proofpoint-ORIG-GUID: 7htkSu7L7C5NDvLHqCC5amjdsGCNDxmR
X-Authority-Analysis: v=2.4 cv=LaOpeTfi c=1 sm=1 tr=0 ts=6b1aabe3 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=zZWccB1oIlK9ZdiQghMA:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 phishscore=0 clxscore=1015 malwarescore=0 bulkscore=0
 suspectscore=0 adultscore=0 spamscore=0 priorityscore=1501 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100054

The existing 1G and 2.5G initialization sequences program QMP v5 registers.
Add the v5 generation to their names before introducing the QMP v7
sequence. Update their call sites without changing register programming
or mode selection.

No functional change intended. This is purely a cosmetic change to
prepare for the addition of v7 initialization functions.

Reviewed-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Acked-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Signed-off-by: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
---
 drivers/phy/qualcomm/phy-qcom-sgmii-eth.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/phy/qualcomm/phy-qcom-sgmii-eth.c b/drivers/phy/qualcomm/phy-qcom-sgmii-eth.c
index 04fc3e80b496..196e9f057387 100644
--- a/drivers/phy/qualcomm/phy-qcom-sgmii-eth.c
+++ b/drivers/phy/qualcomm/phy-qcom-sgmii-eth.c
@@ -41,7 +41,7 @@ struct qcom_dwmac_sgmii_phy_data {
 	phy_interface_t interface;
 };
 
-static void qcom_dwmac_sgmii_phy_init_1g(struct regmap *regmap)
+static void qcom_dwmac_sgmii_phy_init_v5_1g(struct regmap *regmap)
 {
 	regmap_write(regmap, QSERDES_PCS + QPHY_PCS_SW_RESET, 0x01);
 	regmap_write(regmap, QSERDES_PCS + QPHY_PCS_POWER_DOWN_CONTROL, 0x01);
@@ -129,7 +129,7 @@ static void qcom_dwmac_sgmii_phy_init_1g(struct regmap *regmap)
 	regmap_write(regmap, QSERDES_PCS + QPHY_PCS_PHY_START, 0x01);
 }
 
-static void qcom_dwmac_sgmii_phy_init_2p5g(struct regmap *regmap)
+static void qcom_dwmac_sgmii_phy_init_v5_2p5g(struct regmap *regmap)
 {
 	regmap_write(regmap, QSERDES_PCS + QPHY_PCS_SW_RESET, 0x01);
 	regmap_write(regmap, QSERDES_PCS + QPHY_PCS_POWER_DOWN_CONTROL, 0x01);
@@ -236,11 +236,11 @@ static int qcom_dwmac_sgmii_phy_calibrate(struct phy *phy)
 	case PHY_INTERFACE_MODE_SGMII:
 	case PHY_INTERFACE_MODE_1000BASEX:
 		/* 1.25Gbps mode */
-		qcom_dwmac_sgmii_phy_init_1g(data->regmap);
+		qcom_dwmac_sgmii_phy_init_v5_1g(data->regmap);
 		break;
 	case PHY_INTERFACE_MODE_2500BASEX:
 		/* 3.125Gbps mode */
-		qcom_dwmac_sgmii_phy_init_2p5g(data->regmap);
+		qcom_dwmac_sgmii_phy_init_v5_2p5g(data->regmap);
 		break;
 	default:
 		return -EINVAL;

-- 
2.34.1

