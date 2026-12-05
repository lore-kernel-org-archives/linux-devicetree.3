Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796460649;
	b=DwS/H4e0DBk4gcBXvYprr8fvud+qDsCVrJhA0kmpyXZiC6fctti0lGVwq5n01z0sLv0g
	 L0NPOb9XAzmhgVROfNDihrPQsbezWoNoWP550TUzp4xjBZeKtqiUgreDLoP3RjbgeXTuR
	 o1bbIirxkSYJn3LGRwFOT7LhQSvlDenkPjsV5ZBav1VqhnpnBUuLbcdpU+5n40Mwk+D/E
	 yhYz14PnD4ahZ/U4/cv+bve83zSxjldxTEsBVEp69XhVli91hUG7ZEomMCgnwAaijFoWT
	 03Af6/n6uE8g2uO7vqgEbLbFYu1aR0pN26IlLfEmlArrZ7oRIr1mVcayfacNtkjy8Ww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796460649;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hZTH5ZfbLkIA/C7tU0u4sbEsaRm0/OtvGarRNCzPeRg=;
	b=3dTSdaGOIhgDerrSd3OP5CHEL2+V4O8vlWmy3fwb5LSTpmfvpf1Q7zd2WEkJDAGmkvGW
	 oUkrj403Bbu4Dz0nTYZfJIWYCj66QBn8zI8p2rMpUKMoodbC4NwugfKCC0I3HN6q3O+J8
	 9m7XbzBF6E8P4bHZWI4Qxrji/71x6qNpfRytePlPl2qLLgZqRO2AgRUzhs9lTJ58mfTVb
	 wEDbd/snedNHU4jqaivU+ZcqNzg47IGkqIGkT1GJW5aBUj1UFm1jNNBGYlYEeSw3gA5TY
	 yBqymCzBqd/ldrJTt/8fUa66nM+CWKaCBX0D9rNKfgXH6t5uiFhzQc5H2Xx0bbLEUXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=jclark.com;
	spf=pass smtp.mailfrom=jclark.com;
	dkim=pass header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=qJNtgqvS;
	arc=none smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60121606A338
	for <devicetree@vger.kernel.org>; Sat,  5 Dec 2026 08:50:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60121606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=jclark.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jclark.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=qJNtgqvS
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f052ae3c86so11423235ad.1
        for <devicetree@vger.kernel.org>; Sat, 05 Dec 2026 00:50:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=jclark-com.20260707.gappssmtp.com; s=20260707; t=1796460649; x=1797065449; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hZTH5ZfbLkIA/C7tU0u4sbEsaRm0/OtvGarRNCzPeRg=;
        b=qJNtgqvSK/XFUXZ/vZXVRX1fU9GeeEvRoC+kAG52LZ+o2ycSKkzoUNaCJMG1Ql9Jcd
         EMAWzqedDn5xmgh/SV1MaOGyjuUnn0URYtdN75giSXcxqZr4psJh5bC1Ez6Srpzfw0Lf
         v8oOt+P/sMqF4FPdKMYaJos+vj7p/ZfkIZ5uO/ksen2WIpyxzlT5i0aFwDkm1glZw5F/
         y6FYMG0XXUt4BoRrMCyAHIcgzWJUaN9s36jI1/N2sCCM+dBOcW2ieQJbI8gwO7nwBWoL
         IwVjkcmr1MWkZJBzSj16XZjkrtfXXpwCzn46C80b3nRIBPA2WHt7ZvvaiYTELc9wefVZ
         GwUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796460649; x=1797065449;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hZTH5ZfbLkIA/C7tU0u4sbEsaRm0/OtvGarRNCzPeRg=;
        b=gS2StYLTxISTsiqqJt0Bg3at46wzJXhnJsQIuYxQaFt1h+c0/ePobotjoW0u7KZmB/
         e/wtT5DPjU8VaGwsdh8l2Msv8bklimaB2tu8NEXWw+XN1+McUtfn6wFe0QWNOy4smF6d
         Tt2DyjE+VcH9ATKA7+ivKF1cOADv27iODnLcAVB6Q45To9yuOmiW7iNBIS6Pyr+zGnoC
         GyHS981mosecpzzDF5s2NQJtCXq+LdMrpWPL9cmWVxoWRRoRyxrIoC+9Y5hxJraJK6iY
         tZOvM05+iya7w7G3ZKLxvZLq9zhP5680B5SoHosEK31NIj3xFEMTCjTHveGm9ogq/ujJ
         rzzA==
X-Forwarded-Encrypted: i=1; AL+hErFhIne/QfqeHCA14XzRb4mCN4l7bNjlwL60kVl2Uu2M4NscTlvyAlI4LRbDmMMPIK70DjvcoFpYIeLI@vger.kernel.org
X-Gm-Message-State: AB4q+uGL17ZdnqV7MItx7l8JVD7nslq4n/rXSPhePvEPBWimKcbauGZr
	n/2HZKYyiUl6kN/8RpLZziqwqNeGxqk/3pov5urpvjcc68dEDrR5NekIv3SUQ2MMWw==
X-Gm-Gg: AZFdTZcyL5dJr/dET+GxDvGt+g/LdV3iii9CEv7cS2nN2cVr3UY8UV4/e+DnNnOBOeh
	FCzuyH3QFYEdJyp3YnOzCCyOQmlKillrdhEI4aBc0V2rY4MczHaS9ZWJGxMzRBxEBufyTtzaytH
	A4YCHAgw9iKdt2Ee1/Tg3IKTLKY8DzCXrNELJtTbs+/ltHsKZjaQtJjXLCsMbxvUz7T2NbWdd/m
	1Mk1uaxyomKeGqQD0eArLhsh1hoQ8rvi0QOWPrW0BV0GODWIKItFQUUMP1tDNMjN5rBURtsmiyc
	O8UVnjchsBVq4/YR0GKnNfUM7oUMDJJsFkOZtkwSACkSiemdFio7m8C8y5fuizY/b5X5CgHd7Bb
	kG64U+uPUglPNIru/+PxGodU3hfF68OmvYKmpTdhey2UCwe/nw9fgqJ0rBNuxvgEccQ3NXk6pG+
	/rd4HLV80kxLdrDBwSVilY0Fc0jPl5Lm1ey8CxTiHi+a9XO6/kwR1vR9QYsv6lShU0aQLAAC6Cd
	GbnDtzzZc0IcDIvmQY0nozDV3rxxxc7awgQnJFVgOUpLhF3wu8Z4fvpPlPKkVfaQ49b+rGWWzK2
	2U7Av8L53CLhkYzZIJTgIoMBq6ZyNnA5ZdVpS1S1nG2JdW/dTg2r4ekqhYhQklF9pC4FsJbpMNW
	6iCK4bB+eYsjyUfef6hHtlDEr/Ksu9SiU1Ah9sLWc
X-Received: by 2002:a17:903:3788:b0:2f1:6bb:55e0 with SMTP id d9443c01a7336-2f1ba2255femr39130305ad.47.1796460648714;
        Sat, 05 Dec 2026 00:50:48 -0800 (PST)
Received: from cantal.lan ([58.136.231.126])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b791d62bsm24884125ad.39.2026.12.05.00.50.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 00:50:48 -0800 (PST)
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
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH net-next v2 2/2] net: stmmac: dwmac-socfpga: route the auxiliary snapshot trigger from the FPGA
Date: Sat,  5 Dec 2026 15:50:32 +0700
Message-ID: <367360b84b5f2ab80a55da37c9f59428e680a019.1796460469.git.jjc@jclark.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1796460469.git.jjc@jclark.com>
References: <cover.1796460469.git.jjc@jclark.com>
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
---
 .../ethernet/stmicro/stmmac/dwmac-socfpga.c   | 21 ++++++++++++++++++-
 1 file changed, 20 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-socfpga.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-socfpga.c
index 76922cbc4526..921ba831edfd 100644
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
 	const struct socfpga_dwmac_ops *ops;
 };
 
@@ -154,6 +156,8 @@ static int socfpga_dwmac_parse_data(struct socfpga_dwmac *dwmac, struct device *
 	}
 
 	dwmac->f2h_ptp_ref_clk = of_property_read_bool(np, "altr,f2h_ptp_ref_clk");
+	dwmac->f2h_ptp_aux_trig =
+		of_property_read_bool(np, "altr,f2h-ptp-aux-trig");
 
 	np_splitter = of_parse_phandle(np, "altr,emac-splitter", 0);
 	if (np_splitter) {
@@ -493,6 +497,21 @@ static int socfpga_gen10_set_phy_mode(struct socfpga_dwmac *dwmac,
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
@@ -703,7 +722,7 @@ static const struct socfpga_dwmac_ops socfpga_gen10_ops = {
 };
 
 static const struct socfpga_dwmac_ops socfpga_agilex5_ops = {
-	.set_phy_mode = socfpga_gen10_set_phy_mode,
+	.set_phy_mode = socfpga_agilex5_set_phy_mode,
 	.setup_plat_dat = socfpga_agilex5_setup_plat_dat,
 };
 
-- 
2.56.1

