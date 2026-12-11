Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796997474;
	b=eGn8odFu8wOy6fdKnoVDeX37hj7pwlYLiKptQhvTzhIO/h56v+rXnglgSDCvU8MpuKkP
	 WMuelqP0iKFop8Q/wwhA980k0fVFrkbng/mqoq6J8FYC5RAViQ/X46b93XTY96x0TgLNv
	 t3iuZ0D/5ZdGZk/3WjMG3Dpc7WLgkgY7QUfib6HVjixSzld+JSzn/qeqYF1FiHOSQbtic
	 VBFaehOAhw9gWUrNh8z0u+0gqJ4sw9bpCzh9KOG5dYEQno06yoo6Xeglv5RxVIm9+hRP7
	 YDgKrBSOPFED852y1RT7EsLUjjo0lhUEi2YJ2IhpyDSn0GnOJCQsQ1+fgZVJ3YRzC4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796997474;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=y0AcmW9vGAj/kV0QCs2K3qP5wAVpMyW+sRs96LegKQ0=;
	b=0uvg5eCGNMHrk+5Dj3p0y+f5DnUBEO0ydBUV21Z9EJIeASRoK5AI5YWbgSFogQUoXV3V
	 d5F7Ol8CcDZMgPticGoD7qRjuW/whFIeAP/uG1w+CoCWW2kUyjGFMIi0JhQREa0UBDqTz
	 oqMNE6WgDpCbJc6/SSe63jMMGlcd5i5QSM/4n9At3RXeAemRO8Mar2hhGinTs3G4ghEqV
	 fHbF8g+f43sbHIsWiVA5Fd8TzvdHZt3GFvkzhelHZASrraZiEb8B15S4wLwO7fkPXRVLb
	 i+I0IPyF+cCWuWuit5xEKEz2O+H1NWGiYVRAbUT4X5UTwiJ9flokJU3v5R22g8vzBvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="VN/0OzWS";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DdQjpbPH;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC026606A31D
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 13:57:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC026606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VN/0OzWS;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DdQjpbPH
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pBQv2380282
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 13:57:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	y0AcmW9vGAj/kV0QCs2K3qP5wAVpMyW+sRs96LegKQ0=; b=VN/0OzWSwrqYGRCP
	gHq8ZyJ6mYAgDXDilRn5fX9R7HHopsMQtXKW/stnpyo00K7QbjOH4L42jR6uh8Pe
	d7zYZtWy+U+B1Elc/v2j/11PQWy/f4QleY1v9JJpRAxTRK9rXSyoTGL1hyHENI0o
	uTVtGJo2HTpUgb5zIFW9c6SGRLjw4OlkCPp2P9BaJzEE6nkDZWdCf+97+TSsmKla
	Lqgg8rd8/LgSpLNjx8fIsJtSa319TjypI2ySBQVVe3+P7rGYcSp7xXRKuvIV8j5w
	IZ0eT3r2YjaQVyNI/pZ/atLgqpDKgTdqs5hIRPaCiiE95Nd917B3p90UyS8Vd1PJ
	/h4wdQ==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg6fbamrf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 13:57:52 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8b930598cf0so2124821b3a.1
        for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 05:57:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796997472; x=1797602272; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=y0AcmW9vGAj/kV0QCs2K3qP5wAVpMyW+sRs96LegKQ0=;
        b=DdQjpbPHPpiiDgsTOGGWCSg7bCqKFg6NnLjViGpsHQQsW+IoCKVJ0tHKGuGcPrp3Dt
         4i25hdUgPbAVB6BLGMV/h9eDSyER2xfbPm/Is+WuagSUIC4vVPi22wVmghs8Grp3Y2N8
         IvePuPm8crIEZflbUW8rhotqIBJSZRH9F3oFyYkszVb0cFTHitfCOuAP0nv3co5CSdU6
         DA+gFB1W9hkwcpUYdX2fHZ1qn94ncqUEXcu7sil80puOBxnLHsjH83RLftGv0Aa8z+KN
         xZ7rDZAk8jTbNYmoCAc04+LYOjZiii78cqP2baYNQe6ih+Tt2vgr22EUMrNWV26e9iwG
         WCDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796997472; x=1797602272;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=y0AcmW9vGAj/kV0QCs2K3qP5wAVpMyW+sRs96LegKQ0=;
        b=PVNLAlkooK45xNM87SkEwpTVL+EEQrOeOa8hAMzGtgrLr331mJvZhsFpBLU0Dlhbsq
         p1trV0aK2I1CWEGDRibBnXGu8jk8Ct8RBRy4tbQCayv+YMeXBY4unGj2vwa6YY1xRdcD
         CvvPHknDPR4lb7I8QlmW2+bAvImA6qD14gHPvxTi7JKv5CT5Bx8hLzXGDd0CwkQeFqeH
         DccU4eNkUxxrqbMdjwUNI3xWUUBGRLyVMHxVOEYkRvJqmHntvykGWH5ToM3ndtlabfyX
         SXQsIcGELOWIni1VmiWtTrlDan4o3AIdMVK0QpkViM7NaMmXnqBpWzZJSnc+h2IGkSvF
         nHhw==
X-Forwarded-Encrypted: i=1; AL+hErFUxo1CylWyTwNJolwnhNefaRhG9XAxosv7xHNVx+s1knbUWe5E6jSRhjGZNAsv8WQvaOjdNHtw+yt5@vger.kernel.org
X-Gm-Message-State: AB4q+uEyq0BtMmlCXwg2+K9DnkP10WTuSdWbd6HxFkTgYN7oEN6+e+01
	7+euEYUdhun7H6G1Rh+MAmjRrjDsd3OjdokQbEJ3kmpm2seJDp0Nniw22Tknn73GPe9MijsjpRs
	4tIhRB7icv98M8uUJnVJGMNi7DHt71ezPI7vamEREsJtr2Qx0BVpI4LX112Ie0dXh
X-Gm-Gg: AZFdTZdGMvkzyzPm30tEaEYDWZFJLhfNibFdBGMawls12qtXdwKbp2l9s0utTYLcnSr
	tb5Pu3G6KYjqS15QtpEvYMZ1FEY5/87cjWi4irPqsO13EMj/5dfTPtflehW7pqzWLBEHvsByeqj
	2Pd/3GOy5baJ0g70FOHugXiWeaUyklPgBrdkdf6LU3p37bLKIVBYwsUiqIPeq9ffPPiU3N0nBbJ
	A3Nil7BmPPMHDx5ZBoGOy5pGEOtm0LYTfz+Va4gP1ApjtDEMsbP/QvJ+Q+CVPXVlj0DR3AYvmGR
	vN5NIz9SEJOasAMyjW4zdjGMUBSZivblKWON1BkiCYT12lL5644bcJORsRwUCPgvQggUVWR7p/b
	fXz66rfCWdTgkGG6Fmf4zimlxppns+bXpZdEkFAaK+0K8f2Z+Z+jerWIgDEQ7BBHxe3B8mrViYP
	WtTbw=
X-Received: by 2002:a05:6a00:1ac8:b0:8e2:6033:bae1 with SMTP id d2e1a72fcca58-8e7c8386e50mr3069861b3a.28.1796997472110;
        Fri, 11 Dec 2026 05:57:52 -0800 (PST)
X-Received: by 2002:a05:6a00:1ac8:b0:8e2:6033:bae1 with SMTP id d2e1a72fcca58-8e7c8386e50mr3069839b3a.28.1796997471548;
        Fri, 11 Dec 2026 05:57:51 -0800 (PST)
Received: from hu-mohdayaa-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e7f24576b2sm1913643b3a.37.2026.12.11.05.57.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 05:57:51 -0800 (PST)
From: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 19:27:36 +0530
Subject: [PATCH v4 2/5] phy: qcom: sgmii-eth: rename QMP v5 initialization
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
Message-Id: <20261211-nord_ethernet_serdes-v4-2-b33a962f5daf@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796997458; l=2240;
 i=mohd.anwar@oss.qualcomm.com; s=20250907; h=from:subject:message-id;
 bh=VmGWo3Dlmc8JcJoLpY9irmW9KslYEHkDodxI/FJfoB4=;
 b=0cyDhI0ngDjhCIQQyzxeyQRVOldfkBfH0cqZaGyPv0IF/wb7mPZFVF95q42MKSMmaoAemMx22
 9lbS+5Vfie4A5mCD3rQMK49eOmQUyUhLHdDBLHb6YM8ccx+fSXXjaK7
X-Developer-Key: i=mohd.anwar@oss.qualcomm.com; a=ed25519;
 pk=7JNY72mz7r6hQstsamPYlUbLhQ5+W64pY4LgfSh9DJU=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1NSBTYWx0ZWRfX30s1mueMlF58
 b9gD8IzsmRWNWuf/DYalMJGO8i2zU53i1kzFomndpxgdsMWX2jeq16pMVj1wgsioZa8FDql9l78
 uu7KvpcAyEyzzc4/3Ow4FKSi/iYoWMg=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1NSBTYWx0ZWRfX8TaA5ilLbpJi
 a3iNq3McYOtHlLuXUGtsGQxcQGMfj5F7jFNFYmQC76hULNGovnievrPxe2ZhTmcJLTowVzRy/ON
 DQjrJp47NFAFJm8ZnrqtrwY3v24b7Hnxkz1qY8cQ4evhIb9zYoZsKjYs171i/WOL5MdDhda8Rgm
 JGdUsJRgam6wZVfECQHZwMQPqpvAiXSN4RRKWluw87NEAXvzqLxFo5MiXQxYQZh48BSm4QQ4SWh
 WVoP9OPS1VlXL+tRANJpH7qwnM9p/IsOs8oT5+6F/ldI645ChPMudT9Whu6EDl/cbFvfVYyGbvi
 yWDlPARxV0EqpozUeKXlen5+2p+fGaqRAFNQ/LLADTozVK6OcrVThK6iZt4jfxUbXns0yBcTwKF
 eKwBhjoa+c92d10bT7nyp6fzI2aeXJ9KUYwf19onuFoFIb47vQU/YXwuWUQp32RYD63iDyUNBzN
 5B9pDJEoGTX/aFB6kCw==
X-Proofpoint-ORIG-GUID: NeISNXMqj9KWOafQuIynioMNV45Lz9yY
X-Proofpoint-GUID: NeISNXMqj9KWOafQuIynioMNV45Lz9yY
X-Authority-Analysis: v=2.4 cv=BvoIUoX5 c=1 sm=1 tr=0 ts=6b1c0160 cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=zZWccB1oIlK9ZdiQghMA:9 a=QEXdDO2ut3YA:10
 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 impostorscore=0 lowpriorityscore=0 adultscore=0
 malwarescore=0 suspectscore=0 clxscore=1015 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110055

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

