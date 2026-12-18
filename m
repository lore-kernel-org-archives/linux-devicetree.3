Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797574215;
	b=YTUcoOHokPn4isI4N8SpPIsvAqBYccFlwQvM64wdDYwrABA6p8gZtOsj1cc+eZnhL7rB
	 kHIMcpwK8Zhxt6CCI7jzr16wqw1EpmrZGLrQEhNltA59lckJGhye2z0tGEHv5oz4ff4SN
	 vv6sDxV07fLMyiMOOjd6aDbA+KsLS5i+FGeonysMJ/PstxKBWidAYbXoKHxnvexCqqWna
	 xCH+PEyKS90LHrxIUfvLxAE7gvRB9OOFKYeH86XuW5PcoxMYfskAfe75kFOMhk+79SEna
	 uKNboaeZG9i3FrRg7mzTuL2Ht6xfxTZB96nHdrMBf9wePgwJR7wcwI5PF/7VGpZMfwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797574215;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=oWksko/MsgzebfoK42046mV+1stdQYKHwm4WqxwLUGE=;
	b=cIK+Ny/3Vw3/Af4iZQ5rz8WQxX4UGpKTvXzHKsUpD7dvx++8RNVbvdCnx4afXqZ4pcnv
	 IMNVGa8jMgbGwVxMPbAlaVTueA1pU4njkA2AYJX5BL0ptipY+L6fCsTQweT3anpBOrmZ1
	 owLrjJxhVFXptB6fRaNEHv/fFkux8htsQt5slFfETe/1Y8cnXztWraMcSlExqrBaGs3Qe
	 qQqlEbpfa9eMMv/e1GrGhJi6QPM9url4IR2IOHHhaXFfyE0VYwjiHl/Z6xyo5vKdkMTT0
	 OpkG6i7gQCOGprjPpieGYjIDgMJRawDK5PNUTM2tJRekNWxhrRyYvsUZkHbI5GQZujQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ETPIeadi;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DRNMaU7W;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC59F606A336
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 06:10:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC59F606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ETPIeadi;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DRNMaU7W
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI4A8UX3608830
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 06:10:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	oWksko/MsgzebfoK42046mV+1stdQYKHwm4WqxwLUGE=; b=ETPIeadiBB5vta8K
	hL9VMVKURYX1FQCiZyp5dOh2GTNZqg9Ma4n0e/Z9OVVj1NTBho6Ctl/9g4VXywnw
	/sD5QNx5jeBaeggAj0cHUp9f7maRJkK+FeOlwjRuOtx2gC5iWG2fP1BwwBIVA6Q4
	7L4x6DCxhBy/mgADEgwo7T/SRcHKf5Djy3j01J8LA+3KOBi6UrGE3RMz0hVUQPTF
	mZlFm0OveqgWM3N0NxO2a2WBicg6U+LqVb/jhqpHRWiLEAUw+c6CkUtGWY+UsamV
	MnasuuV+Kb49GfADGCKmiBV3PYlRU3b18RQEsRfwiEKMHGAcFOd/d/nVSUgeVli5
	zsBgzw==
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com [209.85.219.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmwjp8evr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 06:10:14 +0000 (GMT)
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-9210bbc04abso31970196d6.2
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 22:10:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797574213; x=1798179013; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oWksko/MsgzebfoK42046mV+1stdQYKHwm4WqxwLUGE=;
        b=DRNMaU7WuvVzNCb06/zJBg2bNZ/mSflunKqLwEuFNMjCfQ2WNKQeFmpMMbCLJ7gqS2
         o0TgyEd48ymWT81Yl4ZpTh+hv4HguLsVl91jBNp15+ftKmrjfa7v92vWli3OgxQyC633
         GL3CQj5cL5lPRBrPB2k4ZSQSpPzeaPHlhIuRe023o08z/pAOK0RC91uv6yHPTDqIODRS
         tvNhN2GiGRvvRC3mS0NXvf//BlDrHBx8KqNb3EelRsiwhap9v9ZIKVQI+dcAxH+8TL6X
         ngluTMenLcfYtJW2QUOgI0HgT+LitmtkinLi21feaozGN/rwm/wO3xMfhvoBaticF4En
         aDRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797574213; x=1798179013;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oWksko/MsgzebfoK42046mV+1stdQYKHwm4WqxwLUGE=;
        b=M0z+gjw591bxuAihS1ludyWbVasrbtmQ5uT6FXkT1u/J1xsfEejesSBFLc9hIiueXR
         6qdeERmzWd7DRjGTmZXx4JHnVjmtqLVGuxg4S58NkDguhTVTW+HUKLEa01jE+nL3wYJ0
         w1NnxTlxPRbN4t7wYxGPzKi/RM/zIhmB9EOFTTjLHi2gyTM+cn4HMQRNjOeRttklb8BV
         sXLMGM39Rm3PkaOAa1N23YjG+vwTobCiU0SJXOjC0by8SBMGc/Kpxq6n6GbhRAOuGoY+
         r3IGuWvMuCrN7895UQaeeTsaUYOR7pujkvaDuuIA095JWuLWZoCm+ak1b06fBJ1VsI3w
         BvmA==
X-Forwarded-Encrypted: i=1; AL+hErFdBxaGchvxAYOVEy3A+VqxIZUZlPvLpLVsiIdTWwFPCLbfzfgQivJd1mePkr3KnMHXbU/PK+THBw+u@vger.kernel.org
X-Gm-Message-State: AB4q+uF+oiXWNdHGGrugkVdTzqtP3DdquogCf+cH3imawvie1auKd4Ei
	vHCwxL7w6T/bIjCNmve++RTilN1d4Qzhfrj+t6dsZFTgU4ZGnuk5GwT7vfQQ+ziGgQSkAeCQFam
	b1HGk60GHBNH+kgqfEowpedPGF0AtJ3TA6YWqpEMT6lKuo2KRMuk4Z/UDK+6leQ5U
X-Gm-Gg: AZFdTZdKN7bVVcBnkNgNC4detxCwBcyxoDVD9vl0R9qejmpswUm5Y/S0KwofCifZn90
	yZIy9iis4v277F98jIrAolAGRuF45rl3n/sxmdHYcagxWu2REBWdrM8TzEoycJovPDLNhfxHaS8
	u8yeL66w45VFuI7DTGenbyCghp9McTgQEDd2s91gknB2YYHaQRzk6Rn+T+suDyksxqOnEdWfdx/
	C2tEsi42JwCu6QIPqWlG98vj+5etXVk3AbnM+wQg9nRlF0HgC51o90hQQnMMmnbPMo3ynW9DBvQ
	7Z+LlreqNlFW2iqtka2kyAVFEumeNi+Qh8jt8W0gDD0r++XGYP5MVBTk6DObq2oAIpnHXgfymyw
	UjWPyvw6jCaq/DrOKTXdRwGFQhIgvUIOCZHRQrxD5c0KQ/ZCw2W2enxuSoq1pWDwwfGbbVrP1DI
	vl0dKajMRhLor8JX8jEa4zLLBwEMG1bYcX11b2N+CeImXvQAcIh+NhfsDR8/Nlnw2qTB+T8WvP
X-Received: by 2002:a05:6214:85c6:20b0:924:56b8:ae57 with SMTP id 6a1803df08f44-92456b8b3c5mr52731676d6.35.1797574213303;
        Thu, 17 Dec 2026 22:10:13 -0800 (PST)
X-Received: by 2002:a05:6214:85c6:20b0:924:56b8:ae57 with SMTP id 6a1803df08f44-92456b8b3c5mr52731276d6.35.1797574212626;
        Thu, 17 Dec 2026 22:10:12 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54043ea42sm2219398e87.78.2026.12.17.22.10.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 22:10:11 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 08:09:36 +0200
Subject: [PATCH v4 15/17] phy: qcom-ipq806x-usb: enable the MSM8974 PHY
 register clock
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
Message-Id: <20261218-msm8974-usb3-v4-15-c57330e55b5e@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=5158;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=XT28CjGyDdV41oO+C0GyGGBvhtPbr/bsmg1SkzT8Dnk=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJM4jkVP0mnys6ZuHrv3sc2mLnE+HHWdH1+lEn
 faf1rI6n12JATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayTOIwAKCRCLPIo+Aiko
 1QyaCACIQ5EJUwcjb98VLCcgM6LIgCbmjX7/dyegSmgdz+jF8jHRomDIJ5FzboU9Wp6rs4lW+1t
 y+QVrPteMHRHgb03tSMgvIGi6qPBjbRLXmGSdgrd7+09N8dW6YOEb90amQp97gpvmWJPR05vqWX
 tPbMI0QwBu96s9GQadhy+jWvnB/Or9ecI9uVBDoEa9igPUKXLwlHhTqvDwh/v8i8W7IFP3eCS60
 +u6t1P/y52sTOPLE3ceBxxV258LVF1ISooUSiKMS5gBEXtC+vQMj3Tr7Pwtay1Got1/y3uNCpfq
 Knd8T+Vtkh7zcTdz6+NsrdOZWJM+5PBquqhoAd3jgZIl+v8y
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAyNCBTYWx0ZWRfX034uqQApuMhB
 MZh2oD8cX0/nSA3Dn5cvZaA2ZQVVPnYXawkDEQPNBpRZ+bY9fla9xIYwA9OnYooMTLwjBUPKCTA
 5/FcC2M4Sqt5NMSrkLH6g1e3c3xzqVw=
X-Proofpoint-GUID: jH0yMr-3PtmAElOYmF9cDZa1ZaO23cCe
X-Proofpoint-ORIG-GUID: jH0yMr-3PtmAElOYmF9cDZa1ZaO23cCe
X-Authority-Analysis: v=2.4 cv=XuJvqlF9 c=1 sm=1 tr=0 ts=6b24ce46 cx=c_pps
 a=7E5Bxpl4vBhpaufnMqZlrw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8
 a=j2z6W0jMeAudpi1D-KcA:9 a=QEXdDO2ut3YA:10 a=pJ04lnu7RYOZP9TFuWaZ:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAyNCBTYWx0ZWRfX/+lJeE0RouNG
 mIUwmO/wA/OGTQ83NNRyky8CMqFVyHENVPBr8eecKlQnaBJZRt2+I4SehUjSg/Nxn4q9GV8wfWT
 +13X72BWdyIZRnqX4qBOappO9YewhrjWK6HDVGct6HIP+4TYf7dmAQ9/AwRagRqhczijl/pJ0yY
 vfvOLybkB6s3GxxYMuXdmrC8Oy6k+x6yLjXJmxEVnEpXpLe4PdYbkCWHnG18SqTBEh4i8+7qApp
 8D8aPOmQPglZgIUJixT2lebvgwzPTG0mchRk1d8TjKuV9OpqjdtUAMkxsYVklm58VJGG8AAlUA/
 VIHBbO+qHhuF6GhRF+wFYSJQMR9qNreTejydXjVwJji07fsecpMct4WhX5z905c2lQKRbLEs+m0
 KRo+h1Eb3o6XqmVhS+4u4wBVVAeTXfoL30/EP4DlEzDwG5B+tLx6Mo7XePF6eLtXNTXLVhNZfmH
 HgmJFRq9yzBBF5nV68A==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 adultscore=0 lowpriorityscore=0 clxscore=1015 malwarescore=0
 phishscore=0 suspectscore=0 spamscore=0 impostorscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180024

The MSM8974 PHY registers live in the QSCRATCH block of the DWC3
wrapper, which is clocked by the USB30 master clock. The PHY driver
accesses them in its init and exit callbacks without holding that
clock, relying on the controller to keep it running. Once the
controller is suspended and has gated its clocks, the PHY registers
cannot be accessed.

Get the optional "core" clock and enable it around the PHY register
accesses only. Outside of them the PHYs run from their reference
clocks and supplies, so holding the 125MHz master clock for the whole
time the PHY is initialized would only keep the controller from
gating it while suspended. IPQ806x does not describe such a clock and
is not affected.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c | 57 ++++++++++++++++++++++++-----
 1 file changed, 48 insertions(+), 9 deletions(-)

diff --git a/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c b/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c
index e4098e2a02d1..762ca2ba79f2 100644
--- a/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c
+++ b/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c
@@ -127,6 +127,7 @@ struct phy_drvdata {
 struct usb_phy {
 	void __iomem		*base;
 	struct device		*dev;
+	struct clk		*core_clk;
 	struct clk		*xo_clk;
 	struct clk		*ref_clk;
 	struct regulator_bulk_data *supplies;
@@ -301,6 +302,12 @@ static int qcom_ipq806x_usb_hs_phy_init(struct phy *phy)
 	if (ret)
 		return ret;
 
+	ret = clk_prepare_enable(phy_dwc3->core_clk);
+	if (ret) {
+		qcom_ipq806x_usb_phy_disable(phy_dwc3);
+		return ret;
+	}
+
 	/*
 	 * HSPHY Initialization: Enable UTMI clock, select 19.2MHz fsel
 	 * enable clamping, and disable RETENTION (power-on default is ENABLED)
@@ -321,6 +328,8 @@ static int qcom_ipq806x_usb_hs_phy_init(struct phy *phy)
 	/* Disable (bypass) VBUS and ID filters */
 	writel(HSUSB_GCFG_XHCI_REV, phy_dwc3->base + QSCRATCH_GENERAL_CFG);
 
+	clk_disable_unprepare(phy_dwc3->core_clk);
+
 	return 0;
 }
 
@@ -343,6 +352,12 @@ static int qcom_msm8974_usb_hs_phy_init(struct phy *phy)
 	if (ret)
 		return ret;
 
+	ret = clk_prepare_enable(phy_dwc3->core_clk);
+	if (ret) {
+		qcom_ipq806x_usb_phy_disable(phy_dwc3);
+		return ret;
+	}
+
 	/* Keep the power-on reference frequency selection straps */
 	val = readl(phy_dwc3->base + HSUSB_PHY_CTRL_REG);
 	val |= HSUSB_CTRL_UTMI_CLK_EN | HSUSB_CTRL_CLAMP_MPM_DPSE_DMSE_EN_N |
@@ -354,13 +369,13 @@ static int qcom_msm8974_usb_hs_phy_init(struct phy *phy)
 			       HSUSB_PARAMETER_OVERRIDE_X_MASK,
 			       phy_dwc3->drvdata->hs_tune_val);
 
+	clk_disable_unprepare(phy_dwc3->core_clk);
+
 	return 0;
 }
 
-static int qcom_ipq806x_usb_ss_phy_exit(struct phy *phy)
+static void qcom_ipq806x_usb_ss_phy_power_down(struct usb_phy *phy_dwc3)
 {
-	struct usb_phy *phy_dwc3 = phy_get_drvdata(phy);
-
 	/* Sequence to put SSPHY in low power state:
 	 * 1. Clear REF_PHY_EN in PHY_CTRL_REG
 	 * 2. Clear REF_USE_PAD in PHY_CTRL_REG
@@ -373,6 +388,20 @@ static int qcom_ipq806x_usb_ss_phy_exit(struct phy *phy)
 	usb_phy_write_readback(phy_dwc3, SSUSB_PHY_CTRL_REG,
 			       SSUSB_CTRL_TEST_POWERDOWN,
 			       SSUSB_CTRL_TEST_POWERDOWN);
+}
+
+static int qcom_ipq806x_usb_ss_phy_exit(struct phy *phy)
+{
+	struct usb_phy *phy_dwc3 = phy_get_drvdata(phy);
+	int ret;
+
+	ret = clk_prepare_enable(phy_dwc3->core_clk);
+	if (ret)
+		return ret;
+
+	qcom_ipq806x_usb_ss_phy_power_down(phy_dwc3);
+
+	clk_disable_unprepare(phy_dwc3->core_clk);
 
 	qcom_ipq806x_usb_phy_disable(phy_dwc3);
 
@@ -389,15 +418,19 @@ static int qcom_ipq806x_usb_ss_phy_init(struct phy *phy)
 	if (ret)
 		return ret;
 
-	ret = reset_control_assert(phy_dwc3->reset);
+	ret = clk_prepare_enable(phy_dwc3->core_clk);
 	if (ret)
 		goto err_disable;
 
+	ret = reset_control_assert(phy_dwc3->reset);
+	if (ret)
+		goto err_disable_core;
+
 	usleep_range(1000, 1200);
 
 	ret = reset_control_deassert(phy_dwc3->reset);
 	if (ret)
-		goto err_disable;
+		goto err_disable_core;
 
 	/* reset phy */
 	data = readl(phy_dwc3->base + SSUSB_PHY_CTRL_REG);
@@ -508,13 +541,14 @@ static int qcom_ipq806x_usb_ss_phy_init(struct phy *phy)
 			       phy_dwc3->drvdata->param_ctrl1_mask,
 			       data);
 
+	clk_disable_unprepare(phy_dwc3->core_clk);
+
 	return 0;
 
 err_phy_trans:
-	qcom_ipq806x_usb_ss_phy_exit(phy);
-
-	return ret;
-
+	qcom_ipq806x_usb_ss_phy_power_down(phy_dwc3);
+err_disable_core:
+	clk_disable_unprepare(phy_dwc3->core_clk);
 err_disable:
 	qcom_ipq806x_usb_phy_disable(phy_dwc3);
 
@@ -621,6 +655,11 @@ static int qcom_ipq806x_usb_phy_probe(struct platform_device *pdev)
 		return -ENOMEM;
 	}
 
+	phy_dwc3->core_clk = devm_clk_get_optional(phy_dwc3->dev, "core");
+	if (IS_ERR(phy_dwc3->core_clk))
+		return dev_err_probe(phy_dwc3->dev, PTR_ERR(phy_dwc3->core_clk),
+				     "cannot get core clock\n");
+
 	phy_dwc3->ref_clk = devm_clk_get(phy_dwc3->dev, "ref");
 	if (IS_ERR(phy_dwc3->ref_clk)) {
 		dev_dbg(phy_dwc3->dev, "cannot get reference clock\n");

-- 
2.47.3

