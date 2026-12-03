Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.107
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796286966;
	b=DGAClr7yTE+M+RkVzLIfa9p5WJEK4IIOjD5yZ+oziYiTUB7Qk6Ppnx+e/RhD9tfXAp/u
	 2PSHbZzDf+KM7Gf2sCPtV1wyWZic59AlcmGdjrX//8BRVIlbI8cu9DuGSyHq2QGb3bWnj
	 o1VWvsah24QyxRqI5xCWcrUpwvS3NLjK3/U+Uvq5RiJmok1C5BGe9pfbK9Ni0off9cxRL
	 cZdiZWrtCCxIye+RhxVfvVh6hdCHkFLMlZGu9I69Jcy2COf4e3WPOSwWh77k4RGAcwTN6
	 +w2vZeZdZxqC3AEjgi6sX8uQqI3GSCgLhsNPAAu8pKYppxFuzJ1728bZv2s3BpIv6hw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796286966;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy:X-EOPAttributedMessage:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=ABrmet6KG0fwmG52AE4Z69oRY4GZmzH+ZepHdgtDl60=;
	b=yeqGagB/BMo1n/jpvoHZYOQpvEwohtUI7k+X6QUxmfSvMYZnxlvQUdidNTUy4F8k3VfX
	 hCLUOS7wCT+uvjkm1NKTpkm3Njn0KbIAET1sGArWTrnr/6Ec7+O0iazPU5nfMh85NjuQs
	 WMDfEg0K/d1VK0wWOpZPMe502rwBGtRqO+8BINhAQVt3j6fxol0jd6Us6txFxl1JnH/zD
	 4cxbvZm26LRPynJ6LWsALv3GIjqJYaGClqiws3+kS0LA4flNYznlGz/AfbheJD3IH0TLw
	 MZ/s1QY0MoDwPV7503UZE6/3sgFHENggtrE/Fgunz5XLzkBaWZ840pxh47XstDhPmMQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=phytec.de;
	spf=pass smtp.mailfrom=phytec.de;
	dkim=pass header.d=phytec.de header.i=@phytec.de header.a=rsa-sha256 header.s=selector2 header.b=CSwKMynG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.107
Received: from AM0PR83CU005.outbound.protection.outlook.com (mail-westeuropeazon11020107.outbound.protection.outlook.com [52.101.69.107])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F8A3606A32C
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 08:36:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F8A3606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=phytec.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=phytec.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=phytec.de header.i=@phytec.de header.a=rsa-sha256 header.s=selector2 header.b=CSwKMynG
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=kS3Dca2Vzsu6jvAkhOvLxgAD/WUjLlYZZ13ZUCe3GYfK/5jOa3Xzqo3I4HVmt7+dH7GQhTP/VaxC9f3rKgTgimxEeGjGqCb6LQ5iMIV6ohNnUtSWasPGeyer+xPF0LIPElknqaNwVTHsAIKzOELccxIF1iJHYokYpP69pKZlbg4GqcGlpAE4Z+LeMmnYVhWfLJi2yeFaaYdQISy0CRlLLoE74EsD9XnG15qdkQdnGiadA0JmEu6dX6CXlgaAYWAWBsfPeEznAsBnBvJri+L+BqdcTy1NsO6umM1kxGY7sHIw6pYKZ+gSYCmNDNekqJcNuEXW9v6uZ+C2weba++RL0A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ABrmet6KG0fwmG52AE4Z69oRY4GZmzH+ZepHdgtDl60=;
 b=IGi445HdlfuDia2io+PFb2/Cui5SLIHb5AVQp83dNDaYZLNoZR5G+2EiaHS0syYe/vRIw1eBMHKhViXzpjqIDNpfCpJALyCGExnX0CnRxpnxc4gvHmpzenp/8ehbvcwJSmz2sGAaxrehOx7I8P1beKD/F/sV7mb95gMqnN6lCelPrBTnSoPo27NfdWa3wck/F3iRgUisXigoCnaTI9/rxfw8AUYxzL6GgFInulY6+w4fj3PnUwsiZhpQdhiWfRCiyoYpAiOumSkI4p+VuFW4HvFVm9myzwRrMPHq5qXijK/p9hXn0aqb2KquuEaxxg6akqgKl44/xxZPPSP11O/tKg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 91.26.50.189) smtp.rcpttodomain=lists.infradead.org smtp.mailfrom=phytec.de;
 dmarc=fail (p=quarantine sp=quarantine pct=100) action=quarantine
 header.from=phytec.de; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=phytec.de;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ABrmet6KG0fwmG52AE4Z69oRY4GZmzH+ZepHdgtDl60=;
 b=CSwKMynGYbbwzsNtfKIQqbij+CMfAN/B7C2F2icvGsCEuqtAJ2qAxmeAYG99lqMqTDdcoe0lEkeUb+YtohjTWsujC5KaculH93QxMCzDlTXMAkYGkmYS3gpHhAEOtLbEdw2AWOppSvd75aAFEU/NS6F+WyuoLU9SQhWMuRNnoOvzrKMN4ORrRVAwDCFQlk8Fa6FxYbkvpbbV+0asEq3O16R35Hp72GpTnxI3KEGlpScb7exVnr0cuAjdRDJpB90WJHESyP0LNshV9N19lZKv7n3EfZeoV6hIjK++TAcVVRp69WNSmQgKBSCf9tyqdbbvoPO89DMQS+4V5lYIyeD0mA==
Received: from PAZP264CA0136.FRAP264.PROD.OUTLOOK.COM (2603:10a6:102:1f8::6)
 by GVX0PFFFD4575A7.EURP195.PROD.OUTLOOK.COM (2603:10a6:158:401::7eb) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Thu, 3 Dec
 2026 08:35:58 +0000
Received: from MAD0EPF000008B3.eurprd04.prod.outlook.com
 (2603:10a6:102:1f8:cafe::4f) by PAZP264CA0136.outlook.office365.com
 (2603:10a6:102:1f8::6) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.12 via Frontend Transport; Thu, 3
 Dec 2026 08:35:58 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 91.26.50.189) smtp.mailfrom=phytec.de; dkim=none (message not signed)
 header.d=none;dmarc=fail action=quarantine header.from=phytec.de;
Received-SPF: Fail (protection.outlook.com: domain of phytec.de does not
 designate 91.26.50.189 as permitted sender) receiver=protection.outlook.com;
 client-ip=91.26.50.189; helo=Postix.phytec.de;
Received: from Postix.phytec.de (91.26.50.189) by
 MAD0EPF000008B3.mail.protection.outlook.com (10.167.241.135) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.662.3 via Frontend Transport; Thu, 3 Dec 2026 08:35:58 +0000
Received: from llp-stoidner.phytec.de (172.25.39.157) by Postix.phytec.de
 (172.25.0.11) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 3 Dec
 2026 09:35:57 +0100
From: Christoph Stoidner <c.stoidner@phytec.de>
To: <linux-arm-kernel@lists.infradead.org>
CC: Christoph Stoidner <c.stoidner@phytec.de>, <Kr.Struzyna@phytec.de>,
	<devicetree@vger.kernel.org>
Subject: [PATCH 2/2] arm64: dts: freescale: Add PHYTEC phyFLEX-i.MX 93 support
Date: Thu, 3 Dec 2026 09:35:29 +0100
Message-ID: <20261203083529.22273-2-c.stoidner@phytec.de>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203083529.22273-1-c.stoidner@phytec.de>
References: <20261203083529.22273-1-c.stoidner@phytec.de>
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
Content-Type: text/plain
X-ClientProxiedBy: Postix.phytec.de (172.25.0.11) To Postix.phytec.de
 (172.25.0.11)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MAD0EPF000008B3:EE_|GVX0PFFFD4575A7:EE_
X-MS-Office365-Filtering-Correlation-Id: 808347b1-dad3-4272-8f95-08df51187441
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|376014|36860700016|23010399003|1800799024|11063799006|6133799003|18002099003|22082099003|3023799007|10067099003|56012099006|261022115727099003|261102123227099003|261028144727099003|261026140227099003|261022075727099003|261021121427099003|261021135927099003|261026130827099003|261022113327099003|261022105027099003|261021130227099003|261021133027099003|261026121527099003|261009223027099003|261026135527099003|261021123027099003|261009221727099003|261009221227099003|261009223327099003|261009220027099003;
X-Microsoft-Antispam-Message-Info:
	djcIEAk0N0bcvcMxKSbPwZo9ASGedS4qydBSAcFHLOKIzbpn8uB8faIgjBUq8RiihAEklwQGAPKiFxceCOOrLCzzTMJ0+i2oJirIT2aEZ8aSG8NF9IoTftgaCD/5GmugcJbeLnf2jHq/lGlgtLg85prY0N+7zR1odFlVfEX9yK2eb+VvUMCqhTzuLDf2E6WVUED0lK66pE2NWSyJY+IIOCihfQMTj0ZG4TPg9cCxDFnSKr4fP8ws16z/pnm7fr+8G9mTU+WXU0cB6y/XaTKG06XAATLkD5S1kNOEMDVeVsATTclE4OmRqk/3s5wtSEd/n9lTYjx+lWc9Yi7TaC9mgkDKKuF+FGB3yaYFW9QsmsiG9tHXY4gCvzzF/2IpIORzok3IF2q+xaJq5ycQpUk04Cw3FNiVrTLdFi5Bp4m5y5YtUTSLohnuGC5xJ0/KL78anYNumihqXUSZYlIB0JKlyw85Fhwq4qm7IrpEU/CYdjKJJuya2Q71Hq1YFhNErr7IsI4NO5jdrxkwIP0AMlByFCAfuF3Ogi6K9gSXI2zBQVb0pdWdXNhEXwRDXUo7qRHJLY2z8EAi5vxIAZ1cdua4IDtDS9qErqyLpQqSEXcpWctlmi7WE+0InbWyqMhG4xQF0fEUPZiFYHuMo6e5WgvG0uzh7x07jBEJGtDL4Z4oz4Q=
X-Forefront-Antispam-Report:
	CIP:91.26.50.189;CTRY:DE;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:Postix.phytec.de;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(376014)(36860700016)(23010399003)(1800799024)(11063799006)(6133799003)(18002099003)(22082099003)(3023799007)(10067099003)(56012099006)(261022115727099003)(261102123227099003)(261028144727099003)(261026140227099003)(261022075727099003)(261021121427099003)(261021135927099003)(261026130827099003)(261022113327099003)(261022105027099003)(261021130227099003)(261021133027099003)(261026121527099003)(261009223027099003)(261026135527099003)(261021123027099003)(261009221727099003)(261009221227099003)(261009223327099003)(261009220027099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	PntnLwyMv//BV3eM0GawMnc+Q4SuBHiJjlr+26VYi55zrHZiZdcgsyuWQpZqX8V+2OdPv/UwDpMVMpG5nou3DiirrBCnUhlaIDhvhOKn8CdpKFpolJ+Wgb7qwVgrmFGKxV6SfIevOybvFSFHXF07ZM/gUkZrFyL7jwE9CPg/ieLbQqwROh6jZM+L8eFCqVE60MZqb7klYQXGNojaDdxcwH2r0+aQOmefIbi/ffsIvoJYSdMs8KiQWdBFW8oWGXLzEAPKEjvjtWgkfmzM9t+gXH4yp8nM/3OOMLt6JKoJio/koFwGgrSbmCNfk1plTgLG7MMCHCxBpSUPxWjs5i3rclZ5+U3QlpnvB07pebbi6XDKjtkvhOa36nC5QWkMbGrF+teN7GxDuw0DL+Q9xAqeJekAQHJOevT+v5gkO6HAjCcS06gcWHJ/C7QjeyXsmlAB
X-OriginatorOrg: phytec.de
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 08:35:58.0544
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 808347b1-dad3-4272-8f95-08df51187441
X-MS-Exchange-CrossTenant-Id: e609157c-80e2-446d-9be3-9c99c2399d29
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e609157c-80e2-446d-9be3-9c99c2399d29;Ip=[91.26.50.189];Helo=[Postix.phytec.de]
X-MS-Exchange-CrossTenant-AuthSource:
	MAD0EPF000008B3.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GVX0PFFFD4575A7

Add initial support for PHYTEC phyFLEX-i.MX 93 Libra board based on the
PHYTEC phyFLEX-i.MX93 SOM (System-on-Module).

Supported features:
 * Ethernet 1 and 2
 * Heartbeat LED and RGB LEDs
 * I2C with slaves RTC and Temperature sensor
 * Factory and User EEPROMs (SOM and Carrier Board)
 * eMMC and SD-card
 * UARTs
 * PWM
 * ADC
 * SPI with TPM
 * QSPI flash
 * GPIO expanders
 * USB
 * CAN

Cc: Kr.Struzyna@phytec.de
Cc: devicetree@vger.kernel.org
Signed-off-by: Christoph Stoidner <c.stoidner@phytec.de>
---
 arch/arm64/boot/dts/freescale/Makefile        |   1 +
 .../freescale/imx93-phyflex-fpsc-g-som.dtsi   | 722 ++++++++++++++++++
 .../dts/freescale/imx93-phyflex-libra-rdk.dts | 494 ++++++++++++
 3 files changed, 1217 insertions(+)
 create mode 100644 arch/arm64/boot/dts/freescale/imx93-phyflex-fpsc-g-som.dtsi
 create mode 100644 arch/arm64/boot/dts/freescale/imx93-phyflex-libra-rdk.dts

diff --git a/arch/arm64/boot/dts/freescale/Makefile b/arch/arm64/boot/dts/freescale/Makefile
index 5f6aa5e78548..97cd30dfd838 100644
--- a/arch/arm64/boot/dts/freescale/Makefile
+++ b/arch/arm64/boot/dts/freescale/Makefile
@@ -1006,6 +1006,7 @@ dtb-$(CONFIG_ARCH_MXC) += imx93-lino-verdin-dev-nau8822-btl.dtb
 dtb-$(CONFIG_ARCH_MXC) += imx93-lino-verdin-dev.dtb
 dtb-$(CONFIG_ARCH_MXC) += imx93-phyboard-nash.dtb
 dtb-$(CONFIG_ARCH_MXC) += imx93-phyboard-segin.dtb
+dtb-$(CONFIG_ARCH_MXC) += imx93-phyflex-libra-rdk.dtb
 
 imx93-lino-verdin-dev-nau8822-btl-dtbs += imx93-lino-verdin-dev.dtb imx-tdx-nau8822-btl.dtbo
 imx93-phyboard-nash-jtag-dtbs += imx93-phyboard-nash.dtb imx93-phyboard-nash-jtag.dtbo
diff --git a/arch/arm64/boot/dts/freescale/imx93-phyflex-fpsc-g-som.dtsi b/arch/arm64/boot/dts/freescale/imx93-phyflex-fpsc-g-som.dtsi
new file mode 100644
index 000000000000..61e675aaebdd
--- /dev/null
+++ b/arch/arm64/boot/dts/freescale/imx93-phyflex-fpsc-g-som.dtsi
@@ -0,0 +1,722 @@
+// SPDX-License-Identifier: (GPL-2.0+ OR MIT)
+/*
+ * Copyright (C) 2026 PHYTEC Messtechnik GmbH
+ * Christoph Stoidner <c.stoidner@phytec.de>
+ *
+ * Product homepage:
+ * https://www.phytec.eu/en/produkte/system-on-modules/phyflex-imx-91/93-fpsc/
+ */
+
+#include <dt-bindings/leds/common.h>
+
+#include "imx93.dtsi"
+
+/{
+	model = "PHYTEC phyFLEX-i.MX93";
+	compatible = "phytec,imx93-phyflex-fpsc-g", "fsl,imx93";
+
+	aliases {
+		/* FPSC alias definitions */
+		/delete-property/ ethernet0;
+		ethernet1 = &fec;
+		ethernet2 = &eqos;
+		/delete-property/ i2c0;
+		i2c1 = &lpi2c3;
+		i2c2 = &lpi2c1;
+		i2c3 = &lpi2c2;
+		pwm1 = &tpm3;
+		pwm2 = &tpm4;
+		/delete-property/ serial0;
+		serial1 = &lpuart6;
+		serial2 = &lpuart2;
+		serial3 = &lpuart1;
+		spi0 = &flexspi1;
+		spi1 = &lpspi6;
+		spi2 = &lpspi3;
+	};
+
+	reg_usdhc2_vmmc: regulator-usdhc2 {
+		compatible = "regulator-fixed";
+		gpio = <&gpio3 7 GPIO_ACTIVE_HIGH>;
+		enable-active-high;
+		pinctrl-names = "default";
+		pinctrl-0 = <&pinctrl_reg_usdhc2_vmmc>;
+		regulator-name = "VCC_SD";
+		regulator-max-microvolt = <3300000>;
+		regulator-min-microvolt = <3300000>;
+	};
+
+	reserved-memory {
+		ranges;
+		#address-cells = <2>;
+		#size-cells = <2>;
+
+		linux,cma {
+			compatible = "shared-dma-pool";
+			reusable;
+			alloc-ranges = <0 0x80000000 0 0x40000000>;
+			size = <0 0x10000000>;
+			linux,cma-default;
+		};
+
+		ele_reserved: ele-reserved@a4120000 {
+			compatible = "shared-dma-pool";
+			reg = <0 0xa4120000 0 0x100000>;
+			no-map;
+		};
+	};
+
+	leds {
+		compatible = "gpio-leds";
+		pinctrl-names = "default";
+		pinctrl-0 = <&pinctrl_leds>;
+
+		led-0 {
+			color = <LED_COLOR_ID_GREEN>;
+			function = LED_FUNCTION_HEARTBEAT;
+			gpios = <&gpio3 26 GPIO_ACTIVE_HIGH>;
+			linux,default-trigger = "heartbeat";
+		};
+	};
+
+	reg_vdda_1v8: regulator-vdda-1v8 {
+		compatible = "regulator-fixed";
+		regulator-name = "VDDA_1V8";
+		regulator-min-microvolt = <1800000>;
+		regulator-max-microvolt = <1800000>;
+		vin-supply = <&buck5>;
+	};
+};
+
+/* ADC */
+&adc1 {
+	vref-supply = <&reg_vdda_1v8>;
+};
+
+/* FPSC ENET2 */
+&eqos {
+	pinctrl-names = "default";
+	pinctrl-0 = <&pinctrl_eqos>;
+	phy-mode = "rgmii-id";
+	phy-handle = <&ethphy1>;
+};
+
+/* FPSC ENET1 */
+&fec {
+	pinctrl-names = "default";
+	pinctrl-0 = <&pinctrl_fec>;
+	phy-mode = "rgmii-id";
+	phy-handle = <&ethphy0>;
+	fsl,magic-packet;
+	status = "okay";
+
+	mdio: mdio {
+		clock-frequency = <5000000>;
+		#address-cells = <1>;
+		#size-cells = <0>;
+
+		ethphy0: ethernet-phy@0 {
+			compatible = "ethernet-phy-ieee802.3-c22";
+			reg = <0>;
+			interrupt-parent = <&gpio4>;
+			interrupts = <28 IRQ_TYPE_LEVEL_LOW>;
+			ti,clk-output-sel = <DP83867_CLK_O_SEL_OFF>;
+			ti,fifo-depth = <DP83867_PHYCR_FIFO_DEPTH_4_B_NIB>;
+			ti,rx-internal-delay = <DP83867_RGMIIDCTL_1_50_NS>;
+			ti,tx-internal-delay = <DP83867_RGMIIDCTL_1_75_NS>;
+		};
+	};
+};
+
+/* FPSC GPIO */
+&gpio1 {
+	gpio-line-names = "I2C1_SCL", "I2C1_SDA", "I2C2_SCL", "I2C2_SDA", "",
+			  "", "", "", "", "",
+			  "USB2_PWR_EN", "USB2_nOC", "", "", "PMIC_IRQ_B";
+};
+
+/* FPSC GPIO */
+&gpio2 {
+	gpio-line-names = "SPI6_CS", "", "", "", "",
+			  "", "", "", "SPI3_CS", "",
+			  "", "", "", "", "GPIO1",
+			  "GPIO2", "", "", "", "",
+			  "", "", "GPIO3", "GPIO4", "USB1_PWR_EN",
+			  "", "", "", "I2C3_SDA", "I2C3_SCL";
+	pinctrl-0 = <&pinctrl_gpio2>;
+	pinctrl-names = "default";
+};
+
+/* FPSC GPIO */
+&gpio3 {
+	gpio-line-names = "SD2_CD_B", "", "", "", "",
+			  "", "", "SD2_nRESET", "", "",
+			  "", "", "", "", "",
+			  "", "", "", "", "",
+			  "", "", "", "", "",
+			  "", "Heartbeat_LED", "USB1_nOC";
+};
+
+/* FPSC GPIO */
+&gpio4 {
+	gpio-line-names = "", "RGMII2_nINT", "", "", "",
+			  "", "", "", "", "",
+			  "", "", "", "", "",
+			  "", "", "", "", "",
+			  "", "", "", "", "",
+			  "", "", "USB1_OC", "ENET2_nINT", "SD1_RST_B";
+};
+
+/* FPSC I2C2 */
+&lpi2c1 {
+	clock-frequency = <400000>;
+	pinctrl-names = "default", "gpio";
+	pinctrl-0 = <&pinctrl_lpi2c1>;
+	pinctrl-1 = <&pinctrl_lpi2c1_gpio>;
+	scl-gpios = <&gpio1 0 (GPIO_ACTIVE_HIGH | GPIO_OPEN_DRAIN)>;
+	sda-gpios = <&gpio1 1 (GPIO_ACTIVE_HIGH | GPIO_OPEN_DRAIN)>;
+};
+
+/* FPSC I2C3 */
+&lpi2c2 {
+	clock-frequency = <400000>;
+	pinctrl-names = "default", "gpio";
+	pinctrl-0 = <&pinctrl_lpi2c2>;
+	pinctrl-1 = <&pinctrl_lpi2c2_gpio>;
+	scl-gpios = <&gpio1 2 (GPIO_ACTIVE_HIGH | GPIO_OPEN_DRAIN)>;
+	sda-gpios = <&gpio1 3 (GPIO_ACTIVE_HIGH | GPIO_OPEN_DRAIN)>;
+};
+
+/* FPSC I2C1 */
+&lpi2c3 {
+	clock-frequency = <400000>;
+	pinctrl-names = "default", "gpio";
+	pinctrl-0 = <&pinctrl_lpi2c3>;
+	pinctrl-1 = <&pinctrl_lpi2c3_gpio>;
+	scl-gpios = <&gpio2 29 (GPIO_ACTIVE_HIGH | GPIO_OPEN_DRAIN)>;
+	sda-gpios = <&gpio2 28 (GPIO_ACTIVE_HIGH | GPIO_OPEN_DRAIN)>;
+	status = "okay";
+
+	pmic@25 {
+		compatible = "nxp,pca9451a";
+		reg = <0x25>;
+		pinctrl-names = "default";
+		pinctrl-0 = <&pinctrl_pmic>;
+		interrupt-parent = <&gpio1>;
+		interrupts = <14 IRQ_TYPE_LEVEL_LOW>;
+
+		regulators {
+			buck1: BUCK1 {
+				regulator-name = "VDD_SOC";
+				regulator-min-microvolt = <610000>;
+				regulator-max-microvolt = <950000>;
+				regulator-boot-on;
+				regulator-always-on;
+				regulator-ramp-delay = <3125>;
+			};
+
+			buck2: BUCK2 {
+				regulator-name = "VDDQ_0V6";
+				regulator-min-microvolt = <600000>;
+				regulator-max-microvolt = <600000>;
+				regulator-boot-on;
+				regulator-always-on;
+			};
+
+			buck4: BUCK4 {
+				regulator-name = "VDD_3V3";
+				regulator-min-microvolt = <3300000>;
+				regulator-max-microvolt = <3300000>;
+				regulator-boot-on;
+				regulator-always-on;
+			};
+
+			buck5: BUCK5 {
+				regulator-name = "VDD_1V8";
+				regulator-min-microvolt = <1800000>;
+				regulator-max-microvolt = <1800000>;
+				regulator-boot-on;
+				regulator-always-on;
+			};
+
+			buck6: BUCK6 {
+				regulator-name = "VDD_1V1";
+				regulator-min-microvolt = <1100000>;
+				regulator-max-microvolt = <1100000>;
+				regulator-boot-on;
+				regulator-always-on;
+			};
+
+			ldo1: LDO1 {
+				regulator-name = "PMIC_SNVS_1V8";
+				regulator-min-microvolt = <1800000>;
+				regulator-max-microvolt = <1800000>;
+				regulator-boot-on;
+				regulator-always-on;
+			};
+
+			ldo4: LDO4 {
+				regulator-name = "VDD_0V8";
+				regulator-min-microvolt = <800000>;
+				regulator-max-microvolt = <800000>;
+				regulator-boot-on;
+				regulator-always-on;
+			};
+
+			ldo5: LDO5 {
+				regulator-name = "NVCC_SD2";
+				regulator-min-microvolt = <1800000>;
+				regulator-max-microvolt = <3300000>;
+				regulator-boot-on;
+				regulator-always-on;
+			};
+		};
+	};
+
+	temperature-sensor@48 {
+		compatible = "ti,tmp102";
+		reg = <0x48>;
+		#thermal-sensor-cells = <1>;
+	};
+
+	/* factory EEPROM */
+	eeprom@50 {
+		compatible = "atmel,24c32";
+		reg = <0x50>;
+		pagesize = <32>;
+		vcc-supply = <&buck5>;
+	};
+
+	/* User EEPROM */
+	eeprom@51 {
+		compatible = "atmel,24c32";
+		reg = <0x51>;
+		pagesize = <32>;
+		vcc-supply = <&buck5>;
+	};
+
+	/* RTC */
+	i2c_rtc: rtc@52 {
+		compatible = "microcrystal,rv3028";
+		reg = <0x52>;
+		trickle-resistor-ohms = <3000>;
+	};
+};
+
+/* FPSC CAN1 */
+&flexcan1 {
+	pinctrl-names = "default";
+	pinctrl-0 = <&pinctrl_flexcan1>;
+};
+
+/* FPSC CAN2 */
+&flexcan2 {
+	pinctrl-names = "default";
+	pinctrl-0 = <&pinctrl_flexcan2>;
+};
+
+/* FPSC QSPI */
+&flexspi1 {
+	pinctrl-0 = <&pinctrl_flexspi>;
+	pinctrl-names = "default";
+};
+
+/* FPSC SPI2 */
+&lpspi3 {
+	pinctrl-names = "default";
+	pinctrl-0 = <&pinctrl_lpspi3>;
+	cs-gpios = <&gpio2 8 GPIO_ACTIVE_LOW>;
+};
+
+/* FPSC SPI1 */
+&lpspi6 {
+	pinctrl-names = "default";
+	pinctrl-0 = <&pinctrl_lpspi6>;
+	cs-gpios = <&gpio2 0 GPIO_ACTIVE_LOW>;
+	num-cs = <1>;
+};
+
+/* Console */
+&lpuart1 {
+	pinctrl-names = "default";
+	pinctrl-0 = <&pinctrl_uart1>;
+};
+
+/* FPSC UART2 */
+&lpuart2 {
+	pinctrl-names = "default";
+	pinctrl-0 = <&pinctrl_uart2>;
+};
+
+/* FPSC UART1 */
+&lpuart6 {
+	pinctrl-names = "default";
+	pinctrl-0 = <&pinctrl_uart6>;
+};
+
+/* FPSC PWM1 */
+&tpm3 {
+	pinctrl-0 = <&pinctrl_tpm3>;
+	pinctrl-names = "default";
+};
+
+/* FPSC PWM2 */
+&tpm4 {
+	pinctrl-0 = <&pinctrl_tpm4>;
+	pinctrl-names = "default";
+};
+
+/* FPSC USB1 */
+&usbotg1 {
+	pinctrl-0 = <&pinctrl_usbc>;
+	pinctrl-names = "default";
+};
+
+/* FPSC USB2 */
+&usbotg2 {
+	pinctrl-0 = <&pinctrl_usb2>;
+	pinctrl-names = "default";
+};
+
+/* eMMC */
+&usdhc1 {
+	pinctrl-names = "default", "state_100mhz", "state_200mhz";
+	pinctrl-0 = <&pinctrl_usdhc1>;
+	pinctrl-1 = <&pinctrl_usdhc1_100mhz>;
+	pinctrl-2 = <&pinctrl_usdhc1_200mhz>;
+	bus-width = <8>;
+	fsl,strobe-dll-delay-target = <1>;
+	non-removable;
+	no-1-8-v;
+	status = "okay";
+};
+
+/* SD-Card */
+&usdhc2 {
+	pinctrl-names = "default", "state_100mhz", "state_200mhz";
+	pinctrl-0 = <&pinctrl_usdhc2_default>, <&pinctrl_usdhc2_cd>;
+	pinctrl-1 = <&pinctrl_usdhc2_100mhz>, <&pinctrl_usdhc2_cd>;
+	pinctrl-2 = <&pinctrl_usdhc2_200mhz>, <&pinctrl_usdhc2_cd>;
+	cd-gpios = <&gpio3 0 GPIO_ACTIVE_LOW>;
+	vmmc-supply = <&reg_usdhc2_vmmc>;
+	bus-width = <4>;
+	disable-wp;
+	no-mmc;
+	no-sdio;
+};
+
+/* Watchdog */
+&wdog3 {
+	pinctrl-names = "default";
+	pinctrl-0 = <&pinctrl_wdog>;
+	fsl,ext-reset-output;
+	status = "okay";
+};
+
+&iomuxc {
+	pinctrl_eqos: eqosgrp {
+		fsl,pins = <
+			MX93_PAD_ENET1_RD0__ENET_QOS_RGMII_RD0			0x57e
+			MX93_PAD_ENET1_RD1__ENET_QOS_RGMII_RD1			0x57e
+			MX93_PAD_ENET1_RD2__ENET_QOS_RGMII_RD2			0x57e
+			MX93_PAD_ENET1_RD3__ENET_QOS_RGMII_RD3			0x57e
+			MX93_PAD_ENET1_RXC__CCM_ENET_QOS_CLOCK_GENERATE_RX_CLK	0x5fe
+			MX93_PAD_ENET1_RX_CTL__ENET_QOS_RGMII_RX_CTL		0x57e
+			MX93_PAD_ENET1_TD0__ENET_QOS_RGMII_TD0			0x57e
+			MX93_PAD_ENET1_TD1__ENET_QOS_RGMII_TD1			0x57e
+			MX93_PAD_ENET1_TD2__ENET_QOS_RGMII_TD2			0x57e
+			MX93_PAD_ENET1_TD3__ENET_QOS_RGMII_TD3			0x57e
+			MX93_PAD_ENET1_TXC__CCM_ENET_QOS_CLOCK_GENERATE_TX_CLK	0x59e
+			MX93_PAD_ENET1_TX_CTL__ENET_QOS_RGMII_TX_CTL		0x50e
+			MX93_PAD_ENET1_MDIO__GPIO4_IO01				0x1002
+		>;
+	};
+
+	pinctrl_fec: fecgrp {
+		fsl,pins = <
+			MX93_PAD_ENET2_MDC__ENET1_MDC			0x50e
+			MX93_PAD_ENET2_MDIO__ENET1_MDIO			0x502
+			MX93_PAD_ENET2_RD0__ENET1_RGMII_RD0		0x37e
+			MX93_PAD_ENET2_RD1__ENET1_RGMII_RD1		0x37e
+			MX93_PAD_ENET2_RD2__ENET1_RGMII_RD2		0x37e
+			MX93_PAD_ENET2_RD3__ENET1_RGMII_RD3		0x37e
+			MX93_PAD_ENET2_RXC__ENET1_RGMII_RXC		0x37e
+			MX93_PAD_ENET2_RX_CTL__ENET1_RGMII_RX_CTL	0x57e
+			MX93_PAD_ENET2_TD0__ENET1_RGMII_TD0		0x57e
+			MX93_PAD_ENET2_TD1__ENET1_RGMII_TD1		0x57e
+			MX93_PAD_ENET2_TD2__ENET1_RGMII_TD2		0x51e
+			MX93_PAD_ENET2_TD3__ENET1_RGMII_TD3		0x51e
+			MX93_PAD_ENET2_TXC__ENET1_RGMII_TXC		0x51e
+			MX93_PAD_ENET2_TX_CTL__ENET1_RGMII_TX_CTL	0x50e
+			MX93_PAD_CCM_CLKO3__GPIO4_IO28			0x1002
+		>;
+	};
+
+	pinctrl_gpio2: gpio2grp {
+		fsl,pins = <
+			MX93_PAD_GPIO_IO14__GPIO2_IO14		0x31e	/* GPIO1 */
+			MX93_PAD_GPIO_IO15__GPIO2_IO15		0x31e	/* GPIO2 */
+			MX93_PAD_GPIO_IO22__GPIO2_IO22		0x31e	/* GPIO3 */
+			MX93_PAD_GPIO_IO23__GPIO2_IO23		0x31e	/* GPIO4 */
+		>;
+	};
+
+	pinctrl_leds: ledsgrp {
+		fsl,pins = <
+			MX93_PAD_CCM_CLKO1__GPIO3_IO26		0x11e
+		>;
+	};
+
+	pinctrl_flexcan1: flexcan1grp {
+		fsl,pins = <
+			MX93_PAD_PDM_BIT_STREAM0__CAN1_RX       0x139e
+			MX93_PAD_PDM_CLK__CAN1_TX               0x1382
+		>;
+	};
+
+	pinctrl_flexcan2: flexcan2grp {
+		fsl,pins = <
+			MX93_PAD_GPIO_IO27__CAN2_RX             0x139e
+			MX93_PAD_GPIO_IO25__CAN2_TX             0x1382
+		>;
+	};
+
+	pinctrl_flexspi: flexspigrp {
+		fsl,pins = <
+			MX93_PAD_SD3_CLK__FLEXSPI1_A_SCLK		0x186   /* QSPI_CLK */
+			MX93_PAD_SD3_CMD__FLEXSPI1_A_SS0_B		0x38e   /* QSPI_DATA_0 */
+			MX93_PAD_SD3_DATA0__FLEXSPI1_A_DATA00		0x38e   /* QSPI_DATA_1 */
+			MX93_PAD_SD3_DATA1__FLEXSPI1_A_DATA01		0x38e   /* QSPI_DATA_2 */
+			MX93_PAD_SD3_DATA2__FLEXSPI1_A_DATA02		0x38e   /* QSPI_DATA_3 */
+			MX93_PAD_SD3_DATA3__FLEXSPI1_A_DATA03		0x38e   /* QSPI_DQS */
+		>;
+	};
+
+	pinctrl_lpi2c1: lpi2c1grp {
+		fsl,pins = <
+			MX93_PAD_I2C1_SDA__LPI2C1_SDA           0x40000b9e
+			MX93_PAD_I2C1_SCL__LPI2C1_SCL           0x40000b9e
+		>;
+	};
+
+	pinctrl_lpi2c1_gpio: lpi2c1gpiogrp {
+		fsl,pins = <
+			MX93_PAD_I2C1_SDA__GPIO1_IO01           0x31e
+			MX93_PAD_I2C1_SCL__GPIO1_IO00           0x31e
+		>;
+	};
+
+	pinctrl_lpi2c2: lpi2c2grp {
+		fsl,pins = <
+			MX93_PAD_I2C2_SDA__LPI2C2_SDA		0x40000b9e
+			MX93_PAD_I2C2_SCL__LPI2C2_SCL		0x40000b9e
+		>;
+	};
+
+	pinctrl_lpi2c2_gpio: lpi2c2gpiogrp {
+		fsl,pins = <
+			MX93_PAD_I2C2_SDA__GPIO1_IO03		0x31e
+			MX93_PAD_I2C2_SCL__GPIO1_IO02		0x31e
+		>;
+	};
+
+	pinctrl_lpi2c3: lpi2c3grp {
+		fsl,pins = <
+			MX93_PAD_GPIO_IO28__LPI2C3_SDA		0x40000b9e
+			MX93_PAD_GPIO_IO29__LPI2C3_SCL		0x40000b9e
+		>;
+	};
+
+	pinctrl_lpi2c3_gpio: lpi2c3gpiogrp {
+		fsl,pins = <
+			MX93_PAD_GPIO_IO28__GPIO2_IO28		0x31e
+			MX93_PAD_GPIO_IO29__GPIO2_IO29		0x31e
+		>;
+	};
+
+	pinctrl_lpspi3: lpspi3grp {
+		fsl,pins = <
+			MX93_PAD_GPIO_IO08__GPIO2_IO08		0x386
+			MX93_PAD_GPIO_IO09__LPSPI3_SIN		0x3fe
+			MX93_PAD_GPIO_IO10__LPSPI3_SOUT		0x386
+			MX93_PAD_GPIO_IO11__LPSPI3_SCK		0x386
+		>;
+	};
+
+	pinctrl_lpspi6: lpspi6grp {
+		fsl,pins = <
+			MX93_PAD_GPIO_IO00__GPIO2_IO00		0x386
+			MX93_PAD_GPIO_IO01__LPSPI6_SIN		0x3fe
+			MX93_PAD_GPIO_IO02__LPSPI6_SOUT		0x386
+			MX93_PAD_GPIO_IO03__LPSPI6_SCK		0x386
+		>;
+	};
+
+	pinctrl_pmic: pmicgrp {
+		fsl,pins = <
+			MX93_PAD_SAI1_RXD0__GPIO1_IO14		0x31e
+		>;
+	};
+
+	pinctrl_tpm3: tpm3grp {
+		fsl,pins = <
+			MX93_PAD_GPIO_IO12__TPM3_CH2	0x51e
+		>;
+	};
+
+	pinctrl_tpm4: tpm4grp {
+		fsl,pins = <
+			MX93_PAD_GPIO_IO13__TPM4_CH2	0x51e
+		>;
+	};
+
+	pinctrl_uart1: uart1grp {
+		fsl,pins = <
+			MX93_PAD_UART1_RXD__LPUART1_RX		0x31e
+			MX93_PAD_UART1_TXD__LPUART1_TX		0x37e
+		>;
+	};
+
+	pinctrl_uart2: uart2grp {
+		fsl,pins = <
+			MX93_PAD_UART2_RXD__LPUART2_RX          0x31e
+			MX93_PAD_UART2_TXD__LPUART2_TX          0x37e
+			MX93_PAD_SAI1_TXC__LPUART2_CTS_B        0x31e
+			MX93_PAD_SAI1_TXD0__LPUART2_RTS_B       0x31e
+		>;
+	};
+
+	pinctrl_uart6: uart6grp {
+		fsl,pins = <
+			MX93_PAD_GPIO_IO05__LPUART6_RX          0x31e
+			MX93_PAD_GPIO_IO04__LPUART6_TX          0x37e
+			MX93_PAD_GPIO_IO06__LPUART6_CTS_B       0x31e
+			MX93_PAD_GPIO_IO07__LPUART6_RTS_B       0x31e
+		>;
+	};
+
+	pinctrl_usbc: usbcgrp {
+		fsl,pins = <
+			MX93_PAD_GPIO_IO24__GPIO2_IO24		0x31e   /* USB1_PWR_EN */
+			MX93_PAD_CCM_CLKO2__GPIO3_IO27		0x31e   /* USB1_OC */
+		>;
+	};
+
+	pinctrl_usb2: usb2grp {
+		fsl,pins = <
+			MX93_PAD_PDM_BIT_STREAM1__GPIO1_IO10	0x31e   /* USB2_PWR_EN */
+			MX93_PAD_SAI1_TXFS__GPIO1_IO11		0x31e   /* USB2_OC */
+		>;
+	};
+
+	/* need to config the SION for data and cmd pad, refer to ERR052021 */
+	pinctrl_usdhc1: usdhc1grp {
+		fsl,pins = <
+			MX93_PAD_SD1_CLK__USDHC1_CLK		0x119e
+			MX93_PAD_SD1_CMD__USDHC1_CMD		0x40001386
+			MX93_PAD_SD1_DATA0__USDHC1_DATA0	0x4000138e
+			MX93_PAD_SD1_DATA1__USDHC1_DATA1	0x40001386
+			MX93_PAD_SD1_DATA2__USDHC1_DATA2	0x4000138e
+			MX93_PAD_SD1_DATA3__USDHC1_DATA3	0x40001386
+			MX93_PAD_SD1_DATA4__USDHC1_DATA4	0x40001386
+			MX93_PAD_SD1_DATA5__USDHC1_DATA5	0x40001386
+			MX93_PAD_SD1_DATA6__USDHC1_DATA6	0x40001386
+			MX93_PAD_SD1_DATA7__USDHC1_DATA7	0x40001386
+			MX93_PAD_SD1_STROBE__USDHC1_STROBE	0x159e
+			MX93_PAD_CCM_CLKO4__GPIO4_IO29		0x0200
+		>;
+	};
+
+	/* need to config the SION for data and cmd pad, refer to ERR052021 */
+	pinctrl_usdhc1_100mhz: usdhc1-100mhzgrp {
+		fsl,pins = <
+			MX93_PAD_SD1_CLK__USDHC1_CLK		0x11be
+			MX93_PAD_SD1_CMD__USDHC1_CMD		0x4000139e
+			MX93_PAD_SD1_DATA0__USDHC1_DATA0	0x4000138e
+			MX93_PAD_SD1_DATA1__USDHC1_DATA1	0x4000139e
+			MX93_PAD_SD1_DATA2__USDHC1_DATA2	0x400013be
+			MX93_PAD_SD1_DATA3__USDHC1_DATA3	0x4000139e
+			MX93_PAD_SD1_DATA4__USDHC1_DATA4	0x4000139e
+			MX93_PAD_SD1_DATA5__USDHC1_DATA5	0x4000139e
+			MX93_PAD_SD1_DATA6__USDHC1_DATA6	0x4000139e
+			MX93_PAD_SD1_DATA7__USDHC1_DATA7	0x4000139e
+			MX93_PAD_SD1_STROBE__USDHC1_STROBE	0x159e
+			MX93_PAD_CCM_CLKO4__GPIO4_IO29		0x0200
+		>;
+	};
+
+	/* need to config the SION for data and cmd pad, refer to ERR052021 */
+	pinctrl_usdhc1_200mhz: usdhc1-200mhzgrp {
+		fsl,pins = <
+			MX93_PAD_SD1_CLK__USDHC1_CLK		0x11be
+			MX93_PAD_SD1_CMD__USDHC1_CMD		0x4000139e
+			MX93_PAD_SD1_DATA0__USDHC1_DATA0	0x4000139e
+			MX93_PAD_SD1_DATA1__USDHC1_DATA1	0x400013be
+			MX93_PAD_SD1_DATA2__USDHC1_DATA2	0x400013be
+			MX93_PAD_SD1_DATA3__USDHC1_DATA3	0x400013be
+			MX93_PAD_SD1_DATA4__USDHC1_DATA4	0x400013be
+			MX93_PAD_SD1_DATA5__USDHC1_DATA5	0x400013be
+			MX93_PAD_SD1_DATA6__USDHC1_DATA6	0x400013be
+			MX93_PAD_SD1_DATA7__USDHC1_DATA7	0x400013be
+			MX93_PAD_SD1_STROBE__USDHC1_STROBE	0x159e
+			MX93_PAD_CCM_CLKO4__GPIO4_IO29		0x0200
+		>;
+	};
+
+	pinctrl_reg_usdhc2_vmmc: regusdhc2vmmcgrp {
+		fsl,pins = <
+			MX93_PAD_SD2_RESET_B__GPIO3_IO07	0x31e
+		>;
+	};
+
+	pinctrl_usdhc2_cd: usdhc2cdgrp {
+		fsl,pins = <
+			MX93_PAD_SD2_CD_B__GPIO3_IO00		0x31e
+		>;
+	};
+
+	/* need to config the SION for data and cmd pad, refer to ERR052021 */
+	pinctrl_usdhc2_default: usdhc2grp {
+		fsl,pins = <
+			MX93_PAD_SD2_CLK__USDHC2_CLK		0x119e
+			MX93_PAD_SD2_CMD__USDHC2_CMD		0x4000138e
+			MX93_PAD_SD2_DATA0__USDHC2_DATA0	0x4000138e
+			MX93_PAD_SD2_DATA1__USDHC2_DATA1	0x4000138e
+			MX93_PAD_SD2_DATA2__USDHC2_DATA2	0x4000138e
+			MX93_PAD_SD2_DATA3__USDHC2_DATA3	0x4000138e
+			MX93_PAD_SD2_VSELECT__USDHC2_VSELECT	0x51e
+		>;
+	};
+
+	/* need to config the SION for data and cmd pad, refer to ERR052021 */
+	pinctrl_usdhc2_100mhz: usdhc2-100mhzgrp {
+		fsl,pins = <
+			MX93_PAD_SD2_CLK__USDHC2_CLK		0x119e
+			MX93_PAD_SD2_CMD__USDHC2_CMD		0x4000138e
+			MX93_PAD_SD2_DATA0__USDHC2_DATA0	0x4000138e
+			MX93_PAD_SD2_DATA1__USDHC2_DATA1	0x4000138e
+			MX93_PAD_SD2_DATA2__USDHC2_DATA2	0x4000138e
+			MX93_PAD_SD2_DATA3__USDHC2_DATA3	0x400013be
+			MX93_PAD_SD2_VSELECT__USDHC2_VSELECT	0x51e
+		>;
+	};
+
+	/* need to config the SION for data and cmd pad, refer to ERR052021 */
+	pinctrl_usdhc2_200mhz: usdhc2-200mhzgrp {
+		fsl,pins = <
+			MX93_PAD_SD2_CLK__USDHC2_CLK		0x119e
+			MX93_PAD_SD2_CMD__USDHC2_CMD		0x4000139e
+			MX93_PAD_SD2_DATA0__USDHC2_DATA0	0x4000139e
+			MX93_PAD_SD2_DATA1__USDHC2_DATA1	0x4000139e
+			MX93_PAD_SD2_DATA2__USDHC2_DATA2	0x4000139e
+			MX93_PAD_SD2_DATA3__USDHC2_DATA3	0x4000139e
+			MX93_PAD_SD2_VSELECT__USDHC2_VSELECT	0x51e
+		>;
+	};
+
+	pinctrl_wdog: wdoggrp {
+		fsl,pins = <
+			MX93_PAD_WDOG_ANY__WDOG1_WDOG_ANY	0x31e
+		>;
+	};
+};
diff --git a/arch/arm64/boot/dts/freescale/imx93-phyflex-libra-rdk.dts b/arch/arm64/boot/dts/freescale/imx93-phyflex-libra-rdk.dts
new file mode 100644
index 000000000000..4f59093b42d9
--- /dev/null
+++ b/arch/arm64/boot/dts/freescale/imx93-phyflex-libra-rdk.dts
@@ -0,0 +1,494 @@
+// SPDX-License-Identifier: (GPL-2.0+ OR MIT)
+/*
+ * Copyright (C) 2026 PHYTEC Messtechnik GmbH
+ * Author: Christoph Stoidner <c.stoidner@phytec.de>
+ *
+ * Product homepage:
+ * https://www.phytec.eu/en/produkte/development-kits/phyflex-imx-93-kit/
+ */
+
+/dts-v1/;
+
+#include <dt-bindings/net/ti-dp83867.h>
+#include "imx93-phyflex-fpsc-g-som.dtsi"
+
+/ {
+	model = "PHYTEC phyFLEX-i.MX 93 Libra RDK";
+	compatible = "phytec,imx93-phyflex-libra-rdk", "phytec,imx93-phyflex-fpsc-g",
+		     "fsl,imx93";
+
+	aliases {
+		mmc0 = &usdhc1;
+		mmc1 = &usdhc2;
+		rtc0 = &i2c_rtc;
+		rtc1 = &bbnsm_rtc;
+	};
+
+	chosen {
+		stdout-path = &lpuart1;
+	};
+
+	can_transceiver1: can-phy1 {
+		compatible = "ti,tcan1043";
+		#phy-cells = <0>;
+		max-bitrate = <8000000>;
+		standby-gpios = <&gpio_expander2 0 GPIO_ACTIVE_HIGH>;
+	};
+
+	can_transceiver2: can-phy2 {
+		compatible = "ti,tcan1043";
+		#phy-cells = <0>;
+		max-bitrate = <8000000>;
+		standby-gpios = <&gpio_expander2 1 GPIO_ACTIVE_HIGH>;
+	};
+
+	connector {
+		compatible = "usb-c-connector";
+		label = "USB-C";
+		data-role = "dual";
+		pd-disable;
+		self-powered;
+		vbus-supply = <&reg_vdd_vbus>;
+
+		ports {
+			#address-cells = <1>;
+			#size-cells = <0>;
+
+			port@0 {
+				reg = <0>;
+
+				hs_ep: endpoint {
+					remote-endpoint = <&usb3_hs_ep>;
+				};
+			};
+
+			port@1 {
+				reg = <1>;
+
+				ss_ep: endpoint {
+					remote-endpoint = <&hd3ss3220_in_ep>;
+				};
+			};
+		};
+	};
+
+	curr_sens_som_in: current-sense-som-in {
+		compatible = "current-sense-amplifier";
+		#io-channel-cells = <0>;
+		io-channels = <&adc1 0>;
+		sense-gain-div = <3>;
+		sense-gain-mult = <100>;
+		sense-resistor-micro-ohms = <4000>;
+	};
+
+	curr_sens_som_in_ext: current-sense-som-in-ext {
+		compatible = "current-sense-amplifier";
+		#io-channel-cells = <0>;
+		io-channels = <&adc2 0>;
+		sense-gain-div = <15>;
+		sense-gain-mult = <1400>;
+		sense-resistor-micro-ohms = <4000>;
+	};
+
+	curr_sens_vdd_1v8_ext: current-sense-vdd-1v8-ext {
+		compatible = "current-sense-amplifier";
+		#io-channel-cells = <0>;
+		io-channels = <&adc2 6>;
+		sense-gain-mult = <100>;
+		sense-resistor-micro-ohms = <4000>;
+	};
+
+	curr_sens_vdd_3v3_ext: current-sense-vdd-3v3-ext {
+		compatible = "current-sense-amplifier";
+		#io-channel-cells = <0>;
+		io-channels = <&adc2 4>;
+		sense-gain-mult = <100>;
+		sense-resistor-micro-ohms = <4000>;
+	};
+
+	curr_sens_vdd_5v0: current-sense-vdd-5v0 {
+		compatible = "current-sense-amplifier";
+		#io-channel-cells = <0>;
+		io-channels = <&adc1 2>;
+		sense-gain-div = <3>;
+		sense-gain-mult = <100>;
+		sense-resistor-micro-ohms = <4000>;
+	};
+
+	curr_sens_vdd_5v0_ext: current-sense-vdd-5v0-ext {
+		compatible = "current-sense-amplifier";
+		#io-channel-cells = <0>;
+		io-channels = <&adc2 2>;
+		sense-gain-div = <15>;
+		sense-gain-mult = <1400>;
+		sense-resistor-micro-ohms = <4000>;
+	};
+
+	iio-hwmon {
+		compatible = "iio-hwmon";
+		io-channels = <&curr_sens_vdd_1v8_ext>, <&adc2 7>,
+				<&curr_sens_vdd_3v3_ext>, <&adc2 5>,
+				<&curr_sens_vdd_5v0>, <&volt_sens_vdd_5v0>,
+				<&curr_sens_vdd_5v0_ext>, <&volt_sens_vdd_5v0_ext>,
+				<&curr_sens_som_in>, <&volt_sens_som_in>,
+				<&curr_sens_som_in_ext>, <&volt_sens_som_in_ext>;
+	};
+
+	reg_vdd_12v0: regulator-vdd-12v0 {
+		compatible = "regulator-fixed";
+		regulator-always-on;
+		regulator-boot-on;
+		regulator-max-microvolt = <12000000>;
+		regulator-min-microvolt = <12000000>;
+		regulator-name = "VDD_12V0_LIBRA";
+	};
+
+	reg_vdd_1v8: regulator-vdd-1v8 {
+		compatible = "regulator-fixed";
+		regulator-always-on;
+		regulator-boot-on;
+		regulator-min-microvolt = <1800000>;
+		regulator-max-microvolt = <1800000>;
+		regulator-name = "VDD_1V8_LIBRA";
+	};
+
+	reg_vdd_3v3: regulator-vdd-3v3 {
+		compatible = "regulator-fixed";
+		regulator-always-on;
+		regulator-boot-on;
+		regulator-min-microvolt = <3300000>;
+		regulator-max-microvolt = <3300000>;
+		regulator-name = "VDD_3V3_LIBRA";
+	};
+
+	reg_vdd_5v0: regulator-vdd-5v0 {
+		compatible = "regulator-fixed";
+		regulator-always-on;
+		regulator-boot-on;
+		regulator-max-microvolt = <5000000>;
+		regulator-min-microvolt = <5000000>;
+		regulator-name = "VDD_5V0_LIBRA";
+	};
+
+	reg_vdd_5v0_ref: regulator-vdd-5v0-ref {
+		compatible = "regulator-fixed";
+		regulator-always-on;
+		regulator-boot-on;
+		regulator-max-microvolt = <5000000>;
+		regulator-min-microvolt = <5000000>;
+		regulator-name = "VDD_5V0_REF_LIBRA";
+	};
+
+	reg_vdd_vbus: regulator-vdd-vbus {
+		compatible = "regulator-fixed";
+		enable-active-high;
+		gpio = <&gpio2 24 GPIO_ACTIVE_HIGH>;
+		regulator-name = "VDD_VBUS_C";
+		regulator-min-microvolt = <5000000>;
+		regulator-max-microvolt = <5000000>;
+	};
+
+	reg_vdd_vbus_dummy: regulator-vdd-vbus-dummy {
+		compatible = "regulator-fixed";
+		regulator-name = "VDD_VBUS_C_DUMMY";
+		regulator-min-microvolt = <5000000>;
+		regulator-max-microvolt = <5000000>;
+		regulator-always-on;
+	};
+
+	volt_sens_som_in: voltage-sense-som-in {
+		compatible = "voltage-divider";
+		#io-channel-cells = <0>;
+		io-channels = <&adc1 1>;
+		output-ohms = <100>;
+		full-ohms = <346>;
+	};
+
+	volt_sens_som_in_ext: voltage-sense-som-in-ext {
+		compatible = "voltage-divider";
+		#io-channel-cells = <0>;
+		io-channels = <&adc2 1>;
+		output-ohms = <280>;
+		full-ohms = <346>;
+	};
+
+	volt_sens_vdd_5v0: voltage-sense-vdd-5v0 {
+		compatible = "voltage-divider";
+		#io-channel-cells = <0>;
+		io-channels = <&adc1 3>;
+		output-ohms = <100>;
+		full-ohms = <346>;
+	};
+
+	volt_sens_vdd_5v0_ext: voltage-sense-vdd-5v0-ext {
+		compatible = "voltage-divider";
+		#io-channel-cells = <0>;
+		io-channels = <&adc2 3>;
+		output-ohms = <280>;
+		full-ohms = <346>;
+	};
+};
+
+/* ADC */
+&adc1 {
+	status = "okay";
+};
+
+&gpio1 {
+	gpio-line-names = "I2C2_SCL", "I2C2_SDA", "I2C3_SCL", "I2C3_SDA";
+};
+
+&gpio2 {
+	gpio-line-names = "SPI6_CS", "", "", "", "",
+			  "", "", "", "SPI3_CS", "",
+			  "", "", "", "", "CSI1_CTRL2",
+			  "FAN_FB", "", "", "", "",
+			  "", "", "nINT_EXP1", "nINT_EXP2", "USB1_PWR_EN";
+};
+
+/* FPSC I2C2 */
+&lpi2c1 {
+	status = "okay";
+
+	gpio_expander1: gpio@21 {
+		compatible = "ti,tcal6416";
+		reg = <0x21>;
+		interrupt-controller;
+		interrupt-parent = <&gpio2>;
+		interrupts = <22 IRQ_TYPE_LEVEL_LOW>;
+		#interrupt-cells = <2>;
+		#gpio-cells = <2>;
+		gpio-controller;
+		gpio-line-names = "VCONN_nFAULT", "CSI1_CTRL1", "CSI1_CTRL3",
+				  "CSI1_CTRL4", "USB-C_nINT/AUDIO_AC",
+				  "CSI2_CTRL1", "CSI2_CTRL3", "CSI2_CTRL4",
+				  "CLK_EN_AV", "W_nDISABLE1", "W_nDISABLE2",
+				  "PCIE1_nWAKE", "PCIE2_nWAKE", "UART1_nWAKE",
+				  "UART1_BT_RS_SEL", "UART1_RS232_485_SEL";
+	};
+
+	/* Factory EEPROM */
+	eeprom@51 {
+		compatible = "atmel,24c02";
+		reg = <0x51>;
+		pagesize = <16>;
+		vcc-supply = <&reg_vdd_1v8>;
+	};
+
+	/* User EEPROM */
+	eeprom@52 {
+		compatible = "atmel,24c02";
+		reg = <0x52>;
+		pagesize = <16>;
+		vcc-supply = <&reg_vdd_1v8>;
+	};
+
+};
+
+/* FPSC I2C3 */
+&lpi2c2 {
+	status = "okay";
+
+	gpio_expander2: gpio@21 {
+		compatible = "ti,tcal6416";
+		reg = <0x21>;
+		interrupt-controller;
+		interrupt-parent = <&gpio2>;
+		interrupts = <23 IRQ_TYPE_LEVEL_LOW>;
+		#interrupt-cells = <2>;
+		#gpio-cells = <2>;
+		gpio-controller;
+		gpio-line-names = "CAN1_STBY", "CAN2_STBY", "CAN3_STBY",
+				  "KEY-E_nALERT", "KEY-M_nALERT",
+				  "SDIO_nWAKE", "SDIO_nRESET", "HDMI_EN",
+				  "RTC_nINT", "LVDS1_BL_EN", "SFP_TX_FAULT",
+				  "SFP_TX_DISABLE", "SFP_MOD_ABS", "SFP_RS0",
+				  "SFP_RX_LOSS", "SFP_RS1";
+	};
+
+	led-controller@62 {
+		compatible = "nxp,pca9633";
+		reg = <0x62>;
+		#address-cells = <1>;
+		#size-cells = <0>;
+
+		led@0 {
+			reg = <0>;
+			color = <LED_COLOR_ID_RED>;
+			function = LED_FUNCTION_STATUS;
+		};
+
+		led@1 {
+			reg = <1>;
+			color = <LED_COLOR_ID_GREEN>;
+			function = LED_FUNCTION_STATUS;
+		};
+
+		led@2 {
+			reg = <2>;
+			color = <LED_COLOR_ID_BLUE>;
+			function = LED_FUNCTION_STATUS;
+		};
+	};
+
+	usb-typec@47 {
+		compatible = "ti,hd3ss3220";
+		reg = <0x47>;
+		interrupt-parent = <&gpio_expander1>;
+		interrupts = <4 IRQ_TYPE_LEVEL_LOW>;
+		ports {
+			#address-cells = <1>;
+			#size-cells = <0>;
+
+			port@0 {
+				reg = <0>;
+				hd3ss3220_in_ep: endpoint {
+					remote-endpoint = <&ss_ep>;
+				};
+			};
+
+			port@1 {
+				reg = <1>;
+				hd3ss3220_out_ep: endpoint {
+					remote-endpoint = <&usb3_role_switch>;
+				};
+			};
+		};
+	};
+};
+
+/* FPSC ENET2 */
+&eqos {
+	status = "okay";
+};
+
+&mdio {
+	ethphy1: ethernet-phy@1 {
+		compatible = "ethernet-phy-ieee802.3-c22";
+		reg = <1>;
+		interrupt-parent = <&gpio4>;
+		interrupts = <1 IRQ_TYPE_LEVEL_LOW>;
+		ti,clk-output-sel = <DP83867_CLK_O_SEL_OFF>;
+		ti,fifo-depth = <DP83867_PHYCR_FIFO_DEPTH_4_B_NIB>;
+		ti,rx-internal-delay = <DP83867_RGMIIDCTL_1_75_NS>;
+		ti,tx-internal-delay = <DP83867_RGMIIDCTL_1_75_NS>;
+	};
+};
+
+/* RTC */
+&i2c_rtc {
+	interrupt-parent = <&gpio_expander2>;
+	interrupts = <8 IRQ_TYPE_LEVEL_LOW>;
+	aux-voltage-chargeable = <1>;
+	wakeup-source;
+};
+
+/* FPSC SPI2 */
+&lpspi3 {
+	status = "okay";
+
+	/* TPM */
+	tpm@0 {
+		compatible = "infineon,slb9670", "tcg,tpm_tis-spi";
+		reg = <0>;
+		spi-max-frequency = <10000000>;
+	};
+};
+
+/* FPSC SPI1 */
+&lpspi6 {
+	status = "okay";
+
+	/* ADC */
+	adc2: adc2@0 {
+		compatible = "microchip,mcp3208";
+		reg = <0>;
+		spi-max-frequency = <1000000>;
+		vref-supply = <&reg_vdd_5v0_ref>;
+		#io-channel-cells = <1>;
+	};
+};
+
+/* FPSC QSPI */
+&flexspi1 {
+	status = "okay";
+
+	spi_nor: flash@0 {
+		compatible = "jedec,spi-nor";
+		reg = <0>;
+		spi-max-frequency = <166000000>;
+		spi-rx-bus-width = <4>;
+		spi-tx-bus-width = <4>;
+	};
+};
+
+/* FPSC CAN1 */
+&flexcan1 {
+	phys = <&can_transceiver1>;
+	status = "okay";
+};
+
+/* FPSC CAN2 */
+&flexcan2 {
+	phys = <&can_transceiver2>;
+	status = "okay";
+};
+
+/* Console */
+&lpuart1 {
+	status = "okay";
+};
+
+/* FPSC UART1 */
+&lpuart6 {
+	status = "okay";
+};
+
+/* USB */
+&usbphynop1 {
+	vbus-supply = <&reg_vdd_vbus_dummy>;
+};
+
+&usbphynop2 {
+	vbus-supply = <&reg_vdd_5v0>;
+};
+
+&usbotg1 {
+	adp-disable;
+	disable-over-current;
+	dr_mode = "otg";
+	hnp-disable;
+	srp-disable;
+	usb-role-switch;
+	status = "okay";
+
+	ports {
+		#address-cells = <1>;
+		#size-cells = <0>;
+
+		port@0 {
+			reg = <0>;
+			usb3_hs_ep: endpoint {
+				remote-endpoint = <&hs_ep>;
+			};
+		};
+
+		port@1 {
+			reg = <1>;
+			usb3_role_switch: endpoint {
+				remote-endpoint = <&hd3ss3220_out_ep>;
+			};
+		};
+	};
+};
+
+&usbotg2 {
+	disable-over-current;
+	dr_mode = "host";
+	status = "okay";
+};
+
+/* SD-Card */
+&usdhc2 {
+	status = "okay";
+};
-- 
2.43.0

