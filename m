Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797574204;
	b=fZCZMAFtAoP655EtKhE/Lxvc+zEvlWha/sGfgJqjepqzqRF2NnGBVuHXL32ET1X9jpzE
	 On54lpCBkYavIC10TRgEgJToMTUM5tK4cM+QvlAYIf2kkE/+E2FteM3IERoP2/pO1Al77
	 SyDYr0+8LjXsZdYyt/jU7zHinPs6MS0KhFi4uzqtOX76ZCqr6rInmopD90hEDjdGGML9y
	 jAvatyaxFXXpAi1jyzhVSqJYHM2O6AOvvEl1EIb4Lys3uUD0TBnUS+cHS1d9fGin5TKVl
	 mKuWcdZf9FuckLjHicHxy9Ne/px6IAATYD2jrn9RWK1M7bzPJSVuViqpQR18+CW/NQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797574204;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ZORfFSLAZQ4sGvQO9+kgqSDV2vZFNyFmo/6hzZfoqIg=;
	b=LcdrP6jI31VWdjTNlIJVSS7libdcRHPtFeLvA1F+gtqX9lk7R2wvyMAnvBoVN6XlbIzt
	 sLMQxUf0T/d/f3EPcwoDLxSljhyrtUMIVbesiB2xUL4vwOEyilCdebEkNWVxH3/Mj7JtQ
	 jBM1v/930bJhOGGKgiH853b467JjBeos2wDsHS5eJzPjLdR8/600Pp7PWuDxPIOHOc4yZ
	 m2dnmt9r/fT5ehVusAxWzndYXYqLfcVuyG7G69AdPmFqv8SWiobeQvNe4ibarrsznEXQd
	 IDDbBzPART1Ib3ma2m1OsWzb8kbPHH+DtH5CkhSJZlxiiRm3UjkQyW3XcLpL3XsehvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=K7Ec63Rk;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fxUQsbQd;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96FCB606A31D
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 06:10:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96FCB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=K7Ec63Rk;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fxUQsbQd
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI3bBkv938262
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 06:10:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ZORfFSLAZQ4sGvQO9+kgqSDV2vZFNyFmo/6hzZfoqIg=; b=K7Ec63RkSu0fCIBY
	fL0TI8BzA4HTKPenc6s4dBb61riSgRlyoxPbgCqlfMzxyJq3zYoRi4DSnBRruxs8
	XvjKksRl3hqr0mVkN6xlKgYR6WKUEr8zBFp8ywZRRtKAlBHmhPatRtPY1ApA4DkC
	sBbnTYaVNApDO//N+jfwMa1v+XaclwOW7eZBfD4IN9JnC4TeC6ORpOCwitesm3l4
	WpjXmEgV3sd9vntKYi2KpKLgtgEohb9BPu5ikVw4BlttdqYilJzsfwbM03IuCM8X
	f9Sa5T7GLozp4xUEnkySGnnU6QRZXS1xt8HF5QBTxEMjeflqYRFumJReBIL0P27O
	sJtrMg==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmum58tm5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 06:10:03 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-949b0d3232fso278661885a.1
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 22:10:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797574202; x=1798179002; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZORfFSLAZQ4sGvQO9+kgqSDV2vZFNyFmo/6hzZfoqIg=;
        b=fxUQsbQdm2aZn0mWtvk5Aw4I53Gd5KDjelBrvtdtySuRXW+5+uldMLTVXQA9tc+euc
         MdnOLZhhc2RKjLI143899/CQFHZDKETs0Aowyv2dXM3WWm3cUGsh/c0x7xqAF2JbGBXE
         kM9ojjX8c/SlMO8IRcf2uI4KoU0WmqGK8Cz0TdoXiFxCbTd3YbjQIr0KIw1PJXa33nlU
         UEo8ezXm2igSc9Ja3uRhAXGyZecBPHzHQW8IZw5VRkO7X5gGUpgk72qaN91Vi6P9i4a1
         fz0Evq7j18O2ZUi1nCwh1LQSjUsBHm4lLGviDm7OnH/DWQgtzDIkC1vkwth9YhtAyO0C
         kCcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797574202; x=1798179002;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZORfFSLAZQ4sGvQO9+kgqSDV2vZFNyFmo/6hzZfoqIg=;
        b=rFMJpgMp5yA4oXqGp6ZifqKYpMyYrN5s7bMn3x7WbJfktKuw1kyXXtyo9kidS/p9da
         DIPdeGKixGy6HAdHQuwJY8wdbFIvIzOf/i5lfy1ktxLT5+4XpUNaadYRMw/seEqwgDEh
         csEd3vz+EGny7OELp0ANcagghF2YPLIwsWs104SnRMu444tVI38m6mU68UgHUW+YFaEX
         5Ib8b5iOhwazdcUCEa/F9z8izYCltE8AMUv7VeF5IMk+a8PUl98RYseAZTfO9G9SUdmC
         QpWQVNiLoEW/mI7rMgjDWotczlTPECThQwfYH3GTeznneo/5+Jc7+RUKGzreNakczOb+
         vQUw==
X-Forwarded-Encrypted: i=1; AL+hErE0GRaS/F4xq5xDB8hL3ZzFe1uudqRHueSFhcaXuo9wHAg57wGmSeRVB0j2RsgapEnoLLQ9IFjHyW4k@vger.kernel.org
X-Gm-Message-State: AB4q+uHPdKKcQ3wrXjasIyxAtR4z/C+hVz4fFWgUztVQQAvodolxakpb
	J7QlgL+fySjR4yzW+LTImSRH0LZhdRjCWoU6nYAfQqgMWPakhJs/TEWKpZGH4eX1YP5lAs2JvaQ
	u+rSgMXvCo/ivRRm6M43iHrSR6/x10VsdrzRBUjSKCWChMaZV3p5tyuAY1s0IBYkW
X-Gm-Gg: AZFdTZdQPl58p08mV1AL5RKEsNhlyAkJeBCBTpVkPWr2iVhKzXvQfL1blSF0yBL9EUy
	Oisgy0b8OWVWxSKQ5c7S72yHnmseAH29lGoJ8v6W9pysE6/dm+Hl29skdrOdj/+8bi/n2Mvm6f6
	UiLO5eB3WOSZ0UVyMDP5PJGGTg+PBkqgWLWRL4fEL0CyBkFFfWqXATpjdB5/mVqloWKTvvoHKFr
	bF9S/yewRAX9p0O7DKoB5CG8LxmhK8DmBUN4YwDFg0sj94SbmE8UBeyR1HwziZQsi5Pn35bo+DT
	6gsi9MS9RQE+HbPg5YUcZrr39D9n4lb4SNYVHpCv4CJHXXGU32MELl2bQg6yk8USbhreUJoqTLB
	EdDbPet52XFyJUjl+T8nlxoVA2r0pWqJ8ehkNooSEph9+UZH2r7C9wjRbyXXqe4hGCBiQGi13wy
	1eZV9gS9sF+9StHpEGG7SvEmaUue8eU/fZ0cfX4coiqwqL6mK2WukcKgGNWjum5QPNa9UhnHyy
X-Received: by 2002:a05:620a:148:b0:94a:8bf:19b7 with SMTP id af79cd13be357-94f11c0ddc1mr573682185a.18.1797574202051;
        Thu, 17 Dec 2026 22:10:02 -0800 (PST)
X-Received: by 2002:a05:620a:148:b0:94a:8bf:19b7 with SMTP id af79cd13be357-94f11c0ddc1mr573679385a.18.1797574201478;
        Thu, 17 Dec 2026 22:10:01 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54043ea42sm2219398e87.78.2026.12.17.22.09.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 22:10:00 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 08:09:30 +0200
Subject: [PATCH v4 09/17] phy: qcom-ipq806x-usb: parse the tx-deamp-3_5db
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
Message-Id: <20261218-msm8974-usb3-v4-9-c57330e55b5e@oss.qualcomm.com>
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
        devicetree@vger.kernel.org,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1490;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=r/snamODJKACsV7jDnZeNDAZAxrf55bxCsJNWYPYIaY=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJM4gJg/uX48+ujx3V1caF0SRfbDOcXFKZVJUa
 IqTh+Ok1iuJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayTOIAAKCRCLPIo+Aiko
 1Z1fB/wKgjMZ1dqJYllthj+tk2jC6ptZUfnaMFO2jbrc3veMXXuyretzybPvgux95RKukv9jExI
 s+Wd9udQj6jKS23uNxSlfLeDovd8u+BL//o26vPAYAVP2xR4wKdp3vSkWAYx2KHoQ8BRtnFUqL2
 hoMgOwejlLCR5sPX56wtXhzhq7h51zzguD3upCGX1p2iCXED8sWjRyHE8q/wrQWSqqoOmph25oF
 aoYASu/enLILcKn3YwMupmjPf9EvDYMI3VuQ1CpUQfiD3MTtqJCbxXongA7lIy3ORE4/l7RVtao
 m31OE2nkjn8nXDa6SZ7XPO9c4hkm1gVUc/CnVEbXv6GezOSe
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAyNCBTYWx0ZWRfXxHik0bDGTng0
 3SBFvdHQmOElsHsLB5j+mWmOzEjLiELr+UckXd32z876O3i745Yuhe+Tx98ecEU31LbLjzOybT8
 LMZLdpTV0R4mTc5LzzZ8x8+5OT/aiLNjw9vT187Wu9Ob8d4tHozHFjzxR0bbgkMRSt+EfHP3WPa
 U539vBmWxxtm45Kfao7hOQ1qPF1tsy2XJ4cm0QXR6jt7xmESjCiPZtpe5jc++ItEa6lJKIYyrpI
 CTtjq3swalXAeb6sptCIl7Ca/9SS+bHAYRuL3RayyaZti1jjtVXKbE8ZQrRypKSKSmmhwB2l0sV
 BDj318Y5Ampd6w7i+8ppqDnvYb8rQx/xzHkbhD3/A4hXAbFFV28sD8AG4WPbleq5b4ADA/nJ1ZY
 1z6j/FlG+qEYck7sdKiC/IQSihtpqAFAUeHqy+YUmAQHJr5sum0xfD25OtkuN8liwAb9BLcITWd
 g2oYqB9cupyantfq6Qw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAyNCBTYWx0ZWRfX3nTJJPUNyziL
 dZUYCsLGe9RU4+JaQVRj1Vauj/m9Ckq6cZQrtvIt+PPKWDKweglD+m97vcBw2DhM7IRi2vIM3w1
 /opYfXwci5SGrav+ns3ijcwrCqVSP5k=
X-Proofpoint-ORIG-GUID: Ge7ietOSvnINabIvLTFy8ATauGrl_JoS
X-Authority-Analysis: v=2.4 cv=MKT1C8Zl c=1 sm=1 tr=0 ts=6b24ce3b cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8
 a=l02VEh0-TEfkkUfrjp4A:9 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-GUID: Ge7ietOSvnINabIvLTFy8ATauGrl_JoS
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 adultscore=0 bulkscore=0 spamscore=0
 clxscore=1015 suspectscore=0 phishscore=0 lowpriorityscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180024

The driver reads the transmit de-emphasis override from
qcom,tx-deamp_3_5db while the binding documents qcom,tx-deamp-3_5db,
so a device tree following the binding is silently ignored and the
default is used instead.

Parse the property under its documented name, falling back to the
undocumented spelling, which existing IPQ8064 device trees use.

Fixes: ef19b117b834 ("phy: qualcomm: add qcom ipq806x dwc usb phy driver")
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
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

