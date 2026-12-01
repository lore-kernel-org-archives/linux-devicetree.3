Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796155196;
	b=Q3PGMnsM5Xij6wOYGcf37za8O27OPl1mPsEdFf3lXRZYdwXNKUNo8wYEb4okcOqLWVXo
	 QX6PBGeJq33r76Dy0a6EwiswVkSjOM9qzEW9Ol/L+hX2ycIw/CIt02m7XxYTTJLy2dquF
	 YeybdFk2Xz1mGu2CtBNL/2uk0eLPPwc1Bg0561KWgtWmqF556UZ2GzEfiQhK3locgQzWl
	 LkEme6Y6fHIVkEmDVlkBYk1UgIepQg65oIWsPfvrkF8hioRXpagTmgYOKU3wibwP3LSO2
	 AVfCVMwj9G5hLAfjfKlFbRTLRpOeA3N0aMSnIRgD+5u9Hd+Aj1wboXfTGY2CMAxcaag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796155196;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=imb1tfh0OUKLRlYwp5rqeGH4CeeP0TIg+8gpvaN6K04=;
	b=LawyiB+4o4MEC7u6GIOHgipQpq6reKP4staxYaafnBU6Em4ACuRVlZJzXlyIsART9GbQ
	 t65D048+O+plCKDZ6n+crzVuNp41o4NPJLxl4Li8cFXvzZ1hKxEWJX057jMCoWJCTSj2i
	 jgZJYgQNsJzde91u2Hs9ceRAQVgOBZQZ3rnVXCOh6J15Dhhz3pPmxuvn1r8/cWkU7csJO
	 fISEl5B0sQUdnhgJc4WEOXDgJ3h4Z3BK4yO+iwsg9wAKw73d2ACYU3z50bSLKkJRWr6MN
	 4UCx4Hd5ahG3KgHSETCGU/3EwBdZoa4Mo75r6vJAp1nmSdb2z7VsqbFAHO5X6Kn+dew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aYRyqP6h;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="dXD5/G0x";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C26A606A31A
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 19:59:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C26A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aYRyqP6h;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dXD5/G0x
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1JcpSt2196289
	for <devicetree@vger.kernel.org>; Tue, 1 Dec 2026 19:59:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	imb1tfh0OUKLRlYwp5rqeGH4CeeP0TIg+8gpvaN6K04=; b=aYRyqP6hluwdAmX7
	4RrPwLSVM3miMYyBK11lRO78vQ4Kikckf7/Jaz2RFuM8YF5VPGVYXGmLowhDNheV
	E0tvd0BpmGHcM7t2/Pqw6u8eYcPzwozTmatG/+kOUbhY6xPEne6C+HToq/FN4qF6
	8uoFinB2vSqJ2hLU8mk3skL0drR79ZzavV5qa0ipka7ZoQulUZOva4Tc0OgA6W/1
	O5GavcHV3rQTM6BBZv/miEJn5oUHQGpSQ7JPDK+tW+PnHFhXSmzsnJTkWPBN6cTb
	PrLD6MmlYQ+vR2aQ8lw8AAZp4Kb14dsNTHkt+gw6e98RWsVUFMJA15MpjPwaF5ux
	7srV3g==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4k182g7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 19:59:55 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-341eff9e381so17756645eec.1
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 11:59:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796155194; x=1796759994; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=imb1tfh0OUKLRlYwp5rqeGH4CeeP0TIg+8gpvaN6K04=;
        b=dXD5/G0xBHXanq/ML1jXB0xTU/+4dSgyQTHXfBT6OknXY9jICPjC4l43G0QWP/vdFv
         NE/vzj8di34ShRVTfAIoSdHN39huY2/+xUEova67WdNYovqYfZaSUubIDiKbwpcPAudB
         ot4BIPza3eZ8Ik79AqH3IhPbrGBRBvLhBvHdP1OM7poFiOBXNhgkhpdKtCup9tBYD+s3
         OI6QsqVddbOpQ5TAlwSno2slb7sKEtRfh9X0YindoeeXg8dC9iNittA6yOwqv+Gs0nWR
         NXYSLYYJryfDGbrg63MD2ghHaotrW8MwVjA2sGxJv1yK5BTWJZYtfFRWX5nEe9PMKHeX
         xrpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796155194; x=1796759994;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=imb1tfh0OUKLRlYwp5rqeGH4CeeP0TIg+8gpvaN6K04=;
        b=WXCmmcdvkHuT+7Cn9VLFnYk7ix49D+1C/diM7ndLF3EM9x5wdPLDkKZD/MVNIyKZ0A
         EbqSVObebnxur3nNf8fTMm03+dSnPZvKt+DKhNzIH4dgZdgJbE9lR2BmIWDDi1qTaJt2
         oWyyYarDLdzHtYUoCfL9TsfPu5IYaCfE/UfVvlEkmGT1XvdZ0/5RlAKa8cbkcPKLKtzQ
         nln138xFB7bUem6iQXq9MpHN1DhhiNOY/rosowQxeEhTiB6QznoRNfqVHh1CSiQmaM17
         /c9YAW0kxy7r8dnWUYSQToXnywl+RWVozN65o3iabN2mgq/3xZa8Om5A1Vpjl80TmeB2
         mQUQ==
X-Forwarded-Encrypted: i=1; AL+hErEncqFgnKLq42TQo1AxjSgKe8uNdtyE+qjgm70sWQcFPnOTgPVIwnzbK2SbjnIU3mxfAKIIEosDMGiC@vger.kernel.org
X-Gm-Message-State: APuU4Z+bNyCmONrZbkJI8ba2B77JixJ7D2KesKotDIkDZNgU9Oo8JPPH
	0O4x9gZnJKCEryWuLfsDq8Upezb2NIv158ol90xQVqryYmUEU4By+mgAMwacFv4Aba70j2HXXDO
	HmjQyu/djE/qtCIn49bA9lDiICrbunDtGYqUza9Geyg733epLaWyk2guOTyabe+Od
X-Gm-Gg: AZFdTZdl0tO166BnGThlOX73Ozr6Exv5zChFRJNdlKdXqKz/HYV8WByAeWg3nX3/rjF
	q2quOAZTsyDjOaxWHIYwhBfnFIiZt85PSA+bUDWsIPreJajpFeD6QV6kIioVLcIMrY27KFy6raH
	oXUKpvInd47RxMwd5SAB73k0Bmtv8mkwHsUq4Y3seoGkprptmF9syD+d/toZTjNJCzNIZgFwjoc
	pj244yA9VAyMJohDaiCGR/wJ5hjadH+AMoLGZs10SqdbaHf0aJNzp3/Mrf7q/prgs8qG9+vji0F
	1bHxMs9+YkfAHesA0hvLk5cZSeRGtHMv2fY+XfFb1CaQpAUCLW5hZDMElPpneMcF1blpYxhuBJn
	xQDP22aqe9vdbQrfcYgFBhI0keyvm8KxCDAO9AHaeRsF0dru3eKMLVyheILFET3YxzeQ03VN+Ca
	4xVJw=
X-Received: by 2002:a05:7301:211a:b0:373:5561:8d06 with SMTP id 5a478bee46e88-38570c36e7cmr33407123eec.37.1796155193942;
        Tue, 01 Dec 2026 11:59:53 -0800 (PST)
X-Received: by 2002:a05:7301:211a:b0:373:5561:8d06 with SMTP id 5a478bee46e88-38570c36e7cmr33407089eec.37.1796155193166;
        Tue, 01 Dec 2026 11:59:53 -0800 (PST)
Received: from hu-mohdayaa-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38707b612cbsm47473879eec.4.2026.12.01.11.59.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 11:59:52 -0800 (PST)
From: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
Date: Wed, 02 Dec 2026 01:29:13 +0530
Subject: [PATCH v2 3/5] phy: qcom: sgmii-eth: select init functions through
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
Message-Id: <20261202-nord_ethernet_serdes-v2-3-95bb41a719c7@oss.qualcomm.com>
References: <20261202-nord_ethernet_serdes-v2-0-95bb41a719c7@oss.qualcomm.com>
In-Reply-To: <20261202-nord_ethernet_serdes-v2-0-95bb41a719c7@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org,
        Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796155176; l=4905;
 i=mohd.anwar@oss.qualcomm.com; s=20250907; h=from:subject:message-id;
 bh=pM21n7sqz5+SF2+niEtYxvBOPg2Uuhq79Q26Q281xhY=;
 b=k10I/Vb0E3wJTdCM2c4Fp8PfX4+nGWnoVnDCc8ueEZGzz/ceFldEjeDNUj2ucNYk8VePlLglW
 fjdnGz98NfJDpDtAxSM9HwtHaWJ2BWABRz4svGL0ArO03c0R4lwN9uo
X-Developer-Key: i=mohd.anwar@oss.qualcomm.com; a=ed25519;
 pk=7JNY72mz7r6hQstsamPYlUbLhQ5+W64pY4LgfSh9DJU=
X-Proofpoint-GUID: OKgk3D9n3lQctDawDSf8IwQmCMZgrCE4
X-Proofpoint-ORIG-GUID: OKgk3D9n3lQctDawDSf8IwQmCMZgrCE4
X-Authority-Analysis: v=2.4 cv=F5DC5ahN c=1 sm=1 tr=0 ts=6b0f273b cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=WVwNEp7YhU07apHQcCgA:9 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA3OSBTYWx0ZWRfXwX804q49Juf4
 sZ2x7RigC8GJq60Nh9a4kTz82prRiZWwP6CUWlZGhEfP3l9L0V7JZnwCY5fs3xDXeZE53uvlTmr
 ueIrz1rWrKLtahYJX/PPtYp0xwylv53mHRRDxUXh3LDU+Ac2LzRjzmlNPQJcGj05qg0b3lpz+Mk
 5kPRthJdDtyEBpae+TIyXuIvWsDdnh+x3W8bYPEokU1bDbP7kzyweYYRDR60N0SRAlDJdZzSiQb
 CPi7SBnekJZAZWxQDaZeh9zRXvtArZ+pV1WU2BrDLIwODB6NhOOplMytmJZJfIAjxLEb6AreSrB
 9LMSaxuC8c5xq4E8uj7te2ZfLo88yIxI6IEUHeIvLPuo1mepycFWDuMJJRe2Ub9TAVLa88Zb837
 pO2M679JtlYVlkEY7KLeMYIFSUBL9ifIh5a0pOOF7qzoI72wjnEXlQZlXz6kX6xOjVyavfFEHDy
 d4DFg7IeKFb+RaDBdag==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA3OSBTYWx0ZWRfX0yTwmSKgmjmF
 Okkc7hHuljj/vEtN7f6AeKcT+OXSBODEUd++0uHYAHsCCfyw9p8l4qUOQGvUPOKFdfjZ789ou5Y
 7hQaMXu9ugBnJpuLDYPxG9IOeHVH4mo=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_04,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 malwarescore=0 lowpriorityscore=0 impostorscore=0
 phishscore=0 priorityscore=1501 adultscore=0 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010079

The current initialization sequences use QMP v5 registers. Adding
support for a new SerDes generation requires selecting its sequences by
the compatible.

Store the initial interface and per-rate initializer callbacks in match
data. Use a selector for validation and calibration, rejecting modes
without an initializer before accessing registers. This also protects
calibration invoked directly or through power-on.

Populate the existing SGMII/1000BASE-X and 2500BASE-X initializers for
SA8775P and retain SGMII as its initial interface. Register programming
and readiness checks are unchanged.

Signed-off-by: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
---
 drivers/phy/qualcomm/phy-qcom-sgmii-eth.c | 76 ++++++++++++++++++++++---------
 1 file changed, 55 insertions(+), 21 deletions(-)

diff --git a/drivers/phy/qualcomm/phy-qcom-sgmii-eth.c b/drivers/phy/qualcomm/phy-qcom-sgmii-eth.c
index 196e9f057387..25e49f2b6824 100644
--- a/drivers/phy/qualcomm/phy-qcom-sgmii-eth.c
+++ b/drivers/phy/qualcomm/phy-qcom-sgmii-eth.c
@@ -34,13 +34,42 @@ static const struct regulator_bulk_data qcom_dwmac_sgmii_phy_vregs[] = {
 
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
 
+static int
+qcom_dwmac_sgmii_phy_select_init(const struct qcom_dwmac_sgmii_phy_match_data *match_data,
+				 int submode, void (**init)(struct regmap *regmap))
+{
+	switch (submode) {
+	case PHY_INTERFACE_MODE_SGMII:
+	case PHY_INTERFACE_MODE_1000BASEX:
+		/* 1.25 Gbaud */
+		*init = match_data->init_1g;
+		break;
+	case PHY_INTERFACE_MODE_2500BASEX:
+		/* 3.125 Gbaud */
+		*init = match_data->init_2p5g;
+		break;
+	default:
+		return -EINVAL;
+	}
+
+	return *init ? 0 : -EINVAL;
+}
+
 static void qcom_dwmac_sgmii_phy_init_v5_1g(struct regmap *regmap)
 {
 	regmap_write(regmap, QSERDES_PCS + QPHY_PCS_SW_RESET, 0x01);
@@ -231,20 +260,14 @@ static int qcom_dwmac_sgmii_phy_calibrate(struct phy *phy)
 {
 	struct qcom_dwmac_sgmii_phy_data *data = phy_get_drvdata(phy);
 	struct device *dev = phy->dev.parent;
+	void (*init)(struct regmap *regmap);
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
+	ret = qcom_dwmac_sgmii_phy_select_init(data->match_data, data->interface, &init);
+	if (ret)
+		return ret;
+
+	init(data->regmap);
 
 	if (qcom_dwmac_sgmii_phy_poll_status(data->regmap,
 					     QSERDES_QMP_PLL + QSERDES_V5_COM_C_READY_STATUS,
@@ -325,15 +348,13 @@ static int qcom_dwmac_sgmii_phy_validate(struct phy *phy, enum phy_mode mode,
 					 int submode,
 					 union phy_configure_opts *opts)
 {
+	struct qcom_dwmac_sgmii_phy_data *data = phy_get_drvdata(phy);
+	void (*init)(struct regmap *regmap);
+
 	if (mode != PHY_MODE_ETHERNET)
 		return -EINVAL;
 
-	if (submode == PHY_INTERFACE_MODE_SGMII ||
-	    submode == PHY_INTERFACE_MODE_1000BASEX ||
-	    submode == PHY_INTERFACE_MODE_2500BASEX)
-		return 0;
-
-	return -EINVAL;
+	return qcom_dwmac_sgmii_phy_select_init(data->match_data, submode, &init);
 }
 
 static int qcom_dwmac_sgmii_phy_set_mode(struct phy *phy, enum phy_mode mode,
@@ -385,7 +406,11 @@ static int qcom_dwmac_sgmii_phy_probe(struct platform_device *pdev)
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
@@ -419,8 +444,17 @@ static int qcom_dwmac_sgmii_phy_probe(struct platform_device *pdev)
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

