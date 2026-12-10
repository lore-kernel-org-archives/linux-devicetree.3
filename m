Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910058;
	b=5bwR8T26A94h5y/NUJFg1W9J7wdPaeZ5SS0tKvXLsE4FosHlPlDCIxLFPREsH+hCL48t
	 BI9ZrvLC7cVJFM6x4IZKEEWtkBrPF+H/DMUp5NM+tFA1TnIf72Ruv07gIwaKjhzet68ZM
	 5iJGNnWgO5eeioW2LxRGVZMaTUZec0t0U4h99HZ1Fs1cG+IqaghnMzhapRDNhDzdkALXZ
	 bqnR3jw//0AvITlspQH9rTqjV+FBrdxL9Bf6l+8VflOQ7Xf0mmMFwTKaek8VlGwQUaxF8
	 7bnYXId/uFwoZfUEsb/+eUOEOPSqWw30sGwnw0+L/4rDdwXpAiwtOAp1pzyyaEqm/Rg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910058;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Wrvd7LkaTCQ2YYV2hDcqcP78He/wyuFjIOjol0fD0G0=;
	b=ee7WKZu1rBabV+YVrHF9MPCRCadhGezMi/LM8FzGCzlXtGhXJJbBj1g4GluTV+CybT8o
	 nHHbSyfTxO6xa6ez2gKPsHQ3BDno0KVpB59VL+G5xs7f0awxRm6fAIJNx8HmC0J67z4tE
	 WFFjRc01lpLHDO6HgQJHmsQgiWB9QPmmUIhb36O9ueD9WGcc5mbN5N0mcFHr+uSCCHxke
	 Q8H+elmWceZKkZdS+diVz8ten4zqtRDBv2QC7CokYxRexfzglG0LLzXxvIejXzT+mOXd9
	 X6NCtQwbwnVr7Aj1KYg5T/h7bDNxSyhnk4nvisX9YPUrokyoyZyrXlbv7N4OOSUQTBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="G5AMAYf/";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iCVV6YS4;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD496606A31D
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 13:40:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD496606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=G5AMAYf/;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iCVV6YS4
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BADEvf2097734
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 13:40:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Wrvd7LkaTCQ2YYV2hDcqcP78He/wyuFjIOjol0fD0G0=; b=G5AMAYf/9UHnj85p
	4KbFFCaWuhdiLc/QKV/1U18rgLZ/ASNv4jj0cYMyK9ZuAspgvJQtU0jHSeYpiNnC
	XvU+OKCB7oudv4ZK0cTG/lsB6y24ifXeVuGZquPc/Higum0iAJ8U29a6FULQNQEr
	FMBmFAKqHAAcr8SkDeEMC5MZrKaBNUO+7IWqqjE794FbRB+i/2WMxAfXFwzgHfUL
	2T7+20QVdRCRPIWRCyFQeKdJ78/dv/pD4f0hWe41/wJUL9HU3d9BZFSTA571nt44
	lvmoW6Cx7TMt3JXTYMPq0ik89uPuWPOvVP5gLK3NNcONLmQuDTUoZFiLtAcU370X
	0QqUSA==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfqnghd02-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 13:40:56 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f022026e60so10765415ad.0
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 05:40:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796910055; x=1797514855; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Wrvd7LkaTCQ2YYV2hDcqcP78He/wyuFjIOjol0fD0G0=;
        b=iCVV6YS4bi46ZqRePX87aRLdfcOnzT7m1ngJhtrpYkZTdnhVRUoSiYWMSVAUsJ4yCd
         AQD67iZhDno8D0eybxY3c4UtfdkHkZAIjgJnyo/Eeq50wzQIrr3Kt7e2/FAQLDcW8fTp
         tFgvRQ+h0bZiu6PlcE1syU15TCgf4drzgSr5V7ZXzqaNb1RAl6qSG42OVTGz+2vWrAo6
         8OoRznWLDDrFPKJYrErOYnRR45tTzohYFhGCTrWZCBEqQgkxldHpSM7Eh/zfCBNEcWtk
         F3R+ldjgAc6wwVkWU/G23S3r9kFEvYjgPjPufL4bPR7l+s03DXtjQ29DjqYTp1R6Az4e
         ER/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796910055; x=1797514855;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Wrvd7LkaTCQ2YYV2hDcqcP78He/wyuFjIOjol0fD0G0=;
        b=TZaGceZs+kN7wtH37lnhODwsPT5goKxC8bLO6AlJ/ZggL4yL8EOqi3QDREd4g/daFL
         0DUy+5cNU5GNdvLRk3vQKTp+zq+epzWPyyp/7v2N71Xt3pmeCEEk5nSfsDM0e2pP6s9e
         Dj/SncFOZawH9Yt4BMv2gajuX0GpbBpIF8KpcMxpdaj4bYLXbEcajMwcBh1ifqktc08/
         c4N+d0rr3EJivcVHZg5S7Ac+5FkinvB4L3Ph82VE3abixR8ecGawLwPb2GOgusTey3fx
         0Szup2bf99SOX4B9MOiq2b7nwftEWT7nkfvl+YmbaNj172q7q6U5qJ318Wv6mDN9nXtr
         TVDg==
X-Forwarded-Encrypted: i=1; AL+hErHFn2g2r/gJx1ekAmuTieiV2FST78COuo06aubqw5R1BifIrWDiEkwlZ+2XTPt6qNPYtn+1v77FJ7Q0@vger.kernel.org
X-Gm-Message-State: AB4q+uEMHr1TnGQNjEqouII22hlYfr809wIubntd/rObbghNfBSL2ZCR
	BzvTQykiBqkw2O0hf/NJiKA6D85/8ErwlkNgDiT45bvGJP0odpyHbbi+xL+vWB2sLLUuVoY1lRy
	ax9/77k7QP64K7ESKiP5aegf/ud2qYxtc3oM3jQKhHU2PyFAIV+efH8jn0cPqpc5E
X-Gm-Gg: AZFdTZdYDy1vFffwM59JNPBdGbJHHmzR65qdNs8G/FtUG02/eKxlUORtQgXGNjg753V
	/zDIabKCwuiFO4zo0/MZuymQPnI7poD9URc4BDvbnMllYrBS0OAwD2DxOUXx60b6aErAFrsjHax
	vczVIR6uQ1/hxKaMq+WXxkjwV6Oyttr0E6raPaqJGkCC9AVf3pAXtwvze/l7TnoeF28SCMHljF/
	PpOCKpocmF3cqT9c4DejLi9BN3LfCuWwIjUxANgQtMoUH/oPRgTAQThNw0+rRTIAY3IufAQwp8J
	pdrndiJ7sZ8ST7TpknkFGwZp3K4iUSkoWO4tZc0Jvi5aIaeAYW6u2BOHHWzvURBb+Xp3eb+j5cF
	0VdWAcYwoDXzurZyA1a555CAWoNUER/f+sOQmkcTFAByUCWfxvMhFIJa6xYSj3LEj/5Tk+VOQYV
	jqxA==
X-Received: by 2002:a17:902:e944:b0:2ef:db5d:59a6 with SMTP id d9443c01a7336-2f45734f355mr21772595ad.23.1796910054928;
        Thu, 10 Dec 2026 05:40:54 -0800 (PST)
X-Received: by 2002:a17:902:e944:b0:2ef:db5d:59a6 with SMTP id d9443c01a7336-2f45734f355mr21772285ad.23.1796910054115;
        Thu, 10 Dec 2026 05:40:54 -0800 (PST)
Received: from hu-mohdayaa-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3c58eesm40394045ad.34.2026.12.10.05.40.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 05:40:53 -0800 (PST)
From: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 19:10:25 +0530
Subject: [PATCH v3 3/5] phy: qcom: sgmii-eth: select init functions through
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
Message-Id: <20261210-nord_ethernet_serdes-v3-3-ea7a25e2b89a@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796910036; l=5437;
 i=mohd.anwar@oss.qualcomm.com; s=20250907; h=from:subject:message-id;
 bh=Am70U7VaW7ZqZsoOTOqJeSUsIGhxFmsqGgEXuNNmKy4=;
 b=ywxY+qZU1lYu7axO4nU6fL1lWKlRoXHQlUPP6NKZ0rXd6WS+PXVrMRXT3Kn2LgLdzFRwAskYT
 xIVBj8QR+r0B61DEPG3IMr11uWnZ1ytRl+MopQi8x6yOQ5gLm9PVDvS
X-Developer-Key: i=mohd.anwar@oss.qualcomm.com; a=ed25519;
 pk=7JNY72mz7r6hQstsamPYlUbLhQ5+W64pY4LgfSh9DJU=
X-Proofpoint-ORIG-GUID: bSxqGIyWPtrVtoMg0rDBqc8JIRomGTgL
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA1NCBTYWx0ZWRfXzYTE+PudNBRV
 aga8gPYo14+gSaePjKHqI0HixyRIn8rhmLYmtJoRN+CQMf1ZtRVhA09Bo8oDW1VkDNqfIrmMcLj
 bjcNb6409Tq4XwTjTN6Dc9DlJr9DJaz0LAi4ajWarGMePHTEAqfejGMesVqTLhawmZ1UFPm9B03
 xyohvz4c7aVYdpl9ddnd6nEXGiCKb6BMsxpsbNgVzZNZf0IfYz/rog6d2j8KS80u/gqz5dqFQJz
 D+146koUS8g3bxcRl9ofviAoi8uPVQOfiaFXVaqUkGygVHbxhhY8s3PNfUOPWiiRPY5jefzVtCr
 Q/0oz+MDoV3air25QvlwixDuPWa2kIEhDE6IJj2KDzAWDWRm1SuiwwSROgdzskCIPuSVkxJ6ezT
 HK25tjI+xEuc2u/DZoZ9jarYnW000DCxA77zrR+zkN1WopNymv9yp5WSufxu1XqlnkPobG+1G0g
 qWZmGwlFS+BPe2SYT0g==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA1NCBTYWx0ZWRfX1f8ywVSR6wGm
 r7W0ZZyFHL+gSp5OG9AesIG5b1bE9Lv313K1BVMLnGLuBycpck2mD8conHBoEybeyzPA3tbrvyR
 jdgBICTRv7RxZvjsot0MXpHqI498s+8=
X-Proofpoint-GUID: bSxqGIyWPtrVtoMg0rDBqc8JIRomGTgL
X-Authority-Analysis: v=2.4 cv=S4ZMU4sP c=1 sm=1 tr=0 ts=6b1aabe8 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=eBomPqT8FeqoaQoepuAA:9 a=QEXdDO2ut3YA:10
 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 bulkscore=0 priorityscore=1501 suspectscore=0 malwarescore=0
 lowpriorityscore=0 impostorscore=0 spamscore=0 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100054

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

Acked-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Signed-off-by: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
---
v3: Directly call the matched init function instead of returning the
function pointer; and just use the presence of matched init functions to
validate the current submode.
---
 drivers/phy/qualcomm/phy-qcom-sgmii-eth.c | 87 +++++++++++++++++++++++--------
 1 file changed, 66 insertions(+), 21 deletions(-)

diff --git a/drivers/phy/qualcomm/phy-qcom-sgmii-eth.c b/drivers/phy/qualcomm/phy-qcom-sgmii-eth.c
index 196e9f057387..ca63e0f5e2ef 100644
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
+	void (*init)(struct regmap *regmap);
+
+	switch (data->interface) {
+	case PHY_INTERFACE_MODE_SGMII:
+	case PHY_INTERFACE_MODE_1000BASEX:
+		/* 1.25 Gbaud */
+		init = match_data->init_1g;
+		break;
+	case PHY_INTERFACE_MODE_2500BASEX:
+		/* 3.125 Gbaud */
+		init = match_data->init_2p5g;
+		break;
+	default:
+		return -EINVAL;
+	}
+
+	if (!init)
+		return -EINVAL;
+
+	init(data->regmap);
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

