Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796901993;
	b=DXGVJDetNjgbpJGabTJBNKJnupRL5B4F5iUKbPbELroDmUCWM9LM9K8WD4Hby0LzP+rg
	 vXVDkKmbq62HtgRHlHG47zQKXNv6uDYcYObQafSDKpj5uSQi0fMUqrmUb4QqV2Y2GpLBj
	 Rpbu7SweBMU7jWOiIbfkZ1rf89Z3VdiBiupg5LpnVtyQy8ZqKzI9h2OOAICDlMNj3LmS/
	 aHYjH/POOYjbZbDqkE9313Rmng99+lKeTDGrXIUCvSA8bqVg5xT47vNsv6KincUW2c8Ao
	 NsNYrWDEo/9SGS2qZP5FX7nPOzwM/khVIl/SYSdyVMeEbQYIAgtELarQ3gWImQPt3qw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796901993;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=2G5+C6FJ0gvmSkJ6vu6+eQ8KlQsBdrxfFtGbbxGX9n4=;
	b=pwDGtNpdl0RhDW5k5ElXj9S/3iTLXK4qT0ke6czUfZFs44hSkCmrvdfG0wvPDXCsmQrM
	 bz3QlGcJ2Y4IhecgkuYhP4GlXPEmzNmP/hmtPfm8kKTmpPSH7tO/y993iHpHoPVFDCgKF
	 PUtBajeWK0dfiVzC21Lg/BUTmMpKWjcVDEX1MAefWc9oOlvPs+B7tcq8cqloVaw4jntJj
	 CMl4aBRe7aSoJOUfM0LkW06mfCvkkXQXqSkupn6CAbldXo7sVy+s2w8ZUUS51uqd5C0zz
	 HoRhwGu7XK4bsP5MtKenuXc7PaA51UiE/vicxT4UZk6SE5jQ3qPKIDRdJqgF5W/eKxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tE08HR3z;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B84D860A5BE3
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 11:26:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B84D860A5BE3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tE08HR3z
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-38431138772so3052727eec.1
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 03:26:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796901992; x=1797506792; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2G5+C6FJ0gvmSkJ6vu6+eQ8KlQsBdrxfFtGbbxGX9n4=;
        b=tE08HR3zuTYtuMEQfVYo8ONFnbmNO5E0Oc89x0M83e2kODd/UNtkTL4T5OEoplGP7r
         GpzgTADg/1rwGF9k696RS/lKPcLEZLDQhXItg9B1hBCusMafaGXA/6CU6o71ZoUDoYRO
         SS7LtjQ5xDc2sP5WDRkSq8sE7jL3YPqhI26rSYxwRg0GiAaiTDAGSDRZ5EtVLlWxZIdJ
         T/43MPPCITW8+NAUO+gYhzd2Fg2hSC/8i2iy8vxrOWqdwc3BI9erhCRL0Pht6F32bKz3
         +qc2qU5wLTZGn+eW0g5eUuURVb8EVN/sT9FdUj36VV77De8XCXtupcy4E1D1tDV0kZ+B
         zk/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796901992; x=1797506792;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2G5+C6FJ0gvmSkJ6vu6+eQ8KlQsBdrxfFtGbbxGX9n4=;
        b=YMmyZWm7I0EVjeQ4pj9TYwnNwWlv7TZO17LhVvuAq57W5guEFXLAP2rM8QYAqHbWGi
         iqjfZ7FaYT+cI0r8Qq5kml617rPz81Ws5gGH5d4RwwnK02HYCufr/IIXzReipYkYuub8
         lfS4ct437drLsc0WECqUt+dXHLl9glST2IO9VHFTXvaomzLp5jq2S3GTzmEEbKcc6L/j
         YPzXxEKuphzHO8gITY/sfAE7mHiAkFj7yBS1OuLHpV8RZB6m/cNV59Fi0KoxKll8Fk2X
         V+OJnpvuyfyqiP4wSit0HM8Jtoz7qR7T+ufU60DJKtxYzDSQnmVEhwXkRr+zSMYKFcMa
         1dKg==
X-Forwarded-Encrypted: i=1; AL+hErH+hcHrQ3EBC/53LPPAHG3dzPxlhlxUDPjA09TDSghIZC3tfPXCI3/D5cdAJY72fETHURk7T7P31v96@vger.kernel.org
X-Gm-Message-State: AB4q+uFLa71eCYSgCd8W47IkrEUiznoueGoLOulnnF7U8Z3GpYGv1Hw8
	3+hGxCL2dUoCCRHv7Ft6MRjJCmp+TVMz9SHH1LK0yzGzDaVbl0zuRnaA
X-Gm-Gg: AZFdTZf3AiNVplTd1n+7EBTPRMLeZtBBnSyT4nha6sVmgl4F9tOcmrwPxiykQodW5+5
	zoyTbk55dP5a8vrx0Dlerz7VxL3++qUTPJ6t7drYbkK3zPHnzatmVz+Io5/47i9V4Q1BXHGPNEg
	o+z8SDexB5+7qpxCl0gitqjvkW8+ljyNzwaN8aAubczRoLfB5tyFLQV419ckbc/Y8nQyaBKJERT
	KHAiv97q1hGiRqSZ3DUyYctfF7e7P/Nc5sijU0Ry5TKc/nvZABfXOhZWvwdjCgtcESvM/GGCOc0
	ZhWvaSz2JWSgGsYJeRi59QBTFxqjs8zq9PAVhSQGK7P5NJM2FdiTQ1QERV5kaO4QAYR2HU9W5kK
	d7iLW560xWThJJviEY28o6Gb5OY5I6Hrv/LoibqZe35fCx0+gRFZ1615oDe8BXzOIoF+apYy6Yu
	+GDR+joK2yeW4muM4WJru/rYRzWjygpsGWzIYCB9LRnAWjGcQhRABHb6PIS7QOkOJk+2+s7DmFG
	cnXEJ1XehLUxOKFQ57kR+vr1NMV2o1OXR7qOegh0nUhOksKSpexDQ1AoWD611sMtIEya9a+wD9q
	vpVRTWnEDNMuqe4QQkIRhAQ5xxAsZEbHgXN6dr/JP4RoJweOAA8Y0NmKl93sDYil2uRAvzuLTmz
	a3eaAKeotJTSMVU0BQQGwsX4bgixVQVpZUA1aKNbv/pi4vBTn
X-Received: by 2002:a05:7300:2148:b0:387:cb1:2214 with SMTP id 5a478bee46e88-389bc5fd6femr8090914eec.22.1796901991897;
        Thu, 10 Dec 2026 03:26:31 -0800 (PST)
Received: from localhost.localdomain ([2804:1b2:aa43:7765:61d0:b481:740e:d1ea])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389be5382fcsm16600683eec.0.2026.12.10.03.26.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 03:26:31 -0800 (PST)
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
Subject: [PATCH v4 2/3] phy: sun4i-usb: clear SIDDQ before the PHY reset on A733
Date: Thu, 10 Dec 2026 08:25:56 -0300
Message-ID: <20261210112557.36960-3-vinicius.eduardo.pedrosa@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261210112557.36960-1-vinicius.eduardo.pedrosa@gmail.com>
References: <20261210112557.36960-1-vinicius.eduardo.pedrosa@gmail.com>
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

