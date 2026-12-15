Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797354912;
	b=rdORkY6IcKOhJG/rMn+m2akcinoQFPhTMdW3zjd0gDTqiwOQgiFz0R+vRthxoUX0r4zI
	 hx6leJe2kpeIGgbC3im92q50Mah9NJchbUJBgkr3imgealK1fPZf1+kFZozJYS4j6TPpx
	 EhKi8zsfI46LfS6lNGhXcml7b0/2DYjd1lo1QV3A7e7VOsQGOkkIjdYKmpPuNP2rCGuVt
	 b+Jo/3SR4df6cMpPXw8aRN/ywyfqBQEZnHjA8MkLNfcRy1L8nV5BIlQjzRdh6Be+7YznU
	 Q7FGB7yvtycCpr5/DfgWuxXg62Q57gT41pKPyS2yxEZMBwZ5WiGY7XSeWjVCEYoOpVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797354912;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=cacAJn5VC6OZCcNTn6BixFvOVvW0BT4DLV4ApON/QRo=;
	b=VBQNb2R2g5YepdHHliVUWwXIulxcMPFfSr804ht1NB2bkXsi4MVDjyZ6G+uuty0RiPxl
	 Wr+NzVNCize5zUZJWxuflkZXQzbllJvhegOM7uu9XBwK9E23YLhKkjeiz2DFwS5pcV98z
	 iIDBj3vijwzWDG4HMVAtHtOG4fuW5yXv4o8zSOh/FmZ/kgYV63stWdiyCygNQgVDYUAD4
	 bCD3HGC4ef0tIl5S6kOguOwzIKRMp4HesXXTioIFfV+bPIHjmqaBi/hr2DU288WCQM+4D
	 et6k2BcbZrhvZiIv+TigldA65wjq3dUgrMRUS3LcaGOOQpvlPEdcQB+aaBw8pxzVpfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=g2ZX2Eui;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Paxei4P6;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE3B0606A31D
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 17:15:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE3B0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=g2ZX2Eui;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Paxei4P6
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFGwKBR1406944
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 17:15:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	cacAJn5VC6OZCcNTn6BixFvOVvW0BT4DLV4ApON/QRo=; b=g2ZX2EuiCFUT0Q/z
	WYobeMbOpuFltTY7PWnY2XbuQsx31HMIxE4I2csTu4tp94Ewc4RbNwOf/m7xeEy4
	j74N2cGjnV2SpBZ7iL+aUQtlbOhLIKyWbc7ZqnujqTPDwG6v9YmGqKjyNprMkTqn
	jPi4XUHcN9muffqCkAl3UODgHoJhzQqJeTCm3pxxG7pWqqHmOqcz8OBwIvg72y2x
	kKsEWQ3EzeOyUtg/8+EOH1NHHC49Wi0BcXWPDqGvecauX3jyRx1LRF+LhfgYaiNw
	nragzsan/hybzOF1G5xRzoKUeTQH/16FarHb5752aOmSP32DqyeK3LTjIfic5Hcl
	qq00lw==
Received: from mail-vs1-f69.google.com (mail-vs1-f69.google.com [209.85.217.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjyh0b1sa-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 17:15:11 +0000 (GMT)
Received: by mail-vs1-f69.google.com with SMTP id ada2fe7eead31-7d2c7428eb2so145688137.2
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 09:15:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797354910; x=1797959710; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cacAJn5VC6OZCcNTn6BixFvOVvW0BT4DLV4ApON/QRo=;
        b=Paxei4P6mmFKIlMsC3GHr8snV6d6c4dKFiLAC12r9QooPG5dahS0r2Z5pcLit4iRa+
         39qoJQQIPX/VwKiPkM3EMazUzPd/X/SM39mC+r8gKc7Wweu9pQ4OjQBYf8/sNLI+y7xh
         /bEm0h5CGdeTdxiFvbkYOl9ORtrMtw/JoOPJet76XfJgwjGWBlozGHNzqKRjbqyhBXp8
         +6u23ICeWQ39m3Gg2ObVWSoYIHXeG9YokYKKFXj7spj5+aGevAM4XfegEiMNHM2utJ/u
         IWRuMG9MiMFZuEMZ4cGGifOMr+jhBhd0Jzrze80lJvkpF9BMTfCOnjcRFRkgU9zQ+zDq
         6wtg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797354910; x=1797959710;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cacAJn5VC6OZCcNTn6BixFvOVvW0BT4DLV4ApON/QRo=;
        b=wjMVvn6RInKLMytP6VeNCcK1ryFyp91ju10ocvO3ylH17mwBvgqc9VbyYe1kCnWLnh
         hTzHDGAXT2z8TRYSB6VNCjdXN/k9wVNeT89UUGVjfe1WmXyX9VRcEJgufwGaxckqjrKN
         aYsNi+shIod4H66g727lXP1ba9Ut4Wh312hF0iFKQkZUY+IDl9qHyi2cEUzQfMw4DZgk
         FVEDr6iU+iQPnq+70+K1XsdKsiOQoBLuePEzdVUCg0weR9Jtkn+xEMIetEh9G3+2V2TS
         37F3h1STXYbJemglDF601vOM3uHJJwJITTigtzptK3T8tb6eBJq27HvN0+ajB2WyNDf0
         +0eQ==
X-Forwarded-Encrypted: i=1; AL+hErF6ROLqsgBHwJlPzDti8L/8rBeFj0IVCKEcwbn0mrTn7nHo5az6dqRHUo7yIiB4A1Dk7F4dZZA0AHb7@vger.kernel.org
X-Gm-Message-State: AB4q+uGmjaON1owI4BbNKfwo4fRrJeDSD8T2gaefZjF5XnuzG6lVGfAv
	cKhnjThInL6jbyW6Sgv+vb6DRr6Y7dk4EMkI+hglvggylSUz6zlmwj+j6VTjl0lEYUkzxhs5X2F
	cauGhEdnhPfT8zJZrAKBWLE7aMfHY58oTXN+lTGXNcnJcvqYUm/hjvsScmmW7jMNv
X-Gm-Gg: AZFdTZeJynENnZFStPvtOvsQMnLcdIHI2dnkMu7xse4tSQdCWcClxpelV1fjw2IDF21
	8HuAOncFg17p62sjWQ5MDYtOMQqIhp2ycSuzvZXvbvXRky+4mPFc7WVe0vclt3/QuHjYnCYM/jq
	iYb9J7cs3ChhgIzRfCXmH1JgyPLxdrDq0tLPqyDD+boaGGsbYaUC781P9Met7SsmBEn6p8D/Bt/
	hv2F+8FYLxQmGC5zpDMtppXeXvwFzjC1D0+oDj1BcS9PNiHCT2hIxMiuy7E6ZXtvdKFvbtszBNN
	ka76cI/aOG1y7Om7EaZqEVDNad8STE+6ctZGgn9bHODf2yvhp/mCrnQhtrVihUmnLD+0KcBBSYi
	IJEknSCGcmk107tktAxcNOkkYAYc5jIJRwkdNci952Om9TxBIBS3jvCbzm1rYiIMldZQpNHi3/e
	o9iUOjoKcQRWfGB93/o6ru5XxVI60xZwCyFzHusVZxuSZ4P3NSmo23ZJhRe1aR4AThI6cvy0e6
X-Received: by 2002:a05:6102:2c82:b0:7d2:9cb2:88 with SMTP id ada2fe7eead31-7dbd04adb18mr21222137.32.1797354910323;
        Tue, 15 Dec 2026 09:15:10 -0800 (PST)
X-Received: by 2002:a05:6102:2c82:b0:7d2:9cb2:88 with SMTP id ada2fe7eead31-7dbd04adb18mr21190137.32.1797354909737;
        Tue, 15 Dec 2026 09:15:09 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c540272446sm599808e87.10.2026.12.15.09.15.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 09:15:08 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 19:14:47 +0200
Subject: [PATCH v2 09/14] phy: qcom-ipq806x-usb: parse the tx-deamp-3_5db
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
Message-Id: <20261215-msm8974-usb3-v2-9-355309fd8af2@oss.qualcomm.com>
References: <20261215-msm8974-usb3-v2-0-355309fd8af2@oss.qualcomm.com>
In-Reply-To: <20261215-msm8974-usb3-v2-0-355309fd8af2@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Christian Marangi <ansuelsmth@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1376;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=/fgZowrWg3Dr9AhZGMy+CfKsP4VcxmJJuEgiyIiypSU=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrIXWHmNT4aqkL/2V2L6DFJ4vug02nHQcCpADeA
 tgndZVuLK2JATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayF1hwAKCRCLPIo+Aiko
 1W/7B/9nNExB4LjNHB2sWOhV3xxss+OSJtcsErvt3qgFmQZ3OnzqZjlsRvsuFB4Igm2pN0CZz1I
 Ma0SrbY/tBk6J7SFFvHO43JZMZlYNPdf9gtWuUwCr0AxcLmL/64YDmn1rNhed3QbJ21XWm0CPeq
 tYB7GcGL140rHbJI9jkTQ2FI9hGPFymnRW7I1OkRdkiCHhK0oGcd78wPzC1TxOrHtO3OfekyGJd
 prw6WSaPkIPJ3INoYQPkgcz413nF4BtuQP01QIFxl6eltua8OZh+uwZpobHSCdrBCDonKzmwmkX
 7UCMPsb/RAUOoMdILb88ymtacBhMwzimVwJ60EKTPlR8kcxA
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2OCBTYWx0ZWRfX5lABRUZvnrRR
 ZepD2DZu3wH6i+na+KGRAarOpBZXhy2npt2n9pskR1pqEcB4IJTOX9ar2Up3ghmsolVLdqfxLXL
 yHUfYz0Vt6qEEZikaS6LMyU8FK23GpmhpzF9oyhVkZrEi7iIoIzq1kf2ChXMkU1EfbUTAtPe2wV
 9bQm4acRWnw7/MOyDovSIxetxM+/S/SQG+yoUVibrW5d04d9FTDxaMWGkBParN+dB8N52BRkX7i
 5I+evh2hPDTnnCeoliRL07fL11pM57I4ntU9smU2QqKcS7PfJ8Tuvgq9V4KPrR4yzfG5u8JX4zG
 3EZZ4N2O+5zlDQvhIs+qjHs/mHqCrny2rBdrevv+9oQGC8BFBknvsrU8fE+rPj1xcNaUcFPtZPR
 88ESXB6WADy62Qq27MRJIaWKc6DRZPxNA5pYx7Qsq/FNdWVhX7wRXq30VjhBxcFFkoGV7X44BTn
 8/162sS2WXuIbIjGI7w==
X-Authority-Analysis: v=2.4 cv=TdwDJhQh c=1 sm=1 tr=0 ts=6b21759f cx=c_pps
 a=5HAIKLe1ejAbszaTRHs9Ug==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8
 a=l02VEh0-TEfkkUfrjp4A:9 a=QEXdDO2ut3YA:10 a=gYDTvv6II1OnSo0itH1n:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2OCBTYWx0ZWRfX41Of7hq+RMDc
 dS90HQDaaOsw3MiSETKvScgMJ7P87ZVhwT+Jd0B6PRh6ZDvRI2J2b5nUT3b/lfMWiIp9X+FUixu
 HRXb38yCc5bs1BogzhZbCYLx3QVMPz4=
X-Proofpoint-ORIG-GUID: ZB1KwpEbxc_2iABJ1NuHGgUeyqdGrYSo
X-Proofpoint-GUID: ZB1KwpEbxc_2iABJ1NuHGgUeyqdGrYSo
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 adultscore=0 spamscore=0 bulkscore=0
 impostorscore=0 clxscore=1015 phishscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150068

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
index f3a0999f6f6b..86caf9320683 100644
--- a/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c
+++ b/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c
@@ -527,7 +527,9 @@ static int qcom_ipq806x_usb_phy_probe(struct platform_device *pdev)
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

