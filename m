Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797587853;
	b=bcyj4bX96Xn6ycdL3tibznOlF0RsPag/5SFvynGOeSCM7Fkv36FY9L5hqmNzWjWciD/a
	 PjBf2OLjbufZU2JvmzD804XRf0mtyqYyadxyj0YWa7bN621zMKlHIkhihFmqsalBb0eO8
	 YTpTBTIgkDcf4/CxUZitRy6HsVGwOiFYW7cH/aPkI4h+waS70OPqRKV94s88/kfLzOhJL
	 ZSjfmX0f2HFEsewv51ebHX+qtZY2baWXpWurilPfS40JIDSa1D1rdEWJSZuo83/V73klc
	 5RlQdn0i2bLl/bc6qmoFtDZhiaAgKXZmH/uZli6du9M562eEPA9vHkZFyHOtvxRT88A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797587853;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=xkJvpoP9VczVQmnNsy9t25dw3aHvfqoFQGFBkltcm7w=;
	b=WY20lcbkMOpSetgm2vzYL9sZZSAEfS9SZPM9v760P+BmUHQqk1I0IuIo1XQHc/bGrlne
	 4k1XS0oTZu7M8aoUmnjtMFZK8GyZgsHcKZIrOUyyHh1KhZqTexuTDiCzaYOxv1AvtSoes
	 o2fZfyIaYileso0+y3JQ1rR9k4m70pojxpFxu+clFD56FphTbmI+Sc6qYr4RCN86JV2BM
	 97yq+qxP/j5YV7KhzG70AOOMAw2+0B7yj+R0fL2g5DR335/wKV+Am5iHTICswHbSGC6m1
	 lPDXPs9hAjuujRqPRq+efUiZ12mErMktgG8c5EKIa8QUjtnTHovM1cj5gOjf9OJGtOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=paVOHImi;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WK2glXmW;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB044606A32D
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 09:57:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB044606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=paVOHImi;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WK2glXmW
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7QgVY3768018
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 09:57:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	xkJvpoP9VczVQmnNsy9t25dw3aHvfqoFQGFBkltcm7w=; b=paVOHImiLyrpkqVV
	TUA2w4F9/zgNRTwlE+Yu7uq0SPqNNJJarnGbufZQ2ewTL3RzcAY2LjprnHjt1TSb
	MdmLyN9CkvRko9zaYyQlyCTYNEPRMB0psNd5H3Fg+Mfledfvu1ffh3cNu+Iha+Us
	5Eq6YQJy0vkCHeFjxIc0Xq6yyG5MxnAPpV1Ic81wsRhLekRRSqIXJt1iWvTUS/5z
	g66KbqWIpOLFKResVn8eX3IGnU+0Zp4f2mH/y/SMp7EVBoepLkr1bkxv+e6doGua
	d3c42o4xgT9dBzj4NXAVeGcMLRXgTl1BrgRr8s716e23M0eh1XfyxTmMUeaXqX/6
	dP4ong==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmj90v5pk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 09:57:31 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f04053e460so17388615ad.2
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 01:57:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797587851; x=1798192651; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xkJvpoP9VczVQmnNsy9t25dw3aHvfqoFQGFBkltcm7w=;
        b=WK2glXmW7iT4IeBjKPjFaDkIdqLwD0mXyfoFapouWNHfCCUSnyucoUygxWtvmDJkyG
         Pg2R+byoyf/WWadI39I7ncvKnqzVXzPJwh61ES6RGOW7CTmyzrMPS+0pDADz/eqdAqI5
         58Sgq2dS+eXnq5eaCdFEpIH6+aTmRqz4Hb2dqUu0b5W0relQ7QQOqtQ0Xjd9i9+JzeJz
         D0MKkb3pMRbfSIaD1AC5HlhxQUHBsuWRsgahV/hmT7psF6aT7XHlj3aub4Sc+pLtvvBq
         wHq+wpSmS/sJ5tP9qvj6pdHgd4FkSscE+Bo5W77zXdV5akKUZlpencX4GV2NVp1IgEU2
         5qGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797587851; x=1798192651;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xkJvpoP9VczVQmnNsy9t25dw3aHvfqoFQGFBkltcm7w=;
        b=eTwK1Sv+7CdgEqpcNx8HAg6iHDvsOWuy5+gzLsbdG76lcyB91uGsAj1x3pZEmGxA1E
         qTY32Wu4+35DyPWtgRQ6Ji2rAdMWXsSP+IPw+g3VSU/RQEoXnOU7QIJSpXjkMuBZ0J7A
         Zlto+X2Vwrx8On31JMlXfO/RIZAXWf/DMHwZ9xJFMA3C1sk9PSt0awf31Htbj5QJcNxa
         QwHAjh6L5JCXkaCR0Y1qkSaJmYxEZKeqWL53siOym0NEtKdHIdxg4jC48rKEN8YiEJCR
         52yIV8bjlm/nHA7dvwbTKGoICqqpGl8mLJKfC1dzs2xb63f0oZHIW4MpX8P9jeQAtuKy
         TWSQ==
X-Forwarded-Encrypted: i=1; AL+hErFdFI3KMd88SJDmslCqTnlpMRzLFTUHPwGXZ1pH2D4VFPokN+4yvfhjGDvP9Xzwfd5Cq8rhYy4mWpsq@vger.kernel.org
X-Gm-Message-State: AB4q+uFdgEJ3DuUrDykZUDXf9GxH2ONCIv8kK2EDw0QTdUnKufyY6vl2
	xyLyHbzEiu0CbihxIVCqdjb1e2BNiI3xhdAeZa99L5BnCmoByJl3uWmLFP3wGoWNSwjLo/VUfVK
	D4BM73D+IxuR3X5/pgzaB6pQhQ/xNQ3PuTZNf803/2P2RxWIyDhEgpOKgh1PrwN52
X-Gm-Gg: AZFdTZeoOjk2QsmsPQJ5m9B2R1Eftk60+/UBPv2urc4DznMKoT26rmO0cBTjWtltLsk
	ESCK+YJLJLsyz/39D5cwOvcM6Bhmwvcmb6wpnYWllZyHpxP/1sylBzUgY1Ln8PmUFf6V+8KstXU
	CLt8Rl8x3QKU7222DsXHh6Xk+jASz1kqiFSAhwE/V00bagI6xM3PJInAlBRE7KDWI4d9PK3Pb+0
	2bL+q8OI/1FvQp9g7vaOYTDq+mcuvLONNVU0k8h5Cs6vhcZ9WukMjS3GjFyYt524e28/haniJeG
	FdmlyPc+VlCZze0CzKz7slpPHkQgjR/+0s9DXovPMD1cFYom1Ilehk6EgPnnZYBNkO83W+n3I7B
	+oXr5FlHcz74+hapBh2VLQf04yRbbb4u2hBu8g1LpgFkK2dMISrw7cjM/KeBvdpOzIwBlMtiRPB
	5K3SdNPUTmEJ2e
X-Received: by 2002:a17:902:d988:b0:2ef:ee3d:895a with SMTP id d9443c01a7336-2f548fefc9fmr38555955ad.59.1797587851173;
        Fri, 18 Dec 2026 01:57:31 -0800 (PST)
X-Received: by 2002:a17:902:d988:b0:2ef:ee3d:895a with SMTP id d9443c01a7336-2f548fefc9fmr38555575ad.59.1797587850589;
        Fri, 18 Dec 2026 01:57:30 -0800 (PST)
Received: from hu-mohdayaa-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f52901d98fsm66469815ad.14.2026.12.18.01.57.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 01:57:30 -0800 (PST)
From: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 15:25:53 +0530
Subject: [PATCH net-next v6 10/10] net: stmmac: qcom-ethqos: add QCS615
 EMAC support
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
Message-Id: <20261218-shikra_ethernet-v6-10-c0f7e076b0b3@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797587759; l=2581;
 i=mohd.anwar@oss.qualcomm.com; s=20250907; h=from:subject:message-id;
 bh=v/1PihsJc5hcQ5NNN4iqj50G36r7ZJQG1++NE/maVUI=;
 b=IENjx1iG8w0mEfYP2WQpVJmbgawmF5Br9bcTPzpO451hXIi+iC91a5Etar48ghvk3Q67kg0d9
 pYmgv3G6ZkZBIQ4RMGeNB+AGsT5jjXT23WLJGJYLRQsZq0gmwId7SEs
X-Developer-Key: i=mohd.anwar@oss.qualcomm.com; a=ed25519;
 pk=7JNY72mz7r6hQstsamPYlUbLhQ5+W64pY4LgfSh9DJU=
X-Proofpoint-ORIG-GUID: bdHY3mlgHfBM3k8ACeT-VhDZDgd45ImO
X-Proofpoint-GUID: bdHY3mlgHfBM3k8ACeT-VhDZDgd45ImO
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzOSBTYWx0ZWRfXyGc80SlsUE7M
 SV/GEMs3Dwy+7k6NmDR6E61TC3o8OnWfOMf8u/iI3dztHdqAblGM9HFdbK7DBd6nHUyLx911bUC
 VSSddaTTaGmcfdKj7HcaDtg2Vf9F5BLVIkXsk/Y7Sg1T3nA3Bui/p2+WKGkBDQJYCnt5MdtkU8k
 pQwQjr0OjbmvdZDXGUOnghMjUQHUMUwJ8Lw0Ya/K7MpLuwdeduhE7ybJKyqBwm/ZMexUiuKp71a
 oVrRgwjzwZBA5n+aN6rhv1/INcjjR7gO0AlucVVIYAISqCX9nU+T3nYmOebHtverFBqVa8X/brd
 Xtxs5cnDKkMK85Y741Is651lUuCwxoPie7oK42zGe2YCzrXHmT51KumRxf7W6iovlgRGz1f9YCI
 ryE1j5AcZ0bWgxvfuwGeposhwCicjuE70YjN3A9F6Gp16cevqWp1yDoc7mHqT5zfhEvpTYsj8y9
 Tp7jBETzCqiYhTBAg4g==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzOSBTYWx0ZWRfXxr1ExFanR6M8
 YbZLK9k+oQ6ng5jrbIFyUMlEQB3spSPeoAI2J9WP4vVuND2g0HNAXcgbAv7DoY/Gw/tx1NTMaBq
 kSvggNuO1gweI/vlylsRaS6LjfH86X4=
X-Authority-Analysis: v=2.4 cv=HpzjiETS c=1 sm=1 tr=0 ts=6b25038c cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=xWMM28fyptsBQFLFCwEA:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 adultscore=0 phishscore=0
 lowpriorityscore=0 suspectscore=0 spamscore=0 malwarescore=0 clxscore=1015
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180039

QCS615 (Talos) uses an ETHQOS controller which is extremely similar to
the QCS404 version, but unlike QCS404 its RGMII clock source supports
the 25 MHz and 2.5 MHz rates used at 100M and 10M with PHY-managed
delays.

Add a dedicated qcom,qcs615-ethqos match and descriptor and enable
phy_managed_delays so rgmii-id uses the DLL-bypass configuration. The
descriptor supports RGMII_ID and does not use the QCS404 POR table.
Other RGMII modes produce the shared probe warning; their initialisation
is not implemented by this descriptor.

The bypass sequence has been tested on three QCS615 board designs,
two with a Micrel KSZ9031 PHY and one with a TI DP83867 PHY. The
existing compatible binding and qcom,qcs404-ethqos fallback remain
unchanged.

Reviewed-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Signed-off-by: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
---
v5: clarify the dedicated descriptor's RGMII_ID support and POR
omission. Other RGMII modes are covered by the shared probe warning.

v4: this is a new commit which ensures that the phy managed delays only
affect actually tested hardware (Shikra and QCS615).
---
 drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
index 73ae0797ada6..144dfadb5afa 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
@@ -249,6 +249,13 @@ static const struct ethqos_emac_driver_data emac_v2_3_0_data = {
 	.setup = ethqos_hlos_setup,
 };
 
+static const struct ethqos_emac_driver_data qcs615_data = {
+	.rgmii_config_loopback_en = true,
+	.phy_managed_delays = true,
+	.has_emac_ge_3 = false,
+	.setup = ethqos_hlos_setup,
+};
+
 static const struct ethqos_emac_por emac_v2_1_0_por[] = {
 	{ .offset = RGMII_IO_MACRO_CONFIG,	.value = 0x40C01343 },
 	{ .offset = SDCC_HC_REG_DLL_CONFIG,	.value = 0x2004642C },
@@ -1117,6 +1124,7 @@ static int qcom_ethqos_probe(struct platform_device *pdev)
 
 static const struct of_device_id qcom_ethqos_match[] = {
 	{ .compatible = "qcom,qcs404-ethqos", .data = &emac_v2_3_0_data},
+	{ .compatible = "qcom,qcs615-ethqos", .data = &qcs615_data},
 	{ .compatible = "qcom,sa8255p-ethqos", .data = &emac_v4_0_0_scmi_data},
 	{ .compatible = "qcom,sa8775p-ethqos", .data = &emac_v4_0_0_data},
 	{ .compatible = "qcom,sc8280xp-ethqos", .data = &emac_v3_0_0_data},

-- 
2.34.1

