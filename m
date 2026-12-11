Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796997478;
	b=pWj8X8LSylMj8c8xVuHm/EMEP5xxfbjRfKkWBA++YWUNc/tVmQ4seHdvwOknzfZiPYcX
	 jyQy12j5PWBmE/1xPpQu14YK08ED9f+nLRA9Mdn8jxdFKdVReaJDWk+JhnMZHxGgO6fR0
	 JUVY8s1G7QzdtSlydnEMXPNao4VqrV0wX8cweZjQvx5Nl3NnxuMpOz9/5XKXWlG9mQxO3
	 Za+/FRYBnymtAMoJrnhSUgcMqLv7H6j79Y0WaoP05dXxK4uPbuiI8nx1HRcvkLirI9NnA
	 OVF3VKcmx6N4s0BBylXfroa5ybi3Y1pZ1cQVlwbkskCb16VPihWUJzde+Q7HCRQxZDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796997478;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=2LZQbu/OAczaPacrfmvxik3/6UXjX6aynP6Q2ZC73+E=;
	b=T0gEjTiMCC+fV7hQC95RC/0gusRe3sCm4oZwDtxGDMQI2me8jxGfzyf1/xwjJSCYIqxN
	 XQd0CrPOQMd0OQlu/WpI/7ZimwT1EIW0hbGU4TMeaUdcuC3ba0r6fhHYQLlE55zJNt1QY
	 VpfcaZDBdCUFbQSxh2+yyo25VZTAoqCKPyQiy32TP0Lab/wN1/7sVjRVdkvHguyQCEKlC
	 zL6kiNklz0GWgae4CbG+1HqJ0eKKZsSu5icBzcxWVPrutaa22iGB9Lr3f0roDKznvZHx2
	 4uiNULlJNjIoqCqH3GpX+pEyvb2a9UlLhBNJ8Md6fyJPe7kF49nzJRWNrAPzISjvnYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Haxr2kVn;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=W9Qce6qU;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DCE7606A681
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 13:57:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3DCE7606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Haxr2kVn;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=W9Qce6qU
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pVeV3513034
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 13:57:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	2LZQbu/OAczaPacrfmvxik3/6UXjX6aynP6Q2ZC73+E=; b=Haxr2kVn8eCdRR+G
	kFkbZS8JHtOEIbbNVu+F7BJbtYEw72gwjE9nq9gYOtjQuMiZ+/TxBp8ZL/ryQZzS
	4aGqkbjr4MzUDX3UgBqxxvSG5aC0KtgFdlEXeA6E+1cA9vYUDyTWLa/k5RSNVKYa
	3oCDkvPw/BV9XnSzP5yJznpoKux0gqqWkditAW/DIKnwHEg277su9o+qg/wYNWAO
	dZcTnkl9b/PcvrD3QT18DEt0m/xp58fcq4PAcwR4LejS5/mEZfgqceS9abSMhR65
	hcU4OM4CVhKD30RNrWXIvHzam+lNKftv5x5Nh3KmOgcXXcp9xa/iR71SuRdOkcpi
	A+YP4Q==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg2hdbgnf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 13:57:57 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b5361fb600so843784a91.1
        for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 05:57:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796997476; x=1797602276; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2LZQbu/OAczaPacrfmvxik3/6UXjX6aynP6Q2ZC73+E=;
        b=W9Qce6qUlxYGwWVGjPSPAr42t7i0psNqzcxvBgyS7nM2PrZ2Xdnb//lYdhUSfhZNdO
         yxY2JNOZ7AyjhH5pP55y7OC3oVXjESjloAdg6ObpoozxI6iPMq1KGm5BVcMMzemAr2xK
         1u1m3VTGvXYZ2glDLCsUZVdQf/Yu0qMzkisuC5dP7vdABzYj4j2Qqvxw6p82nB3dD+pG
         UJwdoYk3T3IBEk0lLyOj4YqvYLj0joH75OQIA7hi/ZWSyWlpuAbrO3Chkl5Et6XiNuXy
         CoKqH183TA8k/zIAQWY/uU5j8shl7QHv6FRMaawFd6/bV+F3tqVlA/+lrAIf1lJL3unv
         e+UQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796997476; x=1797602276;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2LZQbu/OAczaPacrfmvxik3/6UXjX6aynP6Q2ZC73+E=;
        b=Qod0Kw4Wbk5VGMzHSX/YXlaYLgybtW6oSkqApHlo+4ujKUgf/U24UfgD4+QTleBNOO
         jwv2G0qtCBwoLN5ovNAIkSPZhgTR1J4lYoTVFl8FpDoeGqF8FVGPWPvxIwcYal8lebj7
         vHHFsgLfnbkFahLHMGv/ngu7Lq/Pt2Z9wD6TbR50qm2aysvlq9ilFFOcZDoqf759PfOK
         9uvnkiR+iyk3dd8UOOOrywBYY41RO+c5WLm8AQNiz1ZIspK6TRamboTxq7giY66Pocdq
         aZg2nstxKFosTBSBKB13Tknz3d/dUEsfp7oNu6nZ/p6HQOyOBPBUgwxl6gGW8ZoYy4tO
         KDsg==
X-Forwarded-Encrypted: i=1; AL+hErGPbNC9rTEoYl1PgAMa8MB+QDCnwV5W28mpie/CtB8po5DWkNcNUjWzNlhT6T8amUSyzVFwTqMUi/+b@vger.kernel.org
X-Gm-Message-State: AB4q+uE7VgN36RFtYZ6El5jLfOpAOeTuM0SK8PeyjEOZyU+/t44+2XoY
	b6NTfzWcc2jnKBjsECtKyK3kS0Lck5le5c9uKD5AzlFwPHbcyqB4+GckzVo3Vc2zEuaPWlcvS5n
	pSHMjn6XjgoXgp8IKq7ndTFzM/cBMRrKdPguF6T4Iv4qbtWFihsxQ5cXXC3OfSOnK
X-Gm-Gg: AZFdTZc+JzrQzcaOdVyHdSB5AW3l9oC2Y2JnfhaGT4mdV1NQQYnVo6Swe+egUMCTHBZ
	GLFAlvHx64nAKcX7LCZooYinrdr88q2Cdd0UHET6gYKRw1rAuoRq+x5O64533Zl8j5Zzjx/KumJ
	Mt6YX8mqZWmhFooAZ3g1XIr8cOUlJyMAeirpVuIvnmHhF8U0Wkf5k5ZzBmCz9ANnapukS8xqh2d
	OZS7MlgHJjy91oGN3ilB+7Hbx1g7VQcmcjJmADHtqUhLafPhisnANIKu4iE3s2BvPU0JkqoIPsx
	9QS81qTe5FHpJu8LC39XsY1Epqio010tQnkfRhxnrL6MfT1JUpyYnDKsaS+DW8GbmgX6+IOfOKW
	1LOUJCtvvH81b1ef2OUX2uckF5mOkhLarbE5iHeUwKOZiHnO2GgQf1ebFc5dCLgaV1iEHWp+MqL
	j0Zzo=
X-Received: by 2002:a17:90b:5404:b0:3ad:5c64:c7a0 with SMTP id 98e67ed59e1d1-3b8ba8299ccmr2388450a91.38.1796997476120;
        Fri, 11 Dec 2026 05:57:56 -0800 (PST)
X-Received: by 2002:a17:90b:5404:b0:3ad:5c64:c7a0 with SMTP id 98e67ed59e1d1-3b8ba8299ccmr2388432a91.38.1796997475618;
        Fri, 11 Dec 2026 05:57:55 -0800 (PST)
Received: from hu-mohdayaa-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e7f24576b2sm1913643b3a.37.2026.12.11.05.57.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 05:57:55 -0800 (PST)
From: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 19:27:37 +0530
Subject: [PATCH v4 3/5] phy: qcom: sgmii-eth: select init functions through
 match data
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
Message-Id: <20261211-nord_ethernet_serdes-v4-3-b33a962f5daf@oss.qualcomm.com>
References: <20261211-nord_ethernet_serdes-v4-0-b33a962f5daf@oss.qualcomm.com>
In-Reply-To: <20261211-nord_ethernet_serdes-v4-0-b33a962f5daf@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796997458; l=5446;
 i=mohd.anwar@oss.qualcomm.com; s=20250907; h=from:subject:message-id;
 bh=vpqBca4RnrkChQrSTHGMcVVHud5OH+3cQGIEPHymT04=;
 b=OkJDGoyfNKorO9tlyFjYGSK5zEs/Rd+ZD3ZGgqG1UuoF7JavHJAAx1Z5RzFh+cEkBXs2FzxPv
 dWtrs9ndgm8BmrfJogovmxsFMyXziIzDvDuwvZJwweNw8UPyb1t9inr
X-Developer-Key: i=mohd.anwar@oss.qualcomm.com; a=ed25519;
 pk=7JNY72mz7r6hQstsamPYlUbLhQ5+W64pY4LgfSh9DJU=
X-Proofpoint-GUID: gBDb6AYVQRDJT3XEpbjsWYODUkTEuk9B
X-Authority-Analysis: v=2.4 cv=RYUFmFtv c=1 sm=1 tr=0 ts=6b1c0165 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=eBomPqT8FeqoaQoepuAA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-ORIG-GUID: gBDb6AYVQRDJT3XEpbjsWYODUkTEuk9B
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1NSBTYWx0ZWRfX3t6tRyhdg4/a
 5T0nMDxFS42zr1LsMrcSqgsstlSkQ7KOoI3pmmd1k7x0VlyhYKQs5S2BPAt9G1nrfzY7dfMh2Xh
 lysNbWYDzXlxKxnWHAiCEfHuNOXpO90IrFHdRx+4TvjkoxTw3FEK3qrI5dmZdVRbu5xw2u0dpcr
 bRbPVxCJqrGBR4MuQhudQ60PCQ/ABWPxGqA8DlApE/U3XNc9/N5raT1OOkEVYhVNb+Sxfs16MyZ
 KjdfsIFFyQJIMCa0eQ0ZSwpgkan9xJh8XUOFr9Lj7u5NOJe7XTj9d7GZBrqXPAIzoKIDRNcChkq
 JZNDBHVxcHFiOO9xw9aFK8TItC9hhFjagm+Gcis/GkyoGDHaWT3p56r5skCAKkyGYHSh3W9rkZB
 RCJAQF59lK20rK9kABBBBBTkrCTDkmVuv1H6JOur+4uvouzr6aUNyZjHCNPSyBa5lxnD4xwrOM3
 AGr01RbPpTr5K3L8QCg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1NSBTYWx0ZWRfX61MKpMPGrowD
 Zr6Y1C1nJx7aWFW/kPELtr0ekax01w1PTxDHQjHfacrvvSd1bnsAygrQG3Kq6G2a/ttL1WvJgX6
 YuzL+kcCvtKdBrqWl4B9fHy6Q35Dyto=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 malwarescore=0 bulkscore=0 clxscore=1015
 impostorscore=0 adultscore=0 suspectscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110055

The current initialization sequences use QMP v5 registers. Adding
support for a new SerDes generation requires selecting its sequences by
the compatible.

Store the initial interface and per-rate initializer callbacks in match
data. Check callback availability during validation. Select and invoke
the matching initializer in a helper used by calibration, rejecting modes
without an initializer before accessing registers. This also protects
calibration invoked directly or through power-on.

Populate the existing SGMII/1000BASE-X and 2500BASE-X initializers for
SA8775P and retain SGMII as its initial interface. Register programming
and readiness checks are unchanged.

Reviewed-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Acked-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Signed-off-by: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
---
v4: Instead of using a temporary function pointer, check and invoke the
initializer directly.
---
 drivers/phy/qualcomm/phy-qcom-sgmii-eth.c | 87 +++++++++++++++++++++++--------
 1 file changed, 66 insertions(+), 21 deletions(-)

diff --git a/drivers/phy/qualcomm/phy-qcom-sgmii-eth.c b/drivers/phy/qualcomm/phy-qcom-sgmii-eth.c
index 196e9f057387..fd96cc861b24 100644
--- a/drivers/phy/qualcomm/phy-qcom-sgmii-eth.c
+++ b/drivers/phy/qualcomm/phy-qcom-sgmii-eth.c
@@ -34,13 +34,48 @@ static const struct regulator_bulk_data qcom_dwmac_sgmii_phy_vregs[] = {
 
 #define QCOM_SGMII_NUM_SUPPLIES		ARRAY_SIZE(qcom_dwmac_sgmii_phy_vregs)
 
+struct qcom_dwmac_sgmii_phy_match_data {
+	/* Initial interface used before the consumer selects a mode. */
+	phy_interface_t interface;
+	void (*init_1g)(struct regmap *regmap);
+	void (*init_2p5g)(struct regmap *regmap);
+};
+
 struct qcom_dwmac_sgmii_phy_data {
+	const struct qcom_dwmac_sgmii_phy_match_data *match_data;
 	struct regulator_bulk_data *vregs;
 	struct regmap *regmap;
 	struct clk *refclk;
 	phy_interface_t interface;
 };
 
+static int qcom_dwmac_sgmii_phy_init(struct qcom_dwmac_sgmii_phy_data *data)
+{
+	const struct qcom_dwmac_sgmii_phy_match_data *match_data = data->match_data;
+
+	switch (data->interface) {
+	case PHY_INTERFACE_MODE_SGMII:
+	case PHY_INTERFACE_MODE_1000BASEX:
+		/* 1.25 Gbaud */
+		if (!match_data->init_1g)
+			return -EINVAL;
+
+		match_data->init_1g(data->regmap);
+		break;
+	case PHY_INTERFACE_MODE_2500BASEX:
+		/* 3.125 Gbaud */
+		if (!match_data->init_2p5g)
+			return -EINVAL;
+
+		match_data->init_2p5g(data->regmap);
+		break;
+	default:
+		return -EINVAL;
+	}
+
+	return 0;
+}
+
 static void qcom_dwmac_sgmii_phy_init_v5_1g(struct regmap *regmap)
 {
 	regmap_write(regmap, QSERDES_PCS + QPHY_PCS_SW_RESET, 0x01);
@@ -231,20 +266,11 @@ static int qcom_dwmac_sgmii_phy_calibrate(struct phy *phy)
 {
 	struct qcom_dwmac_sgmii_phy_data *data = phy_get_drvdata(phy);
 	struct device *dev = phy->dev.parent;
+	int ret;
 
-	switch (data->interface) {
-	case PHY_INTERFACE_MODE_SGMII:
-	case PHY_INTERFACE_MODE_1000BASEX:
-		/* 1.25Gbps mode */
-		qcom_dwmac_sgmii_phy_init_v5_1g(data->regmap);
-		break;
-	case PHY_INTERFACE_MODE_2500BASEX:
-		/* 3.125Gbps mode */
-		qcom_dwmac_sgmii_phy_init_v5_2p5g(data->regmap);
-		break;
-	default:
-		return -EINVAL;
-	}
+	ret = qcom_dwmac_sgmii_phy_init(data);
+	if (ret)
+		return ret;
 
 	if (qcom_dwmac_sgmii_phy_poll_status(data->regmap,
 					     QSERDES_QMP_PLL + QSERDES_V5_COM_C_READY_STATUS,
@@ -325,15 +351,21 @@ static int qcom_dwmac_sgmii_phy_validate(struct phy *phy, enum phy_mode mode,
 					 int submode,
 					 union phy_configure_opts *opts)
 {
+	struct qcom_dwmac_sgmii_phy_data *data = phy_get_drvdata(phy);
+	const struct qcom_dwmac_sgmii_phy_match_data *match_data = data->match_data;
+
 	if (mode != PHY_MODE_ETHERNET)
 		return -EINVAL;
 
-	if (submode == PHY_INTERFACE_MODE_SGMII ||
-	    submode == PHY_INTERFACE_MODE_1000BASEX ||
-	    submode == PHY_INTERFACE_MODE_2500BASEX)
-		return 0;
-
-	return -EINVAL;
+	switch (submode) {
+	case PHY_INTERFACE_MODE_SGMII:
+	case PHY_INTERFACE_MODE_1000BASEX:
+		return match_data->init_1g ? 0 : -EINVAL;
+	case PHY_INTERFACE_MODE_2500BASEX:
+		return match_data->init_2p5g ? 0 : -EINVAL;
+	default:
+		return -EINVAL;
+	}
 }
 
 static int qcom_dwmac_sgmii_phy_set_mode(struct phy *phy, enum phy_mode mode,
@@ -385,7 +417,11 @@ static int qcom_dwmac_sgmii_phy_probe(struct platform_device *pdev)
 	if (!data)
 		return -ENOMEM;
 
-	data->interface = PHY_INTERFACE_MODE_SGMII;
+	data->match_data = device_get_match_data(dev);
+	if (!data->match_data)
+		return -EINVAL;
+
+	data->interface = data->match_data->interface;
 
 	base = devm_platform_ioremap_resource(pdev, 0);
 	if (IS_ERR(base))
@@ -419,8 +455,17 @@ static int qcom_dwmac_sgmii_phy_probe(struct platform_device *pdev)
 	return 0;
 }
 
+static const struct qcom_dwmac_sgmii_phy_match_data sa8775p_match_data = {
+	.interface = PHY_INTERFACE_MODE_SGMII,
+	.init_1g = qcom_dwmac_sgmii_phy_init_v5_1g,
+	.init_2p5g = qcom_dwmac_sgmii_phy_init_v5_2p5g,
+};
+
 static const struct of_device_id qcom_dwmac_sgmii_phy_of_match[] = {
-	{ .compatible = "qcom,sa8775p-dwmac-sgmii-phy" },
+	{
+		.compatible = "qcom,sa8775p-dwmac-sgmii-phy",
+		.data = &sa8775p_match_data,
+	},
 	{ },
 };
 MODULE_DEVICE_TABLE(of, qcom_dwmac_sgmii_phy_of_match);

-- 
2.34.1

