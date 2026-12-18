Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797574201;
	b=ccLXotXM1lmw7NPiVUSwHUAOY2yKqRoWlcWZtdQPzCaYcarOVb/WDMMCPaexFCsfXZdC
	 WpanXXkfGjhpEhoRKizvUI1mzyTpy33b1kHFsdOZ++f6Skr0wujSs3ODQN+EAStYw83JK
	 OK8vCQcBvkA1Io1PyLc3/1vl2+BPsID5EwIwV57EMZpF46sHz3mf7VtSdIZvvgR6C/BTh
	 G3KrqFUUPXLbHuoFpz5Wqngbn15GBk6XeO0z9yUgiDbZgd3X+rf1jBUwsT/80SYxn9x1Q
	 2Bz2Quta0Iqd87nb1y/q31V0L8z1Fy/FHvDypjRcdAWdsvJjgmKV/lBo4HsUVgfffZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797574201;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=4yZJv2ZbjXCrwpGD0wSW9y/No7QnxULUR0hLxxEQi5Y=;
	b=LUTQG3+7yc8RGnanog2EZgx89LE6WCWwwW5CRyyz4Zya4bsQsrkdC+ER4TjOYBcwPPW0
	 daA/kWATK/uEE+ZpYuSxjgTNrDKVzkui/tyNKDFyiFSL693c2hwazBtlTn5LAtb0KSyh0
	 MGX27aClP6gKY98rFmRbaYgbQCm9GNNuTWIA3OjGwCbDG7L36JIAo4fkw6jkBgb5PNtTN
	 UsHZMnhbcFvBTECGrS7vIEOqZJfPLOuPSxuuJHXMST9F/2f9t3dxMLony1a1yYF24gqJ8
	 aMmYCqrSY23R8NvgqoYxXZ2onsrSH3lZ5HcTTmW+T5UFt1qaLnxMlTdomGIYFpDSC+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="f298c/xl";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IuNdxddi;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD8E8606A32C
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 06:10:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD8E8606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=f298c/xl;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IuNdxddi
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI4A8UR3608830
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 06:10:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	4yZJv2ZbjXCrwpGD0wSW9y/No7QnxULUR0hLxxEQi5Y=; b=f298c/xlHqeCoULs
	PBzt+S3I2zJymluLvFC7Y+Jq+ImteqmL2T77wvAwggcsNOU2zVfRc1LITTlSqxfU
	CmW7s8pxPH/nYqZvqeZOR/Tun2Q4iOYu5vy60geVr21nbVe3+bBvjOJLZfAp6KHM
	numzxlpaEW41IgUmsQfIzWBAFQHeNLp3Srs47j9bbtQLR30vs8HPcCv+/4dU3j/R
	PrpQmly475jqJ1MTJyttDxHV4DWo+pxXJurEsl5J/LV1nJLe3JVUQBvYIECFinSX
	V6WfMVshZPkW+y2ysjMTDrk17L4093f7qYM1WgYA5PAfUqrGhShczqfcTZ+6wzhb
	LM43oQ==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmwjp8etd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 06:10:00 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94e82c0d587so288358485a.3
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 22:09:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797574199; x=1798178999; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4yZJv2ZbjXCrwpGD0wSW9y/No7QnxULUR0hLxxEQi5Y=;
        b=IuNdxddid5hOVffQn0uhx5nX3VWz4lHrAkIw+c8LJWHCVpfkxcveFWqElIbRAcpV5H
         Y1ce8XJruqO2h2PJxc2G3vdvIjP99LSrZFSPLGRlgfinOPKbk9wz6K1j6iB/+IF/v8Vg
         5Ox5EzcHSU99H818oFjLe5Cu4OUOanUG9cJE6TdaNBs7h+gJfHmJLS4983/3FTGdkiGU
         cXNGKvX8NszHSGqDtPvPa3Xri4fg/8QZYJPMA+rf1ey81wYT2Agij2mYHAU+mQNuu1tR
         /kYExLqpQLZMEWKTUoaYHcsVROPouI2G781mP9uFQky8Dr+KZUV7nAXoWo5n2DN9lOY+
         MHQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797574199; x=1798178999;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4yZJv2ZbjXCrwpGD0wSW9y/No7QnxULUR0hLxxEQi5Y=;
        b=q6o2AfOTrN+0B8wm/cbMuw929ZSuDMWWj+D6AEIflEn1G+08tfoiAXwumK0zhDuuYs
         I4TK3nQqsbqzzL4YuMYzF424jc5apK/PD5qyQX0wokpl7fDeS0JKAbKdmQHQssk0bxJN
         4X6hg9TR2UOtZH3JvuAb3FRO8gNCTpbh1FoJpOryRjqg2SZVByJwRWqx7sA+xsXKVL20
         wLuH8C2RRuPVz76bTL9GBuYb97QmnClDJXtbt/xqFY8JyVb41pWhAUG6vBA9cdbC9yzY
         xscfMuoRa+lHaAP7pv2JTaeIkAkazB/nVpNRCch9wDYU+RMBXS2AFpOmgaGAkEGNG/Xl
         PMpQ==
X-Forwarded-Encrypted: i=1; AL+hErFoVkEVKCDsLG+R0XO5P85IH4kyk7zMTgCHLYqLUEQYFXqQN7kSLswgQbrhetvilIWrKnQAWM19js52@vger.kernel.org
X-Gm-Message-State: AB4q+uGt/7yLwy0hhjZDVHK5rZixdzFaZZLN33f/edOKg6SQtnn03TBj
	JqUSGnHEXSuXBMYiHOBofg3QZ8rTPa6D36R5bxXekNwCTV0urfuw6kfipjdW0AxinHLiqdCgjCM
	b+W+47cEf6RH27B9MGytOC1xwRQe7YyJdZwPUl/PgGM0hsceks3D6z5VMFH1/yAFO
X-Gm-Gg: AZFdTZeyWcMQnMTwtw2RlxfL0da3TKF/PlMZhCI2fWyBRx0jWGKRns0TU+LC1ogbaSx
	GztQh3B9LpDrD/lHiGk2A+lJhGzFI8DIDNGmBj6PIODQNTQwBm3ItQKTFPfNyw2bIw4qb9IqHxk
	OzYGBjqorZE3WpxMf47S2iKlc8z0ikorRx4tW9OMdnUdPT5chMHoTTnidRICtIapTqc3uQFB349
	5A2a1A/KmdzTmg5xiycqG1NXupYKRiVHNXsQHfBb+9qGNYw6v48J9GJiDWxHWjZjJVvSYVPnL/b
	xX5CFIpfxfF00HJT0/YUsbN0Yl3+PkaH3HYLWyuFF8m2TnrOVNP8dhgEX3vHWHh47KVNthmJBv6
	T/Dkn8R2nBZzv06Wuq7veN/SG503XMqB1n1Y1pVxWrxt2FVVHVEGUl2Tsrv2JMjpQ1dq62yJrDd
	K8Th8BtA/ZK6OISvNu/aJt7zvEyR57CExc9X++/FgqTzz2gu4+r0Opqb4n5VkvdvuOqMTl9Eg6
X-Received: by 2002:a05:620a:29ca:b0:94e:c429:1f0a with SMTP id af79cd13be357-94f0e884dcemr829662685a.8.1797574198917;
        Thu, 17 Dec 2026 22:09:58 -0800 (PST)
X-Received: by 2002:a05:620a:29ca:b0:94e:c429:1f0a with SMTP id af79cd13be357-94f0e884dcemr829659485a.8.1797574198462;
        Thu, 17 Dec 2026 22:09:58 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54043ea42sm2219398e87.78.2026.12.17.22.09.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 22:09:57 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 08:09:29 +0200
Subject: [PATCH v4 08/17] phy: qcom-ipq806x-usb: don't ignore errors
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
Message-Id: <20261218-msm8974-usb3-v4-8-c57330e55b5e@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1695;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=08v2tecaND7bSHwE5vvfP4tZMbt4nlGErXyBoWoxeio=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJM4fut4iKMiJU524TtKowAfgjXAMl6mx6I0nK
 9l/eJR+B+CJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayTOHwAKCRCLPIo+Aiko
 1aaNCACAgZ1ZL1jsYpXFv+KPYpXYmhcgkL24uqs07ucfws6oiaQjWKXE2qELBKPoFOPMc7DN3tt
 MgwqcILf40EuhMyQTJnpQzI/4B9PXPBpNPMGsmXb4nLWzT4DUOxXt+6BBf9ABIRwxs+In8YY3DW
 IwNJKf9cUyMBC+k9fqfXf70s7IVZg2hzk1I8/s/UxXohLEWbec1m9xc7M6qYbNWJDed/l6x5Cti
 85p08199EyQQo4gjUR7wluBLOPBLBEFsr9qki9U/2iFprmiv22RmM5z/nGO4DAXbfgusBPz6rhx
 xCWVFgycLB4y/0AhnoAzR2vpw/gCeKsQdu+cfk0zeXfzEYPV
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAyNCBTYWx0ZWRfXx/WePr6ufiB1
 FhdZ17vN1HZbvy6mhe1rWvzJfRJwgxYdw8zLvqzgGSl9W2DWOplR+ftFldYEQDlLCFUtxAcRj+9
 9nraGYkgQ9L3dyFv2lk2NcLGEJSKiXk=
X-Proofpoint-GUID: MpYqWpn-yz6yCZc7s6FczxFFQoPxuWIN
X-Proofpoint-ORIG-GUID: MpYqWpn-yz6yCZc7s6FczxFFQoPxuWIN
X-Authority-Analysis: v=2.4 cv=XuJvqlF9 c=1 sm=1 tr=0 ts=6b24ce38 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8
 a=S4aZKQHIhP_xWOeTRIcA:9 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAyNCBTYWx0ZWRfX9MODxMneOOYa
 /U4gtLsjok2MpYrrkWXqn92LZAFWkQ5lRDKpeASqeQMAPHH08vP51z9h+6uj9juuvZc3WHK2Mqx
 FEi6/T55ntfERHKYEWxvfBaQRNiSr3LjGqvss29uXQ920XVjdsL3HhZW0ybe6JFIHdQEbfSiOxl
 4cxt9Nt1jDgK67AbXs3iPUwMVRfLuMqYn+8xNs1lSxJclaoQnQY1ez8LHvn1UTpnH1rvE2xBorC
 JYJTUXsQLYUzoZS9WNx9bnWPP0UFJrzZWd8TE6Vf0A8gVkEDDwfMgETiXTVI6kj/aH+IHy/wRpj
 7ArObFaO5XW3xzRePuiAVN1LXrJ06aZ5a1FkiIoxs59lO9kRHpoyCbGhudafW6GEaW3W22HyW1W
 J7F2fm1IP80rveZa7hNc9KSmPZLVgKROSUkOVzfqLuDE3KO097SXVBTpNerFTIOitOuiJvsWuPe
 7f529rqQXy+5a166kWg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 adultscore=0 lowpriorityscore=0 clxscore=1015 malwarescore=0
 phishscore=0 suspectscore=0 spamscore=0 impostorscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180024

The XO clock is optional, but any error getting it is treated as its
absence, including -EPROBE_DEFER. If the clock provider probes after
the PHY, the PHY silently falls back to the configuration without the
external reference: the HS PHY switches to the core clock, the SS PHY
stops using the reference from the pads and fails to initialize.

Use devm_clk_get_optional() and fail the probe on errors.

Fixes: ef19b117b834 ("phy: qualcomm: add qcom ipq806x dwc usb phy driver")
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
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

