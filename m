Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797260074;
	b=fljD0FKbXraoStIAgH7pw0p5IrWLaXzwdRY4TQc3UDQQOWXzW3Sv3FG+WhLbtkNbCnlu
	 9CcOlXsj03aqHnzFcZcAZGybsx5PUXAcM6ZiRNnZ0B5+0whp4EQQ8GqmgmRFaL4wiIN8e
	 BtiXVMvtvI0e4nypwvoW33WAIPHFH5GHjEYpDreelC3KbiXSYS14SYeR1Olr43NSuy9cw
	 dtwMybeHoGlaxtKVdk4+PzXx0I52oh4SOiCpWIcHzkPN7Jx1ihmihTheDbUQ38D6DNLGl
	 Vi13s/+hCEvus76YHnC0JZijHSlX4Onq8HjvD1kX0AshR3xuFJoAjS3HbCinHDqLLKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797260074;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=m1BkIwGHzv3Gxbo9abq2H8DkyW4TO+zneGrM6p26LP4=;
	b=gwVHaHLFwebSX/n7ah7rUiuV62Gtb4kjkJf+ch4vqWQlAfNZ37e07htVJf/9cNb7vXHV
	 /JY7UKCe8QVn8Q56ND2SrgsTq4kKKiqS1zQ63CR7Tu5gtm4xgGfG7/H93QHvufX52VAn0
	 WZzXYP1+z3FxsrUuunB04ePzbHydpRpgf4QF+ekBcwrTQ3WH54w8lfTNF87oBE1yFCyGW
	 ETLA2QbpqRQc5mCPJWhJSP8JFzTXLbzDTU2EueWkvl6EdUjNT90syntbM493K13SG1T6J
	 hY4g7S2GF3ZAbR7+UR8RIOFCyxkKfcrgLQqeo8lbEtSSJGpLkldycj+d3TomG3NAVNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lSwlY0kl;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=T3EZj41o;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF601606A685
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 14:54:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF601606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lSwlY0kl;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=T3EZj41o
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEDk8kN1132491
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 14:54:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	m1BkIwGHzv3Gxbo9abq2H8DkyW4TO+zneGrM6p26LP4=; b=lSwlY0klYZ8HjMxR
	OxjTQaGZa1VVJ+8ZWMKRzY6nLgibERAES0necZEDu4x8LzegbLzZuXH6qcZUfPbM
	xGloBlpGGnubtozwalsU++u6bg0+rmU4zciROLcp8P4ItuOnguZX9Mci3VA9714B
	oyoIP6k7GLHHyB9EpafgKEftJHYgR3QtRDM08F/sf78TkMieqrV3A7fGtRKRM+Gv
	8+lV6GwdBIbKQ2/9cPNKYJjhWCRVHxU2sEd5A8OUzts0AfD+R7qO0UWLXctVJ6ZK
	KnyTYW0aGX5CfFIoAEuf+PYsA/oBw67yRQ+R0IrTH+D1p3s+neRTMbHiBbGESOoB
	tlt+Ug==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjcxphc5h-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 14:54:32 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b4139b7abcso2748248a91.3
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 06:54:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797260072; x=1797864872; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=m1BkIwGHzv3Gxbo9abq2H8DkyW4TO+zneGrM6p26LP4=;
        b=T3EZj41oqEWsqkz2T6TcSR4hGTibcO9MgnoVteaZkdIMiuJxV9jnELXFxnk7hMB0V6
         emICPN+NWSXGTacy6Kv1yZMicZ5TrBGJ9M9pbX/v2Y56VOFOuKln8wSqNvbPeGFLGxFI
         TOOZz/0OkTQfPGBgLlwubwWFL96WKEAWd0pID9KYdkhemLhs1Uj22duYGAzA8WyrnhMX
         5zQkrtLb3TNPkThysasOtMWta7nN8u8OCsrS4hWFgTZ6OleQcRYBQug0CB4gBXJr/271
         nXYE9go4GeeAnHBR9sx+MXrPjYZM5TMA8rQjXGvEMunK88vbYjRGTRE5Kjwhk68S3cXP
         5AWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797260072; x=1797864872;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=m1BkIwGHzv3Gxbo9abq2H8DkyW4TO+zneGrM6p26LP4=;
        b=vnrU3/VB7iM9mpYf9QFFwjs2mG2ap3OLE3tnECZJzQWUuk0+r/YGo9KywYQsgDbbn1
         4P9nXHxTRgqcIrM3EN7zW6+Bcup/78ytCSFuOeh44UZb0QV0Q8ewY2kjFB33EF/Kzo4x
         yu8zfcGQAoSgA8MqlhHb/f6o1BbHgonLJLyct0FIto3TKuy7ZkF6eNr19LiYDoV0zGUG
         iQZQHxWZGs8Rn15VWm9lL19EE0a5TZsgj9pgYOJvz+3MraKZVWsY+rOM7dqpE85rUZJF
         z2fSA0jtXnvpKCbUKN+g1i1YDLg0DLtDuDSmqe6JqenGNUEMCRJnCnDb3PMeUEzcl4Tn
         OtUQ==
X-Forwarded-Encrypted: i=1; AL+hErGQq3l9nS2u9KXYYJSbRFRSqUWH4O72GParswHswGEY7wHWZJbbjkrRCW0N1LmFOMyCN2fFIyUtdsMX@vger.kernel.org
X-Gm-Message-State: AB4q+uHTh2vDEPFq+h4mAjbyPAVid1Teu6ZkfrJRWSCefuOjUphoI3KX
	hY9KCF8/dXJS3Wxv0SILwfn3y1/kb3kXbUK/aboqIlJ6okEUdy7wYChCZRNEquTecffxLSxHfkE
	aFqs/SvYPf/nhrr18/YPV3gcWv/IGkM6AwPpRv0kuMCdsnHl2npbNzbvsMGb5JvSL
X-Gm-Gg: AZFdTZehZocREBoI+JsnsYokjB0it95FLRt+Co1cqQ2l99/nTNsdq6Hp1U+4uZMa7Lb
	708AmTPNYtSwfyhnx7WrFIvN/xzpwupyYA+UzSkYF8/3Ev/8maO6urQriP17HPMBnHYe9bPczJT
	pzwZgysx2Fv/ALq+7qzzmH3arSRmqGsjDeWTVRVAeuNju6/u28qiRJJ7dkIgb6C4wVsY50jpJc6
	eNUGyWXlmfZl7E1RxhTbS/mKmEcM81PM2SRf4Uz75kren/U7WJVUGPrlrJLg1V6u6bPQjcJKX0V
	M47EXMDTX+RTKME/G0yuAGR5sVWhYJxRcLJo1CyKWpXHc7dnL7xJV2lXsWazRq9Gohg8yWJ4nbg
	J7GRwG4NwAnPkeiWyAUKxe/CZ/mi9K0ldHB2LrMz9pdM29axCqVZjmriLSceZZsJ82tb0harfWW
	JF3HI=
X-Received: by 2002:a17:90b:1fd0:b0:3b4:22d:e078 with SMTP id 98e67ed59e1d1-3b8e0426514mr5905820a91.1.1797260071533;
        Mon, 14 Dec 2026 06:54:31 -0800 (PST)
X-Received: by 2002:a17:90b:1fd0:b0:3b4:22d:e078 with SMTP id 98e67ed59e1d1-3b8e0426514mr5905766a91.1.1797260070870;
        Mon, 14 Dec 2026 06:54:30 -0800 (PST)
Received: from hu-mohdayaa-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b92b57f84bsm320236a91.11.2026.12.14.06.54.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:54:30 -0800 (PST)
From: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 20:23:15 +0530
Subject: [PATCH net-next v5 08/10] net: stmmac: qcom-ethqos: add
 per-platform NOC clock voting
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
Message-Id: <20261214-shikra_ethernet-v5-8-ea0221089a80@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797259997; l=6787;
 i=mohd.anwar@oss.qualcomm.com; s=20250907; h=from:subject:message-id;
 bh=TUHGnUQdiFCPP5I1K2tg78X+5dL4GL9Un8k8gwfPLzI=;
 b=mspS4HJGP1THdiPxUvTGkBCaGq4Vc05F5auYLREHpyOPng1c6oO6yl6onYyzvAvayaTo2VkLq
 TLSG7APwJssC79J4PkUMahWrOKARW2lZH+0A6ojyHac4onqF26/1h72
X-Developer-Key: i=mohd.anwar@oss.qualcomm.com; a=ed25519;
 pk=7JNY72mz7r6hQstsamPYlUbLhQ5+W64pY4LgfSh9DJU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1OSBTYWx0ZWRfX58AL4nL1Og/A
 YS0QnWcdoyJOsUfratN7VEuLZ9cwma0UaJNIrlue0F7eJ4/cdnzf6Yi9oKkuWkzJbDmN/SqzE7N
 5Sp0G9JL4fD9UjzVs1fcbcMlcU4ndSmyd/ka+1X9kC+w1v4iV9WWwyeqPhESfFCPSjKdjNWQauu
 Loslvxy/UXBnh0hk8n+4dJmFQcizbbkTYNeTAUIEmAskwqIq7Zp2Adir9Wxy5Ctpz6gmIbJJhjz
 8jWn3SYYA7Ow+0+jdT6cCcHs5uNLij9vQpmJ6j2/2SkO4WNAqgR323D9VCY25bG16x6Hs3AaKZp
 w5413EB51V+MS++MELvd1Tbvq3lmr82HineaW6a3q/CZIQV/DuFHVPOdiyE0PpLrFFQMLxz9g/s
 e7vxeEsa+Q7on/GljYSPkqmh9Fq6/J45VFjbHN9QFqcRW1v2vvEe6q9hfOGAxMDCr393k9vskP1
 7Vrrl4iaUDnoF0j7BpA==
X-Authority-Analysis: v=2.4 cv=Iv2L47/g c=1 sm=1 tr=0 ts=6b200328 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=k8d0eEfT8buLz8A-5AEA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-ORIG-GUID: AY4k1tkTC27I4vya4y0cbqvL_fPoxqlO
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1OSBTYWx0ZWRfX3veP/WHkPsVy
 RkWOObVweduKfwPP/O5khtn1dr5IBFCtRYUu7P0MzFz8BMr6lQlQaCYpbb2htEXDRvkF1CQEfgf
 uYotLVq2okPWt9NBBN/4AZQSTEGXlSE=
X-Proofpoint-GUID: AY4k1tkTC27I4vya4y0cbqvL_fPoxqlO
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 lowpriorityscore=0 priorityscore=1501 bulkscore=0 phishscore=0
 suspectscore=0 impostorscore=0 adultscore=0 spamscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140059

Some SoCs gate the EMAC DMA path behind dedicated AXI clocks. Add
per-platform clock-name lists and configure them as a single
multi-clock OPP. The OPP core programs every clock rate and propagates
the required power state.

Select PM_OPP because DWMAC_QCOM_ETHQOS calls PM OPP APIs for
compatibles that describe AXI OPP clocks.

No functional change for existing compatibles. This will help us when
we add support for Shikra.

Reviewed-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Signed-off-by: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
---
v5: pass the requested frequency to qcom_ethqos_set_opp() and pass
ULONG_MAX at the caller.
---
 drivers/net/ethernet/stmicro/stmmac/Kconfig        |   1 +
 .../ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c    | 104 +++++++++++++++++++++
 2 files changed, 105 insertions(+)

diff --git a/drivers/net/ethernet/stmicro/stmmac/Kconfig b/drivers/net/ethernet/stmicro/stmmac/Kconfig
index c6559e749c0c..15639666e837 100644
--- a/drivers/net/ethernet/stmicro/stmmac/Kconfig
+++ b/drivers/net/ethernet/stmicro/stmmac/Kconfig
@@ -146,6 +146,7 @@ config DWMAC_QCOM_ETHQOS
 	tristate "Qualcomm ETHQOS support"
 	default ARCH_QCOM
 	depends on OF && (ARCH_QCOM || COMPILE_TEST)
+	select PM_OPP
 	help
 	  Support for the Qualcomm ETHQOS core.
 
diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
index 0d626247c61f..1da727fb8c59 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
@@ -6,6 +6,7 @@
 #include <linux/of_net.h>
 #include <linux/platform_device.h>
 #include <linux/pm_domain.h>
+#include <linux/pm_opp.h>
 #include <linux/phy.h>
 #include <linux/phy/phy.h>
 
@@ -102,6 +103,8 @@ struct ethqos_emac_driver_data {
 	const char *link_clk_name;
 	const struct dwmac4_addrs *dwmac4_addrs;
 	bool needs_sgmii_loopback;
+	const char * const *noc_clk_names;
+	unsigned int num_noc_clks;
 	/* Fixed PTP reference clock rate, used on SCMI platforms where
 	 * firmware does not implement the clock protocol allowing linux to
 	 * query it.
@@ -119,6 +122,8 @@ struct qcom_ethqos {
 	phy_interface_t phy_mode;
 	struct dev_pm_domain_list *pds;
 	const struct ethqos_emac_driver_data *data;
+	struct clk_bulk_data *noc_clks;
+	unsigned int num_noc_clks;
 };
 
 static u32 rgmii_readl(struct qcom_ethqos *ethqos, unsigned int offset)
@@ -726,18 +731,62 @@ static int ethqos_mac_finish_serdes(struct net_device *ndev, void *priv,
 	return ret;
 }
 
+static int qcom_ethqos_set_opp(struct qcom_ethqos *ethqos,
+			       unsigned long requested_freq)
+{
+	struct device *dev = &ethqos->pdev->dev;
+	unsigned long freq = requested_freq;
+	struct dev_pm_opp *opp;
+	int ret;
+
+	opp = dev_pm_opp_find_freq_floor_indexed(dev, &freq, 0);
+	if (IS_ERR(opp)) {
+		ret = PTR_ERR(opp);
+		dev_err(dev, "Failed to find AXI NOC OPP: %d\n", ret);
+		return ret;
+	}
+
+	ret = dev_pm_opp_set_opp(dev, opp);
+	dev_pm_opp_put(opp);
+
+	return ret;
+}
+
 static int ethqos_clks_config(void *priv, bool enabled)
 {
 	struct qcom_ethqos *ethqos = priv;
 	int ret = 0;
 
 	if (enabled) {
+		if (ethqos->num_noc_clks) {
+			ret = qcom_ethqos_set_opp(ethqos, ULONG_MAX);
+			if (ret) {
+				dev_err(&ethqos->pdev->dev,
+					"NOC OPP set failed: %d\n", ret);
+				return ret;
+			}
+		}
+
 		ret = clk_prepare_enable(ethqos->link_clk);
 		if (ret) {
 			dev_err(&ethqos->pdev->dev, "link_clk enable failed\n");
+			if (ethqos->num_noc_clks)
+				dev_pm_opp_set_rate(&ethqos->pdev->dev, 0);
 			return ret;
 		}
 
+		if (ethqos->num_noc_clks) {
+			ret = clk_bulk_prepare_enable(ethqos->num_noc_clks,
+						      ethqos->noc_clks);
+			if (ret) {
+				dev_err(&ethqos->pdev->dev,
+					"NOC clocks enable failed: %d\n", ret);
+				clk_disable_unprepare(ethqos->link_clk);
+				dev_pm_opp_set_rate(&ethqos->pdev->dev, 0);
+				return ret;
+			}
+		}
+
 		/* Enable functional clock to prevent DMA reset to timeout due
 		 * to lacking PHY clock after the hardware block has been power
 		 * cycled. The actual configuration will be adjusted once
@@ -746,7 +795,12 @@ static int ethqos_clks_config(void *priv, bool enabled)
 		qcom_ethqos_set_sgmii_loopback(ethqos, true);
 		ethqos_set_func_clk_en(ethqos);
 	} else {
+		if (ethqos->num_noc_clks)
+			clk_bulk_disable_unprepare(ethqos->num_noc_clks,
+						   ethqos->noc_clks);
 		clk_disable_unprepare(ethqos->link_clk);
+		if (ethqos->num_noc_clks)
+			dev_pm_opp_set_rate(&ethqos->pdev->dev, 0);
 	}
 
 	return ret;
@@ -774,6 +828,52 @@ static void ethqos_ptp_clk_freq_config(struct stmmac_priv *priv)
 	netdev_dbg(priv->dev, "PTP rate %lu\n", plat_dat->clk_ptp_rate);
 }
 
+static void qcom_ethqos_noc_opp_cleanup(void *dev)
+{
+	dev_pm_opp_set_rate(dev, 0);
+}
+
+/* Some SoCs gate NOC access behind dedicated clocks. Acquire them here
+ * and set up an OPP table to vote for the required rate and power.
+ */
+static int qcom_ethqos_init_noc_clks(struct qcom_ethqos *ethqos,
+				     const struct ethqos_emac_driver_data *data)
+{
+	struct dev_pm_opp_config config = {
+		.clk_names = data->noc_clk_names,
+		.config_clks = dev_pm_opp_config_clks_simple,
+	};
+	struct device *dev = &ethqos->pdev->dev;
+	unsigned int i;
+	int ret;
+
+	if (!data->num_noc_clks)
+		return 0;
+
+	ethqos->noc_clks = devm_kcalloc(dev, data->num_noc_clks,
+					sizeof(*ethqos->noc_clks), GFP_KERNEL);
+	if (!ethqos->noc_clks)
+		return -ENOMEM;
+
+	for (i = 0; i < data->num_noc_clks; i++)
+		ethqos->noc_clks[i].id = data->noc_clk_names[i];
+	ethqos->num_noc_clks = data->num_noc_clks;
+
+	ret = devm_clk_bulk_get(dev, ethqos->num_noc_clks, ethqos->noc_clks);
+	if (ret)
+		return dev_err_probe(dev, ret, "Failed to get NOC clocks\n");
+
+	ret = devm_pm_opp_set_config(dev, &config);
+	if (ret)
+		return dev_err_probe(dev, ret, "Failed to configure OPP clocks\n");
+
+	ret = devm_pm_opp_of_add_table(dev);
+	if (ret)
+		return dev_err_probe(dev, ret, "Failed to add OPP table\n");
+
+	return devm_add_action_or_reset(dev, qcom_ethqos_noc_opp_cleanup, dev);
+}
+
 static int ethqos_hlos_setup(struct qcom_ethqos *ethqos,
 			     struct plat_stmmacenet_data *plat_dat)
 {
@@ -781,6 +881,10 @@ static int ethqos_hlos_setup(struct qcom_ethqos *ethqos,
 	struct device *dev = &pdev->dev;
 	int ret;
 
+	ret = qcom_ethqos_init_noc_clks(ethqos, ethqos->data);
+	if (ret)
+		return ret;
+
 	ethqos->rgmii_base = devm_platform_ioremap_resource_byname(pdev, "rgmii");
 	if (IS_ERR(ethqos->rgmii_base))
 		return dev_err_probe(dev, PTR_ERR(ethqos->rgmii_base),

-- 
2.34.1

