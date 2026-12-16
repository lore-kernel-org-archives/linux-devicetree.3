Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797380812;
	b=1MJCAOVTpSP7CUP4Ny3cckADVAesU4DEyfvk0YHSUTZmA6I4QZuFJlPeYBBwYydZ8JwX
	 BXB3IvR1TucxWgYJTMntGSo7iBALPXmKBTaQxOLlbxrrNZPrvAqrvHDX5GQ+ZLc/x/itf
	 danLc3EWLdmjcxYoBAVT+6V3+jmk5/8sLmDMCwybnoibBHc5cIB8dpyqITzQ2rnZc7MWe
	 5EpFoUS++vlmv1FHEZOE8AYkklh2i4Y+No2jsselKj598kqSMU3SL2eitakbzxdbGKGt1
	 Hp6CIaX91fQSQF14GxxmEy9wA+TlhBU599DNxHabNXHVgO5LZWs9Ll12/PwJkFspGJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797380812;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=u3RC+n5TyGEDbt5FVkYYCuui9tGznmUk159JrrOJdy0=;
	b=lCtTg/ajGbsbKVkBRzpNO7qLVopgnnkn4NLoCJDeV+7NSUS+4tkogyghYJSK1Jo8Aktu
	 XNSpuvOq8O723cfDMcCkxSR1Olaf1S0vpxlPjH2O4aExv78aGSSouVlvkRFVdq5uBWE+6
	 PCaNWL8wU/MdTPhj+K0IJJJLgp7Jz8tD4AydWU5H2UlOXY3CRmACmZxuPvsEvyhhgmeGo
	 ahg4R3wSBkuMyXXjX3WodDyMTwydoeBPsqWeP6MIFasCtTdLGW13sBz3CWTfyg/DNdP0H
	 Ko+JB2fcL6sGPQdxxnSoCnCYOUA5zydFaA+eluMMvxqQADlU9eQ/Xv0z5biVZeB9q0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=n5cxYmfK;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=W+1lThYm;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49EF0606A321
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 00:26:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49EF0606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=n5cxYmfK;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=W+1lThYm
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFLGPDn3683770
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 00:26:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	u3RC+n5TyGEDbt5FVkYYCuui9tGznmUk159JrrOJdy0=; b=n5cxYmfKI0U/b2PM
	J3yYla+4LTf08agtLIG44xExugR0vRoQKZGAaF9CxS8ntjhz+ANGX7BhOfJhN2J1
	jmEL58PNEBPnLAbSX7Ea8o4fMJDU3GOMz8sYcHe42V106l4F7oIc9XmkCKlMtJkk
	7nj/28FIZfVTvYFS3vaeYxJuBtbjPJssoOVMwDUR7uDuU14dWPcGtRlFHVm//QFP
	MCrE2deVCDDy0+Rv4QpBrELInNtzGkMUUh3VlLqqg7pZ0avT/Fij3dPgDHrWhEKz
	q5ScpXarVh7wZN0NU1VDWzL7FckB0S75Nm7ZYuYFerHS4mREVqZTHYi86z+iXw4W
	aNm3NA==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkbp58wp2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 00:26:50 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-54af6c38092so16698901cf.0
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 16:26:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797380810; x=1797985610; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=u3RC+n5TyGEDbt5FVkYYCuui9tGznmUk159JrrOJdy0=;
        b=W+1lThYm23fazBx+Sj8qLY8MlNZ0uEZ3dzHSdsPa5FS2WlVg8gzYN6P3WcTkFcIVH4
         u8Lrs+IXK6rKHAiYrO+AfasYOTXolQ+UbNC2E7p9LGSBao2DOxk3DfXfBaBlx6Kouj3I
         OllKHWJeLZf+X+JmZ+2DPLdCDFQnuVTP/ptR3G4sLvk1PK4B524a6j667ga+WRyAQDwB
         Hp9s5C+zESQq+QpGvSzC11nA9dt8ZJSuk3Thn+a1gmGgleN+LPzPzvFBQ1bi1cSZNGBq
         1SvcOAt3TKenwIZfX2BS7HEriDEHBWpXqsjkpyFSEopDisAc4hTf2mXkFiv7b5BAsLUA
         7c7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797380810; x=1797985610;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=u3RC+n5TyGEDbt5FVkYYCuui9tGznmUk159JrrOJdy0=;
        b=QhQGVzbXXLDOTtkGDx8ygMwLLykg+PDQMeNQJYW5RDUWuE2wfAOc0LAW17ahlisMs2
         hv26hXyR8p+O1Ni/EvQbRGEZggSpVWooYcSlqdMgMia1Vsw7+zxLa+5qwzDRes+UqeTu
         iwV+Jx86E6oCIeShoboTo2YuLz0FDmjyM4uayAee5ElA66qEuP7bupvIpKP0EGCc3aMn
         Dohvem6msF5PVPAZASMBcRkFYFpgUBE24aJcq/C4Ik068eXd/3Pm4wBl+5zb6aMJyOkU
         O/X/uJ3JAeYNeMX4ROCdR8tBUgfXZ3nsXDmC24m2umnNOpbD6cU0hazBtahW4kcb7vqt
         qekg==
X-Forwarded-Encrypted: i=1; AL+hErFXGz96c6TKV51XBnAzmXH69gDOMV45c5zgurF/pfYrUPhL5bJ7eX0r38bLxLp2tYIz+m2R0hAbvPkS@vger.kernel.org
X-Gm-Message-State: AB4q+uHOY9ZdV4zQhp7MDGu7ZcVXz060/CHlqpGQC7juAVe3x7fymNvT
	t+iI45oc1OUejLpcMoFkDjtksa/nQSVuyIKR55/Fu5ifls5gtubZ3OqRIaU+UG4eJ7WCrqNGnrs
	R/SygCiOdS4D/2fG6JGa9Ti21wNyOm50Bqe2G7mqS5H3fLlYppOPiT4n7THDx1dfN
X-Gm-Gg: AZFdTZfmflHz1Y47du2+6jpjO9rsB3/ykY9YdFPQi+5xs9B4JyzY3w20I85Wu7MBNN6
	DiDVsAF6E5WsZ9YgrkpgtSqu9nqW6Ggubz8VTG0WYeRoTC0nRqbNRcIe/BLRW5YYDATDGC0kXcA
	AOx7UDd4fXuc9INgI72VhFp4NCpjw9uIIJzQvpfOXd2c1ZOe7OrGTfjU+bsZXpPZtGiiPW2ccsk
	Qhq5QR/+cZ3JzUznapgkSbT4ki84hXoRb7AkiOKLx6wj7VQlPCVc24VmbRw+1iDJTPx9buFxgOw
	8ET+UHtXmJWUxRuWW5nZHoIOH0VphhWYwDhQo6/Din9b7UEI9OK7+xI0fQAELlJjXe780oNUnab
	dJMKzIAdufgMpgGPZnBZo4UEiD6iUhxI4Osw2R1gKbU5Bp3GbJoBR4yv+Ktuj4GBxvO3BkdrcMA
	G8PTeoVaAqm8l7oPvPWcdEatmCgF0NBkxPx9QC8BLgFTGK04Yg7RgaoeK2c8gWDOGrEW2PkqSv
X-Received: by 2002:ac8:5d8b:0:b0:55e:af25:34fa with SMTP id d75a77b69052e-5603fd75a4cmr7259831cf.10.1797380809420;
        Tue, 15 Dec 2026 16:26:49 -0800 (PST)
X-Received: by 2002:ac8:5d8b:0:b0:55e:af25:34fa with SMTP id d75a77b69052e-5603fd75a4cmr7259441cf.10.1797380808753;
        Tue, 15 Dec 2026 16:26:48 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54027220bsm826334e87.4.2026.12.15.16.26.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 16:26:47 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 02:26:20 +0200
Subject: [PATCH v3 13/18] phy: qcom-ipq806x-usb: add MSM8974 HS PHY support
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
Message-Id: <20261216-msm8974-usb3-v3-13-22f424155c58@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=4376;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=AdrohAV2Gb0swVSDYbLUoz9/DqwUixTe5wOcD7TKKSE=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrIdqr7FGDwYLQiLUQAPvtLf/J6fXIVlWD8Ao4Y
 ha198TljnWJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayHaqwAKCRCLPIo+Aiko
 1SgYB/sGkYXZqPrp/oR2+fi9/F0lfbWMM6Q4r+AcaRY6sdnSWaW2I+LFR4qGJfpSEX20gHzoQ6a
 QqiWvLos86FOhYJq7fX36JD1/YuiA4vRDJAEVNz/rfX7GV7apav1XLZP47dG+Xnha2frf+nLbZf
 Ux8MMjFoM9YrdpiX5MX3Qdp5iHF/oQdvnwn6UmHcPzMyjOj+udW2ePwUcsGtJESsJrfF2+WldCZ
 05L7t7rEKLYaDg0q/vjxXhYD/MxFh8itdTKdONR0rc8P6wZIFt9UHyLWAFqD3BGyLMcGoc9YyLw
 YN/XTuYG014tnCwDE+OBFtZw909Xv/C6AU6tNWS8y3kBf/5C
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAwMSBTYWx0ZWRfX/hGQmLNY2IKS
 NwG2krNw0MPy3Hh4aLXK6r2ny+ui95TnT7qOLT9j5Q0pYIVWLVXiA7yMaJoqvSzhoehXwhG4CG4
 ibeZjnoLeVUZFOaGU+utgupvkYpgTYc=
X-Proofpoint-GUID: AA_EiLREneMlOOW8Y0xJI43KerVAAnLK
X-Proofpoint-ORIG-GUID: AA_EiLREneMlOOW8Y0xJI43KerVAAnLK
X-Authority-Analysis: v=2.4 cv=PddqFShd c=1 sm=1 tr=0 ts=6b21daca cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8
 a=-gC3t1Fo2FXkLmGSf_YA:9 a=QEXdDO2ut3YA:10 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAwMSBTYWx0ZWRfX3wrIUjagrD5O
 iSmtDPO/LKBSI5ag+sP5hZIf0fN4v3xUnlY2sdpPgY2wvPHXyrGS6R8aIgONRkuphbeuMYOvQAv
 gxsFIYveJbvMEV2WecxarRWfhR66g/b18WgR6gPINr2HQnCvzZg6VZ8ysvoCis8xjuTOuZG5VVL
 T3fq2cMxAnoU12sqhSwlUYSQ70kRw2huug9jJd6q7RnGeqYwKiXgeWqoxZdT/bYFWJrl6htSWmP
 U6zY7bft0rcF9ZnB5DCtTWgIULgblRx6ySAUzf8Rn1zTHwjKealMX53LuxSro4DrYt2O88IgOX4
 oN48HiTxdm4/iIADUPx1ch0TkcBiA8FHs0PHnC+KemfqFk/AKNPgwqbYKvPRSenO6fefaG0qUeJ
 9oZAhbR2aCUIZLlwGoWCAoaQEzyZRPgnYEfH2PqbfQKpb+x1rDOAU31dDeXaXccnN8gmaBjs9lE
 XbJjef8knDQAzAJiY9g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 lowpriorityscore=0 bulkscore=0 suspectscore=0
 adultscore=0 spamscore=0 priorityscore=1501 impostorscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160001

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
index 1a0531d5edb8..762bd114c174 100644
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
@@ -462,6 +498,16 @@ static const struct phy_drvdata qcom_ipq806x_usb_hs_drvdata = {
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
@@ -476,6 +522,8 @@ static const struct of_device_id qcom_ipq806x_usb_phy_table[] = {
 	  .data = &qcom_ipq806x_usb_hs_drvdata },
 	{ .compatible = "qcom,ipq806x-usb-phy-ss",
 	  .data = &qcom_ipq806x_usb_ss_drvdata },
+	{ .compatible = "qcom,msm8974-usb-phy-hs",
+	  .data = &qcom_msm8974_usb_hs_drvdata },
 	{ /* Sentinel */ }
 };
 MODULE_DEVICE_TABLE(of, qcom_ipq806x_usb_phy_table);
@@ -494,6 +542,7 @@ static int qcom_ipq806x_usb_phy_probe(struct platform_device *pdev)
 		return -ENOMEM;
 
 	data = of_device_get_match_data(&pdev->dev);
+	phy_dwc3->drvdata = data;
 
 	phy_dwc3->dev = &pdev->dev;
 

-- 
2.47.3

