Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797587812;
	b=RDZIE1LDmAMln0JkH6Bv0up2bpJVAD1BxwlCfog+DeMKGk2jFqGhomV7Z0o+VlH/BDVk
	 OooHsKNc44tmGkCgKuxMXwxUftyDLYEuiVeLv9auieZ6gd12tZL/0llrBKsT9JZpJ7E2y
	 rH/IlrI7ajxgWzI1xotGVVNKbw6gj3xp99aGWpCRQg4ZWgWMUbVC2ndunWo7IQC8cI/3k
	 EJTdHjga6plSc7tk3Ii24Su+D61HXMjQRGo2pge64Ka+ywRuShAWgonm4BvLrFsbfX9gv
	 XiH3J4O75hwRA/IBsJYXbIDUAsUuRUnSW97GdAWYDyToRc8dThm7W9JCM1tXaBHOLjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797587812;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=eEk4q1I1UNUWW+x/hMbPkzAb48aZnE6ShU/KkQSszVM=;
	b=MlCO93SQZBUlXlUK0hRkcn1tyzq8vidfO6SB2tmQOEYOcZtX0YLlmcTqT+eFIWvAMiRO
	 et+oFGdGUZFO/jAp9vC2htmLIXZJhU77W71HcDOTCVVvL86b+n652//2LAJsgi8bqaMsS
	 SYR5PEn++4zL/EEzHz7ZU4/2mVUs5NbCTduCaEJhRPZ3p72V32a+/3B/cdw9fu27g/si1
	 NBJSKe4L8DXpBV+sMGpdVWobyubGCH3l6+KY6aWjotgjngNtFTgMUJ7lSlR5R4iRzaWT3
	 G9Jp5qav+CdQQxKG4Q8wPZSHWXW9EgriV8eWVGjtTxk3QvldaunYe9Ix7nqYXkqYeWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iAxtyJE1;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="Jt2rr/S8";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF4B6606A681
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 09:56:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF4B6606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iAxtyJE1;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Jt2rr/S8
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7PwBv2852140
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 09:56:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	eEk4q1I1UNUWW+x/hMbPkzAb48aZnE6ShU/KkQSszVM=; b=iAxtyJE14XO6Blw8
	rAJLtIL7gYvXR1sjY0lCvnkVdGUC3Utw8N1t827ETe4r0xdH5QWGIabbNp1InTIk
	txlhOCk9UvcsIsqHyLIkcLXO3yrbHMky1ywSFlDiGY4q5n/O3WNqNSdfp++RVJQX
	KnaHQ/iIgc6C3tm1R4/wOlfdaHzEBXsOH+Fj5xoRoZIVUAT65BvzopQxe1PUQ0Tf
	/3i5JQmZsjBLCNVKkEMF3XnD+83/yci1Kiw+Z1DJZ/WaLoh66ZkHcJXgxY0kUisW
	sQ0D6FVw+OGB3bZHMG+ajKNhgJ5LkWpFM0m5Vin85KklkgGU98frlZhYqXbM14/R
	sBsPbA==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfb8u5e-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 09:56:50 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f52b177bb7so24752635ad.3
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 01:56:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797587810; x=1798192610; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eEk4q1I1UNUWW+x/hMbPkzAb48aZnE6ShU/KkQSszVM=;
        b=Jt2rr/S8UkYVUDgCRsyNRe5CE0ve3dwxBJAlqQaH40pJzhpwzuI4SVzJcRe8NchDmq
         HsGnCmA6W+/h9LT2tbpOaq6yjJG/iWR6jxJcbSPfeu+qYWwzIcIwgSLEJ6Q+WtkFOM+h
         RKLHhcjx/n/BXV1h1Ux0qqJwwhIIrkFxn+8mQ1JfAA4GWtLJq8/MzVXPu1dQOOv8ztcH
         GJ1OF+5IZYWxlXDRa3r7j3wq5lvSfHpvOGxINMI0+7IjFOo6xgRAORWYX0yvsE3l/36O
         RJA1z1snJUSoak4FiQLCzQy1g7xxel3SZfccIobo17NZ8cFojMx6S+eLXtvDCmOWC50Y
         4k4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797587810; x=1798192610;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eEk4q1I1UNUWW+x/hMbPkzAb48aZnE6ShU/KkQSszVM=;
        b=lCSGOHqd2Uwg2F2JmHtYRcctiHvLKk3LA46Ai7mw5ZaNS8ibku39a85sWtBOSnu5hh
         hlklSd3/yV566ZllJkMLFPfZ+n+9Pb4GaWHwcCBRuthB94rA6G40mgf3VuLEhy4LcTsH
         OggYmpNxpnRkC/LOHCNj50IwRFiutBL3xNdTFZBa5ELeUyV5m75fsATQdqDY8f/Zm8ec
         mBKmE1BYLmyzqLLFoSdwT59f61WMK95ZdUlAjSshRa14bc2Bh8qkwh1tO/Ob6C8W5MVh
         zex9HtAN+wOivNwoUj/UeIOm6fD50+akpV72cdndQNdUaTotplFeJJzK+wbDmR08tvm8
         LXZg==
X-Forwarded-Encrypted: i=1; AL+hErHUSRmpDmxBXd5w7Ghdt8cHn51WItN6LKSUpgaPj7SKSvEjfymYaKyXaep9HJQ67OEIpLUfd8iiP3Sc@vger.kernel.org
X-Gm-Message-State: AB4q+uEK9SVs7Kbu432zWJ35FYZFDslxw9Uq19NO9n068luk9gSBPhTi
	+23OgLFsl+m9njDPjDvzWU/mL1b13D+eLEP2XKsPPbLr2MQGPIwuYLBRFn2ZkCBa2K3HAOOLe3A
	kHoVc9uLY2663kkgVemV9syL8Ll+bhUB0tniqpndSyr5yXemNhrG3yqLr2O/Z3xOo
X-Gm-Gg: AZFdTZfWaTkfgCa6BAvfqJZSuFV8Xbw4DoyFn4/SXEhsq9vy7DjJEQiWbMiZat4WC3j
	Rx8PsiNYDkwL1UxWANAapKlHpQHvlZxvBIrH0C6/6vBLttSFv8jFvfDDfRuhd6yPfM4cXeQ85N6
	a4ZLp94ChVYEGczbx/XLsCXEP0zXY8+mw4ZGSDLw8Z6PwuH8yHA7RvNuFuf4Ll5VeJHn4FPfLqa
	EjWicETTI7gADPv62JuBuM54itTsmOsJJfgfCYtDaOovi0OdrLW6lQm5WE+jzIjLzzKlzlkfXzV
	zeLEF+D0nJM4mWXI8V1eyfkbfzlmo8jYl76b7/96u6jWCVFzShA10EXky84k569KiH6WWbJ1yv1
	SRKQd8p+5YQNdMa/e7lFg9uCtNF22rehZYVslN085M5zQ/RwJxjA1Ba87O6Q2EqzJiTyHWRg7qh
	vqRIDdtt8dIttg
X-Received: by 2002:a17:902:db03:b0:2f1:3a0e:e66a with SMTP id d9443c01a7336-2f56b6cc36bmr18737375ad.61.1797587809571;
        Fri, 18 Dec 2026 01:56:49 -0800 (PST)
X-Received: by 2002:a17:902:db03:b0:2f1:3a0e:e66a with SMTP id d9443c01a7336-2f56b6cc36bmr18737025ad.61.1797587809002;
        Fri, 18 Dec 2026 01:56:49 -0800 (PST)
Received: from hu-mohdayaa-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f52901d98fsm66469815ad.14.2026.12.18.01.56.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 01:56:48 -0800 (PST)
From: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 15:25:48 +0530
Subject: [PATCH net-next v6 05/10] net: stmmac: qcom-ethqos: add DLL-bypass
 for PHY-managed RGMII delays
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
Message-Id: <20261218-shikra_ethernet-v6-5-c0f7e076b0b3@oss.qualcomm.com>
References: <20261218-shikra_ethernet-v6-0-c0f7e076b0b3@oss.qualcomm.com>
In-Reply-To: <20261218-shikra_ethernet-v6-0-c0f7e076b0b3@oss.qualcomm.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Andrew Davis <afd@ti.com>,
        Andrew Lunn <andrew@lunn.ch>, Heiner Kallweit <hkallweit1@gmail.com>,
        Russell King <linux@armlinux.org.uk>,
        Richard Cochran <richardcochran@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        Giuseppe Cavallaro <peppe.cavallaro@st.com>,
        Jose Abreu <joabreu@synopsys.com>,
        Maxime Chevallier <maxime.chevallier@bootlin.com>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>,
        Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Cc: netdev@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-stm32@st-md-mailman.stormreply.com,
        linux-arm-kernel@lists.infradead.org,
        Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797587759; l=5260;
 i=mohd.anwar@oss.qualcomm.com; s=20250907; h=from:subject:message-id;
 bh=SwVlwRVshl2FEnOut9pw97eaInXtPDqRGf48hWhCSKQ=;
 b=AN7e2aHB96pDyIWignNVwXxxA9HF10d3k0RzdJRBr7fEet21cmVrcyZk39pIPcC2FRcpfbuNg
 JND4AoSYqRGDmOnDER4FxlWS9CrpVa3C6TpW63mu/oKHuDNclKX3z0A
X-Developer-Key: i=mohd.anwar@oss.qualcomm.com; a=ed25519;
 pk=7JNY72mz7r6hQstsamPYlUbLhQ5+W64pY4LgfSh9DJU=
X-Proofpoint-GUID: o_gW60eyQ7q5K25A5DQVId27oMKZ07V6
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzOSBTYWx0ZWRfX3490NceLy7nZ
 LEcxSCVicCMsNr9lY6bo/4RClqoyr505vSJvAsFzL6jMucnsZZQjVSf7l7FiqgnkuLDBeFxh/vV
 ZUmlWaeaw+Zhf+3L+IQmheiV8Y7x69M=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzOSBTYWx0ZWRfXzMECklIRsCVn
 AMOBFzRCZYzrlL9TLMyd6LGYlwNnPH03WAtroNLZoFKlHJ2SaYs1lFvJf/2ThfFV80FbTIm+yGW
 8yjWclTn0BvvGiB2F8pUl8G2nydSdI8wcgdVlYgQbhOYc5XMy7uXiuxsiejFzhQExhW4Y7TzxD3
 r8gl6B2xB4s7Ao1QS+biAA4ncXt2YIxsTkb76CWV0TvFzly3v047byEoo7r8fj7s6JI/OwwrIrU
 amHlB0Ur5Kwjqk6MX4q+yzdu6G2HlZwUMknI+WMW9wJqUssvyU7efoB11c0BpxCraj01/W/+agv
 f4gjl3TFk85mh3nLMwRsDuFICKhi+bdqauLuaFe7FK2KGlVzndIFxIxijjTXDXcTQOLGarA/0h+
 JGJnKKOVCdX+C3idjozyZx39eazk5QRvmpkOXO45GVLwbqVMFzjUMdd9sMO6Of8U9Za+8kewL4d
 CfQ5G5yLp10m9l7bsBQ==
X-Authority-Analysis: v=2.4 cv=GuHXaU1C c=1 sm=1 tr=0 ts=6b250362 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=y9CSv5gv4jFG-QK-busA:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-ORIG-GUID: o_gW60eyQ7q5K25A5DQVId27oMKZ07V6
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 phishscore=0 spamscore=0 bulkscore=0
 priorityscore=1501 clxscore=1015 lowpriorityscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180039

On platforms where the PHY manages the RGMII delays, the MAC must not
add an internal delay. The selected interface mode is passed unchanged
to the PHY, allowing it to configure the requested TX and RX delay
combination.

Add a DLL-bypass configuration path guarded by phy_managed_delays.
Power down the DLL, select DDR bypass and program the IO_MACRO for
operation without a MAC-added delay.

Also avoid doubling the link clock at 100M and 10M on these platforms,
using 250/25/2.5 MHz for 1G/100M/10M. Platforms without the flag retain
the existing DLL configuration and 250/50/5 MHz clock requests.

The bypass programming sequence explicitly configures all fields
required for no-MAC-delay operation. Retained DLL and DDR delay fields
are outside the active timing path while the DLL is powered down and
DDR bypass is selected.

Signed-off-by: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
---
v6: select the DLL-bypass path using phy_managed_delays alone, pass the
interface mode unchanged to the PHY and remove the non-RGMII_ID warning.
---
 .../ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c    | 72 +++++++++++++++++++++-
 1 file changed, 71 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
index f2428f0467bb..3d9117481639 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
@@ -68,6 +68,9 @@
 /* SDC4_STATUS bits */
 #define SDC4_STATUS_DLL_LOCK			BIT(7)
 
+/* SDCC_USR_CTL bits */
+#define SDCC_USR_CTL_DDR_BYPASS			BIT(30)
+
 /* RGMII_IO_MACRO_CONFIG2 fields */
 #define RGMII_CONFIG2_RSVD_CONFIG15		GENMASK(31, 17)
 #define RGMII_CONFIG2_RGMII_CLK_SEL_CFG		BIT(16)
@@ -93,6 +96,7 @@ struct ethqos_emac_driver_data {
 	const struct ethqos_emac_por *rgmii_por;
 	unsigned int num_rgmii_por;
 	bool rgmii_config_loopback_en;
+	bool phy_managed_delays;
 	bool has_emac_ge_3;
 	u8 dma_addr_width;
 	const char *link_clk_name;
@@ -189,7 +193,14 @@ static int ethqos_set_clk_tx_rate(void *bsp_priv, struct clk *clk_tx_i,
 	if (rate < 0)
 		return rate;
 
-	return clk_set_rate(ethqos->link_clk, rate * 2);
+	/* Clock Rate Requirements:
+	 * MAC added delay: 250/50/5 MHz for 1G/100M/10M
+	 * No MAC delay (DLL bypass): 250/25/2.5 MHz for 1G/100M/10M
+	 */
+	if (!ethqos->data->phy_managed_delays || speed == SPEED_1000)
+		rate *= 2;
+
+	return clk_set_rate(ethqos->link_clk, rate);
 }
 
 static void
@@ -515,6 +526,60 @@ static void ethqos_rgmii_macro_init(struct qcom_ethqos *ethqos, int speed)
 		      RGMII_IO_MACRO_CONFIG);
 }
 
+static void ethqos_rgmii_bypass_macro_init(struct qcom_ethqos *ethqos,
+					   int speed)
+{
+	rgmii_clrmask(ethqos, RGMII_CONFIG2_TX_TO_RX_LOOPBACK_EN,
+		      RGMII_IO_MACRO_CONFIG2);
+
+	if (speed == SPEED_1000)
+		rgmii_setmask(ethqos, RGMII_CONFIG_DDR_MODE, RGMII_IO_MACRO_CONFIG);
+	else
+		rgmii_clrmask(ethqos, RGMII_CONFIG_DDR_MODE, RGMII_IO_MACRO_CONFIG);
+	rgmii_setmask(ethqos, RGMII_CONFIG_BYPASS_TX_ID_EN, RGMII_IO_MACRO_CONFIG);
+	rgmii_clrmask(ethqos, RGMII_CONFIG_POS_NEG_DATA_SEL, RGMII_IO_MACRO_CONFIG);
+	rgmii_clrmask(ethqos, RGMII_CONFIG_PROG_SWAP, RGMII_IO_MACRO_CONFIG);
+
+	if (ethqos->data->has_emac_ge_3)
+		rgmii_clrmask(ethqos, RGMII_CONFIG2_DATA_DIVIDE_CLK_SEL,
+			      RGMII_IO_MACRO_CONFIG2);
+	else
+		rgmii_setmask(ethqos, RGMII_CONFIG2_DATA_DIVIDE_CLK_SEL,
+			      RGMII_IO_MACRO_CONFIG2);
+
+	rgmii_clrmask(ethqos, RGMII_CONFIG2_TX_CLK_PHASE_SHIFT_EN,
+		      RGMII_IO_MACRO_CONFIG2);
+
+	if (speed == SPEED_1000)
+		rgmii_clrmask(ethqos, RGMII_CONFIG2_RSVD_CONFIG15, RGMII_IO_MACRO_CONFIG2);
+	else
+		rgmii_setmask(ethqos, RGMII_CONFIG2_RSVD_CONFIG15, RGMII_IO_MACRO_CONFIG2);
+
+	if (ethqos->data->rgmii_config_loopback_en)
+		rgmii_setmask(ethqos, RGMII_CONFIG_LOOPBACK_EN, RGMII_IO_MACRO_CONFIG);
+	else
+		rgmii_clrmask(ethqos, RGMII_CONFIG_LOOPBACK_EN, RGMII_IO_MACRO_CONFIG);
+
+	rgmii_setmask(ethqos, RGMII_CONFIG2_RX_PROG_SWAP, RGMII_IO_MACRO_CONFIG2);
+}
+
+static void ethqos_configure_rgmii_bypass(struct qcom_ethqos *ethqos,
+					  int speed)
+{
+	ethqos_set_func_clk_en(ethqos);
+
+	/* For PHY-managed delays, the PHY adds the delays requested by the
+	 * interface mode. Power down the DLL and program it in bypass mode.
+	 * Program the IO_MACRO as per the settings recommended by the
+	 * programming guide for bypass mode. This will ensure that the
+	 * MAC core doesn't add any additional delays.
+	 */
+	rgmii_setmask(ethqos, SDCC_DLL_CONFIG_PDN, SDCC_HC_REG_DLL_CONFIG);
+	rgmii_setmask(ethqos, SDCC_USR_CTL_DDR_BYPASS, SDCC_USR_CTL);
+
+	ethqos_rgmii_bypass_macro_init(ethqos, speed);
+}
+
 static void ethqos_fix_mac_speed_rgmii(void *bsp_priv,
 				       phy_interface_t interface, int speed,
 				       unsigned int mode)
@@ -524,6 +589,11 @@ static void ethqos_fix_mac_speed_rgmii(void *bsp_priv,
 	unsigned int i;
 	u32 val;
 
+	if (ethqos->data->phy_managed_delays) {
+		ethqos_configure_rgmii_bypass(ethqos, speed);
+		return;
+	}
+
 	dev = &ethqos->pdev->dev;
 
 	/* Reset to POR values and enable clk */

-- 
2.34.1

