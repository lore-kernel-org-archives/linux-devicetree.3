Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797579886;
	b=5c/c00B5EhelhCYr5tXnF47tIHrppVFXQGDGxfJPeNnV27YPbfxi/XYgphKMcoG1f92d
	 o/Zhtp1dqDiMlnhMy05O1u7Y1ms/B/riUzSgopxbcheIAM+8Fo0LfAG9qo+7noE4iQtOx
	 NnPVO0PqFVP48DH5jXgig/bDWiw2TMUqn7Qp0vXGSMwGpZo71vt5bV3YP345bYq8xwy85
	 Iy0Knn+wEi1fsE8LJrVnd+6twK6VGxPu0vq/CAgfITKu/PMZ0JkkKZxOIUQquoxgGPjFw
	 0h+mE8RMAeaZ1vVQjXb9E48OTc87NGxhCCd0yXPdOAm567TDVm6NSRWbkHQiEV3lnpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797579886;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=CwRQlaLMetSK79ZOvGp74LuRX7Xl5YbK7YtuZjpz4jc=;
	b=Y9UN3YMtzrnmhEyw1qDgcXcXscCegzYArOKACRGLLI6QuIkfKvJk7QSh7kdDDChOCynV
	 ezrGArEZss2XCbBNUrDebOO3RBa+sBgjsxfyiJjdIPSFZ736AgX5VIwsVW7NUEN7MF0T1
	 yDWVgqkd5klkr4nHkHfy9ob+z75mEphODD2t3Zp3sKT/o0avPLDppkb8wI3hiY3sBi59z
	 7dIyAlJ2N3hqLTgjjn4grmY+qoVzyY7YHsPqt4B3fe1cXu7U1qm9GtkyiCqWQxuAn6K5r
	 TtCpxb7hiCZpoywzPDWdYCQMIQ6327sywnV1iUExTUG4fVblvc/XSk7MxVfQ+hlJsUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Fk8Je+vh;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="Kxip/e98";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D68D1606A32E
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 07:44:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D68D1606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Fk8Je+vh;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Kxip/e98
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7PrPF3124948
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 07:44:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	CwRQlaLMetSK79ZOvGp74LuRX7Xl5YbK7YtuZjpz4jc=; b=Fk8Je+vhJmCEgh2a
	+qZyW1uXgRIwQM0LfPXFyA28ioUmORmfGHaXeCMuGetAyyTPW9BpMFXu1t3eViky
	dXevtPm8wzycDnQjOb2rOuVFfhISORzOchrgeZ1hmgjerk5A8T/Z79B/mOi4cVOm
	ea/uXaP1xjVozFCjNXjEAUZSMTXjiR/5IClX/olQzXXFMkSOnSSQhNFMiKvALVxt
	foEr+kO0Kf69S3T4gkCi80A0CHur9oUAtJGnOEvCaLW5x4ObQd2BfQtKqnjXeYn3
	yDJLUPw1MrV6/5bbZVgRtA8LLpRQ9k5juBgG5FPn9V6A6lMmW+FwQzmOcPM0fzz+
	yZsuYg==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyea8a1x-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 07:44:45 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f074b87307so15318715ad.2
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 23:44:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797579884; x=1798184684; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CwRQlaLMetSK79ZOvGp74LuRX7Xl5YbK7YtuZjpz4jc=;
        b=Kxip/e98M/znAJYJYAYjRsuCZWTW+YXTJe6CntJxlr9TmeGJJNDHDZ+4d7J8oOdIlG
         r2l6mLKSMhH3GG0SoFCq5uafSQQzkB+b+FjoTqyNrXYuWZIOYyAgroJ8/B7VKR4gBeKP
         ILsQiEYPHkLv3m61WV0A9ryoskTseLMI5fawhAoqLEBE8kV751G1a8e1si4lzRd1bGVG
         gVKtLC73SUjqrMRl9TcbK4WyBjxlLKrPWaap8znvKBmTgz3aa2RzOm5XZ5ZLuZNi01u+
         KMnBbuZn+ImCkteHFAQJGd9bmCDDUtB6qdMEMbwzpNZHkzzp9yXle7xbNERC/v+tI9n6
         +vwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797579884; x=1798184684;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CwRQlaLMetSK79ZOvGp74LuRX7Xl5YbK7YtuZjpz4jc=;
        b=Cn4DpzAix40qOni44w9ngu7pwXWyUACpdITizatTDK9RIx11UoHwzOmXxXo4l6KUkO
         vHHWlnXFvYrKU/enzInX9g6l9pbe90dQ9ycL/Z3i3OxdKCYWTSmBNJGfK15f5wI9vzkT
         PC5vNrWPR4EdqRoFPyLESHaBlm4vnxMr5QQsh3VYtw3LDVY2okClXryzvR8jaqXGasqo
         hpTsU1Mb14JUcAxzpPy1uS6HTwr1u/vU4LpJcdVIt524bf/hvmEkB3inqZaEgdueSTRS
         gK+tjFybdmvwv/0FAeohr3oXNtvfjtho4BxaxgFI3NqnX4QrL3UszdX6RFT+ESo78p9N
         VrdA==
X-Forwarded-Encrypted: i=1; AL+hErFapmLz+U1eVAVl1owtOAvJO3PCNjAWjHndobcUsbktAHYqGmd6NbGIRrF/4KcfyqK/A+/885EmfwWV@vger.kernel.org
X-Gm-Message-State: AB4q+uFxXPh1Ie6wovQXlcWP/BImBkPW1VpEj/SFGzZrEo0gZWKPzkYm
	y/9iP6z3ZGDCg6kTfrvnWMjysoRNMKKyZaE9RaoUTRXwQqLOknh22VShTw8l7y9ONRPodcdmwvO
	W5PUuYByxxXFhr9Fdv4frEv6hPsbEZlzuYHROXUKQd/SLyU7XOULiibzBVMzzoQK+
X-Gm-Gg: AZFdTZfTdDqwoFhh41I2MTNsnTUcd6mHKz2fuZ4fdje1+SPUTIk071WiRm/0+etcZy2
	3dqUsoO/Kchya71D6NuEiNflu0IDEOtRAheslnAP5cHPvZwmN5xc2xyRqzrOGOMLqQ525d+fIrj
	atAubuXuu9KK362LBOQAXmPA6Hqmv3bt2lQgaR0ofDBSXcNKR9HAHDfGGDL9i2VY4q2jKwqP1Xm
	jB1KYu3kZWEl0oJ8z3U93Qvw/nSuPravt7g2gM2P8S0wQcx9wHTmMmGmKm8DkMrknF4h4348vb2
	1/O42zkbOpYYnnR+LWeoS6tnN3Lbc42oYeCGd2X6z0Z6NDJhyP7rdgNsKioyXBIO+HKlAOfr01+
	Vvzg5FfgshyN1ZxALMJClI4BdyEeAcXNCKO62fQejaNwjniXo1Rs/Mmn9ajDsF4AKaAdjSdJgJK
	LraMbEjCnbGfycxPIn
X-Received: by 2002:a17:902:e551:b0:2f0:4e5d:ff9a with SMTP id d9443c01a7336-2f5492c0588mr38161855ad.55.1797579884348;
        Thu, 17 Dec 2026 23:44:44 -0800 (PST)
X-Received: by 2002:a17:902:e551:b0:2f0:4e5d:ff9a with SMTP id d9443c01a7336-2f5492c0588mr38161305ad.55.1797579883642;
        Thu, 17 Dec 2026 23:44:43 -0800 (PST)
Received: from alfred-sh01-lnx.ap.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f54d44129esm33757075ad.59.2026.12.17.23.44.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 23:44:43 -0800 (PST)
From: Jichao Zhu <jichao.zhu@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 15:43:53 +0800
Subject: [PATCH 3/3] phy: qcom: sgmii-eth-scmi: add SA8797P support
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
Message-Id: <20261218-qcom-sgmii-scmi-sa8797p-v1-3-c16e2ca405b7@oss.qualcomm.com>
References: <20261218-qcom-sgmii-scmi-sa8797p-v1-0-c16e2ca405b7@oss.qualcomm.com>
In-Reply-To: <20261218-qcom-sgmii-scmi-sa8797p-v1-0-c16e2ca405b7@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        bartosz.golaszewski@oss.qualcomm.com,
        sagar.cheluvegowda@oss.qualcomm.com, lorenzo.bianconi@oss.qualcomm.com,
        hongmei.xu@oss.qualcomm.com, Jichao Zhu <jichao.zhu@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797579865; l=5356;
 i=jichao.zhu@oss.qualcomm.com; s=20261021; h=from:subject:message-id;
 bh=z26haLN2lza2KgdBv5X80RJIV+R6FV34DBCvTAQdqb4=;
 b=WtJJEk43wUOJ82RoP6CtOdBDlqkx0d2kIB2PYeXiDX9ZicArOsP/x1YRJwmXTyhOLi/DDOZl0
 J/kle+40XBnCGUj8nsQyPWRzg3nG+fLXXawgAgujhABdrMUzYaVCVGP
X-Developer-Key: i=jichao.zhu@oss.qualcomm.com; a=ed25519;
 pk=1s8jEyvQad1T6Qyynddcck8l8aRFphzV1wjxMOmG4NE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzMCBTYWx0ZWRfXwmoO+mR6O3Fz
 AWPGx8PoSEeKgAcAZcH3WD6rl6+eEcoTMB9oWJGdDHjBs2S2AT8QBEBtvWgaOcHupdss65eFsAy
 G04g6uXU+2uHHsTZbphCWhTANg/IT5DSdvRUoF9b0fdDdwq4+9Mk2N6lKzCZoDitxFTQBlCL6OV
 EgUE2lpcPKS2Dt3AeBkhH8akd0zKTbEOnH8hYvn+oWmFVB+t6KlkrhnGKNaqt4E4DvxPCPk1mQP
 qoqJZ1BabjiUFBmCS8ogcKWMI5+Xjvg6XUiLvnSzhHeH6gPekpa8kfWWoho3WME9qZWxFjDs80P
 oJ4VrNLbiv6hu6qdTkovMhTKvlGr8E5+9IXwfcuZvGUPwvUy9tZbNnLiNoAXxQb6IwXUR2pLzpa
 +TSeWHENLO73weoAyZ/OGBmJFhP0YPH8wdLZfEvWJsuYfSXGZxx3Ay/qC2ONcAdSBEIoABhBh0R
 xzoMJ+Uq2DVxLECIAeg==
X-Authority-Analysis: v=2.4 cv=TrVzFzXh c=1 sm=1 tr=0 ts=6b24e46d cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=q3DNzBO8ZRoM_QPTYHkA:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-ORIG-GUID: b8G0HDd7xmBNzimm2Gliv_7ade_DQrsT
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzMCBTYWx0ZWRfX7eNTQjl0sjZV
 A9NUGFCwze2+WSKc/oxVzRLI/j6H1raDjKcjW66jQhSCq8+OrPP2C/TC5TT7P8HFuMh05kHFMKi
 W3ZM7GRFFYwKvjUU1z/q3ghUtgIdJI0=
X-Proofpoint-GUID: b8G0HDd7xmBNzimm2Gliv_7ade_DQrsT
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 spamscore=0 clxscore=1015 bulkscore=0
 lowpriorityscore=0 priorityscore=1501 impostorscore=0 phishscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180030

SA8797P supports only 5GBASE-R, USXGMII and 10GBASE-R. It has two
SerDes performance domains: "serdes-5g" for 5GBASE-R and "serdes" for
USXGMII and 10GBASE-R. Add an SA8797P config with the two domain names
and its mode table.

set_mode() takes the domain from the mode table. Switching domains
while powered on is not supported and returns -EBUSY: on SA8797P the
SerDes connects to a fixed-link switch port or to a PHY with a single
host interface, so the mode does not cross domains at runtime.

USXGMII carries 10M to 10G over the same interface. The lane rate does
not change with the link speed, but the firmware scales its
interconnect bandwidth vote with the level, so the level has to follow
the link speed. set_mode() sets USXGMII to the highest level, 10000,
and the new set_speed() op then sets the level from the link speed in
Mbps. For other modes, set_speed() does nothing.

Signed-off-by: Jichao Zhu <jichao.zhu@oss.qualcomm.com>
---
 drivers/phy/qualcomm/phy-qcom-sgmii-eth-scmi.c | 72 +++++++++++++++++++++++++-
 1 file changed, 71 insertions(+), 1 deletion(-)

diff --git a/drivers/phy/qualcomm/phy-qcom-sgmii-eth-scmi.c b/drivers/phy/qualcomm/phy-qcom-sgmii-eth-scmi.c
index 8d9218d9568d..e4e16f740c76 100644
--- a/drivers/phy/qualcomm/phy-qcom-sgmii-eth-scmi.c
+++ b/drivers/phy/qualcomm/phy-qcom-sgmii-eth-scmi.c
@@ -20,6 +20,7 @@
 
 /* Index into pds->pd_devs[], in power-domain-names order */
 #define PD_IDX_SERDES		0
+#define PD_IDX_5G_SERDES	1
 
 struct qcom_dwmac_sgmii_phy_scmi_mode {
 	phy_interface_t submode;
@@ -39,6 +40,7 @@ struct qcom_dwmac_sgmii_phy_scmi {
 	struct dev_pm_domain_list *pds;
 	unsigned int active_pd_idx;
 	unsigned int perf_state;
+	int submode;
 };
 
 static const struct qcom_dwmac_sgmii_phy_scmi_mode sa8255p_modes[] = {
@@ -53,6 +55,25 @@ static const struct qcom_dwmac_sgmii_phy_scmi_cfg sa8255p_cfg = {
 	.num_modes	= ARRAY_SIZE(sa8255p_modes),
 };
 
+static const char * const sa8797p_pd_names[] = {
+	"serdes",
+	"serdes-5g",
+};
+
+static const struct qcom_dwmac_sgmii_phy_scmi_mode sa8797p_modes[] = {
+	{ PHY_INTERFACE_MODE_5GBASER,	PD_IDX_5G_SERDES, SPEED_5000 },
+	/* Initial level, then set by set_speed() */
+	{ PHY_INTERFACE_MODE_USXGMII,	PD_IDX_SERDES,	  SPEED_10000 },
+	{ PHY_INTERFACE_MODE_10GBASER,	PD_IDX_SERDES,	  SPEED_10000 },
+};
+
+static const struct qcom_dwmac_sgmii_phy_scmi_cfg sa8797p_cfg = {
+	.pd_names	= sa8797p_pd_names,
+	.num_pds	= ARRAY_SIZE(sa8797p_pd_names),
+	.modes		= sa8797p_modes,
+	.num_modes	= ARRAY_SIZE(sa8797p_modes),
+};
+
 static int qcom_dwmac_sgmii_phy_scmi_power_on(struct phy *phy)
 {
 	struct qcom_dwmac_sgmii_phy_scmi *priv = phy_get_drvdata(phy);
@@ -152,6 +173,8 @@ static int qcom_dwmac_sgmii_phy_scmi_set_mode(struct phy *phy, enum phy_mode mod
 {
 	struct qcom_dwmac_sgmii_phy_scmi *priv = phy_get_drvdata(phy);
 	const struct qcom_dwmac_sgmii_phy_scmi_mode *m;
+	struct device *dev = phy->dev.parent;
+	int ret;
 
 	if (mode != PHY_MODE_ETHERNET)
 		return -EINVAL;
@@ -160,15 +183,61 @@ static int qcom_dwmac_sgmii_phy_scmi_set_mode(struct phy *phy, enum phy_mode mod
 	if (!m)
 		return -EINVAL;
 
+	/*
+	 * The SerDes is connected to a fixed-link switch port or to a PHY
+	 * using a single host interface, so the mode never has to move to
+	 * the other domain while powered on. Changing the mode within the
+	 * same domain is still allowed.
+	 */
+	if (m->pd_idx != priv->active_pd_idx && phy->power_count) {
+		dev_err(dev, "cannot change performance domain while powered on\n");
+		return -EBUSY;
+	}
+
 	priv->active_pd_idx = m->pd_idx;
 
-	return qcom_dwmac_sgmii_phy_scmi_apply_state(phy, m->level);
+	ret = qcom_dwmac_sgmii_phy_scmi_apply_state(phy, m->level);
+	if (ret)
+		return ret;
+
+	priv->submode = submode;
+
+	return 0;
+}
+
+static int qcom_dwmac_sgmii_phy_scmi_set_speed(struct phy *phy, int speed)
+{
+	struct qcom_dwmac_sgmii_phy_scmi *priv = phy_get_drvdata(phy);
+
+	/*
+	 * The USXGMII lane rate is the same for every link speed, but the
+	 * firmware scales its bandwidth vote with the level, so the level
+	 * follows the link speed. Other submodes keep the fixed level set
+	 * by set_mode().
+	 */
+	if (priv->submode != PHY_INTERFACE_MODE_USXGMII)
+		return 0;
+
+	switch (speed) {
+	case SPEED_10:
+	case SPEED_100:
+	case SPEED_1000:
+	case SPEED_2500:
+	case SPEED_5000:
+	case SPEED_10000:
+		break;
+	default:
+		return -EINVAL;
+	}
+
+	return qcom_dwmac_sgmii_phy_scmi_apply_state(phy, speed);
 }
 
 static const struct phy_ops qcom_dwmac_sgmii_phy_scmi_ops = {
 	.power_on	= qcom_dwmac_sgmii_phy_scmi_power_on,
 	.power_off	= qcom_dwmac_sgmii_phy_scmi_power_off,
 	.set_mode	= qcom_dwmac_sgmii_phy_scmi_set_mode,
+	.set_speed	= qcom_dwmac_sgmii_phy_scmi_set_speed,
 	.validate	= qcom_dwmac_sgmii_phy_scmi_validate,
 	.owner		= THIS_MODULE,
 };
@@ -248,6 +317,7 @@ static int qcom_dwmac_sgmii_phy_scmi_probe(struct platform_device *pdev)
 
 static const struct of_device_id qcom_dwmac_sgmii_phy_scmi_of_match[] = {
 	{ .compatible = "qcom,sa8255p-dwmac-sgmii-phy", .data = &sa8255p_cfg },
+	{ .compatible = "qcom,sa8797p-dwmac-sgmii-phy", .data = &sa8797p_cfg },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, qcom_dwmac_sgmii_phy_scmi_of_match);

-- 
2.34.1

