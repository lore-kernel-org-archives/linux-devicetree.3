Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797260067;
	b=r7tHETV5iGuN+vbkor9uad3h1KJ6bmH9EciMZc18h8p8/uxG0D1GhbPBW3iOMkf5Rzrq
	 hyVHN5BfpZJ3M8sTXXh724PHhJEYDfYrUzTyNIxhG2CL1fjH5ThtO32G9TkPI0a/KVYir
	 6/9g1atBkm4E6H9J5csl/RCml5rx5SqbBrEum0eZpPmrIpP/QOx6z3uoh84TNk/Pozxg8
	 YMfmNbSecjJo6KMZnm8AIo2oJWBpk3Kr15/Xz/zt7hob3LDC1sxGNmG9k0q+ej+ZB/vMY
	 8wVjFPuF4kUFTrcVCKSAoXT52aROnlmGgY5HYNXGBx5LfQ33uCbmiaiGNyMpNkhP0Dg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797260067;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=GRSndjH0Z+SP96AzoIDv4vWpaIrtaJIhhSDL1X7BsRA=;
	b=WRdqs5xXFu3NPO0l2UjQZjKMaY5Hvn8WDaXosknMC2QDAqUxCiVjTvZXRQhfX3UNPGJH
	 8+ys3Uj5/tB38jZ86U9JzWIlKDLH0Rr2EXesqfIWY+fr1lXqPUgCOazDsyy2gp0uzaqBo
	 UGuHlrFfH7xcxfQlS4maTkgnFhNY14R3mKPzPAbdgyaIjZjoq6O2u2j2o19JfXbki9b75
	 IkKi3nsJSIxpiepJsPhuRST8bX8NbfQWFdKRk51/Wy/6Szz9/0Vz55aQvnwpNk/N/p5ad
	 GJeSAl2wiod44gbyp7Gj48P/3fb2eFfFIYrzzR7lrI5u0JW8ioxWl3IhODIXzSuCEyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="l/ixPryU";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bu4m9MID;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D558606A681
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 14:54:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D558606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=l/ixPryU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bu4m9MID
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEDjx1Z962933
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 14:54:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	GRSndjH0Z+SP96AzoIDv4vWpaIrtaJIhhSDL1X7BsRA=; b=l/ixPryUzXCjiYMF
	otAQCgNh2rei5iY4sGLn5wDCsqgojYuxrFUeLwAuVzjeVshkpI9mg37OG7QDRSXr
	38Swa4RzdnwXyARpsSuCST82KpZvoBIy/QhFEGUjIBGokQm55HVbgAlfGSYSrebS
	xaRxnd5YXEUnzn1Q40+CBbCtKKy3HyubVptxkwGKYVtUG8yZ9Kb3QL/YYnZpIPLb
	5dVp06BP2DGwf7BuMDjBJs4RZGQHoMSgKhwJn379ePID9sKJIcu8JdTdvqegbVoL
	aboIx39ebSS1uvC7PB0+8c6xri4HogAbtcy43ShDuRXpTjqTM1rcMFtJUf4nNxfe
	87HD6Q==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jj5vsjqap-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 14:54:26 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b421417c3cso3050741a91.0
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 06:54:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797260065; x=1797864865; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GRSndjH0Z+SP96AzoIDv4vWpaIrtaJIhhSDL1X7BsRA=;
        b=bu4m9MIDjhS30UydJfVoXgfkgr8MGhVNPQ958u4yp09wqRM7SahDExWtvlRu0lQL+9
         gZ4iAsv3pNau4rxQfZ9jf4yH9N1REXLL5MAuzmhMsKWHUDwwedh9RnBF0tl/RAxLwCy1
         uIZ6IOVe0X6suQzlyI1kX3lQG1xkIK6gqpggMH/NOdpU2H6ofULyIQTLQD7bgJD7wmth
         rMi/LREFFwEZFBozPwPczGnZGg42kR6aIsnON4C0o9CKdkdhqht3yWhJDj/tzJAYkxfo
         9tMytxQPsPZEd9R78tW1Gi0DyMuLI90IRwAzKqPclirvQiPt4I+85GAOH8R4rLXJOpLe
         E9Gg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797260065; x=1797864865;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GRSndjH0Z+SP96AzoIDv4vWpaIrtaJIhhSDL1X7BsRA=;
        b=RX6/fpyA40OX5hmLknOi4HnrE0sdm/ETFB2RhwQn/HudCOAvgOwpof/NZSwBG3Tgn6
         pmTS4Y/vfZ4AMJLPy60F/gdGGpwclZ+IsRSI5NxvrGnGU8xBLMljHglorECryvpltEvK
         SoVWPqpG8R4PbDRDAepk3ZKXkUKJTbiifNl0pHA/7nStMYfiJNK8AFxJIWmbKVWQ4Nkn
         LnRsRmYmzuYRN+7+ynpnGXnKf2XutOKvMda3F84Xc5biJD7GGwXspG/hQy/jwbEf++tL
         HtipEkZ9MOKnVdFuWN6d4acgPpTM+hnWSIwCDqDYo/FgnlK/pD+obId9nCMhebZ/KgHi
         XDXg==
X-Forwarded-Encrypted: i=1; AL+hErEpGJR1i56unwum6Ks0ODV/HRCHsKmz+lQQ/cGxyd8hD2H7AWktKIUjMnk8ze8HbryUtrHqfuALbw8e@vger.kernel.org
X-Gm-Message-State: AB4q+uFO+cF9ByCQVBgEj006FvCnVOfhlWUqx3tWEmgXMMIwWUQPnUF9
	6p68WLpsB1zq6P0pdrBmOo4n1ckgG9RT+aBy6Rdh2lx0ArvOAVU2LiWpm49qkiSyhTH1/+lF3xO
	0Fq6y3B7hxgpp8HZvcBU1x3EmpV2x1tkmmMdfEkNUuefSXMUI6MAlJVvomTFuMVnM
X-Gm-Gg: AZFdTZdejW4PBjYaDiwNYSn9gA6ajVsnreskt1kKx8/CxkY5SdNfm6wpuZAN+44/hX4
	Eq/9xPP7jgsm5LujJGICTth4tTd94rmWTwuU1sTWZN588RiglPpCz8h7/AKpDS++ixFtSfpI/WZ
	aoSpxvmWPpmJXuocvJJgMaCwNPTTvqx8wU4MU2Mhi0y96r5fGc5iUBbgaiVDjWAOBee07AmQQZq
	UItwAqpQHjvFYEo6oAPfkc6yPfNiERl6mxJ1Wh4YMsrZWBJhPZ/wwpsUX6IjZKVob+pmpmS40yX
	AKsIaIzqipe0mXAkW0PKq6MyhXUO/C5tgw64vfk478U/dunUdLL8XRjpWZzdtxPwwYsGpDkbmSl
	g0n2HLSD7HzsVb9rse1MBO4F0RqNu+l6Mf4WiJQrU3YaDeIEX3djraGVmf3oOT+BNLXkJWZKLF3
	U3+Vk=
X-Received: by 2002:a17:90b:2809:b0:3b4:1359:45e8 with SMTP id 98e67ed59e1d1-3b8e9fec93dmr5090935a91.44.1797260065000;
        Mon, 14 Dec 2026 06:54:25 -0800 (PST)
X-Received: by 2002:a17:90b:2809:b0:3b4:1359:45e8 with SMTP id 98e67ed59e1d1-3b8e9fec93dmr5090797a91.44.1797260062674;
        Mon, 14 Dec 2026 06:54:22 -0800 (PST)
Received: from hu-mohdayaa-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b92b57f84bsm320236a91.11.2026.12.14.06.54.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:54:21 -0800 (PST)
From: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 20:23:14 +0530
Subject: [PATCH net-next v5 07/10] net: stmmac: qcom-ethqos: share common
 GMAC4 address table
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
Message-Id: <20261214-shikra_ethernet-v5-7-ea0221089a80@oss.qualcomm.com>
References: <20261214-shikra_ethernet-v5-0-ea0221089a80@oss.qualcomm.com>
In-Reply-To: <20261214-shikra_ethernet-v5-0-ea0221089a80@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797259997; l=4889;
 i=mohd.anwar@oss.qualcomm.com; s=20250907; h=from:subject:message-id;
 bh=PLQW1FXte8IlsACgcutMivgNNdti0I/U3mjXWvdd6Hw=;
 b=/ifSkztFtdvbzwbov7wkpT+XvQDUxcR62rDpxgyAucuoJFfEdfuc2vCL4uVGT7hGLvRR2sw4T
 XA+EWGUYjQ9D98/v5gVOTaJfrJ0GGWHcfJyxv+piMBIga8VEhg9rgcQ
X-Developer-Key: i=mohd.anwar@oss.qualcomm.com; a=ed25519;
 pk=7JNY72mz7r6hQstsamPYlUbLhQ5+W64pY4LgfSh9DJU=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1OSBTYWx0ZWRfX7Rk10w2JJPTJ
 atJQq49VB/b5bLEhMQdNbGD7Y/nbvGNgb0Z8xq02qEsRLHERwlfPUBvac+U8FPVFLQJ0ywO28tX
 AcrWXRumluaqAPc62gq7aiUBg7a6tJg=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1OSBTYWx0ZWRfX9pw9lVa9pr4x
 UOHzU14X3KTtUPxVo+NvuMKnni6qPxgeok0lQzaQqh7pPTg3S+uEWKzKJySb0f2AsTwTSrgKM2O
 hQ+EPMyUurgRsxPbAb3efr1AdSkoYiw+fzQtt+FdG0PVxaM97xFkSlEOigiuPNwntugSFo2Dlem
 nULayiNK27vX6okSNVCF8rjSUGEHWZSEZSFAWKc+mNYov1X+z4Al4IW9Rmu+6MN3BCBwM6kCpZG
 yBWqlwJ9pTVy39KEWLq/Gv69a9ebrAYTKcx5b2BQyD5EyJuUlLtjFumLzjhxcHtG6i47V8e890e
 VRX3HsFTG37oqsiU7/vA9B5qb8EoZJs8TTYLRXsKXu55e/CEHaK/MdDD8Am+ZQtbLwxO0B4uagG
 gRez/kTKlcwQuLL7a4fP5yqhuTH2ManFztZxqhiyojlicvUWCgn9HPcABglGTb8PT5rwBss/RUg
 1A8kS2QuGV7VTNTrnww==
X-Authority-Analysis: v=2.4 cv=CI2/zhrD c=1 sm=1 tr=0 ts=6b200322 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=koHM5ydvv4bFC7S24qUA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-ORIG-GUID: 8h--QPrM2tVAU-ZadGEQpt0oN5Vkyfnp
X-Proofpoint-GUID: 8h--QPrM2tVAU-ZadGEQpt0oN5Vkyfnp
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 phishscore=0 spamscore=0 clxscore=1015 malwarescore=0
 lowpriorityscore=0 impostorscore=0 priorityscore=1501 adultscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140059

Several ETHQOS versions use identical GMAC4 DMA and MTL address offsets.
Store the descriptor once and let per-compatible data reference it.

Use its presence, rather than has_emac_ge_3, when passing it to stmmac
core. This keeps address-table ownership independent of the feature
flag.

No functional change intended.

Suggested-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Signed-off-by: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
---
 .../ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c    | 74 +++++++---------------
 1 file changed, 23 insertions(+), 51 deletions(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
index 3c5b0acbb2dd..0d626247c61f 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
@@ -100,7 +100,7 @@ struct ethqos_emac_driver_data {
 	bool has_emac_ge_3;
 	u8 dma_addr_width;
 	const char *link_clk_name;
-	struct dwmac4_addrs dwmac4_addrs;
+	const struct dwmac4_addrs *dwmac4_addrs;
 	bool needs_sgmii_loopback;
 	/* Fixed PTP reference clock rate, used on SCMI platforms where
 	 * firmware does not implement the clock protocol allowing linux to
@@ -263,6 +263,23 @@ static const struct ethqos_emac_driver_data emac_v2_1_0_data = {
 	.setup = ethqos_hlos_setup,
 };
 
+static const struct dwmac4_addrs ethqos_dwmac4_addrs = {
+	.dma_chan = 0x00008100,
+	.dma_chan_offset = 0x1000,
+	.mtl_chan = 0x00008000,
+	.mtl_chan_offset = 0x1000,
+	.mtl_ets_ctrl = 0x00008010,
+	.mtl_ets_ctrl_offset = 0x1000,
+	.mtl_txq_weight = 0x00008018,
+	.mtl_txq_weight_offset = 0x1000,
+	.mtl_send_slp_cred = 0x0000801c,
+	.mtl_send_slp_cred_offset = 0x1000,
+	.mtl_high_cred = 0x00008020,
+	.mtl_high_cred_offset = 0x1000,
+	.mtl_low_cred = 0x00008024,
+	.mtl_low_cred_offset = 0x1000,
+};
+
 static const struct ethqos_emac_por emac_v3_0_0_por[] = {
 	{ .offset = RGMII_IO_MACRO_CONFIG,	.value = 0x40c01343 },
 	{ .offset = SDCC_HC_REG_DLL_CONFIG,	.value = 0x2004642c },
@@ -277,22 +294,7 @@ static const struct ethqos_emac_driver_data emac_v3_0_0_data = {
 	.num_rgmii_por = ARRAY_SIZE(emac_v3_0_0_por),
 	.rgmii_config_loopback_en = false,
 	.has_emac_ge_3 = true,
-	.dwmac4_addrs = {
-		.dma_chan = 0x00008100,
-		.dma_chan_offset = 0x1000,
-		.mtl_chan = 0x00008000,
-		.mtl_chan_offset = 0x1000,
-		.mtl_ets_ctrl = 0x00008010,
-		.mtl_ets_ctrl_offset = 0x1000,
-		.mtl_txq_weight = 0x00008018,
-		.mtl_txq_weight_offset = 0x1000,
-		.mtl_send_slp_cred = 0x0000801c,
-		.mtl_send_slp_cred_offset = 0x1000,
-		.mtl_high_cred = 0x00008020,
-		.mtl_high_cred_offset = 0x1000,
-		.mtl_low_cred = 0x00008024,
-		.mtl_low_cred_offset = 0x1000,
-	},
+	.dwmac4_addrs = &ethqos_dwmac4_addrs,
 	.setup = ethqos_hlos_setup,
 };
 
@@ -313,22 +315,7 @@ static const struct ethqos_emac_driver_data emac_v4_0_0_data = {
 	.link_clk_name = "phyaux",
 	.needs_sgmii_loopback = true,
 	.dma_addr_width = 36,
-	.dwmac4_addrs = {
-		.dma_chan = 0x00008100,
-		.dma_chan_offset = 0x1000,
-		.mtl_chan = 0x00008000,
-		.mtl_chan_offset = 0x1000,
-		.mtl_ets_ctrl = 0x00008010,
-		.mtl_ets_ctrl_offset = 0x1000,
-		.mtl_txq_weight = 0x00008018,
-		.mtl_txq_weight_offset = 0x1000,
-		.mtl_send_slp_cred = 0x0000801c,
-		.mtl_send_slp_cred_offset = 0x1000,
-		.mtl_high_cred = 0x00008020,
-		.mtl_high_cred_offset = 0x1000,
-		.mtl_low_cred = 0x00008024,
-		.mtl_low_cred_offset = 0x1000,
-	},
+	.dwmac4_addrs = &ethqos_dwmac4_addrs,
 	.setup = ethqos_hlos_setup,
 };
 
@@ -337,22 +324,7 @@ static const struct ethqos_emac_driver_data emac_v4_0_0_scmi_data = {
 	.needs_sgmii_loopback = true,
 	.dma_addr_width = 36,
 	.ptp_clk_rate = 230400000,
-	.dwmac4_addrs = {
-		.dma_chan = 0x00008100,
-		.dma_chan_offset = 0x1000,
-		.mtl_chan = 0x00008000,
-		.mtl_chan_offset = 0x1000,
-		.mtl_ets_ctrl = 0x00008010,
-		.mtl_ets_ctrl_offset = 0x1000,
-		.mtl_txq_weight = 0x00008018,
-		.mtl_txq_weight_offset = 0x1000,
-		.mtl_send_slp_cred = 0x0000801c,
-		.mtl_send_slp_cred_offset = 0x1000,
-		.mtl_high_cred = 0x00008020,
-		.mtl_high_cred_offset = 0x1000,
-		.mtl_low_cred = 0x00008024,
-		.mtl_low_cred_offset = 0x1000,
-	},
+	.dwmac4_addrs = &ethqos_dwmac4_addrs,
 	.setup = ethqos_scmi_setup,
 };
 
@@ -1006,8 +978,8 @@ static int qcom_ethqos_probe(struct platform_device *pdev)
 	plat_dat->bsp_priv = ethqos;
 	plat_dat->ptp_clk_freq_config = ethqos_ptp_clk_freq_config;
 	plat_dat->core_type = DWMAC_CORE_GMAC4;
-	if (data->has_emac_ge_3)
-		plat_dat->dwmac4_addrs = &data->dwmac4_addrs;
+	if (data->dwmac4_addrs)
+		plat_dat->dwmac4_addrs = data->dwmac4_addrs;
 	plat_dat->pmt = true;
 	if (of_property_read_bool(np, "snps,tso"))
 		plat_dat->flags |= STMMAC_FLAG_TSO_EN;

-- 
2.34.1

