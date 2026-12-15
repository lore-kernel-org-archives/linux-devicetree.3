Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797354900;
	b=Y2yb1L4mIjotmM1TMZ9lYltynsjCNMWFPEbA95M/+9JTqr29NqsqDuVWt01NeEzLIZ5Z
	 ceVBIjnbUiSSJ2ttNvLpQwy6R771tB2mfYaBPvfQJM0/M3TQJeLSaQ7qDmAUNPvnNzH4w
	 /KFQgYcToPhAlbMA3/KX2xVianQe07GWnJG2Xq4hJcvglOBz7vGwoVWnQ9ITVFReex2mG
	 rg+yghKjIiL8BkFLbZhtfFVEadOgCX3eznD1P6M8/yycoKldCCJ6syyVrW3muCmRJEvcQ
	 eqjyIYd6ptB2BMvzI/E273p4dTIJh9hvClM7+dCPmdGxfusnap5My1JLd/J+5l7LjWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797354900;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=v9DbLmmWym20ebRe9lFp2hdSk0vETvl5EqI99O8DzNM=;
	b=GLQAkOd9xuIU2w6foNzfwm9zLVwm6Y//YlwIlTCzSB1vvtvXD3oLTZRb4HHf4AjbLf3s
	 ShOk05+nNUyVf7hciL9SyVAYqYW+OgwYb0I9OHGQLW+v4p5doArXhEJyU58bVgsVFvIyg
	 5HnqaPJaGAOv4zkjR76ts0+ALH1I4Td/79rVayj9kyPjhRE6Ixk53VM79N8ts8ZV0Ww+0
	 jc3s2yMWimvVh+AMBZM/ylM3eoinNBZRbs1z+3CvSU5XKQrBEteHoSUPxfaIa858zaJtA
	 ZSYgs2FZ0gvkFANjj3LKX1ENhYmqG1N7bF/9RBAjjKwtgGu7SqXwbyBOW3uOlGqwXyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eIws0ogY;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="Ml/E3LeD";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC66E606A331
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 17:14:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC66E606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eIws0ogY;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ml/E3LeD
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFGwM1U1407066
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 17:14:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	v9DbLmmWym20ebRe9lFp2hdSk0vETvl5EqI99O8DzNM=; b=eIws0ogYb+EOs5ds
	W9L1BZBOsc5PiZmmEo0K7ykLSHj49eUXBqkoks9cUnUkC83759ROdDaDBX7WVqDG
	r+u8f5oYgWd2DrrQKX+z1ZVghFqqKLs/Vg0Wks/FRSOgvk6e1tGQke1TX3kmQAGQ
	VtNs5MZ/NVLjkimzkygb4AHskBWNTccG/RQktjIxunj08pwe9MNSrtc/yNez/gkS
	LjHL9hQ10Ll5NLJh/NbT6kUqttvGgtnZgMSjDKOhHN66kEBT9PwHGpEDxK1vmnYF
	Tr0MJ68nHCrd4ch/z+ZOKN+mFmjrIAC66h7xD31uwkoQu497WZCejD+jjPOcVJn3
	HMElZg==
Received: from mail-vs1-f71.google.com (mail-vs1-f71.google.com [209.85.217.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjyh0b1qk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 17:14:58 +0000 (GMT)
Received: by mail-vs1-f71.google.com with SMTP id ada2fe7eead31-7db3623d63cso151401137.1
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 09:14:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797354898; x=1797959698; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=v9DbLmmWym20ebRe9lFp2hdSk0vETvl5EqI99O8DzNM=;
        b=Ml/E3LeDfeYPlwN9AQiyOLl59CsoRxZCFpsBNL/CXW7LWpDUL98ieKnt9ZLbAquyzd
         c/DQrTw6Yc9t6FOZlyJCY/oYVsAK4dkAqmlwYJFUEIVKRajdv2caKgiMf1Hu+xHJhN8a
         1V/ZFOqjrLN1vlho63X110UUFdd66yvprBbyXY2yeWcibhzA+Z4G0MnxcAdZtbOf3alR
         BeToG6sKUbNgRbXr4x+xR5CczEF49h5LxqmFo13R2+s17l7BCCM8XxA0lOKOZVeod4aw
         6w+rwf8d2VBuF76g/kWXpf0uCIPoCNWUiQC3ukbOPcm7wzaKiJrpRMRdYSkczzv4Ng2G
         J7Ig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797354898; x=1797959698;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=v9DbLmmWym20ebRe9lFp2hdSk0vETvl5EqI99O8DzNM=;
        b=rHmx0nvCUHoBA2AEpWAd4+UoRhEev3THGizLGq8YxgPqtnuUpweWaGNHQWWF/lzcIW
         5su5AdzJhaSnK4QyH5EtXJx/k5WxczVRS5p4QfSkAJH2fmMi+H9IvuqWMa/adKJSobdE
         cboZPk3x9XVh8L/CfIC6IWy855HLvp56ZNE6EhQgBfm6Ffycg+YsU/ptyDsBGWBkCYXK
         ugVzVlz+V+b0IS6SNtKYj5pKdEhBVtFnCr4OrXTvq3KD3+UJD2IED8MCgOsQbiXp4OoR
         SNw2383D9Y58PJEN8wcfsRfwC03CIJY6VoDo+IbiSB9DlfDkgmPxmlOAUwjxyyTml1u/
         y6og==
X-Forwarded-Encrypted: i=1; AL+hErH6L+KTx2wmAVyp5UaOwHcXuNxcLaTUOCHbXiFEGVabEY/n0N7Iubk3iKajGhI1ZywLNtdMjGjQ+4/S@vger.kernel.org
X-Gm-Message-State: AB4q+uFbtTxEod32+gLKBzdVgMLW3dblmClu7mhJGqKMw2J2oixTA0vA
	Gv3Erh9YhCNKC0AXtc2dwyfv4UM2wJKB9NaBhBWvU2XyXMgurvlb0kMmdXVcBlpnVwN3kRZhxN3
	kdkVjyWiRO76LnC0ITMlzjXo5DRgwlGiuynvOAMXf18HLS8AxIHuqPcCbiFSvOlfL
X-Gm-Gg: AZFdTZfjiOXt0/wUYhAEHe1p1IYwJKdluBxAb56SyDUR/SQQb8PwXgtoMx874PT5lbH
	5Pp26B2eKZFe8ys1Yy41xSukt1uOe62Fmzuyeo6XDyW6f/d2F0nFkhAEOEuHsHZCl79nMVrBgvi
	YZJh3+NHeCQO75DBcoZ4YCVJyVpYgD66mzvWIjY+5z6Ru7tcj6+l1IxVSQBk+RYoJLrjiU0A8wN
	2cOBo0M5FtzQN+gwhm6iiYkX5pvLdO+uHdH0C69ilY29SzxNwWr82ryAfdG/2J3/KxKU1/oe/RQ
	lOCwhyKi2+gErUEilgGSfVZNC4A8VZqGIW3GparMkJUOxMfs91xqZwW5w0TkWzNP2UxkNU0uRDL
	m3ZSdXQgX1bSxNjUsyNDrA645+d02otFQVTwYICbfpS3qfhLn8bRtbLxbCoI0pL0l/HQ2A1Dguj
	ptV+tnYZ4qh7V8gH2A+ELMEjhTrISO1pOzfbyYuEXTv/7VylFcaNz0wQnQqxnARwVIJWphv4sj
X-Received: by 2002:a05:6102:5123:b0:7d6:864a:5523 with SMTP id ada2fe7eead31-7dbd046341fmr5144137.27.1797354897913;
        Tue, 15 Dec 2026 09:14:57 -0800 (PST)
X-Received: by 2002:a05:6102:5123:b0:7d6:864a:5523 with SMTP id ada2fe7eead31-7dbd046341fmr5121137.27.1797354897416;
        Tue, 15 Dec 2026 09:14:57 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c540272446sm599808e87.10.2026.12.15.09.14.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 09:14:56 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 19:14:41 +0200
Subject: [PATCH v2 03/14] phy: qcom-ipq806x-usb: fix the SS PHY
 TEST_POWERDOWN bit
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
Message-Id: <20261215-msm8974-usb3-v2-3-355309fd8af2@oss.qualcomm.com>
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
        devicetree@vger.kernel.org,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1309;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=dtQT7W6sXZEnLa011dBIa0Hd6meN2+dKj78WXfvw5GU=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrIXWDfZ15F3NCACNyBJGBBI+klcC9YNaDeuWrX
 QLN8YAmMUWJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayF1gwAKCRCLPIo+Aiko
 1fntCACXxaeylkCJGsBrO0UurMvyvEedSeZCEMFKW2rDN+ddCvl0XWpMORrDjONNotj1K1aLQ2o
 sxZnd4lFelMxg9Xgv/0GpnRQNLeUkj8c79oR3SDH+WxIe3uxH1GO8PQF8f4sq8fWrV63CDLKgLU
 2zOAxtoXx6seMslEQCWidLi0vJkC9b17rJgunzFBAwO6FJTtEtqw97PVV/PbbHo6WzIpRcqQt32
 AdNwoo8zMzYXLR3QZJ4Cgwc3VMVJSYdPun7IK6jBIBC642WO2ykBvKFMpQKeStBJZo883AEHKqk
 wA/h68FAuXwZKk0eKUjS/dM2IRuRY1gU5vmckoP/yfXbUbr0
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2OCBTYWx0ZWRfX4N0KwbY46rwv
 ZWdjVq/DNRAa7nx82Y8vV7IfMpwFLS39PpJhYGsYDXmgD/TRiXSHMzsJwYUEIf8sYSeuw66+mp+
 1slPmPakJR7Hl0mEofXdUeXV4Ttc/U+KqFt1OGNLktZK0MOcbShmpY+eWgYjItCav4lb6KkG3Oo
 2cjE6/9xt29lAcs9TiTsorGaOzYSgRJz2KlDrjJ6jFKDmFLURpJm7TnoYIlZUOcAMoNQ00rQv/f
 YSFJiJs7UByoM58qnb/UYc4/asb/oqQ77lbKue4azthFh21RdnstiD3BcaQ77f0pFNo7pNEJLbM
 Ewc9cbkbktOijWh4stlk+/k7uKXZVFehbvBVt9wOG0bWLbGFUjQHGSY09K1QoHqBlSrFdIyE9rH
 5VbCgzm52/hskYRtVHfyEKbNCEeFXXqIX4tj15bcU0gxxPEN4BxGHvgnrt6hyoD4BEtQ9Hhf2T2
 Oz9THzFmZ4lFf3jpSrQ==
X-Authority-Analysis: v=2.4 cv=TdwDJhQh c=1 sm=1 tr=0 ts=6b217592 cx=c_pps
 a=P2rfLEam3zuxRRdjJWA2cw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8
 a=dvWP00IZLZjrm0WsKW4A:9 a=QEXdDO2ut3YA:10 a=ODZdjJIeia2B_SHc_B0f:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2OCBTYWx0ZWRfX/rrxoGCaE/kx
 JOX6MLFYpC+q6CkJ6EBABvlj+nSnlRTyUsNF6GO09U3DWdQUhnn16i3XrXOGclx/d6+NCNnlm++
 hlX6JIyyqUVH7zR6erAzuvafvdGgjFk=
X-Proofpoint-ORIG-GUID: ybdEK_dXUr2FRo7bFI5ALy_ThhieI8Ns
X-Proofpoint-GUID: ybdEK_dXUr2FRo7bFI5ALy_ThhieI8Ns
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 adultscore=0 spamscore=0 bulkscore=0
 impostorscore=0 clxscore=1015 phishscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150068

The SS PHY exit sequence tries to put the PHY into retention via the
TEST_POWERDOWN bit of SS_PHY_CTRL, but defines that bit as BIT(27). In
the DWC3 QSCRATCH SS_PHY_CTRL register TEST_POWERDOWN is bit 26 (see
the downstream phy-msm-ssusb driver for the same IP generation), so the
sequence pokes an unrelated bit and the PHY is never powered down.

Fixes: ef19b117b834 ("phy: qualcomm: add qcom ipq806x dwc usb phy driver")
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c b/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c
index c7e726d00edc..c41c53828f51 100644
--- a/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c
+++ b/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c
@@ -46,7 +46,7 @@
 
 /* PHY_CTRL_REG */
 #define SSUSB_CTRL_REF_USE_PAD		BIT(28)
-#define SSUSB_CTRL_TEST_POWERDOWN	BIT(27)
+#define SSUSB_CTRL_TEST_POWERDOWN	BIT(26)
 #define SSUSB_CTRL_LANE0_PWR_PRESENT	BIT(24)
 #define SSUSB_CTRL_SS_PHY_EN		BIT(8)
 #define SSUSB_CTRL_SS_PHY_RESET		BIT(7)

-- 
2.47.3

