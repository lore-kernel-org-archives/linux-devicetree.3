Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910061;
	b=SXPMo/JMZBw1Z+IGUV6YWaFR7HX7fNRavesb4mtjf9EQxKmcRY/5PrC35xrOAOKgH/Mn
	 3H1JpmXNAnyFP+v+PxpIbRvAKmzs4bbkHhQKC16OsfoPEPlj8M2GC6q+b52F/6qTRyFy/
	 bch/TUEpWQ/xG9znvfp5kq8/Iy/Qq9470M2ZkcJeT/c8ecbJnIZI7wpeb3ZrSVQ00Ucka
	 XfghL4tp9DFO6CRYzV0Rj+dDLq0L0NQN/5xGNioZcBNJ8I6m5CppaKdfvqXRqTJlU0Pvt
	 YnBzlXOXOCWaN+vQed1mRtZkDz3YESZLzn6vkahN96GGk4E7QvMaa6FE/JMngrBjsEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910061;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=TliiuwHFy3YZkxhwEhACmqeXcSvm2q/JgxWb/wU9FkE=;
	b=ghiLr6UF6QB4Hp3H7BTjanHHJB22VdZ79RvaFpDoN8uP4W9g/mqHTM9L06E2Eefm08Av
	 d79kzX2RFsBmTARfIMKXnDWkWYHJ/DWaoiGShFwf2JkYtYmtIPjnj0y9lM2DMf8iCaB2o
	 2/7fkDEknVe0kgFtI0R+6Rs8IKK2VKbz165KMPl/JCG07XbUXVfU8b0FNg5Oi8tZfL9BT
	 1ulEtEJU7XaGAK9l497Hgwd7PL+jkSX7UJnpnl5FN8MPLWjwBLxjPYDE9WHefSBqs/nVf
	 uW922kXtRjr7+/ZkdeNcwMVzAVFpOrDYFVNyXQVDiORQDRC7OzIeKwSGgh7Sz5a7z2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="kYy/qDb3";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CWX2sZUl;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F143D606A31A
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 13:41:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F143D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kYy/qDb3;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CWX2sZUl
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BADWIQB3177979
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 13:41:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	TliiuwHFy3YZkxhwEhACmqeXcSvm2q/JgxWb/wU9FkE=; b=kYy/qDb3Fdp8rSeD
	toZ0RvJCM66ErdSL8K/z7JLwk5ltEihXZd8XIXIPVzGfS5qvzDAqmmvU7AdNE0P9
	EO6wDbzlSqY/WrqPMADllW0utTNnn2uX8JT9EwlyRIpGKWhmVkdOdhxdw/303v7b
	3HC7tZQurTkTOtNofhmwLrPrfSMY3Eujb3eeqv9Yum/KHJMiBSDvdfJ/81+FuZaA
	s5fm+KcaCnSQP4m2u1lvmAgqIYEyALMTI2Ul1UIRD2pytbAwZeLzhvHK+KrXg3S/
	y2MQuuvb0/2CZDIIMAF2uUoiP9p8QRS1NRlbfAcQ8ut265vOPAVkyfgy4tFk223h
	5gohgg==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfqk8hc0c-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 13:41:00 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f14314e32eso16792465ad.1
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 05:41:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796910060; x=1797514860; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TliiuwHFy3YZkxhwEhACmqeXcSvm2q/JgxWb/wU9FkE=;
        b=CWX2sZUl3WAjS6ANab1lt5j3FvHnvB9mpnw8pLmnG7lTa0s2ru1l1rTezDrbmCIM3O
         ckuCePGhdZ6zQk7V8V+8gEeJWRAnWt21rzZn8xJxHauPyOZGa5bgWwQwIem8IrNwOT81
         GY5vCftLhU4ngnP/2xw7q4aHadPfVIB/IZRfA9JOgGXaqXTWn0vGas1mn0F3zsBVCNXb
         ygsPrUX1tSH+5JOp9ovHbpNii6yUwXmEW712HcHnRmRU5YF3tLEWAKnFA5XTCrK7lJeo
         uQLTBL8jYDec7UTMrUkTB7fKLyQNbhsS7yxhjwwWIbzansTZywl3eXRYs6s+qUfJzoRY
         SsWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796910060; x=1797514860;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TliiuwHFy3YZkxhwEhACmqeXcSvm2q/JgxWb/wU9FkE=;
        b=X3LofAQxUFTXaDphdTvCrGkDixM1Kqa3NCyQCkOqC6mPS0X9XJN55P8PGoAU4WS/HK
         /AfetuSXi2PNoVWn0PZVEymSDb8pPRr6ftZ3WEdqWiHeWqMbhSFoh44bqRBuFqlP85Hz
         fUS0du49B4z7+np9p0wxVtAV/ZyemCuTxsvJnHPm/d7N4Nsf0B4Fu2u69Gn7wRqR6Kel
         Pdifzokd55HDGbx8zTgS1fbKcdaTkBp4wCi1XU/cZlo1TVLlfODumShH2PcXELSmP/t0
         vec/hPlKg2SOCmwd4yTe6pGOlw+ouRcLZQl45b+27qZZ2pAvIyFb/lWQ7S6QbrKzufuv
         gbmg==
X-Forwarded-Encrypted: i=1; AL+hErGijthusXH9AC5sfDGhxJpSJE6jPwoFu8M8v+x3K9G7vgwDpNicEDp1df6OrmmBG7aRiBwQf84f29DX@vger.kernel.org
X-Gm-Message-State: AB4q+uEzMLfs51mVh7H5VzNAg16u7IUVf7wC2FDn+DxCXTZv4NAq5OGq
	SL2B1U0wk4ICv2uZumTbJAC2B3clFGX9aXC1LfW9YCKPMyTS8cOQ0guWhQg61mWh8AC3ZtKa68U
	02dJz6A2knkYKig+FK7FtdfEYsmIJbCh5pPFCc1X4vR2jE8ElUbW127BxBrAYtbAd
X-Gm-Gg: AZFdTZegyR/5d0+0K923UC/wSobIbGliXlbtTdO8c03RHAQh9QeJArlrN1O49g363uA
	4r9KNjNsKi6+EMhnj/mmSuUTVoQUF6XqKUOsy7jwgkbqSYevGGRA697AAk0KXpzeJvcdP6m+qvZ
	OvweaE0qgZbM1MuxogpYYGgeBHsLaH5/wlHiuRIwJaIJz+KJ9m7rAH+nEnk8kFkn+xA3855zwEI
	fjhG/DwS94L3fqv7QOO2THUfKoPlGNfB8+tdbdjr8h3Vi1BhuEKBtyttsnl4yLvwx7amXiEfbWP
	r0UK3j+JzuYWnLn4JlbbmSvjgYl4cECDmL+5ZYdm8yQxhFhctKbYsObsSDQx2J+GtBcT7FqiaKJ
	fT+bCoKoZJlZYK1MtWrpx6EpC43vcPPhWIGqtRNzD9r8lq9+p2+LH1fPhKrzqOvrgCO6wa6NNmj
	4r+g==
X-Received: by 2002:a17:903:1b2d:b0:2f1:8f60:3b88 with SMTP id d9443c01a7336-2f42c572a21mr63644925ad.53.1796910059494;
        Thu, 10 Dec 2026 05:40:59 -0800 (PST)
X-Received: by 2002:a17:903:1b2d:b0:2f1:8f60:3b88 with SMTP id d9443c01a7336-2f42c572a21mr63644615ad.53.1796910058913;
        Thu, 10 Dec 2026 05:40:58 -0800 (PST)
Received: from hu-mohdayaa-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3c58eesm40394045ad.34.2026.12.10.05.40.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 05:40:58 -0800 (PST)
From: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 19:10:26 +0530
Subject: [PATCH v3 4/5] phy: qcom: sgmii-eth: parameterize readiness
 register offsets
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
Message-Id: <20261210-nord_ethernet_serdes-v3-4-ea7a25e2b89a@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796910036; l=5018;
 i=mohd.anwar@oss.qualcomm.com; s=20250907; h=from:subject:message-id;
 bh=QixMl2RggNNO6wBkOO9U8yu4zZ7Xiwn0CDfRi1fEUIk=;
 b=cDs5kRWIzLRzfHcL87Bqo6BQDhXxarPZbK0ssOqTIRhammcRP95vkIV0Px/Ed0VrOw9F/+aZu
 OmWdVXcTMxLBQsbR7Un/wCyRHS76emxZG0XJEJaD2NhKNKfAa/taleU
X-Developer-Key: i=mohd.anwar@oss.qualcomm.com; a=ed25519;
 pk=7JNY72mz7r6hQstsamPYlUbLhQ5+W64pY4LgfSh9DJU=
X-Authority-Analysis: v=2.4 cv=UO1Ijyfy c=1 sm=1 tr=0 ts=6b1aabec cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=cQKIQBoqQgeLGVT08DUA:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-GUID: gKshCoT82FOa_GN4fWbF8oeW9W5bNnDJ
X-Proofpoint-ORIG-GUID: gKshCoT82FOa_GN4fWbF8oeW9W5bNnDJ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA1NCBTYWx0ZWRfX2r1xkVLlTpaD
 5H1URezBhZQJShl4WhAx7zFsN86RIgnTpeTngDlsPu8REoZOY8x3FxJvhaBH0pTijHNY/+l2jwO
 Z3CeJhDXGzzgs+YrTW+Tyl/6pKTOsoswyJ2lCVO78Ni6CmW3CsYUQsBZYl/k8JFcD0nIhUDvxCS
 Ugjft/hN1SqsemWridDdu/VcjkLW97EZ5IY/OddM9poSDdac8O0JwQNybx2XBje5l3kUsSraf/W
 Dv7Mdyjo5tDJtWfAgyKAnPMUqnNBODZFQS9tixFfF5oyp/aafGP7HNNMW4fGxanPR+pOUo2jkp9
 Azjw03/1VLJM+F3TOcsuvnB1/HSWQ2AbhF3l/56LUB8RzNiy3uynNsoXoR0wNmlcxGpAtQEhU+T
 c4ETnut7vJmhlE65Dp3bMhVTrRMp2Pi9aHoTuyv4GmHJXblYXSEucaNT5w/glP3u5PtNkC7Lo9X
 67cA1mdLzal0DaMKjkA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA1NCBTYWx0ZWRfX0t1iEby3Lpsv
 xjGDF9zNxLNstT95qdlJ2lVDZp3jKOqG/G9Aq6c5bpN6/hQFUN4weaxN8mrKrYMEVInLcfVG5Hg
 UEC0Vwlo4GgTzttzrJswkJq7PWLxdN4=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 phishscore=0 impostorscore=0 adultscore=0
 spamscore=0 lowpriorityscore=0 bulkscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100054

QMP v5 and v7 use different offsets for the COM ready and common-status
registers, while the Ethernet SerDes readiness checks otherwise match.

Move the polling sequence into a helper and supply these two offsets
through match data. Populate the v5 offsets for SA8775P, preserving the
check order, masks, timeouts and error handling.

Reviewed-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Acked-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Signed-off-by: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
---
 drivers/phy/qualcomm/phy-qcom-sgmii-eth.c | 92 +++++++++++++++++--------------
 1 file changed, 52 insertions(+), 40 deletions(-)

diff --git a/drivers/phy/qualcomm/phy-qcom-sgmii-eth.c b/drivers/phy/qualcomm/phy-qcom-sgmii-eth.c
index ca63e0f5e2ef..bfa379b54269 100644
--- a/drivers/phy/qualcomm/phy-qcom-sgmii-eth.c
+++ b/drivers/phy/qualcomm/phy-qcom-sgmii-eth.c
@@ -39,6 +39,8 @@ struct qcom_dwmac_sgmii_phy_match_data {
 	phy_interface_t interface;
 	void (*init_1g)(struct regmap *regmap);
 	void (*init_2p5g)(struct regmap *regmap);
+	u32 com_c_ready_status;
+	u32 com_cmn_status;
 };
 
 struct qcom_dwmac_sgmii_phy_data {
@@ -49,6 +51,53 @@ struct qcom_dwmac_sgmii_phy_data {
 	phy_interface_t interface;
 };
 
+static inline int
+qcom_dwmac_sgmii_phy_poll_status(struct regmap *regmap, unsigned int reg,
+				 unsigned int bit)
+{
+	unsigned int val;
+
+	return regmap_read_poll_timeout(regmap, reg, val,
+					val & bit, 1500, 750000);
+}
+
+static int qcom_dwmac_sgmii_phy_poll_ready(struct phy *phy)
+{
+	struct qcom_dwmac_sgmii_phy_data *data = phy_get_drvdata(phy);
+	const struct qcom_dwmac_sgmii_phy_match_data *match_data = data->match_data;
+	struct device *dev = phy->dev.parent;
+
+	if (qcom_dwmac_sgmii_phy_poll_status(data->regmap,
+					     QSERDES_QMP_PLL + match_data->com_c_ready_status,
+					     QSERDES_COM_C_READY)) {
+		dev_err(dev, "QSERDES_COM_C_READY_STATUS timed-out");
+		return -ETIMEDOUT;
+	}
+
+	if (qcom_dwmac_sgmii_phy_poll_status(data->regmap,
+					     QSERDES_PCS + QPHY_PCS_PCS_READY_STATUS,
+					     QSERDES_PCS_READY)) {
+		dev_err(dev, "PCS_READY timed-out");
+		return -ETIMEDOUT;
+	}
+
+	if (qcom_dwmac_sgmii_phy_poll_status(data->regmap,
+					     QSERDES_PCS + QPHY_PCS_PCS_READY_STATUS,
+					     QSERDES_PCS_SGMIIPHY_READY)) {
+		dev_err(dev, "SGMIIPHY_READY timed-out");
+		return -ETIMEDOUT;
+	}
+
+	if (qcom_dwmac_sgmii_phy_poll_status(data->regmap,
+					     QSERDES_QMP_PLL + match_data->com_cmn_status,
+					     QSERDES_COM_C_PLL_LOCKED)) {
+		dev_err(dev, "PLL Lock Status timed-out");
+		return -ETIMEDOUT;
+	}
+
+	return 0;
+}
+
 static int qcom_dwmac_sgmii_phy_init(struct qcom_dwmac_sgmii_phy_data *data)
 {
 	const struct qcom_dwmac_sgmii_phy_match_data *match_data = data->match_data;
@@ -252,55 +301,16 @@ static void qcom_dwmac_sgmii_phy_init_v5_2p5g(struct regmap *regmap)
 	regmap_write(regmap, QSERDES_PCS + QPHY_PCS_PHY_START, 0x01);
 }
 
-static inline int
-qcom_dwmac_sgmii_phy_poll_status(struct regmap *regmap, unsigned int reg,
-				 unsigned int bit)
-{
-	unsigned int val;
-
-	return regmap_read_poll_timeout(regmap, reg, val,
-					val & bit, 1500, 750000);
-}
-
 static int qcom_dwmac_sgmii_phy_calibrate(struct phy *phy)
 {
 	struct qcom_dwmac_sgmii_phy_data *data = phy_get_drvdata(phy);
-	struct device *dev = phy->dev.parent;
 	int ret;
 
 	ret = qcom_dwmac_sgmii_phy_init(data);
 	if (ret)
 		return ret;
 
-	if (qcom_dwmac_sgmii_phy_poll_status(data->regmap,
-					     QSERDES_QMP_PLL + QSERDES_V5_COM_C_READY_STATUS,
-					     QSERDES_COM_C_READY)) {
-		dev_err(dev, "QSERDES_COM_C_READY_STATUS timed-out");
-		return -ETIMEDOUT;
-	}
-
-	if (qcom_dwmac_sgmii_phy_poll_status(data->regmap,
-					     QSERDES_PCS + QPHY_PCS_PCS_READY_STATUS,
-					     QSERDES_PCS_READY)) {
-		dev_err(dev, "PCS_READY timed-out");
-		return -ETIMEDOUT;
-	}
-
-	if (qcom_dwmac_sgmii_phy_poll_status(data->regmap,
-					     QSERDES_PCS + QPHY_PCS_PCS_READY_STATUS,
-					     QSERDES_PCS_SGMIIPHY_READY)) {
-		dev_err(dev, "SGMIIPHY_READY timed-out");
-		return -ETIMEDOUT;
-	}
-
-	if (qcom_dwmac_sgmii_phy_poll_status(data->regmap,
-					     QSERDES_QMP_PLL + QSERDES_V5_COM_CMN_STATUS,
-					     QSERDES_COM_C_PLL_LOCKED)) {
-		dev_err(dev, "PLL Lock Status timed-out");
-		return -ETIMEDOUT;
-	}
-
-	return 0;
+	return qcom_dwmac_sgmii_phy_poll_ready(phy);
 }
 
 static int qcom_dwmac_sgmii_phy_power_on(struct phy *phy)
@@ -459,6 +469,8 @@ static const struct qcom_dwmac_sgmii_phy_match_data sa8775p_match_data = {
 	.interface = PHY_INTERFACE_MODE_SGMII,
 	.init_1g = qcom_dwmac_sgmii_phy_init_v5_1g,
 	.init_2p5g = qcom_dwmac_sgmii_phy_init_v5_2p5g,
+	.com_c_ready_status = QSERDES_V5_COM_C_READY_STATUS,
+	.com_cmn_status = QSERDES_V5_COM_CMN_STATUS,
 };
 
 static const struct of_device_id qcom_dwmac_sgmii_phy_of_match[] = {

-- 
2.34.1

