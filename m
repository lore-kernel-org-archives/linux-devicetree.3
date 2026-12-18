Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797574208;
	b=hSddIIowc6pGD0a01i6nUxWsOYDcyojWCowEEN6xJHx1HUb92OU2YzZ03ZkP4jGTeRRv
	 Crbv0oc1El47gNeIW8WE7QZKjv0+ZNAKF2HtumkMIhHaynPSe4RI19PK5Vw+aKHoMhPty
	 nu40gjthOFlQSI7SkIYnG5PsDFV+aE/04ExlICPju2AspDR/Zrg8XlBVOE9UHNtocfOZM
	 5Wcs5uzWzpDv4kntuoprJdt308LV86Dz0x0ZZUjyVICRNQx9QhyBbC18rByZkUyXiCejA
	 6TVfXuFLaquL0sYza4WwhT9KJjDBGn4h9cUNreKOURVRdYjTZ9nZafP+qqLFeNnjapw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797574208;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=P0JSPNAEl4w5XoCDFjv7BmsyyIYfad4C8GzMD/u/2cs=;
	b=zgJ4eet5y59xtdC/bChKqWyHG34UVzqA6TG82CKnd/V2gstZoGpKhZHcbU5bBAaq9TBa
	 yj4xj5qPMwQrq8TDmcbbRyshnyPmHqgstGgon6eSZsci/9+grGPmBRqqI6YE4nbaVsNaa
	 Ayqm87Tvp4/KTmJAxbzQ3qS/M6AtWZUsKXCVbAFcjuQ876RWP2399IPYKUok6wm+k9TRZ
	 wPojeSey5yRsvjgsnId/YiDHxOKRO828RZdmSYIcVspoEsBbCWNAL573ht3ISCeMO7cRW
	 NQXHAXUDPZUjBKIgIaiWWTisyqcGmxl5xFl/m8uXV28QqMwHXomnr6F9jshfWU82oUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=USpvin4X;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CL+zwpU6;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A42F2606A32D
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 06:10:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A42F2606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=USpvin4X;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CL+zwpU6
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI4A8Nd3608845
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 06:10:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	P0JSPNAEl4w5XoCDFjv7BmsyyIYfad4C8GzMD/u/2cs=; b=USpvin4XYgj49xmD
	0nnAAG8w0PRNtoz7HOq6cTrZpQsUNGyrLWa/eX2rluF6OF/USSVXM+T9GIgOacPh
	NgPQ0IlanQMkDl46Flr4+2+0q3stjWD+grwxWrZZpSPTckp3lKEgbM7Ey0fKRBir
	R1mDz2ypAjacypcc/8m8bZeHWsfHYR0PTfN644xqwkZW/BnlNAKgAenPiIdyjhdb
	S/sWZh0Xv9g+CNBS07pSeZOUch1bEA0yDcZSy87mcc2iNbcV5NPtBtRmJOViGb+J
	1j1NFhMvCDbN1h6HqDc+6hYa+JucEOdghqH2AsdGbdaLjfB+RW5OF5n3not8+etL
	U2VhfQ==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmwjp8eud-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 06:10:06 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94ff1ac3a60so84405885a.0
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 22:10:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797574206; x=1798179006; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=P0JSPNAEl4w5XoCDFjv7BmsyyIYfad4C8GzMD/u/2cs=;
        b=CL+zwpU6GDjjYfoPo9Aut79bBztgkHJVKXTQawoQGo9cZ+ShzP1uxS6PLgZmk7ydr9
         R8/x3SI6zUKhB08S4LB9DNCHJ3k/69Ul5pY7h+ixh136MVHwVubSbLSGaW/H2RCSUoLy
         hGAOZubNELWWpYlmMsqqhPLRtl1+q8lcsJX4m1p2aQ1OaFlh+em9mQXd5shZzGWJVd43
         /r+p5WbfNERR07hC6icBgnr5OpaNhdXVqqpxvHnNVXz0FIAMZ8qJ8hbFxnSpz3voOoXD
         kRIaXlf3Uijoulh6QP+PabXKR+7P6bwcbZ8SNrWW+qyGKwpgkV1JYpc/ii4d5W0VExbc
         8PIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797574206; x=1798179006;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=P0JSPNAEl4w5XoCDFjv7BmsyyIYfad4C8GzMD/u/2cs=;
        b=L7PgBVGTlgVJwmSE22T0jVydUPLVcEviPQZeTEIRwGX2IjIT3Dy7WV5z0u3UieYX1A
         7F/LLDckavthrgrI+wHdyEzYdjEnKCgz7J5dFFKQLmGMkcWYk8fi6b9RkPV1c8Jntw1W
         kBkbBlNcXUI/fdKvLdh3HzmE3d93bskIhatLQIHYVlhc3hjAinW7aakBvpFBI1Jl+1cH
         J0HNas4MR4qXx3aEycNI/UlWHqxc0gOVcmWUQT9wKzJhwnpO9hKQMqlNpPPczj2Z7lBo
         iElrrNNIJY4Y4xXOa3Eo92sHTh5pt9vDavlmsaL2YTjxeUvN6pxkd2uJj4WM11qdk7p7
         H/Bw==
X-Forwarded-Encrypted: i=1; AL+hErGxpoUbXPvgG5IKUHof7DM0EdqJl/rIhHhQASKhKdK1KC22hOtY32Z/uuNkOI8tIZqK3tFhIM0OvlKL@vger.kernel.org
X-Gm-Message-State: AB4q+uEwuWp050e9j4AO0SD1wYQp96NKD1BqVWIQG/eM/FLk9Flly0cR
	KGqmwiTUQpba0lm29n6ajzlDmVPEAIyKV5+C9g/ciRfcUvS8su6APCDzC5pzv4sCPH/Mrtr+DD3
	P4Odm1MRLsDIwx7msc9+huZHA1ciKgBm7u7XlKFHJ2HfkDdlrjBpzmhZ63FH2GOv3
X-Gm-Gg: AZFdTZc8mANjQeHCvh6gEAEZgaicZ3WtwD60jCzsrGexItaWviCWWRG34gYVksvkRhb
	y3VFJ9XXEVOVrMJdZDqNHYGnbxzHeA02U8P7A6RBM+Qc8ey602lP3d3qWoeW3u6pIoek/UUg0ZX
	WCeqX/4VLPc61cs/yA5XZX0RWkTqh4Ez8AzrdXN38MOZAdxteM70k6Tb2npf9XLBNg8NZuCY8uV
	Sk8fgmHVKGoysWRs73icjq7bblP0TaouMZ0D0PMoQbfiqa1BImXvQW70b3m3i0Ne14tfr9rkMOg
	9hQP8bA/fmqgdTl6qNdd9oG1W2t5Dqmt+4VUtip6tsZlr7sxP10FKBjxBS6sLEohnSkEOPIk+zE
	OkHPZd5LfQ+3VBVJ2lSpBUJ6/SLXC0c5lbKq3stfnAKJcfYAJ9/fuUTaWM5DL1ZtVoXW+nJh6gF
	kEBg+ubzAQno0kmT7d3s0Jj/eDKyNmnIA5+PvlqeSwMdwfv9v3EmyY7qbY1CrRJWvW3zmxEOXX
X-Received: by 2002:a05:620a:458f:b0:949:2fca:4a82 with SMTP id af79cd13be357-94e6df0d4e9mr1183445685a.32.1797574205782;
        Thu, 17 Dec 2026 22:10:05 -0800 (PST)
X-Received: by 2002:a05:620a:458f:b0:949:2fca:4a82 with SMTP id af79cd13be357-94e6df0d4e9mr1183441585a.32.1797574205147;
        Thu, 17 Dec 2026 22:10:05 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54043ea42sm2219398e87.78.2026.12.17.22.10.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 22:10:03 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 08:09:32 +0200
Subject: [PATCH v4 11/17] phy: qcom-ipq806x-usb: add MSM8974 HS PHY support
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
Message-Id: <20261218-msm8974-usb3-v4-11-c57330e55b5e@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=4867;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=vY8shyDv79/kwJgshvroZlB0828cfq0+gvU9sEMbWHU=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJM4hR5xWVYRU49fOpx72iDCqJTtr5PiAjtsuI
 f2KGcWRZpaJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayTOIQAKCRCLPIo+Aiko
 1fiVCACXGOctwT0KXnABkvhK90hkAmlUsps5LwtpcD4/1OSA1Ev3Fc1b+v6E7iCtDFK+KUig0z4
 m3kUjQ7/1KVGZuVdNOf9txyyQ9t5/DgSNdmPzsD9sJvvbUTlFjtn9G6za37VXQSb4SFcn20G+zM
 IkUPcOTu8wuj/uly7lM9o1qs2lOeC4XwCrsC10XKZs54Qqd8XispBo+MjEYVbAdiW/UmBm2VGBH
 c/QhJlIa6Yw/CYT0HywXBYGpPfDhEMODtiOzEwIyPsQh+1UU+dicAgOp8JD+1eqrY32uraTPAiD
 Afax8Cd9Z5Fu4SY3KbD4no5LxMDrbwW4Q6oQEB6TQijtpuG0
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAyNCBTYWx0ZWRfX2wGZFdtIer5Z
 xL4SYLDBVLGlbUnQjj3Y53uRvl32sep3nfgfOPgP1pkMOSvd2gkhWALgi2sZvwh2Ivhehrs3mCP
 phIjR1AzU5vPrKKrteHxKca1rqW6I6o=
X-Proofpoint-GUID: m2tmz6tQOX3bRCzkrNl9UqlT4IhYgU8K
X-Proofpoint-ORIG-GUID: m2tmz6tQOX3bRCzkrNl9UqlT4IhYgU8K
X-Authority-Analysis: v=2.4 cv=XuJvqlF9 c=1 sm=1 tr=0 ts=6b24ce3e cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8
 a=-gC3t1Fo2FXkLmGSf_YA:9 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAyNCBTYWx0ZWRfX6uttSDV57ecu
 zZ4H7SmePDmIVdW507BLKRkv0sekYhhGs312KQKFblfC/5d1J1A1CL9B82iLyk4m2zuD9n5ncKO
 l+QAuDIXplDHUigOjfgwBzlGgr6Z+DPSd6yBUeNNnLGQkg80Rrfy5ebkW8MseBc+906eNnJPqhi
 qpsLOxP3ZsCeM3isA21mB02oc2bxebzxtoXIveghtRCvMLt9U/bpH5n2GMny1AEk93PRlCWEAFT
 NJDkTCk103uAzUdpVaxKTlWa9ZRGHWDWKQ00P3/fxo+kYRy2dkx1WVEoAfkljlMrtZwYtCbFXHK
 +DcrN3iedCCZgo1JcqwDAwWiw/kFf/Hkr4Ks4Hys0s4seBYlatg2DYQtaVfmCfCJDDJCPW1IAF4
 fBKxrddejmCWkS+B34Xf7OOYeFAm9Y259AE6HHIJPfoadBQjqLWlQ3dljPxboyCGrGKXBZUQnYL
 Au4YtbdnwRa05KXdPXQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 adultscore=0 lowpriorityscore=0 clxscore=1015 malwarescore=0
 phishscore=0 suspectscore=0 spamscore=0 impostorscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180024

The MSM8974 DWC3 wrapper embeds the same generation of QSCRATCH
controlled Synopsys 28nm HS PHY as IPQ806x, but the driver only knows
the IPQ806x variants, so on MSM8974 the controller runs on whatever
PHY state the bootloader left behind.

Add the qcom,msm8974-usb-phy-hs compatible with its own init sequence,
following the vendor kernel. Unlike the IPQ806x one, it must not
overwrite the whole PHY_CTRL register, as the power-on values of the
reference frequency selection straps have to be preserved. Only enable
the UTMI clock, release the active-low DP/DM MPM clamp, signal VBUS
valid towards the link and disable retention, then program the
SoC-specific PHY tuning parameters.

The reference of the MSM8974 HS PHY is the CXO, which runs at a fixed
rate, so set the reference rate only when the platform data specifies
one.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c | 61 ++++++++++++++++++++++++++---
 1 file changed, 55 insertions(+), 6 deletions(-)

diff --git a/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c b/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c
index 1a0531d5edb8..352b9fa29ab0 100644
--- a/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c
+++ b/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c
@@ -17,6 +17,7 @@
 #define HSUSB_PHY_CTRL_REG		(0x10)
 
 /* PHY_CTRL_REG */
+#define HSUSB_CTRL_CLAMP_MPM_DPSE_DMSE_EN_N	BIT(26)
 #define HSUSB_CTRL_DMSEHV_CLAMP		BIT(24)
 #define HSUSB_CTRL_USB2_SUSPEND		BIT(23)
 #define HSUSB_CTRL_UTMI_CLK_EN		BIT(21)
@@ -30,6 +31,9 @@
 #define HSUSB_CTRL_RETENABLEN		BIT(1)
 #define HSUSB_CTRL_POR			BIT(0)
 
+#define HSUSB_PARAMETER_OVERRIDE_X_REG	(0x14)
+#define HSUSB_PARAMETER_OVERRIDE_X_MASK	GENMASK(25, 0)
+
 /* QSCRATCH_GENERAL_CFG */
 #define HSUSB_GCFG_XHCI_REV		BIT(2)
 
@@ -115,6 +119,12 @@
 #define LATCH_SLEEP				40
 #define LATCH_TIMEOUT				100
 
+struct phy_drvdata {
+	struct phy_ops	ops;
+	u32		clk_rate;
+	u32		hs_tune_val;
+};
+
 struct usb_phy {
 	void __iomem		*base;
 	struct device		*dev;
@@ -123,11 +133,7 @@ struct usb_phy {
 	u32			rx_eq;
 	u32			tx_deamp_3_5db;
 	u32			mpll;
-};
-
-struct phy_drvdata {
-	struct phy_ops	ops;
-	u32		clk_rate;
+	const struct phy_drvdata *drvdata;
 };
 
 /**
@@ -298,6 +304,36 @@ static int qcom_ipq806x_usb_hs_phy_exit(struct phy *phy)
 	return 0;
 }
 
+static int qcom_msm8974_usb_hs_phy_init(struct phy *phy)
+{
+	struct usb_phy *phy_dwc3 = phy_get_drvdata(phy);
+	int ret;
+	u32 val;
+
+	ret = clk_prepare_enable(phy_dwc3->xo_clk);
+	if (ret)
+		return ret;
+
+	ret = clk_prepare_enable(phy_dwc3->ref_clk);
+	if (ret) {
+		clk_disable_unprepare(phy_dwc3->xo_clk);
+		return ret;
+	}
+
+	/* Keep the power-on reference frequency selection straps */
+	val = readl(phy_dwc3->base + HSUSB_PHY_CTRL_REG);
+	val |= HSUSB_CTRL_UTMI_CLK_EN | HSUSB_CTRL_CLAMP_MPM_DPSE_DMSE_EN_N |
+	       HSUSB_CTRL_UTMI_OTG_VBUS_VALID | HSUSB_CTRL_RETENABLEN;
+	writel(val, phy_dwc3->base + HSUSB_PHY_CTRL_REG);
+	usleep_range(2000, 2200);
+
+	usb_phy_write_readback(phy_dwc3, HSUSB_PARAMETER_OVERRIDE_X_REG,
+			       HSUSB_PARAMETER_OVERRIDE_X_MASK,
+			       phy_dwc3->drvdata->hs_tune_val);
+
+	return 0;
+}
+
 static int qcom_ipq806x_usb_ss_phy_exit(struct phy *phy)
 {
 	struct usb_phy *phy_dwc3 = phy_get_drvdata(phy);
@@ -462,6 +498,15 @@ static const struct phy_drvdata qcom_ipq806x_usb_hs_drvdata = {
 	.clk_rate = 60000000,
 };
 
+static const struct phy_drvdata qcom_msm8974_usb_hs_drvdata = {
+	.ops = {
+		.init		= qcom_msm8974_usb_hs_phy_init,
+		.exit		= qcom_ipq806x_usb_hs_phy_exit,
+		.owner		= THIS_MODULE,
+	},
+	.hs_tune_val = 0x00d191a4,
+};
+
 static const struct phy_drvdata qcom_ipq806x_usb_ss_drvdata = {
 	.ops = {
 		.init		= qcom_ipq806x_usb_ss_phy_init,
@@ -476,6 +521,8 @@ static const struct of_device_id qcom_ipq806x_usb_phy_table[] = {
 	  .data = &qcom_ipq806x_usb_hs_drvdata },
 	{ .compatible = "qcom,ipq806x-usb-phy-ss",
 	  .data = &qcom_ipq806x_usb_ss_drvdata },
+	{ .compatible = "qcom,msm8974-usb-phy-hs",
+	  .data = &qcom_msm8974_usb_hs_drvdata },
 	{ /* Sentinel */ }
 };
 MODULE_DEVICE_TABLE(of, qcom_ipq806x_usb_phy_table);
@@ -494,6 +541,7 @@ static int qcom_ipq806x_usb_phy_probe(struct platform_device *pdev)
 		return -ENOMEM;
 
 	data = of_device_get_match_data(&pdev->dev);
+	phy_dwc3->drvdata = data;
 
 	phy_dwc3->dev = &pdev->dev;
 
@@ -514,7 +562,8 @@ static int qcom_ipq806x_usb_phy_probe(struct platform_device *pdev)
 		return PTR_ERR(phy_dwc3->ref_clk);
 	}
 
-	clk_set_rate(phy_dwc3->ref_clk, data->clk_rate);
+	if (data->clk_rate)
+		clk_set_rate(phy_dwc3->ref_clk, data->clk_rate);
 
 	phy_dwc3->xo_clk = devm_clk_get_optional(phy_dwc3->dev, "xo");
 	if (IS_ERR(phy_dwc3->xo_clk))

-- 
2.47.3

