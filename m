Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796812878;
	b=Dyh3NPbDOgheSQAS0+Fq7S70BLU2+dqOhT6Q3EcyX+/IvRm2bJaloQ+clSUPrgtZPwbS
	 iGZYUrJhQcqN2NI+ZD3iSuH8/gepLCe9bgdewPd/aVUUC7PxL0bONOZwc4acKrv4/V32f
	 DY+UYCsEEMMrnNW893Lk4xO9E9jQGEBWjSZDsAOG92JIknTTsqSUzxWb+T6Tc19wvYWEz
	 A1yw3uZD+meYVyYItVwty6UHVCu8hIjx+FMQg5cVlm54fH41yfBWqikHPrZA1B6KuWtgJ
	 ktUD+IKL/+i1qGPdz3atWj6Z7KMl/tQsHZSH994cwU+FbiGZ36FcEKpBx8+ndG4FGnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796812878;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=2G5+C6FJ0gvmSkJ6vu6+eQ8KlQsBdrxfFtGbbxGX9n4=;
	b=FgUJCvuac/KgECSL18RHFob2sUrmvNnB6c6zDoOMvNfi92SvbU7ICsiU7HSywiOE52Ia
	 THw/roHMfxPqI0+ee+nvzLLKcHcsai6pCb5tKztba5Px7PNQDPU7Uo8pDuqmbOVaX+GHn
	 53o3auhL38BTko3pGyj/tklQlsYXIZG+Tdh7FvkfSxghaMpjXWP2xOjQrfmZlW0VA5MVx
	 Y4uyZvodCBZ41Yz52SW/VE9qGm+HtgUdIsMmIDlAzcG3dr4WuLZdOs0ijJlU5JqcMyhG1
	 7iGQCwWE7qkajphCHx5ZqByDzNjXr+ePpNwMeowB9WALy4BIdh1KFyG5Ob4irO6NhdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Rri1w2M4;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71789606A32D
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 10:41:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71789606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Rri1w2M4
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-38190551625so1166695eec.1
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 02:41:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796812878; x=1797417678; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2G5+C6FJ0gvmSkJ6vu6+eQ8KlQsBdrxfFtGbbxGX9n4=;
        b=Rri1w2M4Clmn9qqFxj66SJqji8rNLIt8mOlZTGpfHzr4tSy+K5NsobsmqCnbp8vbPA
         BMfSiVi4qjipi9XTdF0Dcy7PwILicn4V5nTaC03AOIp9riZ7mz9l/t7ezwSIOWyQI+ao
         Rghy7iyqO11S8Vyr/2WZ8R9Qqo03cPWXFStPpKNdjcBl80tkUlX8406SftWuWYU9b39y
         /yVfpa6aHHpzk3kReDgSYVsC8lQCSbC66AhlEuKOXOE/lQvzNFjYMkBMW90mG7FkYOub
         I28gdaND7qVtdHfwA/lOdm1BZImBP7mEc8oV1Vk5Of/0IiNBCCi0ezYu/1vOaVqOW5LN
         piCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796812878; x=1797417678;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2G5+C6FJ0gvmSkJ6vu6+eQ8KlQsBdrxfFtGbbxGX9n4=;
        b=UbWYEnrfmOvgwnN//z/dWwx56X0zMvS7w0EdG8zAmtSf1dyQFjhixgP/BEg4q/bOxh
         LbUQJUBZ9QLEGsw3jev6e/Ov5X93Cj6b4o5SYwtKbzETYwIw92lLQ7irQgledH5KVpaw
         4dBCp7QQnwSbFBLpTLtgTA0yXAZW73U7d5UaVlMJ6mhzSQ1TpYt3FKohcwCHop8fNzOG
         BW78bZGGwLLOcli/vPTmraCZmKmV7gxbqXgf8aRdSddvDP/ELLvxYSekzaiS1Ayijqdh
         f4OK4YNqJbQKVKdUfQWVge0SM22yItNbsfnvf3vsy2CdbSFi3NG3UPOr/pO1oCzHeetM
         jFiA==
X-Forwarded-Encrypted: i=1; AL+hErHV03VHsQjeKaoTCe5EbnIUvrO+ePZzSCzDxVUG9Tu9jnB8puX+v0BLKQdA5vDfXFmDCLMs7PCZ9X1a@vger.kernel.org
X-Gm-Message-State: APuU4Z978sOn4CeXI2H2+xlMlH0wiMa+tCQeJWGG/6Kicjq9tZOaag5f
	hjbG5kVdSBbAZU/a7zlT7oc5R41a+XkM8mEJJFQFiuH+uZw5o1nmBNGY
X-Gm-Gg: AZFdTZcomwQyFzcnMLff09kTsGv17OQLyxCJZTS8T+QM26WdcjPKPkPw7ybfw2wDiCL
	tB+xTGXJDAHilqyD7bJ4M82Gviw+5ZtpzO4wauHHwIlovW5xbGGerXcrSTH4qjnIAxOyz6mAUzk
	mrguC1jcqvCSx8sO8DBhwUR7Sm6YzErTVCtkJtlQESeD7eEDl5yEUqkS/2ATm+NkQ/GWtq6ZXQC
	x5HjQDwzrXi3FaVMzYRoMb+jewab7F1Dp6Bzs0dFbrxI9a0sIBVCdVLXgBPDdhSDFcU0Ao8FJqO
	VCfPUS7+LkzaTHpG2GfFl8pBOuZHOujRzIX3pCL/kuWvFYsMXE4IM/JHstpCswdp6Z0JwDB7zDR
	xK/A7c+eyMXet1X1TXvO7mppH9Gj7Y2UM8Li4ykxFTLNBJD+eQgXE3pwZf4p00FIqaIFFSV1/Wm
	yPt35kQkU6pbAWfdXAr8DNq6n2pKjDXfyZrBOavg0IV09gWBMtgDaQc+S3T7uYEr+guze2A8+NR
	hR73thD2cCgsanI1IHW5W3otrY2uRNitIO/NDwdsyF24bSwpvRd/g+XjsVyuSfcZGzlsk6/KoQt
	n09+duYX1sL8y8aIXwdMcO/slDslQ6CISKLPPMidUnrr6EVYvFpJuNs9rrjpg1VIHjZm/uOlMW3
	o7kOpZdl8zSa4NeOoY0Ri+b3HTv7WrQyJ1x8MtHUNtzn/Mv8=
X-Received: by 2002:a05:7022:b194:10b0:1b5:4aba:b087 with SMTP id a92af1059eb24-1b5fe6ff4dbmr1801429c88.3.1796812877551;
        Wed, 09 Dec 2026 02:41:17 -0800 (PST)
Received: from localhost.localdomain ([2804:1b2:aa43:7765:423a:731:7698:85bf])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5fe6b4e7bsm6933158c88.15.2026.12.09.02.41.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 02:41:17 -0800 (PST)
From: Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>
To: Vinod Koul <vkoul@kernel.org>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Maxime Ripard <mripard@kernel.org>,
	Alastair D'Silva <alastair@d-silva.org>,
	devicetree@vger.kernel.org,
	linux-phy@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
Subject: [PATCH v3 2/3] phy: sun4i-usb: clear SIDDQ before the PHY reset on A733
Date: Wed,  9 Dec 2026 07:40:24 -0300
Message-ID: <20261209104025.84201-3-vinicius.eduardo.pedrosa@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261209104025.84201-1-vinicius.eduardo.pedrosa@gmail.com>
References: <20261209104025.84201-1-vinicius.eduardo.pedrosa@gmail.com>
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

sun4i_usb_phy_init() deasserts the PHY reset first and clears SIDDQ in
the PMU HCI_PHY_CTL register afterwards. The order comes from the H3
support and the reason for it isn't documented.

On a Cubie A7Z (A733), the Wi-Fi module on USB1 sometimes came up
at full speed on the OHCI companion and failed enumeration with -62.
This happened in 3 of 40 warm boots with a separate local PHY tuning
change applied.

With that tuning disabled, the current order failed once in 31 warm
boots. Clearing SIDDQ before releasing reset had no failures in 60
warm boots in the same interleaved run, or in 10 cold boots.
Why the order matters is not understood.

The vendor BSP clears SIDDQ while the PHY is still in reset, in its
common host path.

Add a config flag for the early clear and set it only for the A733,
whose config is otherwise the D1 one. The other SoCs keep the current
order: the manuals don't specify one and they weren't tested.

Signed-off-by: Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>
Reviewed-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
Reviewed-by: Alastair D'Silva <alastair@d-silva.org>
Tested-by: Alastair D'Silva <alastair@d-silva.org>
---
 drivers/phy/allwinner/phy-sun4i-usb.c | 35 +++++++++++++++++++++++----
 1 file changed, 30 insertions(+), 5 deletions(-)

diff --git a/drivers/phy/allwinner/phy-sun4i-usb.c b/drivers/phy/allwinner/phy-sun4i-usb.c
index e2fbf8ccf99e..c918085a9281 100644
--- a/drivers/phy/allwinner/phy-sun4i-usb.c
+++ b/drivers/phy/allwinner/phy-sun4i-usb.c
@@ -105,6 +105,7 @@ struct sun4i_usb_phy_cfg {
 	bool phy0_dual_route;
 	bool needs_phy2_siddq;
 	bool siddq_in_base;
+	bool siddq_before_reset;
 	bool poll_vbusen;
 	int missing_phys;
 };
@@ -253,6 +254,19 @@ static void sun4i_usb_phy_passby(struct sun4i_usb_phy *phy, int enable)
 	writel(reg_value, phy->pmu);
 }
 
+static void sun4i_usb_phy_clear_hci_phy_ctl(struct sun4i_usb_phy *phy)
+{
+	struct sun4i_usb_phy_data *data = to_sun4i_usb_phy_data(phy);
+	u32 val;
+
+	if (!phy->pmu || !data->cfg->hci_phy_ctl_clear)
+		return;
+
+	val = readl(phy->pmu + REG_HCI_PHY_CTL);
+	val &= ~data->cfg->hci_phy_ctl_clear;
+	writel(val, phy->pmu + REG_HCI_PHY_CTL);
+}
+
 static int sun4i_usb_phy_init(struct phy *_phy)
 {
 	struct sun4i_usb_phy *phy = phy_get_drvdata(_phy);
@@ -270,6 +284,10 @@ static int sun4i_usb_phy_init(struct phy *_phy)
 		return ret;
 	}
 
+	/* Some SoCs want SIDDQ cleared while the PHY is still in reset. */
+	if (data->cfg->siddq_before_reset)
+		sun4i_usb_phy_clear_hci_phy_ctl(phy);
+
 	ret = reset_control_deassert(phy->reset);
 	if (ret) {
 		clk_disable_unprepare(phy->clk2);
@@ -321,11 +339,8 @@ static int sun4i_usb_phy_init(struct phy *_phy)
 		clk_disable_unprepare(phy->clk2);
 	}
 
-	if (phy->pmu && data->cfg->hci_phy_ctl_clear) {
-		val = readl(phy->pmu + REG_HCI_PHY_CTL);
-		val &= ~data->cfg->hci_phy_ctl_clear;
-		writel(val, phy->pmu + REG_HCI_PHY_CTL);
-	}
+	if (!data->cfg->siddq_before_reset)
+		sun4i_usb_phy_clear_hci_phy_ctl(phy);
 
 	if (data->cfg->siddq_in_base) {
 		if (phy->index == 0) {
@@ -1013,6 +1028,15 @@ static const struct sun4i_usb_phy_cfg sun50i_h616_cfg = {
 	.siddq_in_base = true,
 };
 
+static const struct sun4i_usb_phy_cfg sun60i_a733_cfg = {
+	.phyctl_offset = REG_PHYCTL_A33,
+	.dedicated_clocks = true,
+	.hci_phy_ctl_clear = PHY_CTL_SIDDQ,
+	.phy0_dual_route = true,
+	.siddq_in_base = true,
+	.siddq_before_reset = true,
+};
+
 static const struct of_device_id sun4i_usb_phy_of_match[] = {
 	{ .compatible = "allwinner,sun4i-a10-usb-phy", .data = &sun4i_a10_cfg },
 	{ .compatible = "allwinner,sun5i-a13-usb-phy", .data = &sun5i_a13_cfg },
@@ -1029,6 +1053,7 @@ static const struct of_device_id sun4i_usb_phy_of_match[] = {
 	  .data = &sun50i_a64_cfg},
 	{ .compatible = "allwinner,sun50i-h6-usb-phy", .data = &sun50i_h6_cfg },
 	{ .compatible = "allwinner,sun50i-h616-usb-phy", .data = &sun50i_h616_cfg },
+	{ .compatible = "allwinner,sun60i-a733-usb-phy", .data = &sun60i_a733_cfg },
 	{ .compatible = "allwinner,suniv-f1c100s-usb-phy",
 	  .data = &suniv_f1c100s_cfg },
 	{ },
-- 
2.43.0

