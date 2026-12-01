Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796113780;
	b=1VWv/Wcll9r5UkzhZhhf6KxLGIUhK1jyRngK1Fkb4j5fwNsJxBXroOSa9vXOZaXVDd/e
	 YPFIMKXRtcPx3JQ3Ob/20aHIirOsPjWFyc+B6IOjMTIt0mUHMzFsfU6/YZM5jVnC8M2pb
	 DVERs8VYJEGM1NS746luai8agwof7O0oHaDLO1GosI/hTTl8tJBN8ojcgvfuie2hFj6+t
	 VTxdSwiN3694lvoYK+X0Nm8TsuwBUgyIrk/68PhxsU7zloP/4dm5lNyGM5eaAdiazlvhN
	 iNp5W1e6oiU0jDoHLe+t1AbMPuacDqtSX6u9/JfjNyrjPXP66qv0xg6KxBc8+OpDXgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796113780;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=OZNFquBsX2Ywpi+ZU2pH0UNjARC0+vZn8UDee7dxrg4=;
	b=cxzLcfCWwAT8NGhiwwJOCYNJiw7xgTr0KxsjK5Bx1MN9tlFpHuSxFHyAzoDEN1gH+SzD
	 7SJofZk2dWrWkq6/SrBKeM5hnDXjSmi2OR3A32Gzo915rifm3Tm8eObNbALmrCf4yegSF
	 pzZv1JG5dsUlol5t532+7pNEkd82wrtEDYQFQr6bALwOsd7wXQ07rqxOSvlIRkzWHf8fI
	 0ibU5ijorktCXDDGGVFL/VqAm5q6Aza1l1Y1A1vv4PJi1cu82lQhehOalI7Ip62ApDxA2
	 PR6h+dRwXjDJ5EpF7zIqZUoYU2fC6iOtOAJqTgNSKjGZQjyBeqsz4SkZRU8FyUfKxeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=jclark.com;
	spf=pass smtp.mailfrom=jclark.com;
	dkim=pass header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=gcWMPfFv;
	arc=none smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4388A606A329
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 08:29:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4388A606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=jclark.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jclark.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=gcWMPfFv
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f04bea9a93so100183685ad.3
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 00:29:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=jclark-com.20260707.gappssmtp.com; s=20260707; t=1796113779; x=1796718579; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OZNFquBsX2Ywpi+ZU2pH0UNjARC0+vZn8UDee7dxrg4=;
        b=gcWMPfFvdERuMvwwfdo/nZV243GkzHwuBOGpiG51e2eab9+Z1/NI6ffwZeBfE6JxA2
         XIkwhSJ6tjpfaj5vCoGzdDoY7n4KUV6EG3ChsRNow2+oje1qxoCNLmwPLgvxmhGieWHD
         0lKxvkKaZR7UHFdRXnJ6jdGF/wHxE3Lc2dqvI5amuKxuQyaIqyJPis1RjEKsv9NmmK9c
         zgYCNo8nODGXO1ZNBy9HlOrm/BNu5Zm1QkO4UMyFBk+jzj7Ove8D4S/GUDNKV5Epsekp
         FyRwnpgv/kEFIuY2TK2LorBXhIRqlOHF3tO7odT1QenWH5KAjQ9cRe2dM9oqh98bqC+j
         pPlQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796113779; x=1796718579;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OZNFquBsX2Ywpi+ZU2pH0UNjARC0+vZn8UDee7dxrg4=;
        b=jlnOC6ua6avYofF5scc0vhob9TNjk5jZ8X0nIJkBYHXZfWVlbwq8zJ1aVuQAhdtwo3
         DqX1ZZhNhDmaxzYMtE3uIlM41neQLsS1Jhb8AW2U9Rf6ibN9rfK0EWzCwrhClBx1S07r
         o+lFKVQXQd8gfo50AWb6TeJlkZkum785VoI7YO9gBapq47+HezSrNQ8n41DKiI8BQui1
         yS3/h4Oq5s1eR2RonhLrW/C6g0gLC6Qp85Xssu0B6rROZDF8E+Z8ZqOxP0Naaqr6S19A
         0kr0gMsn6mmgcXgsxxQNzb2Tl4YuLHjlc4/Sk2asluN5oPxn84QDpdMHrRCGHSRovM6k
         UZoA==
X-Forwarded-Encrypted: i=1; AL+hErH4ekQJkJM6V35CVmadhvW3ddWuSXPKaaeCxyNcQXrGeraOV23ZyYqsg4G8B+lRau2YOAcPmb9f1fs3@vger.kernel.org
X-Gm-Message-State: APuU4Z+w+e2eA9Qlgc2z245C0OG78dZ01OI126phFdJpb9qhriVXczaw
	Lmt7DctZUUS4Y6AL9uSUJfDFJpL8+UHxR7ARNn5YNCbphAf1Kmi2hdAvqEXgzkPjJw==
X-Gm-Gg: AZFdTZda6mK9sGxnRll0KGl++lEQEEGIiq+6GkJBpBoD++CIO4y89qQw+1drRiPBc7+
	VA4cr3BAyjfiALnNacrnuU4l1x+US2BdiuYwEo52kzpBGxpRwfD1XcLB6MxdK0U+znSb5UW43it
	TwxSwuBDdP435KBY2mzVpCAsEMwOxxAkuFnfMFzdayDmHDgrecSx9ZzJGm7XUo5CQiPY4Ik/KUd
	Z+eUNbt0hLGJitOf876dUVEfmUPUL5lkpvuEegVD8s1NnOZyHzHPcL2Bi74VgRRGZHNsbJ8+P3p
	0q+2fBU8fpZPOBC8g3RB8cKdfw9RaSAUX6egAoWjq5Sm4my3aP8JZ+0yQgI164Gx1WfThLb++vn
	afnhDvdwjF1zJzZb+PsckMACy5MTx44GnBcV2EtuIlcobTUYjbp91FhI5HJentMYnt5RDAQVUfP
	u7FTWt4+sdGJ/J59SRkSvRbcark8+kJ1TQ8SQYFVzFdSj2SsWj2GjBzs2wyoJIpvQuC5NsidqOy
	zkzxqvh92+8LyJkmJQiGkoEsxGSt0iEX1DCfZ+I+Te1FcdHG8zXXqICrIFKNdylPMPo24FKXj2/
	ygPKeZ9KZyDwSGP7NSiI1O5RH/hPcQvTNi27V3rncLsflDJAguS+noj81EMXdoOyttrI5hFT9//
	u+DKcrdGSJjNPe172lg==
X-Received: by 2002:a17:90b:4d0a:b0:3b4:9d6:5be3 with SMTP id 98e67ed59e1d1-3b41c8fe203mr38606915a91.11.1796113779354;
        Tue, 01 Dec 2026 00:29:39 -0800 (PST)
Received: from cantal.lan ([58.136.75.118])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b4b3c71192sm41081844a91.5.2026.12.01.00.29.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 00:29:39 -0800 (PST)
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
Subject: [PATCH net-next 2/2] net: stmmac: dwmac-socfpga: route the auxiliary snapshot trigger from the FPGA
Date: Tue,  1 Dec 2026 15:29:23 +0700
Message-ID: <c0bc9280fa492b03753d6eea686fe387e4373df5.1796106489.git.jjc@jclark.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1796106489.git.jjc@jclark.com>
References: <cover.1796106489.git.jjc@jclark.com>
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

Set the bit when the device tree has altr,f2h-ptp-aux-trig, and clear
it otherwise. It has to be written while the EMAC is in reset, which is
where the PHY mode is written to the same register.

Tested on a Terasic DE25-Nano, with a separate series that makes
external timestamps work on XGMAC: with the property, external
timestamp channel 1 reports one event per pulse from a header pin.

Signed-off-by: James Clark <jjc@jclark.com>
---
 .../net/ethernet/stmicro/stmmac/dwmac-socfpga.c | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-socfpga.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-socfpga.c
index 4e0187ffe0d3..0a706624d285 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac-socfpga.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-socfpga.c
@@ -28,6 +28,7 @@
 #define SYSMGR_EMACGRP_CTRL_PHYSEL_MASK 0x00000003
 #define SYSMGR_EMACGRP_CTRL_PTP_REF_CLK_MASK 0x00000010
 #define SYSMGR_GEN10_EMACGRP_CTRL_PTP_REF_CLK_MASK 0x00000100
+#define SYSMGR_AGILEX5_TSN_PPSTRIG_SEL BIT(4)
 
 #define SYSMGR_FPGAGRP_MODULE_REG  0x00000028
 #define SYSMGR_FPGAGRP_MODULE_EMAC 0x00000004
@@ -56,6 +57,8 @@ struct socfpga_dwmac_ops {
 	int (*set_phy_mode)(struct socfpga_dwmac *dwmac_priv,
 			    struct device *dev);
 	void (*setup_plat_dat)(struct socfpga_dwmac *dwmac_priv);
+	/* The control register has the ppstrig_sel bit */
+	bool has_ppstrig_sel;
 };
 
 struct socfpga_dwmac {
@@ -69,6 +72,7 @@ struct socfpga_dwmac {
 	void __iomem *tse_pcs_base;
 	void __iomem *sgmii_adapter_base;
 	bool f2h_ptp_ref_clk;
+	bool f2h_ptp_aux_trig;
 	const struct socfpga_dwmac_ops *ops;
 };
 
@@ -154,6 +158,8 @@ static int socfpga_dwmac_parse_data(struct socfpga_dwmac *dwmac, struct device *
 	}
 
 	dwmac->f2h_ptp_ref_clk = of_property_read_bool(np, "altr,f2h_ptp_ref_clk");
+	dwmac->f2h_ptp_aux_trig =
+		of_property_read_bool(np, "altr,f2h-ptp-aux-trig");
 
 	np_splitter = of_parse_phandle(np, "altr,emac-splitter", 0);
 	if (np_splitter) {
@@ -481,6 +487,16 @@ static int socfpga_gen10_set_phy_mode(struct socfpga_dwmac *dwmac,
 		ctrl &= ~SYSMGR_GEN10_EMACGRP_CTRL_PTP_REF_CLK_MASK;
 	}
 
+	/* Take the trigger of auxiliary snapshot 1 from the FPGA fabric, or
+	 * from the HPS I/O pin multiplexer
+	 */
+	if (dwmac->ops->has_ppstrig_sel) {
+		if (dwmac->f2h_ptp_aux_trig)
+			ctrl |= SYSMGR_AGILEX5_TSN_PPSTRIG_SEL;
+		else
+			ctrl &= ~SYSMGR_AGILEX5_TSN_PPSTRIG_SEL;
+	}
+
 	regmap_write(sys_mgr_base_addr, reg_offset, ctrl);
 
 	/* Deassert reset for the phy configuration to be sampled by
@@ -702,6 +718,7 @@ static const struct socfpga_dwmac_ops socfpga_gen10_ops = {
 static const struct socfpga_dwmac_ops socfpga_agilex5_ops = {
 	.set_phy_mode = socfpga_gen10_set_phy_mode,
 	.setup_plat_dat = socfpga_agilex5_setup_plat_dat,
+	.has_ppstrig_sel = true,
 };
 
 static const struct of_device_id socfpga_dwmac_match[] = {
-- 
2.56.1

