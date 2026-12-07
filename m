Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=188.68.39.254
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796670393;
	b=TEPodMomsiI81yky/8V8WhvQxSFw3VRbfSdQuWeyzqLOQ1ry0XqVQLb80+Rxoxi9vmIC
	 LHHd3z9d/5TnCRIa0gIS+UwYtesP02D4uU6/DhREGcQKUyZ5zDwitCKmsK2ApZP3V1Pnt
	 rf0uGCJjgy5YmE2rbFfP1KpXo4m2RUgSyB6F9bbgvK0zib3W3hsX945Wed5PVJz51H8CR
	 YNf2f1kjz2rXXxsLT/1tyBR7APuR/DIuTdXQlxTwNUrpopoLMvvGzGGdwYgef7Sh8pSkC
	 BIp/afLhhql6TMQqq/CT7A5bxV2x7e5LDseduD7lzE4lA9oy1NlxsMkckuO/y0FOTUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796670393;
	h=DMARC-Filter:DKIM-Signature:From:To:CC:Subject:Date:Message-ID:
	 X-klartext:MIME-Version:Content-Transfer-Encoding:Content-Type;
	bh=b7ETxeCYzoquesgzir7LuCICwWWXx087itmjAoRukIk=;
	b=O+nnzd6y0f2d4Q3KTAx4nTHVU3EK6tvOEm+YKCaP2F/u+nGUyhNAzBoatXPJRNjMbpqL
	 AK6J/dGKolA3E4e9oF9XAPZBaVVrPzbXLrTK32JOkD5v4pkEP8VM3KKep5f9QGgGW4XBd
	 ZO4mPExNskmmXBxdWUNSocVKJdN4tL1+6Ix+msJfEAPSGyU33GPG7g/F3W2y0MBONCQ8e
	 L0BC29H2xMFosj3rGGGgCRJOti8xqGwjQyZlG59T77YMZMvyBgoAulWZEvhnpkGjBDlUy
	 Ccn1ESY5CXreJ2Mz6vttTIBd/j8qQ5k+S8UVth2fmflxY2cXjqyOYrv6q/DrMNyMsDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=dh-electronics.com;
	spf=pass smtp.mailfrom=dh-electronics.com;
	dkim=pass header.d=dh-electronics.com header.i=@dh-electronics.com header.a=rsa-sha256 header.s=dhelectronicscom header.b="gJiwF/TX";
	arc=none smtp.remote-ip=188.68.39.254
Received: from mx2.securetransport.de (mx2.securetransport.de [188.68.39.254])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 71B8E606A336
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 19:06:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71B8E606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=dh-electronics.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dh-electronics.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=dh-electronics.com header.i=@dh-electronics.com header.a=rsa-sha256 header.s=dhelectronicscom header.b=gJiwF/TX
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=dh-electronics.com;
	s=dhelectronicscom; t=1796670340;
	bh=b7ETxeCYzoquesgzir7LuCICwWWXx087itmjAoRukIk=;
	h=From:To:CC:Subject:Date:From;
	b=gJiwF/TXGbU6HEdnJJn69tx2qkqfCiviaAYDdwq2PKRxSAiPzByxM7C9nXNSaoWIm
	 PmUmvTsgcWL6oxTKh9EU1kawcacSZxQQeW7TLqHN4/3+o5bhYH32GhSWkHwghw7MZu
	 6kej6NEt+/P7mDBdAWOlNzxw+S10EUsRck9JsRwDFyikA7Mh4XYJgrvkUxSHpUFwnz
	 Zi1nKC1Q+kJdxdRvHSqZapKebYBGV+TuCwPxcLnKGJUj5LvuM4azaOEPjJ4enGoYHo
	 8lmyCp7+AV+2UEI1O0wL71gwGvI699z1HnKGfU76LExe6n9ydc8vURnDn4KKXjfXEd
	 qx3w2ud8r9oaw==
From: Christoph Niedermaier <cniedermaier@dh-electronics.com>
To: <linux-arm-kernel@lists.infradead.org>
CC: Christoph Niedermaier <cniedermaier@dh-electronics.com>, Pascal Zimmermann
	<pzimmermann@dh-electronics.com>, Conor Dooley <conor+dt@kernel.org>, "Fabio
 Estevam" <festevam@gmail.com>, Frank Li <Frank.Li@nxp.com>, "Krzysztof
 Kozlowski" <krzk+dt@kernel.org>, Marek Vasut <marex@nabladev.com>, Rob
 Herring <robh@kernel.org>, Sascha Hauer <s.hauer@pengutronix.de>,
	<kernel@dh-electronics.com>, <devicetree@vger.kernel.org>,
	<imx@lists.linux.dev>
Subject: [PATCH V3] ARM: dts: imx6ull-dhcom: Change eMMC pin configuration
Date: Mon, 7 Dec 2026 20:05:01 +0100
Message-ID: <20261207190501.19211-1-cniedermaier@dh-electronics.com>
X-klartext: yes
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

From: Pascal Zimmermann <pzimmermann@dh-electronics.com>

Tests have shown that, with the current pin configuration of the
eMMC (usdhc2 interface) read errors can occur with the Macronix
MX52LM04A11XVW eMMC chip. Tests conducted with all eMMC chip types
used in the DHCOM i.MX6ULL SoM showed that there were no issues
with the pin configuration currently used in the U-Boot. That is
why this configuration is being adopted in Linux as well.

Fixes: 611b6c891e40 ("ARM: dts: imx6ull-dhcom: Add DH electronics DHCOM i.MX6ULL SoM and PDK2 board")
Signed-off-by: Pascal Zimmermann <pzimmermann@dh-electronics.com>
Co-developed-by: Christoph Niedermaier <cniedermaier@dh-electronics.com>
Signed-off-by: Christoph Niedermaier <cniedermaier@dh-electronics.com>
---
Cc: Conor Dooley <conor+dt@kernel.org>
Cc: Fabio Estevam <festevam@gmail.com>
Cc: Frank Li <Frank.Li@nxp.com>
Cc: Krzysztof Kozlowski <krzk+dt@kernel.org>
Cc: Marek Vasut <marex@nabladev.com>
Cc: Pascal Zimmermann <pzimmermann@dh-electronics.com>
Cc: Rob Herring <robh@kernel.org>
Cc: Sascha Hauer <s.hauer@pengutronix.de>
Cc: kernel@dh-electronics.com
Cc: devicetree@vger.kernel.org
Cc: imx@lists.linux.dev
---
V2: - Add Fixes tag
    - Remove Pascal's Co-developed-by tag
V3: - Add the specific eMMC type to the commit message
---
 .../boot/dts/nxp/imx/imx6ull-dhcom-som.dtsi   | 22 +++++++++----------
 1 file changed, 11 insertions(+), 11 deletions(-)

diff --git a/arch/arm/boot/dts/nxp/imx/imx6ull-dhcom-som.dtsi b/arch/arm/boot/dts/nxp/imx/imx6ull-dhcom-som.dtsi
index a74f5273f9b3..97d4de84b2ac 100644
--- a/arch/arm/boot/dts/nxp/imx/imx6ull-dhcom-som.dtsi
+++ b/arch/arm/boot/dts/nxp/imx/imx6ull-dhcom-som.dtsi
@@ -568,17 +568,17 @@ MX6UL_PAD_GPIO1_IO05__GPIO1_IO05	0x120b0
 
 	pinctrl_usdhc2: usdhc2-grp {
 		fsl,pins = <
-			MX6UL_PAD_NAND_RE_B__USDHC2_CLK		0x10069
-			MX6UL_PAD_NAND_WE_B__USDHC2_CMD		0x17059
-			MX6UL_PAD_NAND_DATA00__USDHC2_DATA0	0x17059
-			MX6UL_PAD_NAND_DATA01__USDHC2_DATA1	0x17059
-			MX6UL_PAD_NAND_DATA02__USDHC2_DATA2	0x17059
-			MX6UL_PAD_NAND_DATA03__USDHC2_DATA3	0x17059
-			MX6UL_PAD_NAND_DATA04__USDHC2_DATA4	0x17059
-			MX6UL_PAD_NAND_DATA05__USDHC2_DATA5	0x17059
-			MX6UL_PAD_NAND_DATA06__USDHC2_DATA6	0x17059
-			MX6UL_PAD_NAND_DATA07__USDHC2_DATA7	0x17059
-			MX6UL_PAD_NAND_ALE__USDHC2_RESET_B	0x17059 /* SD2 Reset */
+			MX6UL_PAD_NAND_RE_B__USDHC2_CLK		0x1f019
+			MX6UL_PAD_NAND_WE_B__USDHC2_CMD		0x1f019
+			MX6UL_PAD_NAND_DATA00__USDHC2_DATA0	0x1f019
+			MX6UL_PAD_NAND_DATA01__USDHC2_DATA1	0x1f019
+			MX6UL_PAD_NAND_DATA02__USDHC2_DATA2	0x1f019
+			MX6UL_PAD_NAND_DATA03__USDHC2_DATA3	0x1f019
+			MX6UL_PAD_NAND_DATA04__USDHC2_DATA4	0x1f019
+			MX6UL_PAD_NAND_DATA05__USDHC2_DATA5	0x1f019
+			MX6UL_PAD_NAND_DATA06__USDHC2_DATA6	0x1f019
+			MX6UL_PAD_NAND_DATA07__USDHC2_DATA7	0x1f019
+			MX6UL_PAD_NAND_ALE__USDHC2_RESET_B	0x1f019 /* SD2 Reset */
 		>;
 	};
 };
-- 
2.47.3

