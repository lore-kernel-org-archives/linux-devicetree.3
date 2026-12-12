Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797035362;
	b=zHFVn/H9Z6rtg+igTdzUbNioWT7wMi9k10+8VI92zpsDz+t8QxjC2rSgoVF6lQb1i63E
	 opTJOz5Qn0uEHIiVF67IOMQX2W91RuON7kahtwWJCsFaNSaPhi7YB2WMLb50q2xKS3Ydc
	 ACWZDJAegr/qSl3Qk8FD9GrWiNi5O/3OEJLyJlBKPvzON1jqu+CJXTXZ/AIvyQPsxaVya
	 eKQ4cSdfW+IzEtItlfZLmNMrC9bP3oqpoRMlGi+yYIn0Aj9GAVPr+rkTzBd+gtBo5jibD
	 HfMyswLyce5UyMWHb0Y8d96+Z1PNQzldB0EyYwv2nY2L/xUJxSwdRajmbg6BTnW8i6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797035362;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/gRlzfkD4x0UeK3rggqKkAF3cgz2AG8P1W9ND38WY6c=;
	b=C+wWeWWIbKRNkYNr130Z3q9WbZij3nxNMm7ElujdPEy/TqxB1lglMO7Es6cbFn1rd7bE
	 r2myWr+xsWGDy9AnbytQHVPb5Mr2Lf+Iprq+Fyp3xBkglZxzJMnEWbzxuYov6fWcX7X4D
	 9bqdQpz2cA6yQIk8sLRRNvzN5rjI4y/JG+kLUqNkS+swoyIlar+Slaqnrp7TfLI1vQanG
	 tp3tb45nbMcL76eOcoyxGqh47Q2NS7kbDSnzTBPNTOAp4V8IlW/ueLxlT8xeQdRPkBoF+
	 1lJA8GWssuY+3Fm/XxOCCpZbnFojMlueVaYD+H3jXO/JWbg2zWUgHn9Ibrr9UWLGPSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=jclark.com;
	spf=pass smtp.mailfrom=jclark.com;
	dkim=pass header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=nko6zzvF;
	arc=none smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81A75606A31D
	for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 00:29:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81A75606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=jclark.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jclark.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=nko6zzvF
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f49818eabfso4567495ad.0
        for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 16:29:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=jclark-com.20260707.gappssmtp.com; s=20260707; t=1797035362; x=1797640162; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/gRlzfkD4x0UeK3rggqKkAF3cgz2AG8P1W9ND38WY6c=;
        b=nko6zzvFE4qTe//Ke24X9tBR71LIfUfk95oIaXBx1TOEAi5ankoUl2T8cDJsg+AXFU
         2iTjO0fJnYKZU2PdLg0fNofTDlD5kbDYYJbOVdc1vDR6/8diOEG9D2CoJHZILOdLnaog
         wBZOy4gcACls9Dg8HYx8Dd+hAruApGlUwbw8+VtuX2yJi638Kba9LlSPw4absFZcL4Te
         Ear50m4xT0/eIwmsPMeM92tww9bf6HJD25NhDECSziNkV0/UDSpbIUhog9/XJNfUHuoB
         ClxOMTQo5ijBwDL/99/UU3U7iOFBSsa9koQrFB/ssiaRbHfI+Kn33c63zkpg6ReEZFt1
         e6vQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797035362; x=1797640162;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/gRlzfkD4x0UeK3rggqKkAF3cgz2AG8P1W9ND38WY6c=;
        b=fn/8V5rnpeZ8zDrD7mKcvd7JDGqko87kvvj6bXSivfMW/v3oDagxeLHV3ACMu/GsmW
         2NQNJ0usdvbxhrpN+AFdt7z1rlSb0FeTmglqhCBSPz8fsLyA+z0TMYPY3DFSboaoSNub
         khqXZoviRYiVtOWnDSSNCbHJRZC9uYMo1NSAF5+aaasZn83DkWLEGfFL6OE6PqlwYa7V
         3wGW16O2OqvILqsbIkVbLMJMzqirggo1mkJo85ttL1qlH4WuMk6KW2R18zEHaEgBDU/W
         1XFBBKj5Cj6q+pn0HEizipyfGU2rx0zkvcDwY3w23rGr05ta3JN2pdQVSlPfKwHy8RxO
         zqOA==
X-Forwarded-Encrypted: i=1; AL+hErGOPbVv1uDZBmHxyhf3uz+sXizAQVhd7u029Veiw+bxrBuQoEmjlumRK6eCmoWM6QQCAAggpD3ZLWFi@vger.kernel.org
X-Gm-Message-State: AB4q+uHZQoOphzjxwoq07c80cYJX3WAS29AAr4f5GQ7mLr1xOJDfdkin
	dnXLCx4gInibWvrf7wyctdXql+XUAPWF4ikXUbXacM10dIblOjYgCxAg0TEDXp5rpA==
X-Gm-Gg: AZFdTZf5hzVx99keoI9BEAvddPyjqvnFI+fEbymypBahkASRuv0MmGf+U9TBXhNEs4f
	Y9dycJP3mxR8SmL+USFSNQMMm41Klku+LcVzYquX86JpPPzuZXnEhiXSyNgezxhz40lkgOPAUzH
	lDFpZkHbpsAGTSMxz3FQb6PsZedqKZrrlb4H74DQNf1w58gt16qlMoKalMePTKyUVgNmzcFEPw6
	Rqh925/jIkR/+VTIFty6EBkEi3Mwd18PKL4L7N6wfw9NequKji/uufs45aB//oXA9jvyIQhm7VI
	Rq25bOjY1FrS4v41LVpVf4KAhkIY/MWZmJNFq3RKO/XGIRhdmJqEDJSekw3eZFk/CggZKD+rHB1
	CxRSQ4vGzfhYGvYI7qzLnqwHN30g+Q+tZsjSzLtMbzncdJ0SSi5k+MouA+SShnSNnfd6cerbGzF
	AHYmuzL+CMDnmCcZgbpnwXBPuWjXULxmzHuaVmzi2uE0XK6/W6b+H2hvhsx/87Lq/Y3MbTOFEe/
	TuMdpbeaI7hEmnvqzZghzb07r1ttZvgdRKRmergPEA58k3cUXLu+p0qeVA3Kuwij5MkBsrfzA6D
	bpI+2tt9/IvxdZa7AXuMT7hb40+ERocIMVsYpJluCjR4zCiCnKTKejKQLmrA0QM0GgX7GFCfV3g
	aeH33GOa0yCAvBvulNpk=
X-Received: by 2002:a17:903:22c8:b0:2ef:ddd6:716a with SMTP id d9443c01a7336-2f47ba0b837mr45608405ad.50.1797035361713;
        Fri, 11 Dec 2026 16:29:21 -0800 (PST)
Received: from cantal.lan ([58.136.231.126])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d990f52sm28102965ad.31.2026.12.11.16.29.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 16:29:21 -0800 (PST)
From: James Clark <jjc@jclark.com>
To: Maxime Chevallier <maxime.chevallier@bootlin.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	Richard Cochran <richardcochran@gmail.com>
Cc: netdev@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org,
	Nazim Amirul <muhammad.nazim.amirul.nazle.asmade@altera.com>
Subject: [PATCH net-next v3 2/2] net: stmmac: dwmac-socfpga: route the auxiliary snapshot trigger from the FPGA
Date: Sat, 12 Dec 2026 07:29:04 +0700
Message-ID: <d92d24a3bb46b3534e693fd1042194f899eb8fa2.1797033254.git.jjc@jclark.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1797033254.git.jjc@jclark.com>
References: <cover.1797033254.git.jjc@jclark.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Agilex 5, an external timestamp trigger driven by the FPGA design
never reaches the EMAC.

The EMAC's trigger input takes its signal from an HPS pin unless the
ppstrig_sel bit (bit 4) of the EMAC's tsn register in the System
Manager selects the FPGA fabric. Nothing in the kernel sets that bit.

Add a set_phy_mode() for Agilex 5 that sets ppstrig_sel when the device
tree has altr,f2h-ptp-aux-trig, clears it otherwise, and then calls the
gen10 set_phy_mode().

Tested on a Terasic DE25-Nano, with a separate series that makes
external timestamps work on XGMAC: with the property, external
timestamp channel 1 reports one event per pulse from a header pin.
The EMAC's FPGA interface (fpgaintf_en_3) was disabled during the test.

Signed-off-by: James Clark <jjc@jclark.com>
Reviewed-by: Maxime Chevallier <maxime.chevallier@bootlin.com>
---
 .../ethernet/stmicro/stmmac/dwmac-socfpga.c   | 23 +++++++++++++++++--
 1 file changed, 21 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-socfpga.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-socfpga.c
index bd0886058fc1..f2f60d6a51a0 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac-socfpga.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-socfpga.c
@@ -28,6 +28,7 @@
 #define SYSMGR_EMACGRP_CTRL_PHYSEL_MASK 0x00000003
 #define SYSMGR_EMACGRP_CTRL_PTP_REF_CLK_MASK 0x00000010
 #define SYSMGR_GEN10_EMACGRP_CTRL_PTP_REF_CLK_MASK 0x00000100
+#define SYSMGR_AGILEX5_TSN_PPSTRIG_SEL BIT(4)
 
 #define SYSMGR_FPGAGRP_MODULE_REG  0x00000028
 #define SYSMGR_FPGAGRP_MODULE_EMAC 0x00000004
@@ -69,6 +70,7 @@ struct socfpga_dwmac {
 	void __iomem *tse_pcs_base;
 	void __iomem *sgmii_adapter_base;
 	bool f2h_ptp_ref_clk;
+	bool f2h_ptp_aux_trig;
 	phy_interface_t mac_interface;
 	const struct socfpga_dwmac_ops *ops;
 };
@@ -155,6 +157,8 @@ static int socfpga_dwmac_parse_data(struct socfpga_dwmac *dwmac, struct device *
 	}
 
 	dwmac->f2h_ptp_ref_clk = of_property_read_bool(np, "altr,f2h_ptp_ref_clk");
+	dwmac->f2h_ptp_aux_trig =
+		of_property_read_bool(np, "altr,f2h-ptp-aux-trig");
 
 	np_splitter = of_parse_phandle(np, "altr,emac-splitter", 0);
 	if (np_splitter) {
@@ -494,6 +498,21 @@ static int socfpga_gen10_set_phy_mode(struct socfpga_dwmac *dwmac,
 	return 0;
 }
 
+static int socfpga_agilex5_set_phy_mode(struct socfpga_dwmac *dwmac,
+					struct device *dev)
+{
+	/* Take the trigger of auxiliary snapshot 1 from the FPGA fabric, or
+	 * from the HPS I/O pin multiplexer. This must be set before the EMAC
+	 * leaves reset, which socfpga_gen10_set_phy_mode() does last.
+	 */
+	regmap_update_bits(dwmac->sys_mgr_base_addr, dwmac->reg_offset,
+			   SYSMGR_AGILEX5_TSN_PPSTRIG_SEL,
+			   dwmac->f2h_ptp_aux_trig ?
+			   SYSMGR_AGILEX5_TSN_PPSTRIG_SEL : 0);
+
+	return socfpga_gen10_set_phy_mode(dwmac, dev);
+}
+
 static int socfpga_dwmac_pcs_init(struct stmmac_priv *priv)
 {
 	struct socfpga_dwmac *dwmac = priv->plat->bsp_priv;
@@ -706,7 +725,7 @@ static const struct socfpga_dwmac_ops socfpga_gen10_ops = {
 };
 
 static const struct socfpga_dwmac_ops socfpga_agilex5_ops = {
-	.set_phy_mode = socfpga_gen10_set_phy_mode,
+	.set_phy_mode = socfpga_agilex5_set_phy_mode,
 	.setup_plat_dat = socfpga_agilex5_setup_plat_dat,
 };
 
@@ -729,7 +748,7 @@ static void socfpga_agilex5_tsn_gmac_setup_plat_dat(struct socfpga_dwmac *dwmac)
 }
 
 static const struct socfpga_dwmac_ops socfpga_agilex5_tsn_gmac_ops = {
-	.set_phy_mode = socfpga_gen10_set_phy_mode,
+	.set_phy_mode = socfpga_agilex5_set_phy_mode,
 	.setup_plat_dat = socfpga_agilex5_tsn_gmac_setup_plat_dat,
 };
 
-- 
2.56.1

