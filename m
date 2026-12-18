Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797574213;
	b=YGcTsit/8f91XoN4Yh+rmte7EAYW7RcllBPoavoR6cn4UmT/94DCImf5TmlYZGvoAU1Q
	 +pAhI1gkieAAXqbWwKgflpjMM/5NpjyDkUGDhXYBn5Foda2a7hzIV/Y/k0Xj6XkvIj2eG
	 Z4rDiaeBwy22tsCxPHLUsLHZcQT16V8cb0bIGjZhLOGSmcik8rDfBSuVyJBRyCiqx9WHb
	 A4VIHpFEcDTwPDPgaQbrUwvhq8P3SHXptjcv/fPsDTXG4xT+u7ueU23X0/Vhbn/dr8ywx
	 fYJ9lyGy9qPNN22cQDJujRx/54X/dYJoTt194AWsSxQ9EXGkCLAt96cpFVSGQntvHRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797574213;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Z/TKGuJsBx+9liNljl/t+BkEzga2Qa4w7kHlNtSWp6I=;
	b=1212gNr+VuRZ089tKBYNuZY2Wg4/cakSBkpFtNy5QhyLeMLouBD33flhUqPbPhy7bxm2
	 lTEUy93p+dxbadXazySI8LYyKcI7AZvvOkHHLREYQdFVgzpmdSYpy/RkPRaXbuFtjhKmL
	 oDr3zZgEC41L4CuU4ZWDzwDVBdJxeA/y/+VPAM9I5KDWYmSBLPuovQq0HqqVNqPpnLR1W
	 M402vD1b3Mxyb9t8j/xEZJRhK9QWz6apwrZjus+5AK6TraLu984/BltqdMM2TMbymgM7I
	 0PD7dw66N7IOX27Vnki/nFQyq8aJrGY+Cc4JYmx12Y4fM1HRNPiB+PtTQ9zAGu3hreA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QeAyqgfW;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SUc14Zjf;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C4AC606A31D
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 06:10:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C4AC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QeAyqgfW;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SUc14Zjf
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI3b5FJ938226
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 06:10:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Z/TKGuJsBx+9liNljl/t+BkEzga2Qa4w7kHlNtSWp6I=; b=QeAyqgfW/gOZYIe0
	4QcX+GgC9OWtAbtvLGz3HglrLWtMOwWc7sJSS7aJDV5NKC0ZMeVHLL3bzpzJfstd
	/Og/mbSKb9Lw4CsF1pdzPVxkcxmPIpvJ/KOfsZOs9oytloCWLINuIbghCkQJZ73M
	EyV9GfWMY8d3ZabNM4NNCKS5PIavzVHHmFoiaDy6OAp1d1bmvrokjxdfZNWGLvGw
	ADbRUYkESNoR3l5DU0FIQfC2Tb61zmd788jae/frJ/9ErvrR3KPRtFa5DZhUeAaJ
	TwUouDH3XHI9VapGeUF3dU+YL31xhXwU4nzF/dVEMYMGIHDlmw0NjTKcpWlgM6VR
	6dQu5Q==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmum58tn8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 06:10:12 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-93f32050e72so466316585a.1
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 22:10:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797574212; x=1798179012; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Z/TKGuJsBx+9liNljl/t+BkEzga2Qa4w7kHlNtSWp6I=;
        b=SUc14Zjf/6xki8Y4pDpH2Y3t9WcMlC0SNeHog3UqYKVt7V7b+YqS4SC0Iu6XepwaUA
         C6VopEurdQOOcG2ksW9Av7KXUGe6FvIDxw3ZiZkybQnshTzQSi7lO20nuzI8RaAYnE4p
         iarShsVs1t8V8quoxm+Ix64TkonG6nAKgOyRKLFIPXFtfU5K14F+87k/NNrJjdwyclTy
         PmQNRK36nPbI4+ixJwBjnd2JOGBJrAb+8Aw/Z5A8i1OxpX0AbelnRdMdAm+F3KhVxXjt
         BW6DYetRtaYRCMNgs1DFZK6EKUjzUtoAY5oo7Lkh24Q3BKrwRNGqngvSz1hG7tmljocF
         u3cQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797574212; x=1798179012;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Z/TKGuJsBx+9liNljl/t+BkEzga2Qa4w7kHlNtSWp6I=;
        b=H94lvoIBafwJViN+fpvmPtnYDBuEhg9FjROznXwhMoVP5S9b6O3MMWAM05qylPIICw
         +GyfWDxAU3Vtgy21SxJsKvltE7fwzRysBs3NotPdmUZmmhG41a22YbPgtGa2nCuTxaBt
         XwxXqA2JvbiEUjt6xZu+Fx0oY5qL9COcROBcp15Hjpnimj9DCMslwh4syMSViS56UrZD
         q1d8laSCu0aGM4y40hEvlL2ohjnPKE0pbHcczdcbYgAdw/7n1nD97bZgqN7kO3SUai/+
         L5OpAjr382vwyi7RH3+XS2+x6nvrAADFKr3njkGzYSb46DuxYR55tCXiuIlhnqKmlwZ+
         7T8w==
X-Forwarded-Encrypted: i=1; AL+hErEGEdZ9sWayab4a6sVmFZ/RPkCght3H13JvXlkdAy9f0kDhPW+KN7QTNWUIwOyNiyKP2waQAzlnkfZl@vger.kernel.org
X-Gm-Message-State: AB4q+uE+D9opzwVAKbvkOASb0iH/nQh5PcCuqaxazb1aO3bCvg9j8Uvr
	UBp9UidcEmPdEdH7TS1UTDGF4qFCJqXrFA/+ULl4PonUYv4xmzOjVbFBD4PsAa/tTLfY3zck/v8
	r6Rfw47GHg+LETrriyHy/6DheoVs6I9AIkHDbc7j/DQcCuSPpsbVekGMleTyTU9k1
X-Gm-Gg: AZFdTZcPGHV27wLd1j6Tv2fM8IbNoGe7eJyxtLrgBfdhZnwgGXc03EbiiwtZJKSBCs3
	O1YsgD/c+Mg6DIoNpalXdxxmAAVBP2dr9tl61Kf7RIRO27+MbwniPRQX4GzXoQUMe8Dmrl/VpGW
	P0YYHOLpE+W6aGadIoYibOcK+QhL7DAsCbmPzkH8MyX9ati2SyfrjnrcnvYA8KDld3BinMf8EHq
	2j2+YkW9Mho1FDegklzcquW6Fsjp3UHq8OObVRzNEOPAsl0isN0kH33aUEHBXnvvjjnxtPY8+++
	/fP/YKA25DTPLFIhXLXtEDelY0Q1ml12gQT+fZEUIC9GIJCKoOt8mRYYZy2PbRzzGN57OiwbnNh
	JkV9yo3VBlG7w/NQGQbhRg6Uncsb9CtQcKtna2uekDl0Tqya/H+uek7nw1QGjoCr8za8wjP6UTs
	q5Xf2VfC1fM+09TPZaSbVtkQfvG2c/f8cLtkDKNbIjlWk+jiZuTNH3X5FqkVUkHQHs8NP1cJXx
X-Received: by 2002:a05:620a:a28b:10b0:93e:fa30:f1da with SMTP id af79cd13be357-94f12ba04admr601096085a.45.1797574211682;
        Thu, 17 Dec 2026 22:10:11 -0800 (PST)
X-Received: by 2002:a05:620a:a28b:10b0:93e:fa30:f1da with SMTP id af79cd13be357-94f12ba04admr601092585a.45.1797574211085;
        Thu, 17 Dec 2026 22:10:11 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54043ea42sm2219398e87.78.2026.12.17.22.10.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 22:10:08 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 08:09:35 +0200
Subject: [PATCH v4 14/17] phy: qcom-ipq806x-usb: reset the MSM8974 SS PHY
 block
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
Message-Id: <20261218-msm8974-usb3-v4-14-c57330e55b5e@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2508;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=QQMwhdZfvJGQe04MWKGV6WtWG9M3XViPKUlMRoFvwLU=;
 b=owEBbAGT/pANAwAKAYs8ij4CKSjVAcsmYgBrJM4jWViHsLAyBASnjL39QXMvHZtNIV8mGW5tO
 eBF2TrCTeKJATIEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayTOIwAKCRCLPIo+Aiko
 1U4iB/dE83sS00EqHs1cBDfHOuK54e3U6O5F18pr8GyOvkVheBSf3+eo6xEb3n3L+aaPjwIQ4RI
 Fbzo/rdLCe+9UWFZMo5tt+lKVBaiMy7X+6+DiNdHlK1qChUIaN2UiBhZK4jYIlTqhNaK4uHm715
 8yAKUMP/uFbWtAPh2BE9Tol2zmCqLY3vjB0lwyyE8OpCjXdJOYlRVCCZO1+EzA9k/oUu4WG96An
 SBJ/23QSzP5iAbHhzc67gSEmJBiifOWXW21/1M90mJSLgyfj9DsQC6+fhPVghXD+iBiUjH5vA4b
 Oogu7g3vZvinTgMiHcQ9nn1rt51esP/u55NGH04bT8bQZno=
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAyNCBTYWx0ZWRfX8NNJX3CDd+nJ
 QaG/JLZY8TwVfrdQ1OqKzmVV5vNvuTC8RFYFczhFH37YdaY5+acku+3nkpkTNDNMsYSmt9+BiTg
 0V4gDdTvafreKlkvmwJrNt7F3u9UgrYtQXB344rJ5+h/J03dfXrNtHY3uGKAka9Uea9KbcZmbCY
 eWUovkFttOq8pYKWjBLtt5t6CpOYRhLmxKCGnWyzWBzKVIk/qQh0RX3RWEMHdLESOrOsRNyGZ/R
 JkNwbUVCl7v+wcQd3hVKT9uV2MWhKVtnaOlb1TQ7EVKP7XJIukKcxdwmeyr9MlPbWd2DtYI8TNL
 TYxDDkpBS/0wGCSyyIhEX0iOlOVCIQJyTMdaVLrtOp97ion3Gn8ygEixq70JMrbOmgIItOCOqRL
 j6xXKlt8GLIUKFys/VoR/bIrj9UPm0MIJpZElpugkqHQqr35e0fWG6Hr3no2uxP0jPBmq0+FpCK
 xgHGPXwqn5yBxT6YeOg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAyNCBTYWx0ZWRfX0cjTxmx5UQ5j
 w1t37bMEXAjzc/3vWCVQi1hOWeO+JwO25Qq4O2sCC5Q73O9HHcIe6hdh6uLjw290arcFCqn8UU4
 O5JD63Buc/vNgQt/Q7jLpgm1M2AWBBc=
X-Proofpoint-ORIG-GUID: SYCScQ9THtbVxbpEOvN6FTzOaWJuzrKS
X-Authority-Analysis: v=2.4 cv=MKT1C8Zl c=1 sm=1 tr=0 ts=6b24ce44 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8
 a=ey8lXQcqHXO8fs53NDQA:9 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-GUID: SYCScQ9THtbVxbpEOvN6FTzOaWJuzrKS
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 adultscore=0 bulkscore=0 spamscore=0
 clxscore=1015 suspectscore=0 phishscore=0 lowpriorityscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180024

The MSM8974 SS PHY has a block reset in the GCC (GCC_USB3_PHY_BCR), in
addition to the PHY reset bit in the QSCRATCH control register. The
driver never asserts it, so the PHY starts from whatever state the
bootloader or a previous user left it in.

Pulse the optional PHY reset before initialising the SS PHY, as the
vendor kernel does with this reset on the related APQ8084 platform.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c | 23 +++++++++++++++++++++++
 1 file changed, 23 insertions(+)

diff --git a/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c b/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c
index c8a6f6efe9bf..e4098e2a02d1 100644
--- a/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c
+++ b/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c
@@ -8,6 +8,7 @@
 #include <linux/phy/phy.h>
 #include <linux/platform_device.h>
 #include <linux/regulator/consumer.h>
+#include <linux/reset.h>
 #include <linux/delay.h>
 #include <linux/regmap.h>
 #include <linux/mfd/syscon.h>
@@ -129,6 +130,7 @@ struct usb_phy {
 	struct clk		*xo_clk;
 	struct clk		*ref_clk;
 	struct regulator_bulk_data *supplies;
+	struct reset_control	*reset;
 	u32			rx_eq;
 	u32			tx_deamp_3_5db;
 	u32			mpll;
@@ -387,6 +389,16 @@ static int qcom_ipq806x_usb_ss_phy_init(struct phy *phy)
 	if (ret)
 		return ret;
 
+	ret = reset_control_assert(phy_dwc3->reset);
+	if (ret)
+		goto err_disable;
+
+	usleep_range(1000, 1200);
+
+	ret = reset_control_deassert(phy_dwc3->reset);
+	if (ret)
+		goto err_disable;
+
 	/* reset phy */
 	data = readl(phy_dwc3->base + SSUSB_PHY_CTRL_REG);
 	data &= ~SSUSB_CTRL_TEST_POWERDOWN;
@@ -501,6 +513,11 @@ static int qcom_ipq806x_usb_ss_phy_init(struct phy *phy)
 err_phy_trans:
 	qcom_ipq806x_usb_ss_phy_exit(phy);
 
+	return ret;
+
+err_disable:
+	qcom_ipq806x_usb_phy_disable(phy_dwc3);
+
 	return ret;
 }
 
@@ -618,6 +635,12 @@ static int qcom_ipq806x_usb_phy_probe(struct platform_device *pdev)
 		return dev_err_probe(phy_dwc3->dev, PTR_ERR(phy_dwc3->xo_clk),
 				     "cannot get TCXO clock\n");
 
+	phy_dwc3->reset = devm_reset_control_get_optional_exclusive(phy_dwc3->dev,
+								    NULL);
+	if (IS_ERR(phy_dwc3->reset))
+		return dev_err_probe(phy_dwc3->dev, PTR_ERR(phy_dwc3->reset),
+				     "cannot get reset\n");
+
 	if (data->num_supplies) {
 		ret = devm_regulator_bulk_get_const(phy_dwc3->dev,
 						    data->num_supplies,

-- 
2.47.3

