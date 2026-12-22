Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797960141;
	b=Q0HEolh4yx+VdOnwV679+erPWja4r7MGLndtCVcVT0zZ/Gn6WV1koW46RwD7G7bjGVJB
	 PNcwsZdhk6wFELOawTWOBNm7Ly4BL7fcc6BSlSJxJjyu1zy6K71j1uUKdddPG6J/P5VNa
	 r8QFcQ0DOZScZoo2aU7/yosibMVxCYWNOGA+vZMcymblbqA/+lwRku2G5itKkyPAPRDl5
	 TlpmFuf5LNpy60ZhMa3Ohuqiuve/Epnyw6tZNcHMe5Qi04f+1hdwzuyYQlChdGIKYPs9m
	 V/cTp12yw8Jpncs6ZRtnoJ2e9C/J7MiQTEUD7moR7JErvV0eQUgkbppqpd1wD2ppDkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797960141;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=XOmwR8TJozphjtNlRsdmZJDxMfSKyA5OaEKgOZq+cws=;
	b=Xy8+V1EUWfTaAWS7JX4fBzcD/prraO59EsdNqgBVC8dka6K8CMrh7Lqd2FBxd8+/mV0x
	 GAG1IUzgzsXMEVTn4iuVM8Kakg8BWnTeCf4JL/M4ELtZyiPQEJpOQmw/5tV+P0vNNTfwm
	 haEDoqpeSEs4BtiqxYfaFs7gNd+u1Y04YzaLjUuA2pqoDjimVa9D0layOcBl+hi9AlihM
	 +I3RlNQgs+CHR8c8ajXfXKX6r2cqUsEbpmhF934UVUFPYmu0lxMNla4njKtoIRGczDx8Q
	 bCYAcdP4uiMfV0QUIO42eKlbaJ/PDATJrNEPg5Mvd9gcAoGKNtAlXvp3lkO5yVkG6cA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nGsVUlyC;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UPweF9HS;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 128B1606A33F
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 17:22:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 128B1606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nGsVUlyC;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UPweF9HS
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMH4EcV3852627
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 17:22:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	XOmwR8TJozphjtNlRsdmZJDxMfSKyA5OaEKgOZq+cws=; b=nGsVUlyCrZcn7ZO/
	TWdPSrl9v+yxKed7FRAY7tg9nFYj24ZraPv6koAAoQvzBgrd+2O6izg0M/qKGeuP
	RKpvvKgUX5zA8zZJlaIgEVQk2avgqrz4LZQ+6Lifx0yn3wX4pWm7IL4xCkzWsNPl
	X+9cxv7fHexAgyjcTIEB0Glc2bsEW8c9EbtSFPCLcUq4tXtkinaGRahYaUblUM8W
	UEUKR7xRNku5GiqqirddqLg/Mglx6d749kC5YhQUQVqOWNiWToIDEyuc4sW00ROX
	1Lut3chVWumO4DvgbvEdNsK0BSKx/EBspSyH3UlTwZG+D25ZiLBDsYKIXIas/Zof
	k3f8wg==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqujb0g3n-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 17:22:19 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b4092b645aso950738a91.2
        for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 09:22:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797960139; x=1798564939; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XOmwR8TJozphjtNlRsdmZJDxMfSKyA5OaEKgOZq+cws=;
        b=UPweF9HS5vy/jUXz17Y3fK1+BO4jFLrdiBsLS9VDQHiM4OZtMHBmRZaMPm49JaaRqE
         J5AJCvq1SGDoNcDbPRWkq3zFIYOfM1PPzkhZbZqbQquTNd2zpLwcAbpQKGP8nBr8aUr5
         fZ7yC+XoYSocEU2dPe4LD2Lv1IKzRFun9l/gLTHgVu3NCGfNBHHNMl2tB9CPrmNVk1po
         5JFbKuhc4PW9bXmgg/BIbR1XUUfIuvS4Ct7xb6GOnJXvb2C5oPtifJDbwyASw54w7pay
         dIh1xp4fMpNRBW5DZWXOIX471PUuEIVgE/teDNOqLd/n3cFwkLnbgLtxlYJcb1xRqyjN
         2l3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797960139; x=1798564939;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XOmwR8TJozphjtNlRsdmZJDxMfSKyA5OaEKgOZq+cws=;
        b=CAfgZ/6OQj4NS+Kfrd0cft5E3LQWG2GgDuEM27V6iZMia19NESJvCnUpGOQ+WBQHVE
         zHq7vNPyXmM5cugtOntQWgeYiOW3BzoIxhW7YoFbBQu/LM7Pvf2KsGVf95sZ3LlYn1QU
         qXmwV0zqxEN/leuMPAIBZmogvS6UUsL2rcZ7MOkKiJvOkrvZI6Htg5STiVhs8QN+Q0LL
         Vw3SU/Kqo8cBkKcxQ+31FrJ/upzQDwx+uVCvZhSWqUs74cUbvAfDqkH9hWQjIsibKxrb
         1+NuaJbvyMwXxSq0CHc4a/xAXfcHpkxfR3M2EOGxJjjyV4q5BS77/aKB9PEUTwHQA08Y
         awnw==
X-Forwarded-Encrypted: i=1; AL+hErH9a88f356aDElmTTrT/0ldsCUGuWjAUxYt1W8D2H42P3Qr1Y4A88p6ANRXtGSbIcX/lfI8j2kie25v@vger.kernel.org
X-Gm-Message-State: AB4q+uEyMuV1g6FomVaWpiLJcKVqXTlpiKJ5rSV8bTUNunevM83/tRTD
	eN95snMWk0a2SoJ7i6DtHqZonHUhEL/U78pjRXAYiqaEjGjDIUixKFU5GBOF5nljLWNuS6nhmvS
	SIYKeIfeZnFwaRF6shno+SgPxtmiyr0jLm1wCKedZPqscCDqYuuTgQgjh1BnjItGc
X-Gm-Gg: AZFdTZeaPw7TKIOP+O9aSqNEgxdrA/k8XAhTtJ8kf6Ed9PnPalAGJbda3msdw/JdMIB
	dCeuAKHniZTeCAFaDr6Rug7gQt5F1I8r49sGtzRX+/tw8e7vw3Z0HOC1/wQhBVmYwrKcfmyq7ld
	a/mrQ2f9k5DNYV3BjvCrh2vh1raixP72f5d0V1Dd2uju2oqAB9SmCCU+O0tpU1F2z5nQYE6s8+5
	A+FG9OXblXBVLJU9i4eDc7fp/qRxIgnGaDvNKgHYn1qyMY59iUXYECnmfYMLFijBPrRM3S/nA3+
	QKGyxheCBz50tbgv0tGgdlkR7G8/4njceSVc0yXH72fPz2WBZKNLx7AvtS6xdxlNuILaf2yCn2J
	YnK2wdt0h5//xT2oZQzfTVesOYim9xybLhO+NZrwlA65B2NsDm7HY+yGAYlX/oF/JmhpT63XOAb
	Dn6lUDwvklmhnTMw==
X-Received: by 2002:a17:90b:498d:b0:3bb:b709:bd91 with SMTP id 98e67ed59e1d1-3bbbaea045fmr2444344a91.3.1797960138970;
        Tue, 22 Dec 2026 09:22:18 -0800 (PST)
X-Received: by 2002:a17:90b:498d:b0:3bb:b709:bd91 with SMTP id 98e67ed59e1d1-3bbbaea045fmr2444320a91.3.1797960138453;
        Tue, 22 Dec 2026 09:22:18 -0800 (PST)
Received: from hu-mohdayaa-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6afbecfesm14187433a91.17.2026.12.22.09.22.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 09:22:18 -0800 (PST)
From: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
Date: Tue, 22 Dec 2026 22:49:56 +0530
Subject: [PATCH RFC net-next v2 10/11] net: stmmac: qcom-ethqos: Select
 SGMII loopback through match data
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
Message-Id: <20261222-qcom_xpcs_nord_emac-v2-10-8c0578d96f8a@oss.qualcomm.com>
References: <20261222-qcom_xpcs_nord_emac-v2-0-8c0578d96f8a@oss.qualcomm.com>
In-Reply-To: <20261222-qcom_xpcs_nord_emac-v2-0-8c0578d96f8a@oss.qualcomm.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Serge Semin <fancer.lancer@gmail.com>, Andrew Lunn <andrew@lunn.ch>,
        Heiner Kallweit <hkallweit1@gmail.com>,
        Russell King <linux@armlinux.org.uk>,
        Richard Cochran <richardcochran@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        Giuseppe Cavallaro <peppe.cavallaro@st.com>,
        Jose Abreu <joabreu@synopsys.com>,
        Maxime Chevallier <maxime.chevallier@bootlin.com>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>,
        Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>,
        Eric Dumazet <edumazet@kernel.org>, Heiko Stuebner <heiko@sntech.de>,
        Eric Dumazet <edumazet@kernel.org>
Cc: netdev@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-stm32@st-md-mailman.stormreply.com,
        linux-arm-kernel@lists.infradead.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>,
        Zhangfei Gao <zhangfei.gao@oss.qualcomm.com>,
        Jitendra Vegiraju <jitendra.vegiraju@broadcom.com>,
        linux-rockchip@lists.infradead.org,
        bcm-kernel-feedback-list@broadcom.com,
        Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797960026; l=3908;
 i=mohd.anwar@oss.qualcomm.com; s=20250907; h=from:subject:message-id;
 bh=Sa5wt6zOsHZLcLn3pql0V6klYYKJvHm2MJ5hI0xbjxM=;
 b=2ySRL3iYSJU98u8F5aGcSjM1jGvXBT1BovIC2X+tjQJkjiOVN8CLhHVMqTpjfLPyvRn9ZkjFV
 qmg37HakjtpCU3PTXCpkYkl2ImphSleOw6/4f9OJSTiKcxTjuxVYcrp
X-Developer-Key: i=mohd.anwar@oss.qualcomm.com; a=ed25519;
 pk=7JNY72mz7r6hQstsamPYlUbLhQ5+W64pY4LgfSh9DJU=
X-Proofpoint-GUID: bH4tSdZEo8yrtPmjw1NmSIEbLsBRi-vh
X-Proofpoint-ORIG-GUID: bH4tSdZEo8yrtPmjw1NmSIEbLsBRi-vh
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDA1MyBTYWx0ZWRfX9LAjymlWmlzi
 BSH2zEJdbYhNznKEU1FqAVoA7kLUdAl6YGzODRsNw/PSby3ljwoh56kkXUqrS7fZ9GaaeeXLmYb
 b6rh9Z5k4wccJ+2sYHPRKtmPBBRLHs0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDA1MyBTYWx0ZWRfX+UJJhMjSFhtv
 kmY6rZsXLL3m3XhIQ9/G7/f3/7JjZhoqNlJa5Bx2eve6pxF+vCA8Zpzas1+doFp1YAoYtW56oSX
 zEbQ6FsWsZ6jMusnMrVc+x1N3s+gBn6EhFu1DAcjkv4INzLTREmCK4ziuoa05nW8vXkmXCX0Evt
 5L5+warJmPrYFxOWhnLSAqDGMi7DfbI8Cc22YnDq48UsyllpJdHWxdVsPpSbWXDLrk9ceAEUBA7
 cmRoksEy2Ts3A/dTq+m/1AEG+E2lUe+zuiNK8E5Idx1JiuNxs/fgDDuvyGwSYjJ+VC3NKptSSMu
 1586vMLv8+P8szOGOpchDlNIU/DnNxiqYo9bmWUfd8oQaq/hx/Uk//s35CUiLeqygr+jWaU+4f5
 psjISESGZbcaxvavDjIvTRw6GGEHJmoO++I34xXGUAwxuczZ8ilxCcRJTTNm9x2zUchH7eH7lZ3
 qM8EbBhf3w6LrDmxW2Q==
X-Authority-Analysis: v=2.4 cv=KKrPn1Fo c=1 sm=1 tr=0 ts=6b2ab1cc cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=VGhPvRUtp_pjF-3u1b4A:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_05,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 clxscore=1015 malwarescore=0 suspectscore=0
 impostorscore=0 adultscore=0 spamscore=0 lowpriorityscore=0 phishscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612220053

Replace needs_sgmii_loopback with a match-data callback. Point the two
existing v4 users at the current SGMII implementation, preserving the
same SGMII and 2500BASE-X filtering and call order.

This lets integrations select a different wrapper register while keeping
the clock and reset paths free of compatible checks.

Signed-off-by: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
---
 .../ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c    | 22 ++++++++++++----------
 1 file changed, 12 insertions(+), 10 deletions(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
index a5f0be3dbfd1..8ae1fe3beffd 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
@@ -99,7 +99,7 @@ struct ethqos_emac_driver_data {
 	u8 dma_addr_width;
 	const char *link_clk_name;
 	struct dwmac4_addrs dwmac4_addrs;
-	bool needs_sgmii_loopback;
+	void (*set_sgmii_loopback)(struct qcom_ethqos *ethqos, bool enable);
 	/* Fixed PTP reference clock rate, used on SCMI platforms where
 	 * firmware does not implement the clock protocol allowing linux to
 	 * query it.
@@ -197,9 +197,8 @@ static int ethqos_set_clk_tx_rate(void *bsp_priv, struct clk *clk_tx_i,
 static void
 qcom_ethqos_set_sgmii_loopback(struct qcom_ethqos *ethqos, bool enable)
 {
-	if (!ethqos->data->needs_sgmii_loopback ||
-	    (ethqos->phy_mode != PHY_INTERFACE_MODE_2500BASEX &&
-	     ethqos->phy_mode != PHY_INTERFACE_MODE_SGMII))
+	if (ethqos->phy_mode != PHY_INTERFACE_MODE_2500BASEX &&
+	    ethqos->phy_mode != PHY_INTERFACE_MODE_SGMII)
 		return;
 
 	rgmii_updatel(ethqos,
@@ -300,7 +299,7 @@ static const struct ethqos_emac_driver_data emac_v4_0_0_data = {
 	.rgmii_config_loopback_en = false,
 	.has_emac_ge_3 = true,
 	.link_clk_name = "phyaux",
-	.needs_sgmii_loopback = true,
+	.set_sgmii_loopback = qcom_ethqos_set_sgmii_loopback,
 	.dma_addr_width = 36,
 	.dwmac4_addrs = {
 		.dma_chan = 0x00008100,
@@ -323,9 +322,9 @@ static const struct ethqos_emac_driver_data emac_v4_0_0_data = {
 
 static const struct ethqos_emac_driver_data emac_v4_0_0_scmi_data = {
 	.has_emac_ge_3 = true,
-	.needs_sgmii_loopback = true,
 	.dma_addr_width = 36,
 	.ptp_clk_rate = 230400000,
+	.set_sgmii_loopback = qcom_ethqos_set_sgmii_loopback,
 	.dwmac4_addrs = {
 		.dma_chan = 0x00008100,
 		.dma_chan_offset = 0x1000,
@@ -677,11 +676,12 @@ static int ethqos_mac_finish_serdes(struct net_device *ndev, void *priv,
 	struct qcom_ethqos *ethqos = priv;
 	int ret = 0;
 
-	qcom_ethqos_set_sgmii_loopback(ethqos, false);
+	if (ethqos->data->set_sgmii_loopback)
+		ethqos->data->set_sgmii_loopback(ethqos, false);
 
 	/* The interface mode is only known once phylink has resolved it and
 	 * may change at runtime, so keep it in sync for later
-	 * serdes_powerup() and qcom_ethqos_set_sgmii_loopback() calls.
+	 * serdes_powerup() and set_sgmii_loopback() calls.
 	 */
 	ethqos->phy_mode = interface;
 
@@ -710,7 +710,8 @@ static int ethqos_clks_config(void *priv, bool enabled)
 		 * cycled. The actual configuration will be adjusted once
 		 * ethqos' fix_mac_speed() method is invoked.
 		 */
-		qcom_ethqos_set_sgmii_loopback(ethqos, true);
+		if (ethqos->data->set_sgmii_loopback)
+			ethqos->data->set_sgmii_loopback(ethqos, true);
 		ethqos_set_func_clk_en(ethqos);
 	} else {
 		clk_disable_unprepare(ethqos->link_clk);
@@ -769,7 +770,8 @@ static int ethqos_hlos_setup(struct qcom_ethqos *ethqos,
 		return ret;
 
 	ethqos_set_clk_tx_rate(ethqos, NULL, plat_dat->phy_interface, SPEED_1000);
-	qcom_ethqos_set_sgmii_loopback(ethqos, true);
+	if (ethqos->data->set_sgmii_loopback)
+		ethqos->data->set_sgmii_loopback(ethqos, true);
 	ethqos_set_func_clk_en(ethqos);
 
 	switch (ethqos->phy_mode) {

-- 
2.34.1

