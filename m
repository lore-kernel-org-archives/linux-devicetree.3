Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797161119;
	b=Az/9StsapyHYGQast/kxuWEiphmXb2NTtkfuolIY5v6uBOfDGVgikP2CkOQ1qr7J7xPI
	 ewdWWDxSQwJKN05fDUDKB/V8tT53lOWdYfDoZiynyj+6Taz9bQsqzVngHsi1YQIKdTnX+
	 O5xt9l31yDb6GVGf6HQCYuWIkWf7bTU8MgY6H7h+Tnj1aozo5avEccwhTdUlRhR/l+ymS
	 woaHpYe2Ax4sDBYZslGyfZbzj3Y2TDYhdDOXeHp7pj+lHZfZ3gvjjRwryrK9N9hQKqppA
	 IIuBv1FItJsTonTdzlS0lnMGL7MhhFIHHbdKZtL/9OvatayAa0lkmyggNmpDnYVReIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797161119;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=i7qL8j9LJW2YW3DhnE37FkkSfxJtHixuSiDkpm794sw=;
	b=VGpzdRk1u5YNInWVfwSjKt458mstV1jO4MpjHdYNF1ynY0f2jHiHTm7/JItwyPJiLJgj
	 9wwG2EJcq6xF0wUSLD7GeYrWowEJry9chGtoOdOcEBpEeqJrj7Ub+rDH6zgv/JMjbZKuR
	 nQvRapZf7NcpsqpShaGlX4kclBE3sdgnTuYEwWZ2Lxer6Gz7iG7CNKT27qRDm+yzS5enx
	 IquupsqZOmG12T7Zxxvyo2XIYorUtuO6We/av+2sEO9hb+YCTi+c5eFNnmBMyJ3xdZJ6c
	 QRUsjUlf+pwY2SiYPJ0Ddmz/J+P32bzIAkalAF95mahGzAxQ9NHwf0Cc2RcJQ4aO83Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81EB3606A6A9
	for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 11:25:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81EB3606A6A9
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4aa5833c263so1808336f8f.2
        for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 03:25:19 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797161118; x=1797765918;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=i7qL8j9LJW2YW3DhnE37FkkSfxJtHixuSiDkpm794sw=;
        b=MP/c9tEXgFzl97LuofmN5psAXpS+fiBvj9u+5Jxs42Dy3A9UjVKS5HgE2J4CL0pEmu
         eooZ8RQ5itcJuxjtrlA6TG7evu05gE5QyWg9B7glyNcV6XvWZRbv3e7bsWdiKwRNQ8SL
         cR7LZthcn/HNd2rPSwLJqnA6cH2IkXlIQvkc6A/lxGHpAkrS95/oq3WTLnB9vUYje1Mf
         spbd7uD8B9py+ywj3I1scmBBwLcc+4Neyxj+oPnublth/zxlVCvuVD8kvKWqaiwIiEc6
         ciNtfr9nGPmgKgaojsnXlnFMmc7fWIJVwLIJ0bgm3zNYv/FemTdlD1RNYStA7cm9uYrE
         2NjA==
X-Forwarded-Encrypted: i=1; AL+hErFXZ5UGqghwEqBAJus9qNL4KfOe/CvzMl9Jga0hD64fpQhA2i9WRsNzHkHkFTSYEiXbQ3Qy1t9rvSYE@vger.kernel.org
X-Gm-Message-State: AB4q+uGDWPwZFnozUVvAzUFnWu5yONcYa8EDZN49Ix6WomhT6qADfb+e
	2Peqnf9Dx4UmClOTZYzapM2cNP32Qy/OTROQcbB/cxtdDC/LmKbmhD+V
X-Gm-Gg: AZFdTZcOjoorBC4TKcBOVFkJqpkzoiMxm9DfoTVcXAWXSZ1/7PFjuyLg0ZDvtn2DJ9T
	ul9pjzRxG2zxlUSC7QiioISDistXWBt0Dl/oy57Ay+p7jghVjLCX8O5kK+EuAuaucbYZHqWpD2W
	hOX3wKoUYcBcqZcXa2GspKeRAgvRtPOGjMZdPY2t/ZvHUHkqFccyWJKTnfamtNLhG/iXOkSbi7S
	bHWYY25x5rrc1mCWTvYPEblGCugaotxeOqoX99VyQC9soa0RSt4ZgX0kJ/tYpTOzv0MJH5bgFwD
	5RijuzE7AH+7+KF+hL5OGVeRWemmQVlfZsBxUBNsfznwlzXQBbeZMfTxnjzJw6Z5Cgcw+UaIo8S
	xceIGHiUrsxPUxAWzxI3eZa/Mk7KQoJRtdoaslxB5Qjxw1MNUIdMmGjV8aOWDPSTsFBDwX9mmVF
	80BAZdCnc2fG0VneWZbgGeJpsKoV6BUMxdqx5kAprZV/yA4mPEUkjD/Oj395qaMXv09NR1/ygG7
	e9m9nE0isxLHZIRRe/vj2G/WGfMM46VcdiSp0ziRexGRD2Dn20EH17qvnVc2R8SLmNEt5NV1ft2
	trcOsh7/Fjh5YA6QowqgK2H/xD+OCinHv51tWraYyinBdWmUKdI9X3QvkFe/DZ2sFf6n3OgFduQ
	NigjadjJQtaXiYdxOlL4bmuhq
X-Received: by 2002:a05:6000:2484:b0:4d0:6857:b96a with SMTP id ffacd0b85a97d-4e55824026dmr4732271f8f.16.1797161118014;
        Sun, 13 Dec 2026 03:25:18 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64c2093d2sm3651464f8f.14.2026.12.13.03.25.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 03:25:17 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Vinod Koul <vkoul@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Mathias Nyman <mathias.nyman@intel.com>,
	Stephen Boyd <sboyd@kernel.org>
Cc: Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org,
	linux-phy@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 08/10] phy: amlogic: phy-meson-g12a-usb3-pcie: add T7 support
Date: Sun, 13 Dec 2026 11:25:07 +0000
Message-ID: <20261213112510.961141-9-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213112510.961141-1-tanure@linux.com>
References: <20261213112510.961141-1-tanure@linux.com>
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

USB 3 devices on the Amlogic T7 only connect at high speed. The chip
has the G12A USB3 + PCIe combo PHY, but nothing sets it up.

The G12A sequence alone is not enough on the T7. The PHY must be held
in reset and released, the way the vendor driver does. The USB 3 lane
also needs its reference clock, spread spectrum and transmit levels set
in the USB control registers, and two analog settings differ from the
G12A.

Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>
Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 .../phy/amlogic/phy-meson-g12a-usb3-pcie.c    | 108 +++++++++++++++++-
 1 file changed, 103 insertions(+), 5 deletions(-)

diff --git a/drivers/phy/amlogic/phy-meson-g12a-usb3-pcie.c b/drivers/phy/amlogic/phy-meson-g12a-usb3-pcie.c
index f94c08b17267..de65c9b2d2b6 100644
--- a/drivers/phy/amlogic/phy-meson-g12a-usb3-pcie.c
+++ b/drivers/phy/amlogic/phy-meson-g12a-usb3-pcie.c
@@ -10,6 +10,7 @@
 #include <linux/bitfield.h>
 #include <linux/bitops.h>
 #include <linux/clk.h>
+#include <linux/delay.h>
 #include <linux/module.h>
 #include <linux/of.h>
 #include <linux/phy/phy.h>
@@ -50,22 +51,50 @@
 	#define PHY_R5_PHY_CR_ACK				BIT(16)
 	#define PHY_R5_PHY_BS_OUT				BIT(17)
 
+#define PHY_R6							0x18
+	#define PHY_R6_SEL					GENMASK(18, 17)
+
+#define USB_R3							0x0c
+	#define USB_R3_P30_REF_SSP_EN				BIT(13)
+	#define USB_R3_P31_PCS_TX_DEEMPH_3P5DB			GENMASK(25, 20)
+
+#define USB_R7							0x1c
+	#define USB_R7_P31_SSC_EN				BIT(0)
+	#define USB_R7_P31_SSC_RANGE				GENMASK(3, 1)
+	#define USB_R7_P31_PCS_TX_DEEMPH_6DB			GENMASK(21, 16)
+	#define USB_R7_P31_PCS_TX_SWING_FULL			GENMASK(31, 25)
+
 #define PCIE_RESET_DELAY					500
 
+enum phy_g12a_usb3_pcie_soc {
+	PHY_G12A_USB3_PCIE_G12A,
+	PHY_G12A_USB3_PCIE_T7,
+};
+
 struct phy_g12a_usb3_pcie_priv {
 	struct regmap		*regmap;
 	struct regmap		*regmap_cr;
+	struct regmap		*regmap_usb;
 	struct clk		*clk_ref;
 	struct reset_control	*reset;
 	struct phy		*phy;
 	unsigned int		mode;
+	enum phy_g12a_usb3_pcie_soc soc;
 };
 
 static const struct regmap_config phy_g12a_usb3_pcie_regmap_conf = {
 	.reg_bits = 8,
 	.val_bits = 32,
 	.reg_stride = 4,
-	.max_register = PHY_R5,
+	.max_register = PHY_R6,
+};
+
+static const struct regmap_config phy_t7_usb3_regmap_conf = {
+	.name = "usb",
+	.reg_bits = 8,
+	.val_bits = 32,
+	.reg_stride = 4,
+	.max_register = USB_R7,
 };
 
 static int phy_g12a_usb3_pcie_cr_bus_addr(struct phy_g12a_usb3_pcie_priv *priv,
@@ -193,12 +222,57 @@ static const struct regmap_config phy_g12a_usb3_pcie_cr_regmap_conf = {
 	.disable_locking = true,
 };
 
+static int phy_t7_usb3_reset(struct phy_g12a_usb3_pcie_priv *priv)
+{
+	int ret;
+
+	ret = reset_control_assert(priv->reset);
+	if (ret)
+		return ret;
+
+	usleep_range(100, 200);
+
+	ret = reset_control_deassert(priv->reset);
+	if (ret)
+		return ret;
+
+	usleep_range(100, 200);
+
+	return 0;
+}
+
+static void phy_t7_usb3_setup(struct phy_g12a_usb3_pcie_priv *priv)
+{
+	regmap_update_bits(priv->regmap, PHY_R6, PHY_R6_SEL,
+			   FIELD_PREP(PHY_R6_SEL, 2));
+
+	regmap_update_bits(priv->regmap_usb, USB_R3, USB_R3_P30_REF_SSP_EN,
+			   USB_R3_P30_REF_SSP_EN);
+
+	regmap_update_bits(priv->regmap_usb, USB_R7,
+			   USB_R7_P31_SSC_EN | USB_R7_P31_SSC_RANGE |
+			   USB_R7_P31_PCS_TX_DEEMPH_6DB |
+			   USB_R7_P31_PCS_TX_SWING_FULL,
+			   USB_R7_P31_SSC_EN |
+			   FIELD_PREP(USB_R7_P31_SSC_RANGE, 2) |
+			   FIELD_PREP(USB_R7_P31_PCS_TX_DEEMPH_6DB, 0x20) |
+			   FIELD_PREP(USB_R7_P31_PCS_TX_SWING_FULL, 127));
+
+	regmap_update_bits(priv->regmap_usb, USB_R3,
+			   USB_R3_P31_PCS_TX_DEEMPH_3P5DB,
+			   FIELD_PREP(USB_R3_P31_PCS_TX_DEEMPH_3P5DB, 0x15));
+}
+
 static int phy_g12a_usb3_init(struct phy *phy)
 {
 	struct phy_g12a_usb3_pcie_priv *priv = phy_get_drvdata(phy);
+	bool t7 = priv->soc == PHY_G12A_USB3_PCIE_T7;
 	int data, ret;
 
-	ret = reset_control_reset(priv->reset);
+	if (t7)
+		ret = phy_t7_usb3_reset(priv);
+	else
+		ret = reset_control_reset(priv->reset);
 	if (ret)
 		return ret;
 
@@ -208,6 +282,9 @@ static int phy_g12a_usb3_init(struct phy *phy)
 			   PHY_R0_PCIE_USB3_SWITCH,
 			   PHY_R0_PCIE_USB3_SWITCH);
 
+	if (t7)
+		phy_t7_usb3_setup(priv);
+
 	/*
 	 * WORKAROUND: There is SSPHY suspend bug due to
 	 * which USB enumerates
@@ -219,7 +296,8 @@ static int phy_g12a_usb3_init(struct phy *phy)
 	if (ret)
 		return ret;
 
-	ret = regmap_update_bits(priv->regmap_cr, 0x1010, 0xff0, 20);
+	ret = regmap_update_bits(priv->regmap_cr, 0x1010, 0xff0,
+				 t7 ? 0x20 : 20);
 	if (ret)
 		return ret;
 
@@ -272,7 +350,7 @@ static int phy_g12a_usb3_init(struct phy *phy)
 
 	regmap_update_bits(priv->regmap, PHY_R1,
 			PHY_R1_PHY_LOS_BIAS | PHY_R1_PHY_LOS_LEVEL,
-			FIELD_PREP(PHY_R1_PHY_LOS_BIAS, 4) |
+			FIELD_PREP(PHY_R1_PHY_LOS_BIAS, t7 ? 5 : 4) |
 			FIELD_PREP(PHY_R1_PHY_LOS_LEVEL, 9));
 
 	return 0;
@@ -402,6 +480,19 @@ static int phy_g12a_usb3_pcie_probe(struct platform_device *pdev)
 	if (IS_ERR(priv->regmap))
 		return PTR_ERR(priv->regmap);
 
+	priv->soc = (uintptr_t)of_device_get_match_data(dev);
+
+	if (priv->soc == PHY_G12A_USB3_PCIE_T7) {
+		base = devm_platform_ioremap_resource(pdev, 1);
+		if (IS_ERR(base))
+			return PTR_ERR(base);
+
+		priv->regmap_usb = devm_regmap_init_mmio(dev, base,
+							 &phy_t7_usb3_regmap_conf);
+		if (IS_ERR(priv->regmap_usb))
+			return PTR_ERR(priv->regmap_usb);
+	}
+
 	priv->regmap_cr = devm_regmap_init(dev, NULL, priv,
 					   &phy_g12a_usb3_pcie_cr_regmap_conf);
 	if (IS_ERR(priv->regmap_cr))
@@ -428,7 +519,14 @@ static int phy_g12a_usb3_pcie_probe(struct platform_device *pdev)
 }
 
 static const struct of_device_id phy_g12a_usb3_pcie_of_match[] = {
-	{ .compatible = "amlogic,g12a-usb3-pcie-phy", },
+	{
+		.compatible = "amlogic,g12a-usb3-pcie-phy",
+		.data = (void *)PHY_G12A_USB3_PCIE_G12A,
+	},
+	{
+		.compatible = "amlogic,t7-usb3-pcie-phy",
+		.data = (void *)PHY_G12A_USB3_PCIE_T7,
+	},
 	{ },
 };
 MODULE_DEVICE_TABLE(of, phy_g12a_usb3_pcie_of_match);
-- 
2.56.1

