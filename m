Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797354916;
	b=M+2Pf2x8vit5ajqI2QeGaWLBslOAK0TUyJOir/raWlE2TM4kg2ny/yU5rwYH1mholJdM
	 /haNDfRXj51QcynZvwTp6eSWwknlzj2dlmtV/DZ/aa9HNWLaRsaR9HJAAxGWFUBIFWmA7
	 6PkVfXj2IR4VR43n+qsj6M9xdntPsL/3V8o1bsqB/YTcr6lKseAx3peN3PmiXUF1C93XA
	 /+16/1N92MAIZZiiBbCxe7KEbKqW6ouwkTWVjE1v9PiK4SmI9uJy/kSNjslrUVNGK2CRc
	 +Ah8ms1fp6ZBcKEZDDA9+iRtlOrjQap77DOsf4rF0yfcv+qmB3QNbUfurnHgJbrQAlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797354916;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=PTfgsfZBFS9MLTO+4ypT6h/2sp/P09D48sdyLeBYFAU=;
	b=nJI+D4ZG0v9Iy5ygUbJ1nT9e1gmLxWjnyNosEV8X4uxlFMuz3OhI8Qe09HZopIzFahhU
	 0VkCOXQovTZn0eq8a5kktGTEWBIf8nuIpv85ahCtmdan7VbakDlatPHwUSf8XKW+w1oKb
	 5m0wc4spaNxTUpAgKnBhR9RVSuAlp5cGhTQ5qww//D+AOs4UKibLDKlsv7MiiQv68YruA
	 /rYe0V4666VGqvsuZfuqMkULvCA+phIekx9diANChglJfhddVrwW6SXIhucxsON7VP34B
	 Tlz39sXlQmo0mmfYROyrNILh8Mq5uhasCHWF2icbwfnRKpTVYqzcrlk+DMlJjWakDRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jBdNEpIm;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UMhZ37l0;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2D82606A31D
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 17:15:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2D82606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jBdNEpIm;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UMhZ37l0
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFGwm9W1802351
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 17:15:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	PTfgsfZBFS9MLTO+4ypT6h/2sp/P09D48sdyLeBYFAU=; b=jBdNEpImL8G4eyzn
	dS9ckDackwdpyLsE4/rfLKUkmf9TViHHL0D/mBWLJq654hKgNx5Qo+0d0DICu1g4
	TWGWRHdytHM+X3KgTEeQy9zCo1Rc/91JZ1jCqbHRNeuF7Jov0qq+9b4Gt2L0f/+Y
	NoOQ6pkXomUM9mz/8G1kuhtO6YmlU4hlDYIVoOXz9di7i+necazH/bqw87Q1G8hO
	9FTN+URPSKShTN7J2ysXizMC0d26sARKdTm+qBr2pQER/VEiMJJMYetCKKAo604B
	VgjuOgdLHTuWz3kmwjTgFql7FJTAJ9WWkqAs3BxfuaoqKy1ZXLdrEsuFCTeYjm7K
	YzoZkw==
Received: from mail-ua1-f72.google.com (mail-ua1-f72.google.com [209.85.222.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjtuf40qk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 17:15:15 +0000 (GMT)
Received: by mail-ua1-f72.google.com with SMTP id a1e0cc1a2514c-9907539aff7so606542241.2
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 09:15:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797354914; x=1797959714; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PTfgsfZBFS9MLTO+4ypT6h/2sp/P09D48sdyLeBYFAU=;
        b=UMhZ37l0lCxpZ4BFYeDnBQ95JfphFfqU0ABPYLM6qBTSRN2DmeXMGA89vW0fWU8Iiu
         xgYVhdPHrhdSud61rlBoCrgE/UAjr4CsXCeYNTHgy/nzqhyczkaiGex2fKBY4DhYKSAB
         z/5qBr4taZsFwqBsN2zQ+ZA7Eo9KgCasj+8xIHKkEO/iaiyvjeLOBZR5zRfu9zRY1eqE
         QN6ATdP16Za56ESGvC1jyFo6drI9E6iIZFtbjB/VWRluigs47gXGXmhtVLMCQ3KN8BSd
         zhsck3ppAA8NSrhnewJ2ohKkKGX87KHWJOZuTrv9tW9JRy37K9MtcRTy1COJd99rEM45
         LQag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797354914; x=1797959714;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PTfgsfZBFS9MLTO+4ypT6h/2sp/P09D48sdyLeBYFAU=;
        b=PuUGBwPCsFDZtshx4bP6EpqWqg5Mxx4tdaLGGvWCNz7WKGrEnUeMZZxEXJy5SzHAhx
         Kmojvbp1VjOFtZBEavbGaWB7woEnbNU3Wkns3oH3bwODihxW9OAq8q5GNCyk3EV6XNY8
         bWpCiL1VhVOPZJFAzzpmNaLVxxqybeS0QO8/CSxTzAl3AmhmX6a/r07aaz1r4vFa4qSR
         ge78N0iGjmusKI4Xk4Mc3nP37+dUmnBtuf/O2d6PZRnMqVD/PTktJo7hVMemBJEg2BUO
         r+VxTZhi73uA9dk769RXXXolsjWOlWyhD8A3MdDg85JnvGFsL30h34RZFFrU26bRCqXh
         oAHg==
X-Forwarded-Encrypted: i=1; AL+hErF+cV7mNgF0PV5HEdevphs+fdU1PVv/G6dMFe6Q71Z78TL5AomVuppjgAl5rCmQ2Qd4NCSCtnhwjbYz@vger.kernel.org
X-Gm-Message-State: AB4q+uHkSurWK7EC3yd/Ro87YP5QMi6tXzNmJCRur5MVbkUrZymeGYeK
	O+1xWB73RIDCXo5E62D0P8Dc6il1cyDIm7ItZAdDQo760aVr1C2kjtryU3ghTGGMcsl6a/1gSap
	CseXiIKFSTjgCy5q61owHaNOa4BiojKG4WnGex5jAD9wXxcDUtk46TQdSufHEAL42MKXStNV9
X-Gm-Gg: AZFdTZfeXXVqqr66/gDk8T6w527eRP+t5ZrdG/xSxYN/lY3ebFjYV+aLNm9O0wOzehu
	lrQx3kOQx4N9rGWbTfgFDEQtvtBGI6tFg1qCiUJD8o7AobQXOVnpSpMA0K9G6cJGyfoaBAeRwjS
	qan7ME4rvLmqEs1IVCZKqZz9sdwUtEzFI4oGLaUxH1O3vtFLbTljBRV9hk1eAZzwRwmHZ9+YqTF
	mriISHKWm35423lOCYxqlJxx5zveYukOTv4NX/qClOpuCvPdzaKe7KgYmeqRum2FjKq4SDWAeb2
	bafz6d2WPi7EVTCC49wpj3v8IBj2oAIkfEWBObv32VIVpaPtYaLH9+DrKeEzNya4R1KLVduSvET
	hVcoacNVD/xEB/EwjdXwbP1hwF7DV5JBVYHsbt1akyok/F5yRNVJ82hLctt8foXOlUzP3+Hmf3s
	ukxM/1m9sAsd9ODRGEO3KpUKSmwZZgRw8Kwx4/BGbQ1MalDtgy2OXcPhtw/v75ohykNXKowysq
X-Received: by 2002:a05:6102:15a4:b0:7db:2e75:9dd6 with SMTP id ada2fe7eead31-7dbd0243163mr84634137.17.1797354914121;
        Tue, 15 Dec 2026 09:15:14 -0800 (PST)
X-Received: by 2002:a05:6102:15a4:b0:7db:2e75:9dd6 with SMTP id ada2fe7eead31-7dbd0243163mr84594137.17.1797354913656;
        Tue, 15 Dec 2026 09:15:13 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c540272446sm599808e87.10.2026.12.15.09.15.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 09:15:12 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 19:14:49 +0200
Subject: [PATCH v2 11/14] phy: qcom-ipq806x-usb: add MSM8974 HS PHY support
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
Message-Id: <20261215-msm8974-usb3-v2-11-355309fd8af2@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=4376;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=3vskoQ3E8fewgXd4cAiyTAawrQyXLF0D3Y6aBE9+FTs=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrIXWInKm52COFnKsR/kQg9Eyb3HZ/F/ujmUeyp
 slw/x25bn6JATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayF1iAAKCRCLPIo+Aiko
 1bR2B/4jPlhuQOojDObRjiZCL5X5njNGpWfLavqSjn4gkPmIazcXGqEjJMbHDSk2sgwgqeqNClc
 zcw2zNamWxTcz+qeF/L4AY5CZcR5knZ3tX9NUmDZ7HSnAARoOet4q8xmsRgK6T18JGgF55MVGD/
 SF6L78YNU5KJv71rvpEGIF6hQ2KNXPa0fUCJ5QU/wS4pfi3f23BM4WorYocVQD5+QefojCXa+zG
 B6Tnkpslc2YRg1mLK1e6eFG0cQc2icFfd2nAYEdItqIq+H9xCJVWvMeBZxE54j4CYvNi8I5C/M0
 vezHhhFPiMniodUlnBTz3mlVrJu+iJ7HjpjMBcuBo4Rfm/qF
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=cuoOAF4i c=1 sm=1 tr=0 ts=6b2175a3 cx=c_pps
 a=ULNsgckmlI/WJG3HAyAuOQ==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8
 a=-gC3t1Fo2FXkLmGSf_YA:9 a=QEXdDO2ut3YA:10 a=1WsBpfsz9X-RYQiigVTh:22
X-Proofpoint-GUID: 2PJpvG4WeZhX5yqZhZa2sYXZYzpiXaI8
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2OCBTYWx0ZWRfX2EFfd05Shcro
 62siWKnztsp8a19D2cLEoPCY9gL4N0JGhBGZ+WOmOWFgM8yjlfBBT0sez+Lz9SqKPo3dlQyFOjR
 YyhQy+6FWU9whBhUaoEp68l7zaY95c6aw9tszMaWbLtG1zXcpsZaVtxUpVb7baVN7SFhnlIVE21
 +MUtYq5bb8Y4rmbDfEd0W+csjEc5M41cJPL4CnLKIdn3lG4788TXTV/5YDzAm1Kc+jYw98ChzGp
 GGCBMy+OMwYxyLxbpVrD0qfOk0oGoiX1j3DYAzQr/6DwvtvcPDVLgJVwWhOhMSww6YflKHxoAnI
 hudk3kVMgoUW7WSJN7vICtmeUwYkb/I2A5lNhiibzhRIILOzs5TCy+CTnBn3t9taiH5d7Nbz+Ye
 83AtNDwRTG/NaTKV/g/b7bcqYGEUmBIDWWuJ/t3Yj3kofa4qki0Y/5jjWS9L7f7nrgfJBIWXdwr
 j/w1k+BF5OMA/r26tbg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2OCBTYWx0ZWRfX+PkEO3sHFS2Z
 rHhTB6doizOmC31OhcJBIcHe4bJSe6DJ97gSAyal/g70DML2AEHwvHaxS+csCgyfxA8BSmLR+0g
 PXlGvlU2HTWB1V5sTp5G31Bta1MKpsc=
X-Proofpoint-ORIG-GUID: 2PJpvG4WeZhX5yqZhZa2sYXZYzpiXaI8
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 adultscore=0 bulkscore=0 malwarescore=0
 lowpriorityscore=0 spamscore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150068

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

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c | 59 ++++++++++++++++++++++++++---
 1 file changed, 54 insertions(+), 5 deletions(-)

diff --git a/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c b/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c
index 86caf9320683..5e1a7cae5cb3 100644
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
 static int qcom_ipq806x_usb_ss_phy_init(struct phy *phy)
 {
 	struct usb_phy *phy_dwc3 = phy_get_drvdata(phy);
@@ -463,6 +499,16 @@ static const struct phy_drvdata qcom_ipq806x_usb_hs_drvdata = {
 	.clk_rate = 60000000,
 };
 
+static const struct phy_drvdata qcom_msm8974_usb_hs_drvdata = {
+	.ops = {
+		.init		= qcom_msm8974_usb_hs_phy_init,
+		.exit		= qcom_ipq806x_usb_hs_phy_exit,
+		.owner		= THIS_MODULE,
+	},
+	.clk_rate = 60000000,
+	.hs_tune_val = 0x00d191a4,
+};
+
 static const struct phy_drvdata qcom_ipq806x_usb_ss_drvdata = {
 	.ops = {
 		.init		= qcom_ipq806x_usb_ss_phy_init,
@@ -477,6 +523,8 @@ static const struct of_device_id qcom_ipq806x_usb_phy_table[] = {
 	  .data = &qcom_ipq806x_usb_hs_drvdata },
 	{ .compatible = "qcom,ipq806x-usb-phy-ss",
 	  .data = &qcom_ipq806x_usb_ss_drvdata },
+	{ .compatible = "qcom,msm8974-usb-phy-hs",
+	  .data = &qcom_msm8974_usb_hs_drvdata },
 	{ /* Sentinel */ }
 };
 MODULE_DEVICE_TABLE(of, qcom_ipq806x_usb_phy_table);
@@ -495,6 +543,7 @@ static int qcom_ipq806x_usb_phy_probe(struct platform_device *pdev)
 		return -ENOMEM;
 
 	data = of_device_get_match_data(&pdev->dev);
+	phy_dwc3->drvdata = data;
 
 	phy_dwc3->dev = &pdev->dev;
 

-- 
2.47.3

