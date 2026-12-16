Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797380805;
	b=dPu1G1bxSkR1noYBEW52SsK8Cq39h+7HjqkpN/Vrr5D/RtOEDFmnn5yldOdKJeMUi21U
	 +fkcPgBaug3mchp3WSOcApgWPu8J2d9mIgYOhnSHTP0LpN/+UMvUIXUND30waLzmy6hBN
	 bm7QCJ0bepicYj8snTfSufXAEMP8yGMn89DHVb37e1PwevSnckEDC7yWckmeNVkITqvvs
	 F6QHCzan6PArH+Zu53lgFmOKO4NAXSE740GaROcfgVIKUiNg+ZXGtK2Ljf9+xmPYwtOvW
	 mT0Xe9wN9Bg2OF+ZNfxxAyozm7q7/eRC9n5K/z6xomzGOuDeGTfXUYS1nXFmExWAHBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797380805;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=v/hjE04syX+7TjDYFn2aq8ASTBVcmsDn1m4A0Nk2N5c=;
	b=3WplkTUZNlZJSbnNyBxMLevWA936x9fxgYTv5DqTt1/X4NgKKNY70NPD/2JvnsS8Qzn8
	 Y9fbXDzSukqZIuf6JnxZewJHFHB4dPWLlu+aWmryv0pEu1WYgg7ht3P0/SQtKfJdMz8ip
	 4jwP/uWHTTgylYzFVyhKMifheStSFG6s11WQrSsaZZ/aQegFywKvil+PquG6NaJhqArn/
	 JmDTvCaeWI1Ct0ntt6uR30hclCTEtzYm9uKJlnFKsXuOZiehmoIKkkJyY8zmvpHPASJyK
	 l2Hl7AXCG/ul+5fbdn5tRGmamEsTNQtDJmD/6mMbIlVkp9BVaJ/dPKJK8im4m5O17dA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BjipcYWl;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eHTa1hYq;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A552E606A31F
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 00:26:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A552E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BjipcYWl;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eHTa1hYq
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFLGr0u2376152
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 00:26:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	v/hjE04syX+7TjDYFn2aq8ASTBVcmsDn1m4A0Nk2N5c=; b=BjipcYWlOroOltDr
	nWxUMkyPa/OQPFLfncXimtvwh9/bYX6lnowkALmbnI/w5cXK4QK4WYbrY4/V6rRs
	SDIlMRYMebYwiwnU2cmQ/0mNyPZcvZ6NE1LKZLt2z6TeKBIxFq5x8osVkaW2ccUj
	PiVowSCSbmDGATE4aq6j5xjFmkp+pGBSjUIEbfVX0Caoijtnnxy8B855MPqFNWts
	e2jET/x2tBzO3JguIkU3JbCbhbgZDFAE/987JkJSFrpmC0AYqg9eu9gShybeS41b
	RYBJRuPnYShOfHZww76b10YRl22PA3mTFJvv+hlkySJUI7k+SaU9lSBJxuXhk7Sc
	+DCNrw==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkb1f12xk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 00:26:44 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-5602bc25cd4so19487801cf.1
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 16:26:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797380803; x=1797985603; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=v/hjE04syX+7TjDYFn2aq8ASTBVcmsDn1m4A0Nk2N5c=;
        b=eHTa1hYqAeU51sAkztdi5hGhStm3GzbJa9bakDZh4u/7B9K/PTbQljvahhY+zEW2c0
         cSTGm15axxFPUa4XRaapnSzhq39YHdticL1p+isZ7aWlKHzPox4I2VZZ/qZnWoUMsFQz
         jJ5/iZjw3MKFinu39BXfqiBl9u1+mcpFIPOg9ssPO0JRTDzyymSo1Q8NibYCvv7E3kcc
         VqN2ufSYccsT1ui1qIbWAriBts9Cw23nEtj+hW7hLcvMgdQchuCaZFY1GL0H3TZzcqWo
         70RUCm2qSEgzTMKN7E99bbmQb2RnQe/cpUrQn+ZY03VOggrwXBIVB/OLBmE9ne4tH6By
         W4tA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797380803; x=1797985603;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=v/hjE04syX+7TjDYFn2aq8ASTBVcmsDn1m4A0Nk2N5c=;
        b=Vwm6ygZVBFrQQAjmc0fXBED5RuwJOJrhxlOWPHSTW/QGsA+8xs6GNtoQz2hGVBm9F6
         QuM0OfmcP8xvEZFnSDG+zSts3IHBQrqmCt36LrnthVnyK+VWRyFlJMdi09wj5Gs8/Yib
         vpS8SLregLNW2amoeYOlrGSp9fv+NhH690NvuE/mLBHX9i9GRZi4e1BFzxKKPyVhlSao
         osacDJ7dEKcLjJJ8rbPj/AjWNv3+OA/bD7amqf9ZAIZD8Lw4MRlv/ST7uYCfG+922lrn
         OgYV8X5w/m3Ro9N9If+24sALRjXsNseQZxh6l6S9lFuJdwsOAFJ0/BAkYa7IFVEVdi1d
         zsUg==
X-Forwarded-Encrypted: i=1; AL+hErEYYQHs3S8YBfR3xA94cbqrRPgVrb2ImzEpf3iM8Eu0glijWaolGTu0nkqSv0I8pbncCVrRqrkHbOBv@vger.kernel.org
X-Gm-Message-State: AB4q+uEB0QN8tbgouyiDlwh0Gxi+jj5Wl3dNWSBMXo7sRWtB9Pn5o9M+
	m5Alif4XXe1yZMQubJIN6xvF8ri0/6iD8SLI+eU0gjUUdMo2GURy+LP0nf6YRfxdBUSO1lmD5Tv
	Q4ovgK4Nc1gIzgN3nERxMgRhbzE33XUqDX3WEqhNNA76mNqazx6Oh3rkhxl5YWXKGym3LeMER
X-Gm-Gg: AZFdTZetdZmD9zRT/rMFvoyWRUIPLFgCMGbYmT8L0fzQntC9B4M2nJoL9XuFl+wib32
	8vkZGv8f5wVCss4Q1bTqyLTXNQB8Kixq1lg7anmqwTeJDd43y1Y4X/xh7nGRfTNfwr5ulS9f7ml
	rMHsAMgQ9OPLQWTWZL91iRull553NNvBMCBr+3UHGHKhujKjl2kyTKTOA/XuLQz7Rh1qfHVOPbF
	Pe/0b9tHscQ6pU92Cr9j3EocksoKnegyggEfPO721LSvvgwpEhDpq5cKerOCwIUcL3gVZZeMdZW
	32yechyiwmrY5tf8O5eYoLUZ+GLneXvWZag+zAl+MgVqWrJ0R2KYYnvaq1PrWwN4lljfyv1NAUz
	P4+NhUArkk4b+S82kLTuZNWi1vLvufyoIO2q9uJ43sRrlwANn6K1hz5VaLCgUXnDU/hDq0w3aPc
	whU+a8nyFpgASk+WcIKw9ZoJiinlK4AZuiH/5daIGrWQwVQ9w847J4sRPjth0gf4K+hB9bwVF/
X-Received: by 2002:ac8:7390:0:b0:55f:47c7:67d2 with SMTP id d75a77b69052e-5603dd34453mr14633661cf.47.1797380802914;
        Tue, 15 Dec 2026 16:26:42 -0800 (PST)
X-Received: by 2002:ac8:7390:0:b0:55f:47c7:67d2 with SMTP id d75a77b69052e-5603dd34453mr14633291cf.47.1797380802344;
        Tue, 15 Dec 2026 16:26:42 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54027220bsm826334e87.4.2026.12.15.16.26.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 16:26:41 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 02:26:17 +0200
Subject: [PATCH v3 10/18] phy: qcom-ipq806x-usb: don't ignore errors
 getting the XO clock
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
Message-Id: <20261216-msm8974-usb3-v3-10-22f424155c58@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1581;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=Scnok06KCuIC02Mh1tvKX8UOo3K6zqmSq5JeK07jgV4=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrIdqq0aiz2kME9KPuSkfmFsJOYkT6chf04URuB
 6FM+bXFGh+JATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayHaqgAKCRCLPIo+Aiko
 1euyB/9icde68K3mg3DsR8SBjs+BNBhaltbVN4TwfgRtm9NO1ox1Zm3865arfKvbNh5EoApELh6
 loElxFisyyj4QuKO40N1oOXgUdez9NAUIIfUAc/mGNRlmfg0QZFlrGcEmvJp9btL7P/ZkIFfyu8
 v7X5jTvGCMgk/CFJYQ9BLEBNswtajicJbaUjwkEG25fjY6HDOAN6IUuIFBRByUXpJd/xQJfNR//
 42pQRjVppAvLDuKu6onPpnCEFIbqrA6eiiWdmVEafwjuqwJgEz1P3RexHnrO9VDL9yNrDUJ3/ql
 cva8Hlsi90JfmVXE/PfbRpfj+UHaTTOUf2vCvgZgNhX6UmDX
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-ORIG-GUID: hM6obCzwl2rDM81M8N54pxfsslVZI-Yh
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAwMSBTYWx0ZWRfX7RH3vSDvN/ht
 myYXpoFelSaBvWgR1+2sHH2iUWzFib8jfW2o9cMJyo9EUd/icr7Tge9+chn/5fmv0Z6+z4glmjQ
 eruNtuBTFKSYOIdPJX+2TPhLKo3fK7IfeQVFhHKJOkguikes7WWuqCrilTWG2m449rpknJkcWE1
 4eBgzZYHTqKY3a/m/hBgvb/6kzsrIlcf/qq+nw+iEbJUL+y3qN5wUf7dFd2zjPB+6NaP5sHwneH
 chu9e8CuloqnnDlS8YRrZkHoZRRGQeeIxAxSnwYRxQTHZdGkbGZdSQ7zeXEl2wex3VOQXkTOqEG
 ON4BkecjTsmzOJa171oZs9Z0TAtEBvxUt8cdLjXXlE+8Y3Ll9CwbEoX4rAIxmkg0k+w3AwbKCQe
 P21GAphs62IX6KL+OHcob0Cy8/BQdiTa/dkAVBGQDaqyF9J8SdR1dTXtRkbZghAAoL0V4n0ajFe
 obIO38mDWfGTkMJgGQA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAwMSBTYWx0ZWRfX3SvdCWX9ok0Q
 eRqVmcZGieApU+dXuY0R7ymhLsv8/jG7EItaWNkVp9gs8bO3laJAkyazIGFd18PMNQZEwP6y1ic
 ZI+YLaHMI94h/NTmOg5nWsgXHB7YC5c=
X-Authority-Analysis: v=2.4 cv=HvbjiETS c=1 sm=1 tr=0 ts=6b21dac4 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8
 a=S4aZKQHIhP_xWOeTRIcA:9 a=QEXdDO2ut3YA:10 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-GUID: hM6obCzwl2rDM81M8N54pxfsslVZI-Yh
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 adultscore=0 impostorscore=0 suspectscore=0 lowpriorityscore=0
 clxscore=1015 malwarescore=0 phishscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160001

The XO clock is optional, but any error getting it is treated as its
absence, including -EPROBE_DEFER. If the clock provider probes after
the PHY, the PHY silently falls back to the configuration without the
external reference: the HS PHY switches to the core clock, the SS PHY
stops using the reference from the pads and fails to initialize.

Use devm_clk_get_optional() and fail the probe on errors.

Fixes: ef19b117b834 ("phy: qualcomm: add qcom ipq806x dwc usb phy driver")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c b/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c
index a228be0d5977..3d8c6c1ec7fd 100644
--- a/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c
+++ b/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c
@@ -516,11 +516,10 @@ static int qcom_ipq806x_usb_phy_probe(struct platform_device *pdev)
 
 	clk_set_rate(phy_dwc3->ref_clk, data->clk_rate);
 
-	phy_dwc3->xo_clk = devm_clk_get(phy_dwc3->dev, "xo");
-	if (IS_ERR(phy_dwc3->xo_clk)) {
-		dev_dbg(phy_dwc3->dev, "cannot get TCXO clock\n");
-		phy_dwc3->xo_clk = NULL;
-	}
+	phy_dwc3->xo_clk = devm_clk_get_optional(phy_dwc3->dev, "xo");
+	if (IS_ERR(phy_dwc3->xo_clk))
+		return dev_err_probe(phy_dwc3->dev, PTR_ERR(phy_dwc3->xo_clk),
+				     "cannot get TCXO clock\n");
 
 	/* Parse device node to probe HSIO settings */
 	if (device_property_read_u32(&pdev->dev, "qcom,rx-eq",

-- 
2.47.3

