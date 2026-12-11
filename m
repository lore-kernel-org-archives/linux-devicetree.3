Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.204.34.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796986809;
	b=DuAN3ikDPKYTFnTyP4+PRiXDVMw0fYZkUI0OkRfoEIYoQUQjeAPWXZ2M2G2YQkus0QbC
	 y7C7e40zb8qoZmwMquWlk0q1mlj+lYqqQHJa6fREsJDvLDJpsiRtjtMYFJrVfXq8VqsGr
	 M3Zh5wQhtLWttgQTqxV40ET2rlVvdjQfWwGhH7g9sbRCds2OzDsfLi4NEjskecVnBX0HK
	 PW1aJZ5WaYjNUc8H20HO2CH+ArUNOsWte6xbL7L1TmdR6f5Erlc68s01U/i0jtVs4ddG3
	 Jwqp1Vi22hiCFPwLrFOSpUCufJnb7pV8gqPaIXkvdYVbnOtFL1fQeAmXVzMiW/bxcEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796986809;
	h=DMARC-Filter:X-QQ-mid:X-QQ-Originating-IP:Received:X-QQ-SSF:
	 X-QQ-GoodBg:X-BIZMAIL-ID:EX-QQ-RecipientCnt:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:X-QQ-XMRINFO:
	 X-QQ-RECHKSPAM;
	bh=88ZxHRvwIhx2ClSbqSZUeqCIu6DcfoyQUxwA3IOrmCA=;
	b=ODivvrid7sDW7CrL0TYCHfvRJ8s7MgTvoBU8lB7zUDsFUFR19yKmn0wbrTw+gnoVBk6x
	 a/LkTm+Ph/Ye2D4rK2JB6QWuq1q8Da8KvRLVCUJU4PZnJfqACHsdEuTpScSqCpLhMApdB
	 v3y4vNcwvAotAqjLlgiRJCGnhDKEBQ81yDnPObknH3bIaJ3AQqZ0JyMOzzjvsWGyKMHQ1
	 eHHKDUFHEbGjvEGPPAn+maEVrbHsCKTr4RcOeE1HF1J2Nl7qbu2B0HFwwEmtZAZHjYLCo
	 dMXEjJWZIFtrGKedsn9sKv9B2lJqPpx3fOAQkiUlyv/RiCeqW24Ky92yXITT2salIYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=radxa.com;
	spf=pass smtp.mailfrom=radxa.com;
	arc=none smtp.remote-ip=54.204.34.130
Received: from smtpbguseast2.qq.com (smtpbguseast2.qq.com [54.204.34.130])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D25C7606A32E;
	Fri, 11 Dec 2026 11:00:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D25C7606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=radxa.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=radxa.com
X-QQ-mid: zesmtpip2t1796986773ta6d75ba9
X-QQ-Originating-IP: 0x/fvYa94jkgQsM8L7mj8fjK3RxHdhCs3ll8JOrc9yw=
Received: from [192.168.30.32] ( [localhost])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Fri, 11 Dec 2026 18:59:31 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 14762926744825246755
EX-QQ-RecipientCnt: 15
From: Xilin Wu <sophon@radxa.com>
Date: Fri, 11 Dec 2026 18:59:18 +0800
Subject: [PATCH 2/3] phy: qcom: qmp-combo: Add Milos support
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
Message-Id: <20261211-milos-combo-phy-v1-2-a3676a0fb109@radxa.com>
References: <20261211-milos-combo-phy-v1-0-a3676a0fb109@radxa.com>
In-Reply-To: <20261211-milos-combo-phy-v1-0-a3676a0fb109@radxa.com>
To: Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org, 
 devicetree@vger.kernel.org, Luca Weiss <luca.weiss@fairphone.com>, 
 dragon@radxa.com, Xilin Wu <sophon@radxa.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=3448; i=sophon@radxa.com;
 h=from:subject:message-id; bh=xExQIOPRZUM/dGFcrzcsB5uHwBRbJGqkPFsz7D9lxgI=;
 b=owGbwMvMwCVmdFg0fe08Iz/G02pJDNnS13uffMp5vfvW9dCzFe4yEl7q1hUb5L63nKhx42her
 jD3jrNuRykLgxgXg6yYIotCPMNc9srca0/FSvVg5rAygQxh4OIUgJucwMgwMdeu5qh307v/c9f5
 X5ooHxJyfVXs/51frvcdvSDn/etHGiPDfIOPhVFas9+9igqse/yh1PzR4zv+j9fdnPD1TsravXy
 buAA=
X-Developer-Key: i=sophon@radxa.com; a=openpgp;
 fpr=205F009D07796DD6E516752E32C31567AD9E324E
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpip:radxa.com:qybglogicsvrsz:qybglogicsvrsz3b-0
X-QQ-XMAILINFO: N8nNIaELF1sd7nlp8SH2pUyXdDTaFxvmjuylGgPzq1vuYgohvY5+Gk5C
	Ur9VJ8kE/qUkfRbH72pZuY+Vhp57v7aG4adm+UYBxmSA2+ei30xK02Sn4+eEiC7Duj7iv4G
	LaFY2XxAnqgHmmJAYlHp0AaskiVYKyNwlES6PsudhYtWNN1pNrCpyf0qFHmfc0DHNIwB4mn
	x8pZe8chRqykhVsv86lOMnLQkHaoMcQ5FAwF9sUWG3RlNwMpaMALiTnS/lMnwHqxIrKa3Yy
	hW4wevzv1aG7Sa6JaJFvrTWpkVpuekE69KV4wpbT8eLEpFl6PODnbGLeXGrsLQma0OPuRBh
	k6iOOlp9mQoc0TmTLuQwPC4dlgC0fCnVGcsoE6rfAffcGtOFLaVthOLNIyDaR20s5zhVAWI
	sDc9sRnyHMBQaXxj2J/8fYnW3h1n89bToBF70+MwC0h6XqfshstaH1ZgGrOLpx4Jlb6BS/O
	6tAE3O3xhaTzztAWOehR2W7PcZwNpTgPYL8bxwyHnb1ZQ02/3uJmRoRCTf2dBpSAkgjXhFN
	w86k7rFmUPvvgv5T5iNBiGvGGQpjebSnIsZQNrNDDcDfUw+lzJwFAwh4T8w8gp4ErAnHBRa
	+u7nlgu5G1kcsfIo1F2/FI4KwMD5LrEGtZd+aRjs8F4ytDfMu1usZ3JEji+Dg72HHq03PHq
	GSQPmF3AytYUwSayu6CQX4Ceipuc0mA+tR0nFs/pzftjVEqr/hnDUxej6mqBj/LWKiSaal9
	lZK6ELhdrHjvzmDect8RxVUmbKIqr2w3hX5cN2c86HORybQvarvgAkzxdtgFWZ80+Yu0BC1
	TMAH8Q67GsbFZGJuXWagYPBPSN9UcOSHguEn19yAA9Ayj+Z3CYWD5Mh+l68eB2c8oI6AZ1v
	YFBfyn90jeFvSZwH0hVWe3qvq1YqLm67bCNobYaGTwPa0qI3ArvuJavgBUPETmKAaVNuOb4
	r+uEm74V0y5CocKMEefwwE0cd3kc/EKsNDEZ392iaR0Rq2Li6s558of/f5NRTuDMUoONnat
	lQ+i63KjXExKHVrRgWfsB5Unrz/F3JtHoM4Pl9LsFU750e+tAA6CWTy5f2dakNKVIwVbbHW
	g==
X-QQ-XMRINFO: MSVp+SPm3vtSI1QTLgDHQqIV1w2oNKDqfg==
X-QQ-RECHKSPAM: 0

Qualcomm Milos has a 4nm QMP USB3/DP combo PHY with a 19.2 MHz reference
clock, using the V6 register layout and resource offsets.

Its USB3 initialization sequence is a combination of existing tables:
the SAR2130P SerDes, the SM8475 RX and the SM8550 TX, PCS and PCS_USB
tables. This only differs from SM8475 in also programming
POWER_STATE_CONFIG1 from the SM8550 PCS_USB table, so add a separate
configuration for it.

The DisplayPort side uses the v6 v1 PLL tables together with the same
voltage swing and pre-emphasis settings as SM8550.

Signed-off-by: Xilin Wu <sophon@radxa.com>
---
 drivers/phy/qualcomm/phy-qcom-qmp-combo.c | 49 +++++++++++++++++++++++++++++++
 1 file changed, 49 insertions(+)

diff --git a/drivers/phy/qualcomm/phy-qcom-qmp-combo.c b/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
index cd3b30b99335..35ee44f91ab4 100644
--- a/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
+++ b/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
@@ -2778,6 +2778,51 @@ static const struct qmp_combo_offsets qmp_combo_usb43dp_offsets_v8 = {
 	.txb		= 0x5000,
 };
 
+static const struct qmp_phy_cfg milos_usb3dpphy_cfg = {
+	.offsets		= &qmp_combo_offsets_v6,
+
+	.serdes_tbl		= sar2130p_usb3_serdes_tbl,
+	.serdes_tbl_num		= ARRAY_SIZE(sar2130p_usb3_serdes_tbl),
+	.tx_tbl			= sm8550_usb3_tx_tbl,
+	.tx_tbl_num		= ARRAY_SIZE(sm8550_usb3_tx_tbl),
+	.rx_tbl			= sm8475_usb3_rx_tbl,
+	.rx_tbl_num		= ARRAY_SIZE(sm8475_usb3_rx_tbl),
+	.pcs_tbl		= sm8550_usb3_pcs_tbl,
+	.pcs_tbl_num		= ARRAY_SIZE(sm8550_usb3_pcs_tbl),
+	.pcs_usb_tbl		= sm8550_usb3_pcs_usb_tbl,
+	.pcs_usb_tbl_num	= ARRAY_SIZE(sm8550_usb3_pcs_usb_tbl),
+
+	.dp_serdes_tbl		= qmp_v6_dp_v1_serdes_tbl,
+	.dp_serdes_tbl_num	= ARRAY_SIZE(qmp_v6_dp_v1_serdes_tbl),
+	.dp_tx_tbl		= qmp_v6_dp_tx_tbl,
+	.dp_tx_tbl_num		= ARRAY_SIZE(qmp_v6_dp_tx_tbl),
+
+	.serdes_tbl_rbr		= qmp_v6_dp_v1_serdes_tbl_rbr,
+	.serdes_tbl_rbr_num	= ARRAY_SIZE(qmp_v6_dp_v1_serdes_tbl_rbr),
+	.serdes_tbl_hbr		= qmp_v6_dp_v1_serdes_tbl_hbr,
+	.serdes_tbl_hbr_num	= ARRAY_SIZE(qmp_v6_dp_v1_serdes_tbl_hbr),
+	.serdes_tbl_hbr2	= qmp_v6_dp_v1_serdes_tbl_hbr2,
+	.serdes_tbl_hbr2_num	= ARRAY_SIZE(qmp_v6_dp_v1_serdes_tbl_hbr2),
+	.serdes_tbl_hbr3	= qmp_v6_dp_v1_serdes_tbl_hbr3,
+	.serdes_tbl_hbr3_num	= ARRAY_SIZE(qmp_v6_dp_v1_serdes_tbl_hbr3),
+
+	.swing_hbr_rbr		= &qmp_dp_v5_voltage_swing_hbr_rbr,
+	.pre_emphasis_hbr_rbr	= &qmp_dp_v6_pre_emphasis_hbr_rbr,
+	.swing_hbr3_hbr2	= &qmp_dp_v5_voltage_swing_hbr3_hbr2,
+	.pre_emphasis_hbr3_hbr2 = &qmp_dp_v5_pre_emphasis_hbr3_hbr2,
+
+	.dp_aux_init		= qmp_v4_dp_aux_init,
+	.configure_dp_tx	= qmp_v4_configure_dp_tx,
+	.configure_dp_clocks	= qmp_v3_configure_dp_clocks,
+	.configure_dp_phy	= qmp_v4_configure_dp_phy,
+
+	.regs			= qmp_v6_usb3phy_regs_layout,
+	.reset_list		= msm8996_usb3phy_reset_l,
+	.num_resets		= ARRAY_SIZE(msm8996_usb3phy_reset_l),
+	.vreg_list		= qmp_phy_vreg_l,
+	.num_vregs		= ARRAY_SIZE(qmp_phy_vreg_l),
+};
+
 static const struct qmp_phy_cfg sar2130p_usb3dpphy_cfg = {
 	.offsets		= &qmp_combo_offsets_v6,
 
@@ -5681,6 +5726,10 @@ static const struct of_device_id qmp_combo_of_match_table[] = {
 		.compatible = "qcom,hawi-qmp-usb3-dp-phy",
 		.data = &hawi_usb3dpphy_cfg,
 	},
+	{
+		.compatible = "qcom,milos-qmp-usb3-dp-phy",
+		.data = &milos_usb3dpphy_cfg,
+	},
 	{
 		.compatible = "qcom,nord-qmp-usb3-dp-phy",
 		.data = &nord_usb3dpphy_cfg,

-- 
2.56.1

