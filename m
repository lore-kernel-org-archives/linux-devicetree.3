Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797587803;
	b=c4vgqMIVFOLzvBTlVdU8ZI189qE0LAKT/fI+C0I6uJruMcwH1Okik5DzKc6rIchD2nbY
	 o30Q7PG/tGpIPlEuTIyZhX1wUHs2F3pifAu5wWCry0r3Y1tTrrapOnpxRh/QJTrrTGPEp
	 5WcCAOEicHbkMKf4mADVWq5OE9L0T1197pEUeWPODlYGiLQjF3sj6UGoqOFdnkLA6Kx4q
	 IlBjSZ0q0IC7nAsC721+tHBIovz/o345aMkYeYP4Nv48tUXLze9xFzg+0TX4o9Ts6Qb9p
	 agsOmCjDadD+rhhiGoPEhJbWw2gbDH4MGwfjzFPN0CA0z1rm6jQSeZmcl7tD+Vyfyyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797587803;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=axGLWmtidPhO3L+75bMr1aFJDxlJul/pLSoRq58+U1g=;
	b=eHPvH5ZfnjYwAqv22bmuV/9S7lgjqBVpFs9cc/gRGmoPkvgpropGhGDivZFenhNb2OH/
	 UJeTEJtOk2zSnnb7Lbw7SvU9Ifw22pAuB7d2SphylYCde2+ec1y4VdMPoe1K82d6rVVKY
	 uD+Gj7FMqHZvkvSr07t7rbjsRmLgNFFuWnqT49p1X6APmf8k+GtbNA1b3NGpSonSG0GYc
	 gXc4Sw3cNNn1O/bfHDLWn45O8MdGw2MitzWeATP8ehtY4dE2c4wlPIzo8Y/reWDrClH6q
	 eEhkSgHaZQMEfwUFgpHvdNSbz0xzDM0FctlLmtxGJX53LlhsfgazMaOD1xcZzj235QA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZFX5ydEx;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FfuCbSHs;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26E68606A337
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 09:56:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26E68606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZFX5ydEx;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FfuCbSHs
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7QFjK2853766
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 09:56:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	axGLWmtidPhO3L+75bMr1aFJDxlJul/pLSoRq58+U1g=; b=ZFX5ydEx95NY8U3h
	xc5Kl4cQt7hil3hw+wf9sqX5ImmhDKiCbDjNaWMU3ux8n0qeaPcyNa1sLdE0aIZi
	LtsCtFLMBnv0X9F1gJdmPbTNXEeOGcT8USxvOGrK/dPtERIqjyJljo/pv9N+61/l
	xzMacJYdWjRbIoHSXWIPzqKSPOv/aJ9AFxrVAZBeCTMdqNz58/0fLU6+MB3CFgz6
	UNT825wFHNPHJCMrW0z06RRusqby+i4VsYQXaCXPeWM4S3xOcKzBqH2YQ8jB5LrI
	Qt+p00lluu7KnNc/FGXVcJrgp8q/9hQctPALtAclOJfqJuynmOZA9EHdGn/PBaP0
	lN1oFw==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfb8u41-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 09:56:42 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f20fbb4420so7396435ad.1
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 01:56:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797587801; x=1798192601; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=axGLWmtidPhO3L+75bMr1aFJDxlJul/pLSoRq58+U1g=;
        b=FfuCbSHsXpJ0naxCuCW67THASvc5toUSsj30ZWwN2iTVqth+1GriLZ/Rijlb4j55qv
         WCFrKUmzBBxkdOr8NaEaEniVBaLL2vbBJ94yBZ3jaSeQfC5K0IHGDihYGIgv7hMxKydG
         eGLZjfopgaRMJkC7Qk+uPKjDMTL8NjOv7U7QexWnAETzYCXG7cEYcZ6kFV6FsWwPPZyl
         ABQ9bx5BuWWgrK3VMG9EPijyPxmauPRubeuJ2FoqJ6XLKsWDV9amjK9D5HoYYeLj2fnl
         lElfI3uWh0gez5VUkmcV2jlaTF106Rv9Jnf22sAXk4XXetmFsPgMYD8sn3+Yg/cTudez
         FVOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797587801; x=1798192601;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=axGLWmtidPhO3L+75bMr1aFJDxlJul/pLSoRq58+U1g=;
        b=En0xBpsgKE7dXhjvj0sH17EjscTysDQEni8vnC6/lJmF0EzRWWtdXGqv2mo3aa0PYh
         rsSWmyLfC96kbwGyFjl5hQID1lOBgVWZZex6tuIWjoU3Vyu2WP91wuGy8YQP4+LAPH+G
         3znDVR/thXqjjJkijXrp+ig+cO4dpKgzO8g6J6bYpV/ApafHOzGtNRBNWX5qm0Fufamr
         06OtHFz6UUCh1yI0JIu+WZR/Mb0oMI83LwM2gWT/SxtiSM8n3dox0RGLLyaV2zhWxJBc
         sLk/YPJseENptl+/BwQKzBUaw8MnOuASOuUm1U0b4C3CL5iZYo7+tJbN58O7CBIKs9xL
         96cQ==
X-Forwarded-Encrypted: i=1; AL+hErEJ3ATQQFVZcl3dj6y25sGMi4ZVd1fwIi10U/CpgmYeBTQjbzueicOX62XAKomu/rzJ8D6vwI2CHnIY@vger.kernel.org
X-Gm-Message-State: AB4q+uE4M5nzdd0TGw0bHGRntuiN/xDaSpbkyrTqx4SVMrgUEDzGRXoq
	Vg6xTppFYRXnv7OE6cIBH8G6DASmRT7MSk1EBjLTi4AMS1BBcA8pstlcw6ci1gpT9ezIrU4kusk
	9WLCzF9svA719UKObG5ER95wc0yHmcDumv+VuNUUINUY+aYHRyOQQVCbR62fgZU25LukIq9rn
X-Gm-Gg: AZFdTZdUuh6t3qX59hjQa6bNIsJvFewTTrQykJuDU0fVq3dt5xZnFk7dOhW3hehUPtd
	Nfr3vFib5rxY1Nbd4gGptt0gHnyuyqarFfCna7zvu2SdiIiAzKsET8MNoDuPZ/mb/fOncgvyL4z
	7JyIzsYoAlSc4pTrnjch/OSN52diVrnQgCgztuXhrHi+g8VeVaTo4TkI9lR9qVs8IByVSjjp+PK
	y3Cz2yYnz/JCjB/1TnD0KmUktjiB1PFAs5Bjhfi1yowxLrtcMpFR2cEav5OAx/QUPL+CIzcaYxh
	CmScj1Gcdo/0zP6cBiPQJvHm1VrK2DCzoo3X6lvKJPlyLiDVbtX7cIXb2D42FBKQIFvWxhNNgBv
	RHfJjlL0Oof3TkDBdkxOeoL0wkdxe1np+T9wX7TLuVCydjmDjWJugqRu9ziHJH/TCSPpJU3sysJ
	c0j//NSGOb/O4M
X-Received: by 2002:a17:902:ce08:b0:2f5:331f:f60f with SMTP id d9443c01a7336-2f53b454cf6mr42288485ad.17.1797587801158;
        Fri, 18 Dec 2026 01:56:41 -0800 (PST)
X-Received: by 2002:a17:902:ce08:b0:2f5:331f:f60f with SMTP id d9443c01a7336-2f53b454cf6mr42288215ad.17.1797587800646;
        Fri, 18 Dec 2026 01:56:40 -0800 (PST)
Received: from hu-mohdayaa-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f52901d98fsm66469815ad.14.2026.12.18.01.56.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 01:56:40 -0800 (PST)
From: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 15:25:47 +0530
Subject: [PATCH net-next v6 04/10] net: stmmac: qcom-ethqos: convert
 ethqos_rgmii_macro_init() to void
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
Message-Id: <20261218-shikra_ethernet-v6-4-c0f7e076b0b3@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797587759; l=1924;
 i=mohd.anwar@oss.qualcomm.com; s=20250907; h=from:subject:message-id;
 bh=h8iKXwGfP4z+zw3C5X6I1w9ChDSEwoK8RxfNrBe96t8=;
 b=+RVvc3LtDXptJ2P2LQr6tUS+SJL7uHmQrS0q5pg7x8FZ8ae4KDRRcFDhM/jVZE8Ymy3ej2dGF
 Pq1bSCyP/jlBYSz4OjCqYsX1X0SudubWHrxbe7yKg+/jLKtrzRPja6l
X-Developer-Key: i=mohd.anwar@oss.qualcomm.com; a=ed25519;
 pk=7JNY72mz7r6hQstsamPYlUbLhQ5+W64pY4LgfSh9DJU=
X-Proofpoint-GUID: mWuzAxM3SmDqLjJn6hPfTL_clbKV175P
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzOSBTYWx0ZWRfX91BO1sUc7Qrj
 LWijLjRga9Vnifvu+LAPShoJhS5hkISEgm2ujVdi6vZGzyImuqMtcnsfkhCEA4DWs4W6RpyYkQT
 m+J7nvqkBu8V4g3vX1PtSanMdT9Zj5s=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzOSBTYWx0ZWRfX9JiSfA4DFjtu
 udSsb8+lJbZE5YAVJnE93XLpMGkxWBXlM/MZp2iPpZJsPoaM+gM6MyL1iEDP69GQ+s/NxtEZhV2
 ZedCNhvsQZxVWC9oAYB4EKHpxK4EwWwEGho+9tc6OoGUbBbG/BMyKYj5OyCkpefqFoE67oH7pAe
 OWaQQlS2J8Xy45RXozjFPfKw8Kr05BNFFnJl2FqXuluegafouy1ZDrE1/BqkCrB/fw7vYy9Dts9
 1BmdtWcYPw+faeFwTV/KZ8ML3K+0XVp+bUMSpFuC46IUuYczbNi/4C/pAb9rHDbL3ABD5J37QdE
 XlS8hik0K6TrEIeL7I+6NTqW3sEjgHch3/onJrP/uzVI1A49MNrjpgRGOBgMREEYU6FgrzElae7
 bKJB6gzmDOlcMiek85qxFxUvIgfOhTVOBTWpO1diBrtHArqaUZ/oStkIG9FvY62AKBAlfNM3ZBw
 2EOJ68Heh/6YFyttHjw==
X-Authority-Analysis: v=2.4 cv=GuHXaU1C c=1 sm=1 tr=0 ts=6b25035a cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=P-IC7800AAAA:8 a=EUspDBNiAAAA:8 a=Vjzh3eGJV6Wj_RHhdNYA:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22 a=d3PnA9EDa4IxuAV0gXij:22
X-Proofpoint-ORIG-GUID: mWuzAxM3SmDqLjJn6hPfTL_clbKV175P
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 phishscore=0 spamscore=0 bulkscore=0
 priorityscore=1501 clxscore=1015 lowpriorityscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180039

The return value is never checked by its sole caller and the speed
validation duplicates a check higher up the call stack.  Convert to
void and remove the dead code.

Reviewed-by: Maxime Chevallier <maxime.chevallier@bootlin.com>
Acked-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Signed-off-by: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
---
 drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c | 10 +---------
 1 file changed, 1 insertion(+), 9 deletions(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
index d24509a4b4d7..f2428f0467bb 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
@@ -411,9 +411,8 @@ static int ethqos_dll_configure(struct qcom_ethqos *ethqos)
 	return 0;
 }
 
-static int ethqos_rgmii_macro_init(struct qcom_ethqos *ethqos, int speed)
+static void ethqos_rgmii_macro_init(struct qcom_ethqos *ethqos, int speed)
 {
-	struct device *dev = &ethqos->pdev->dev;
 	unsigned int prg_rclk_dly, loopback;
 	unsigned int phase_shift;
 
@@ -424,11 +423,6 @@ static int ethqos_rgmii_macro_init(struct qcom_ethqos *ethqos, int speed)
 	/* Select RGMII, write 0 to interface select */
 	rgmii_clrmask(ethqos, RGMII_CONFIG_INTF_SEL, RGMII_IO_MACRO_CONFIG);
 
-	if (speed != SPEED_1000 && speed != SPEED_100 && speed != SPEED_10) {
-		dev_err(dev, "Invalid speed %d\n", speed);
-		return -EINVAL;
-	}
-
 	rgmii_setmask(ethqos, RGMII_CONFIG_DDR_MODE, RGMII_IO_MACRO_CONFIG);
 
 	if (speed == SPEED_1000) {
@@ -519,8 +513,6 @@ static int ethqos_rgmii_macro_init(struct qcom_ethqos *ethqos, int speed)
 
 	rgmii_updatel(ethqos, RGMII_CONFIG_LOOPBACK_EN, loopback,
 		      RGMII_IO_MACRO_CONFIG);
-
-	return 0;
 }
 
 static void ethqos_fix_mac_speed_rgmii(void *bsp_priv,

-- 
2.34.1

