Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797380807;
	b=5T/Qpfd5AM/LOnjYJWBDeGhO+AiK0uXpaYt87EqwvxEhA5v36kicU2nTY3rIXOGfmTiv
	 K+vzfHKJ6SgIoI0bq/YtXZPwJSEfpDctu84YPfOVOWNnz7dq9WA0XiZ11lGfoykkRKLtI
	 ijFi+j3dCIwGxTi35MxU9JUzaysaPRP75vAQawVc9EL1t+I5BOx66qotn2e5zAuoPxCAu
	 XJbQtnzSD3X6WPn+hswm1ovWXKRiyi/QqDr40nSK52m+EzIFJ+d994Lg0cs5Fnfkv2YD6
	 3ABKs2ZnbBBsX0K1mplr/ExfRnmgNsDp2cHPcdE6xmb8BGW6VmpjqJo488V7cvlAwNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797380807;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=RIJEwF2tVG199+TMog912aCNQ8PdSdbEPn+djhs6Rt4=;
	b=ZcM0AzELM/uCumYaISWJCeX+V+h9Xs+orhpQvXfaMPdc2ulblyDrQuHLXbmiVKWQaMBT
	 tBpx3D4lnrE7p5FQAJz1N9hw10eJaSoMEP3FEY5OPeZ37hRxAE9I6iUmJGo64VFPbr/25
	 Ug+xZUb5Gb/M9D+TrsoPsVzQL1ZsUZ7ep3afv71rt1JZHwddfDkOQcES2S8v+XlJ7Iyxn
	 6g95WNd+At0A+iaHtA/zs6FDHOgtSGDAD+fn6XSpQiYt8HTUcoTH3wQ0ODF6RLnJeOWbd
	 h5LVyEbFDv1Wy1N/hW4WT8v2OZpi781s0HcXurEJnCwSyfKxfkKOxFOJ9iaeZGjixhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=et0wC5Bg;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PIMy7JZV;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29A46606A321
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 00:26:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29A46606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=et0wC5Bg;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PIMy7JZV
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFLGJ3D412734
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 00:26:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	RIJEwF2tVG199+TMog912aCNQ8PdSdbEPn+djhs6Rt4=; b=et0wC5Bg+DktG7Za
	UsYzZwX3pWZhpL6GhTmqDDFkaXZRSypGzsYjH9yGmXLtB9XEEJbG4yWW903rGpz1
	FgS5Y6mN6EmUNO7DzfIWmOyQjI0C7N4Po3j1HSs0JEyAy2JN96y9Bc6tBdje28D4
	WkTwfm7fdACsYvXgIdEG/+d1wpag9uYx3r+One61zRwoAZf5FliLl/rDjaWAj0js
	pyDW14Pj2XbeQtX2dZADoNe2Q/qlyszd7dE8M8bi7jVMYrjpW4OK3olVgE4T+/7G
	crrSD0XKoX1ihDXfjPmARMKYKoUxasQ/xEQLBW3RQ2omR5GF/sfj2QXehSeW4ATF
	rNo1ig==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkbn50x55-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 00:26:46 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55e8d663d7aso27070331cf.0
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 16:26:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797380805; x=1797985605; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RIJEwF2tVG199+TMog912aCNQ8PdSdbEPn+djhs6Rt4=;
        b=PIMy7JZVztCKqvPkKV/qtOu8j8B3SYOkN62yTsXag53j9sSz8LiSZOLnfPDIOjwmme
         5Ei6VWZSn9qpFD12vKX+KAl65SyZ7hcoeWxnPDCQKtipoEpeL617gWpoALzv63BnY3Nz
         db3yuhZs8uIBgf4AjwL1ELQ69/njYq+6rshFXLvD6suNGm3pEtQ6wP13of2+82xwcIwm
         xpujvcUg6LX6SEx4MdEax2UPG81J0rFPpLEtN00L29nwAC3ZaecI7JMvHfyfheyUpVqi
         yaxCY2S+sq5gOJooL8fWhJPusuXid4d7NLmVSup99OinI/r6KdMkQuRyBdJq+1ng2/ME
         TVfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797380805; x=1797985605;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RIJEwF2tVG199+TMog912aCNQ8PdSdbEPn+djhs6Rt4=;
        b=Zc5BmByWxOQf4p5kUhx5pXPLKAfRBYsTP1fY94p8LA/2aFIYMDzS7nZG9FuZ7fyvV+
         G3yd9/tdrQ2EHvgPQFTo+ICHadT0Q9rS7J2Zxu+ZhMeJjYhToCSq11ezNmjuGriVPfpy
         kA++hLA8pt8Nn+jIna2Lwi2gXNpgahldivYS2ZznxtRbxKAuSgLXDW+8zihAyiH2Qv8z
         Rh4chBNP9DzC09rj37ci3WPKHpHmdaVFwxkGZalxszh18JDoKaNQSyD+feZP/56OLHFT
         AgeC9RlbLv/XjaiXouNIc4EdbuMVqlRr0rcSj6Uz+LWhbgi2uh3Kj1uNoNYbW+yWHtUT
         rhOA==
X-Forwarded-Encrypted: i=1; AL+hErH7AptaFpLIlgpKMqUGl/BY8uuYBR7QgcObXTeO83i6MeJmj/Qyeun/mxozox4ymzAMQqskJ7D9GCS1@vger.kernel.org
X-Gm-Message-State: AB4q+uHy3CklxJvRN+X6prr08dPvfkoqnRGePGTNbYbgqxxTUHWflP3X
	YNFu+x55GH3as9XDjVvLK9uNWmDyLa/lE61CdJ7t0aJziExWC4OAy9sD6c9ZVzHdbvXWyl+15wN
	On3Xh4t1GpwswFHfpNffVFDnRe3v7kPLtumCLq+WNcLjqWBzCelPJFk0WAM7v18lE
X-Gm-Gg: AZFdTZeIuTKeaklotCxGFnMlpKX6WYDlZTgIJ6QCO2a9izooNHSEsexyZUSno+IRPqa
	6/F8br1WvxV6ifqETwoonZWXzG9m2ETQkg/XlptO6zK6tGsNenx+H61UVwjNwGaeAAOvo1Lx50o
	W08pN1MMFQCBMkIDsSEFJ3XfLaufnZJ8KsXtF4MuINSzvvnnfSJAPS/dcLpWEtU4XB1N4W5LoAZ
	80yLb3KvL4APigBCPsgtmaQd5jJJEnLj3Z5cQ38s96FRKavEAsm3JEj8ieVM00xJh8R8HcNxL3x
	gd9UtRVKWkTZ0jCI3UDqJ/SCfbUR6Mq/16Nv8av2j+Qq3soKVBtNZ2Xi0bHYuyB+Eu0b8E8Rihy
	FQE2cYG0M6p+ESuOTzrL5wUSgIp+dDE54mCC7+R7/AvaiHJBPslh1/53enWxzkKMJ4zGRmFqvbN
	KqzSvrYY9sOu9v8PgOJGpWGNRzaWiND1TiO1YFKmQRZx58XK+gAFtfN7Zgbzj+npbXGnX7tnr3
X-Received: by 2002:ac8:5fd5:0:b0:533:33ed:c39d with SMTP id d75a77b69052e-5603fd76922mr6533891cf.7.1797380805303;
        Tue, 15 Dec 2026 16:26:45 -0800 (PST)
X-Received: by 2002:ac8:5fd5:0:b0:533:33ed:c39d with SMTP id d75a77b69052e-5603fd76922mr6533551cf.7.1797380804849;
        Tue, 15 Dec 2026 16:26:44 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54027220bsm826334e87.4.2026.12.15.16.26.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 16:26:42 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 02:26:18 +0200
Subject: [PATCH v3 11/18] phy: qcom-ipq806x-usb: parse the tx-deamp-3_5db
 property as documented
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
Message-Id: <20261216-msm8974-usb3-v3-11-22f424155c58@oss.qualcomm.com>
References: <20261216-msm8974-usb3-v3-0-22f424155c58@oss.qualcomm.com>
In-Reply-To: <20261216-msm8974-usb3-v3-0-22f424155c58@oss.qualcomm.com>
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
        devicetree@vger.kernel.org,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1376;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=ZZqdbfU4LlWcZ4LNYhdUFvfF0KK55w1f8Pj3o6EM4Yc=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrIdqq/xeoeTn2uA1FHzaod/PNL14TnetXgKtqG
 CSLnAjBPJqJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayHaqgAKCRCLPIo+Aiko
 1WLZCACIfOQUFYw5r2jEefWjMRv+iYd08+tejH0hSJEywkbkh4muTvBWG2Bz2cO/DiayR5igsIj
 fEBbM8j5Jdjsv6CW696jr7vx0sulpZ480HtNNE2IH14Pj3ghk3xv9+WQ0LYyjMNxEzbILgQKns2
 QfffTYO3CpYrSVa+u3F5VnkdMsxl6S7G9Ftzg4JoFk1TOiUXXxfcbh+g5E2MAuZEYX+Fy4kZIZQ
 scYneOTuB6S9ZZqgifC68xv2c5+WvSjjsMF+RngpcDKQ7zZC4tTrxly/3bDAHYGm8S9+saAk5iC
 NZf/hqZnTbJK0B1QB3inS6LZyD8kaTHLr/1aD6gaKcRjvdhS
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: YxOS2fy5eA5n-3cQfirj5zX_Gbx0VOhB
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAwMSBTYWx0ZWRfX2RSSfwlcBR21
 RMhuFHyLLx4SJ+9tsWhi2/PyS38xIj/2y9mjMSS+MKQjkTKtBkBuKS8rN8GVNLksGtykTpheSql
 Q2ipPbcvfBY7S0dL5OnFkolvCt7zG7Q=
X-Authority-Analysis: v=2.4 cv=YJsKWhGx c=1 sm=1 tr=0 ts=6b21dac6 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8
 a=l02VEh0-TEfkkUfrjp4A:9 a=QEXdDO2ut3YA:10 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAwMSBTYWx0ZWRfX/xrdKyZLeE1U
 SrUfYAKD/9laGgud3KaozMCXVISiGroZfk1Qh1K7KwyJVDRbrScKVoVKfyvjFrObF6VpabuxDGj
 X7hF1MHHtNHBJtcyOYIdXmWTOq7Is57STcUbBerg4nElhxBimjI4X5i3kisFP962PIftxBIm7wu
 YuU5LLLxtnLA2zisaveNt1yHwJ7UyQkT5wRMt35PCrOcIUVtuCY1AVJkNpYKQkWVbsnrxAR6Kg7
 ITTmIMuyek98WfTZwssIzgu4KEtyxXbSuG4oEq2XgQ0ognEpx8LYc2YNnJHCBCO4e23cWboF2vY
 xVyHvzf3+3ATGqmTXfB4EHl++4dQ3NYPhBOo0wtPYEeSg52Dyo1vfCTssMSNVGNAqrEMrpJ1E+2
 dZM6d4Cntq5OEVXwxg6H8wnAEuACMnNyOa+Alj3c/eIGmrtJEIJXcwCAM1DkYHDOM84Sa9r+K7I
 4kgSRfDoVYhFdc0jbLw==
X-Proofpoint-ORIG-GUID: YxOS2fy5eA5n-3cQfirj5zX_Gbx0VOhB
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 spamscore=0 suspectscore=0 malwarescore=0
 phishscore=0 bulkscore=0 clxscore=1015 impostorscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160001

The driver reads the transmit de-emphasis override from
qcom,tx-deamp_3_5db while the binding documents qcom,tx-deamp-3_5db,
so a device tree following the binding is silently ignored and the
default is used instead.

Parse the property under its documented name, falling back to the
undocumented spelling, which existing IPQ8064 device trees use.

Fixes: ef19b117b834 ("phy: qualcomm: add qcom ipq806x dwc usb phy driver")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c b/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c
index 3d8c6c1ec7fd..1a0531d5edb8 100644
--- a/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c
+++ b/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c
@@ -526,7 +526,9 @@ static int qcom_ipq806x_usb_phy_probe(struct platform_device *pdev)
 				     &phy_dwc3->rx_eq))
 		phy_dwc3->rx_eq = SSPHY_RX_EQ_VALUE;
 
-	if (device_property_read_u32(&pdev->dev, "qcom,tx-deamp_3_5db",
+	if (device_property_read_u32(&pdev->dev, "qcom,tx-deamp-3_5db",
+				     &phy_dwc3->tx_deamp_3_5db) &&
+	    device_property_read_u32(&pdev->dev, "qcom,tx-deamp_3_5db",
 				     &phy_dwc3->tx_deamp_3_5db))
 		phy_dwc3->tx_deamp_3_5db = SSPHY_TX_DEEMPH_3_5DB;
 

-- 
2.47.3

