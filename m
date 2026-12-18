Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797587829;
	b=UKrUqVMaKA4p4xkNjOX2ZSaC/BBnrS5Qi+BlTN6bexXuNEDYpd9b0h/JVt1V2qiDt8SJ
	 rNzRXaiD386tBoMy8nryAq8rCK/VzcXxMN66kF/jO1TqqYDY4qG/tFzOpQuLD570VARUT
	 vs5y4edjRlHPa/muwJSV/1QHjdoWZ3k0hLgh+EC6+0QsFaskZ3IFUaWUSRbz4U0wMpxVf
	 A+le1U++sHELCM9EPaH4LFfTR1fpoxqZp19x+8oLWTTFGiEoAX5dPq2VzHSaAsO6wDxDF
	 GLFtVATBcX64M+/ET4IOfGi1C5NshZV1QGw4TLYSa31hWT1sJkmWqUlU9Wxae8Q/OHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797587829;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=UVdZtiaYKBwTsn72KWPLiwkrlo+HdRSd1L/9mI70Or0=;
	b=We3T2y/Ad3xP5KkpyhbexE0O7VDskDWIgr4jko0uOE5tM8JZthTkEpSNoxEmhZHsVkxo
	 ghUbCqQ06MiMYkBIN1zgZjdYVaz7QF6M4PWDrwwweGvrMXunsXoI9OuVlygTkwZooUgYo
	 OHzMFm94j/jsgzrWPb9CwUIhinPldRasRqONvTsDDZlFajuqswmbqtYv+1tsikHwL+qUR
	 tspcxjjSCesxBzQvIMY8Tka7FTeQepwdds5pr42VX548i1XD0KSovzF/32HQjq7vq28VL
	 9fAg4231qyPHNUE25NE7M8FEK0PvZSRH2/aMgOIGl59ze6FayOxahaslAOnGxamVoxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="C/WCbSqs";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hyaO6cCL;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98348606A338
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 09:57:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98348606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=C/WCbSqs;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hyaO6cCL
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7QOQE2637415
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 09:57:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	UVdZtiaYKBwTsn72KWPLiwkrlo+HdRSd1L/9mI70Or0=; b=C/WCbSqsB+Zay4rb
	QgD9x3mDssnGfESDSsuV9PT61yTA1raAFUDevvpUr7rDzk/opSh7OHfbKpHwowK9
	xTwSHcHwrUEVz7Rnr02h/8PYnDFredTXKOKYdsr/SW4OheCj5aiATibygI+iA3k7
	OmwaPdXSNV8xE06ETrJMyq+cfVRfABq+LxPX7py891SUnweWIfQ1DPZGUyc+lufW
	kVnC3J73KygeY/GBtwbcAXbICb3bFmw5xL63uUdJoBYHn4tHjbv5AjeMvktZAykz
	fwbDsvxLyz03TtEQayKxLESLHp4qjMo19JgC9zCR5/3LVshK/M4DbXvbkW9XxKhG
	TICL0A==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp8830h4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 09:57:07 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8e273be9b1aso459825b3a.0
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 01:57:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797587826; x=1798192626; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UVdZtiaYKBwTsn72KWPLiwkrlo+HdRSd1L/9mI70Or0=;
        b=hyaO6cCLJoWgxQi08S+PCdFpnFwKQUOnrfU8KRCOiNTgHz+vP8EowL42Pn+QxTdZVN
         ZrPFNeBY59MondznVmuNFMFFx2r+9H4IPJ30eCB+PRzBV09bHg3ClvJ8kHfES+M3rgis
         f0OFaS9XGK8OQ8YMsYaxvuJdGdMn5UsgV8pMQHU/StmHQU75pijcQywGf65HksfrkSI7
         a1N+dbrnuB5yQ1cnbTZ/tNOBm+Dpscn7h0rczaA/zByobsLlukQq9GOMtXA5lUgeDlm0
         sa9LtH+e9ZoIXvFHAIUTG1pqomhoENUGWIk4AdCEnM1vee2/dw8pKwgoJC/CE6ans+RW
         bIcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797587826; x=1798192626;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UVdZtiaYKBwTsn72KWPLiwkrlo+HdRSd1L/9mI70Or0=;
        b=eIsvzwPsHmNdavev2B8sdEYvgRpn3+hSTG/tEl62HcC4aNd9bfHe+ZFHLHtcS5yoP9
         EMbpfR4LCG6OdTeTpIz3ImCjBlfe4IAPT/wwpqhAU/KvbmGSs8TVibPJKbmj6SWbMnje
         LUyw3gReCuRLE/hDEMP0r1r7oEyiLzejff0UIkRGFwp7WEIzBBgfqrD2BJ7ski9VOtHb
         WA4gcgdGLD1MsS0DfXXMnAz6IxczqXVf1CCcMi7uf4Rjc8x/dHt15X88LehqdMivx7VD
         ivjqY9sLfcBa6HJ3GQfa90phER4G9d9bdtkgwC/s9N05eyPa54tKxHVeeVOqtpXmxQJ7
         Dgug==
X-Forwarded-Encrypted: i=1; AL+hErHpE54EepJbu2kpzkwPfGrBC/1etfiLBuGeUpo75nmdhOQC8G73O8ud6BgAPXiVqyAt2CkH+ul180C4@vger.kernel.org
X-Gm-Message-State: AB4q+uEFJyrKuD2dXEsB4j9/6S6GsPhr0w81U+zVbpyOvdk4daoeR/w8
	q89cxN+7A5Ru8Xs6+cx5DtCMPdMljo6ebCK+fbpyjDDTbHZH4sOnv4G0k4R0ekd87QMg3c2hmgo
	4kGH/BVw7mJM1ojRxZy3z6NUvrIOos5JvI0Q8V4ZW5A9Ld71N4R4qa8r7sp1AX6s3
X-Gm-Gg: AZFdTZeIPkNQH6oj5VKbxxdW6RsSVUGISBepQh68wk5ZviG3n9vJLhLTHXQdutCOx3Z
	9RRluf9eNhKrt5GVmCjZRqVHV9APtwbOh8mW4fMQbkUEWlrBEg4qn0HE8Im5YAMM7QDC9xq7yK9
	ZwiFrs3G2nWk9dAaW1iJigqzo2R21Ill4SxfoegBe+uYebO6+WM7qdEBUtfa190NFdxbyQfqF/q
	hmZyDrvJgRUPzoLiTTb2Z4DU5RtIOJCfuxxYgxUkqeYxk1GyoCrwEHq+uqB+P0hRaw0qT/K1uul
	RA+AZstx4EffqZpla6xK3zeavSi6bbOgy4Ov+3vBIT7YMJf1O/zjk9qSSG6ACXwjf9JqTj1/mEK
	DANHZ2PIvwR06dG1x+1drPNWvVDFG1Kt2WFwxiyXhjoCV/xctyCvI1fSwTNUO1Rl+qrqCwkQVpj
	EmZ0uKIL15Z/Lk
X-Received: by 2002:a17:903:196b:b0:2ef:dc41:8a2d with SMTP id d9443c01a7336-2f54887fee9mr36549675ad.3.1797587826327;
        Fri, 18 Dec 2026 01:57:06 -0800 (PST)
X-Received: by 2002:a17:903:196b:b0:2ef:dc41:8a2d with SMTP id d9443c01a7336-2f54887fee9mr36549555ad.3.1797587825688;
        Fri, 18 Dec 2026 01:57:05 -0800 (PST)
Received: from hu-mohdayaa-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f52901d98fsm66469815ad.14.2026.12.18.01.56.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 01:57:05 -0800 (PST)
From: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 15:25:50 +0530
Subject: [PATCH net-next v6 07/10] net: stmmac: qcom-ethqos: share common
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
Message-Id: <20261218-shikra_ethernet-v6-7-c0f7e076b0b3@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797587759; l=4952;
 i=mohd.anwar@oss.qualcomm.com; s=20250907; h=from:subject:message-id;
 bh=hHkb45bNfzOQCDvu8hxJQAOd3KqFM8d4EW7Q+YgbKzo=;
 b=YKnHtOXE4ubmhhNUIUuMPpL/eiC6BuiadQFAkqEw2dMlGw1RLDBgFb8BvhdJf/jHnsP389ioF
 awzWeLwuf6TDH0+S7Yjfi/NpXjTTq6ytb9KCVzNYp5oMCidYLgX+eJg
X-Developer-Key: i=mohd.anwar@oss.qualcomm.com; a=ed25519;
 pk=7JNY72mz7r6hQstsamPYlUbLhQ5+W64pY4LgfSh9DJU=
X-Proofpoint-ORIG-GUID: aYJwmk3hgVak4pzDf5kUCkEtGNbLTJZL
X-Authority-Analysis: v=2.4 cv=EuNHPicA c=1 sm=1 tr=0 ts=6b250373 cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=koHM5ydvv4bFC7S24qUA:9 a=QEXdDO2ut3YA:10
 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzOSBTYWx0ZWRfX0d6lcaw8nVut
 1BKyoLpO7vPvPJaD+KQnnPvF9/q6nlfRgzKDnOW0qa3ttuZnCba0FIMePQKhS2ysdj+fD/xvvmV
 GTfaOqXKSPIM0+pb6PRRus+IYzCvy/pgBmzgVlpqAn84ks1Nyh9e4etsTY6zwsAmFBE1VITFdr9
 GV5vU++LK0qIG2Hbnc1dJbS2wG5SsrarXt5Hyyl3zwZ0GfT1aUPCScPeqMwe4noDKVgskwvQR0q
 2XgoTZksVbBhRcVK3FfkJ+DGuNeCdfpegiOKQEj3AuiH+Ci4Kw8F9hSvYsCpPz8f91subuPh21Q
 nXc54+HYnV5UTN7n1+xW6x922ObDGA+yKB5VQxohtlhTSbzW1w2eFOv7TgBu1XnxG5pPBmqv07L
 WorXUre2n5Tt9mA+Ve50BRsszihTq1QMYmz06W+kzS1TVH7Fv9zSCGGcHn/X2GwsxoBXt9WonMu
 PmmC1mvRlQ0VKA7bSMw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzOSBTYWx0ZWRfX5tVsUmEtihTz
 XgYWMt20xhb/2LQnrRcHts91EvgDVeiVBacqzYzAQ6EULWyR1sB3YS8kjBCz15dpfWeGr/iU6Kz
 KkGACM+AG0PFk8JQJBM0cjpfHwn3LI4=
X-Proofpoint-GUID: aYJwmk3hgVak4pzDf5kUCkEtGNbLTJZL
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 adultscore=0 phishscore=0 clxscore=1015
 lowpriorityscore=0 suspectscore=0 malwarescore=0 bulkscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180039

Several ETHQOS versions use identical GMAC4 DMA and MTL address offsets.
Store the descriptor once and let per-compatible data reference it.

Use its presence, rather than has_emac_ge_3, when passing it to stmmac
core. This keeps address-table ownership independent of the feature
flag.

No functional change intended.

Suggested-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Acked-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Signed-off-by: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
---
 .../ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c    | 74 +++++++---------------
 1 file changed, 23 insertions(+), 51 deletions(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
index 48864b9b06ff..d66acc0ecc03 100644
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
@@ -261,6 +261,23 @@ static const struct ethqos_emac_driver_data emac_v2_1_0_data = {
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
@@ -275,22 +292,7 @@ static const struct ethqos_emac_driver_data emac_v3_0_0_data = {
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
 
@@ -311,22 +313,7 @@ static const struct ethqos_emac_driver_data emac_v4_0_0_data = {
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
 
@@ -335,22 +322,7 @@ static const struct ethqos_emac_driver_data emac_v4_0_0_scmi_data = {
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
 
@@ -999,8 +971,8 @@ static int qcom_ethqos_probe(struct platform_device *pdev)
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

