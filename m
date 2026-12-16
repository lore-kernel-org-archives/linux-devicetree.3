Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797380788;
	b=PCeYvS4oW/33JccgVe3/usdjCPBGIL6NIbmb+fsAvhFKCTvoMOzd8WjnbvIojwt6yazl
	 v2c+udcfTwJxdgwHkqpDyXn5RwZCnZ2TxWh17SiqR26DqIQmnEm1K7+LO060/9Ztqw30a
	 ooStcdN4ZivWYV6EJBQSI6TplxEfJrALBF1O+yOTntZ1Fu4L53smy9A/xC3m2ksClBbMX
	 aNHdzhQONdIfxVYUUXZlANrMjKbgCBtrfIUDIhuR1by9BZYLYOk83CrL9R8DFknrnCf+k
	 AEZ1GvhV1F6GL49dVfAFAKRQMSq6Mr8wGNC+AQwwmb2Udo2GbTYrwfjLtfdifBa+YPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797380788;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=KpLEMwMHOPW5p78WA7IhGrxYp4FwnsdwZPbfXXELqPQ=;
	b=pSWZeRG1jdR03l386xLLU5SX2aPzZOYjGXim4C4BY9I+94aP4AAy9wMKhCwvfsFc3GWE
	 a1W4HyGJ/0ndgrE3MVUo54X2tf3y7Z7VybAoBANONDxcejHfC3UR2vjJ+qI258L8CYE16
	 A2haZ6NdhDyckufsYkMzhxE8FFKWc6ZSpoJ54ab+G8UEZekEjRXGmJhjFuoqah/VvGkSk
	 hV1UWG3tdLqILv6e35jCn04nZ2ZuLhZ/kLAbX69qIHY4+0IaBk4Gh1vY7lm4XbqezRSU8
	 ktNjGx3USQiwGA0ykUtRyoMFwTEFPWG6GbGlWqPsMwKN1aQkKtjLfvHZCkQe1J5MGQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TXEWCK+P;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Tbs4jWti;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 255AB606A31F
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 00:26:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 255AB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TXEWCK+P;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Tbs4jWti
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG0Ei9j2760548
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 00:26:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=KpLEMwMHOPW5p78WA7IhGr
	xYp4FwnsdwZPbfXXELqPQ=; b=TXEWCK+PuFoRdOoBbuLUZHZq+nMmBL6Yp60ahu
	eYj8Q+0uJu2L3Q/mKfc94xvUcRPrVoG3xsxBHDfUMDPIp994UZkpGL5HEFmIaGDu
	pw3k3gfPVuW4dKkqee9XUy8lcSBzuEs8FeFwrNBRyWtWTGcJdxO8wwHY0TjmNLp8
	p0hXYKIssrlv4Prm01a9WIcj3qf/TMwdFbt7u+oQPSl3n6LvvgRcGuzjnyxKRLQ5
	fex/0X5G073SbBI330JLkkZO7xh7Vomx3fUduW3WTvWPwVbBqhgtySuY8XmLKCDZ
	v756mOrSBru2MdD2W03mYPRooRGLbyJOxcXzEOOBvi2dArdQ==
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com [209.85.219.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkb1f12un-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 00:26:26 +0000 (GMT)
Received: by mail-qv1-f69.google.com with SMTP id 6a1803df08f44-9211d51dd37so31100076d6.3
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 16:26:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797380785; x=1797985585; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=KpLEMwMHOPW5p78WA7IhGrxYp4FwnsdwZPbfXXELqPQ=;
        b=Tbs4jWti4Q4OWG5z1gZ4kDz0x2fugd6HQDPIuawq0iO/EY58LMkf3wxBmfbv0ZvKmN
         SBb5Cftdub8TNVshdVGS+XW52B2Qfovn+S83QWWZbq9wMIHN8HkNbpR03awmaeK3OumV
         IEFtzkPLplwyJusLI0QXR+ROltZ+/TXZbnOWfedWq4AoxoJmqkvOYeeUHTG94mMi5j2n
         a323gMV2YsltrITwcUkEbUXKHTalXemTKBIxUrWkRlQjmEEv+aEVoHL0h3pu/vxA5Mqc
         huRruUJ2b3fuwIHpG9+IEvV0tGD4CIrxRLlMtzJSCysCbQpNlDddYuA+VJGGg0ERuL4n
         0q6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797380785; x=1797985585;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=KpLEMwMHOPW5p78WA7IhGrxYp4FwnsdwZPbfXXELqPQ=;
        b=bvxuginvXFX/LzEoNjEQfELqMubN713F5jxGHzJGETbZ63bVbi2EFECpnueuwOlA4D
         IdslUAPYTma6zndjDm/vZxDeCssNfKqgdp00Qm3MuiUEc8Dskrae+63KsXgFVSe+87bI
         iupKF8uBErlb36c9sCkjIvQHxpeTmQOyOi6OCNZnq3mwsxgSt3py6trGE9HejAOwAVy0
         ffAt95jQVUn+Wb3KdPR96zx38SobQVzgeFlCZb4D2qC/L6WN7VeBd/+MgmHVsITj68UZ
         QoKmDBdyGnXuNvb0Ft/h2YAbvmF5Kw0bb/EBThNuZB7GNkapWCni7olF5vH6LN2dlqUS
         flnw==
X-Forwarded-Encrypted: i=1; AL+hErGxOfnv+dhizl0xyjH7XR5rFqjENE6hn4mpAF5nYN6zFSfFzc/xtMnQgjEouJm4XyDYvvNwicybRUpr@vger.kernel.org
X-Gm-Message-State: AB4q+uHtA00/s8FiYoAYDo1c+APJ+ATlylFPMnjcSbz9JqM/qR2kDBmy
	6QL+aB8Wx3NSQQlBy/0Ge2xg/fNsR+XIAAUqMj7qdOxXpQzHwEEcF2aiORbDXVAE9UC/MaxIul4
	1EzZhMm52fTzx0JYacIkGTDsnVBRxbyRN7ZR97L55nlDMkK8iHgdQEqe+jbcBFzBT
X-Gm-Gg: AZFdTZevhSzZByHqelL85tpvwsfd0GJEI2KtLsoReRDbXOav2Lcv7CPWddgNqBTXA5I
	dKBwvbwePJ9lhhFDTAB/g64yFfG+qLwLBnCtNPLkxoI8ccY9DotN5f2kLHAmwDMDPmLKdIZ0PWi
	UUxJVpE7Sa2WrNCTqB17CFkx9aJTSDLBGNcEpw8DYCRSU6CIh2NeHorOZ3v4HlgWlTfFLBnjKFy
	Eg+y/nBD0LO1CfU/RKHSiPIie664agvTwWfhUCuprbuEH8LdPY4bh/itCMKqOKdfHcS3Tw9t7L9
	RkGt///NHotTM9Wh9CiClacxaPa0HHXKoQfyAzZQXNCCF+w5TCnAPb2ta4xx0VYabNs3GQTd48m
	MldKOK12kFfHsXcx3+PgBNOBGgtun+FuIME6gFe5+T+3bKk54ssl0w98J1UwYOONT99cf6NexSs
	QgIELSb+G//qAs1AsMMryt4+tY7F21A2vNgvKysixc/X7jFfxns42OZAXPoTCmC39Kk3zaZ2KJ
X-Received: by 2002:a05:622a:649:b0:55d:3350:d260 with SMTP id d75a77b69052e-5603fe01a04mr6849011cf.22.1797380785083;
        Tue, 15 Dec 2026 16:26:25 -0800 (PST)
X-Received: by 2002:a05:622a:649:b0:55d:3350:d260 with SMTP id d75a77b69052e-5603fe01a04mr6848521cf.22.1797380784531;
        Tue, 15 Dec 2026 16:26:24 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54027220bsm826334e87.4.2026.12.15.16.26.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 16:26:23 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Subject: [PATCH v3 00/18] ARM: qcom: enable USB3 (DWC3) controller on
 MSM8974 platform
Date: Wed, 16 Dec 2026 02:26:07 +0200
Message-Id: <20261216-msm8974-usb3-v3-0-22f424155c58@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAJ/aIWsC/3WOyw6CMBBFf4V0bUmnpdK68j+MCx5FaoRKB4iG8
 O8WNJoY3UxyJnfOnYmg8dYg2UUT8Wa0aF0bQGwiUtRZezLUloEJZ3zLFDDaYKN0mtABc0GV1CC
 0VBpyTcLJ1ZvK3lbd4fhkHPKzKfrF8Up40w2hp//Eaou98/f1iRGW7Z++ESijkCWpAVBS8mTvE
 ONuyC6Fa5o4DLL4Rv52AAf55eDBIaQUTFelyir+wzHP8wM7TDZXGgEAAA==
X-Change-ID: 20260810-msm8974-usb3-8591395891b9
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
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3768;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=yP0qcjBn1EB66Gye3J90OriXmE2dykcNfDSCsWsHftI=;
 b=owGbwMvMwMXYbdNlx6SpcZXxtFoSQ7birYUPU0u5imZNPp2auuzN2Uulqd1VtfE3bLxWXVNZw
 7PU8pJBJ6MxCwMjF4OsmCKLT0HL1JhNyWEfdkythxnEygQyhYGLUwAmssue/Z+Z+3xhTt85NbFG
 +1+EGmo5NzbMX+k5if2ezcz+vvWfPv32Udl2WVeoeeX+zXOTRVJkrryfYKDMovbraM2J4CPnvk6
 Je1GTWvZVIbWpXvx/+C7V/qC5Vvm8ZxwVMubrs7+4UNUwZWrGwwMshiESp842aZnweD7YH/tgn8
 p03t3Zbvd2NZT2fTfmtLnTU6cUWWFXaSF4Svhq1C93Ryu2zUzuPFODzn48WnX6iJq8G597UPykX
 dbZ8n6nHQI3x0tufeSzXNRiMpNuy54DUzPUU6qY3Xo32/2/dmb6YSFFszuOpkop0v6u57g2X3l4
 Sb87uv347gONyZw9Rs7OVlMXNyk/nr7EbRXvvljj6L+eAA==
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-ORIG-GUID: 8Q6tN3hXH--oOuYD-RwbXWkO0_HrOM4m
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAwMSBTYWx0ZWRfX97AuZLvZr7kX
 udZ6EHRlWK8cnrHkupYPyTliE4QrVcSlVEfFwBM/FTIThy4llL4sg3+b/GlMDSXWnPWboNVDlyO
 4J4NPdJooXL4shMgTkETQvVRiB9vvTCXxR0t3fptGAKOrxhXZwL0K63oK3sza2lTMxZsKXJs+2X
 aZfYpYD/rrlrFzQmTUTPztZ52CwxBxadw8Y0XUdYY3Y7mrYCeQRiVuzHrXmgTOTyeHtveRfJSNC
 JGrx81OeepiTYqJvVCCgXfVz3EHVUWDujXvVoUZI5w3R6r/kH3Hu6ARLgxkbgQsZUWdyQodpAE+
 RBAmcvgcfVmbxEvwM7LH0QCMuTT/aQr20cTeBtZk8k5cRQNGjvfnRlnaDlDocGdvmQqgGRFaPPA
 Puqe/so3GLnfH1Ik2r236ZEUB3Dsb5AM93ZHbdGoymYTbBe9Q+IBq5R62iWHs9KZ/BbM8yoxFTS
 xHW9SfhhX7mt0eYzUjg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAwMSBTYWx0ZWRfXymlaODLPYpEx
 32MXxBf+KlFLm5a4G17ivANKCxHVGaPVmI4jhwu6R4gluzkSbyWIi9ZrFLwcl068B1630PP0d1T
 M/S2R/ZCBWOrxxLUVl5GFAegaXumJWU=
X-Authority-Analysis: v=2.4 cv=HvbjiETS c=1 sm=1 tr=0 ts=6b21dab2 cx=c_pps
 a=wEM5vcRIz55oU/E2lInRtA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=bC-a23v3AAAA:8
 a=EUspDBNiAAAA:8 a=PYnbXGkhdocRAQ7qkpUA:9 a=QEXdDO2ut3YA:10
 a=OIgjcC2v60KrkQgK7BGD:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-GUID: 8Q6tN3hXH--oOuYD-RwbXWkO0_HrOM4m
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 adultscore=0 impostorscore=0 suspectscore=0 lowpriorityscore=0
 clxscore=1015 malwarescore=0 phishscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160001

MSM8974 platform uses three different USB hosts: SS DWC3 and two HS
ChipIdea (normal and HSIC). Enhance qcom-ipq806x-usb driver to support
HS and SS PHYs used for the DWC3 controller and enable USB 3.0 host on
the MSM8974 platform.

Several fixes in the series change the values programmed into the PHYs
on IPQ806x as well. They were tested on the APQ8074 DragonBoard only,
testing on IPQ806x devices would be appreciated.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
Changes in v3:
- Described and enabled the MSM8974 PHY supplies
- Added the GCC_USB3_PHY_BCR reset to the MSM8974 SS PHY
- Powered the SS PHY down on the init error path
- Sorted the USB3 nodes by the unit address
- Moved the PL2775 and AX88179 nodes under the SuperSpeed hub
- Described the Dragonboard Type-A connectors
- Dropped Konrad's R-b from the Dragonboard patch, it changed significantly
- Link to v2: https://patch.msgid.link/20261215-msm8974-usb3-v2-0-355309fd8af2@oss.qualcomm.com

Changes in v2:
- Rebased on next, dropped the applied DWC3 binding patch
- Used enum for the SS PHY compatibles (Rob's bot)
- Added separate MSM8974 HS PHY init instead of changing the IPQ806x one (Konrad)
- Dropped duplicate define and forward declaration, used GENMASK (Konrad)
- Stopped writing LOS_BIAS on IPQ806x (Konrad)
- Programmed only the PARAM_CTRL1 fields set by the vendor kernel on MSM8974
- Kept parsing the old tx-deamp_3_5db spelling, updated ipq8064-v2.0.dtsi (Sashiko)
- Added fixes for TEST_POWERDOWN, lane override masks, clock leak and XO deferral (Sashiko)
- Added CX power domain and required-opps to the DWC3 node (Konrad)
- Listed one item per line, added blank lines before status (Konrad)
- Dropped review tags from reworked patches
- Link to v1: https://patch.msgid.link/20260810-msm8974-usb3-v1-0-1a47e1185524@oss.qualcomm.com

---
Dmitry Baryshkov (18):
      dt-bindings: phy: qcom,ipq806x-usb-phy-hs: document the MSM8974 HS PHY
      dt-bindings: phy: qcom,ipq806x-usb-phy-hs: add the MSM8974 supplies
      dt-bindings: phy: qcom,ipq806x-usb-phy-ss: add MSM8974 SS PHY
      dt-bindings: phy: qcom,ipq806x-usb-phy-ss: add the MSM8974 reset and supply
      phy: qcom-ipq806x-usb: fix the SS PHY TEST_POWERDOWN bit
      phy: qcom-ipq806x-usb: power down the SS PHY on exit
      phy: qcom-ipq806x-usb: fix the PHY_PARAM_CTRL1 field masks
      phy: qcom-ipq806x-usb: fix the SS PHY lane override field masks
      phy: qcom-ipq806x-usb: power the SS PHY down if init fails
      phy: qcom-ipq806x-usb: don't ignore errors getting the XO clock
      phy: qcom-ipq806x-usb: parse the tx-deamp-3_5db property as documented
      ARM: dts: qcom: ipq8064-v2.0: use the documented tx-deamp-3_5db name
      phy: qcom-ipq806x-usb: add MSM8974 HS PHY support
      phy: qcom-ipq806x-usb: support the MSM8974 SS PHY parameters
      phy: qcom-ipq806x-usb: enable the MSM8974 PHY supplies
      phy: qcom-ipq806x-usb: reset the MSM8974 SS PHY block
      ARM: dts: qcom: msm8974: add the USB3 controller and its PHYs
      ARM: dts: qcom: apq8074-dragonboard: enable the USB3 host

 .../bindings/phy/qcom,ipq806x-usb-phy-hs.yaml      |  26 +-
 .../bindings/phy/qcom,ipq806x-usb-phy-ss.yaml      |  24 +-
 .../arm/boot/dts/qcom/qcom-apq8074-dragonboard.dts | 158 ++++++++++++
 arch/arm/boot/dts/qcom/qcom-ipq8064-v2.0.dtsi      |   4 +-
 arch/arm/boot/dts/qcom/qcom-msm8974.dtsi           |  67 +++++
 drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c        | 284 +++++++++++++++------
 6 files changed, 482 insertions(+), 81 deletions(-)
---
base-commit: 25e3826fd0e2526f64bf8b664a2da5ea970c2ef0
change-id: 20260810-msm8974-usb3-8591395891b9

Best regards,
--  
With best wishes
Dmitry

