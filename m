Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=119.15.109.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795999981;
	b=3mkXuLKO5Gc8CBgsjN09xdK7p3QZP8MHRdQ31E66gMLhXuOq8MUuKxgQ6lMGgR4qIqWb
	 7e+eMUvi97671PLGp5IiZQSRU4/47zYE3LX2q9Gc5Y7dJRFC4OgM0WKf0ZEM90BWrnbbN
	 5mY+MMhajgYTCQ6eM5kUkXXmquiDRZuQr3cr7evEyfNO4C/3/2F9S92FKcinbatuXxslm
	 epnyqGt4mOAOMGYP1nRjc6uHRGZck3C02w+0SpHtJPSRAm5BdcDrzvaE/qtAdu/i3BH6G
	 uvw2ZL0glMfpaG5y02PcuaPBD3aXQClZGTqFPd/2n/DhxUqMnEOyaTtuxm+YUIYoGuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795999981;
	h=DMARC-Filter:Received:DKIM-Signature:X-GPT-Reason:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=PMGp7j+VZMALPuEDefoXKdyreuPF7vCsQwC/AC4sT0o=;
	b=JH64rRTlbT6B/TgO2ozfT56pWk0MaJKLkRvVdreEO+OLwBA+942/b4EA+O4aOfkfIDrd
	 dmqt+1vFSff25IjP/avnNPJcrmGuLpgTPvvPWicMMmNLSz0TZGogTQk1EG5b2gHwow4Dh
	 c3Pe5lnnM3rnObFCXQkvjtBfwTsoIkQZ2rWD+kQJi2LG5IECJxvzVvhe/njQcKxpP40bx
	 j+NgOR9wmmiWy9+BJWEdJ8CyWfBX6gu9IvxRjeDdZVRVdai9bmK6tq3q++rhlB4UII4fr
	 y99Z/B9W3TPgGtyKjvAhng4H5Ajsg6KuWYzGNXihh79yf9Ctl2wk3hVPeySCHt0Ni+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=d-silva.org;
	spf=pass smtp.mailfrom=d-silva.org;
	dkim=pass header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=ERtjtr47;
	arc=none smtp.remote-ip=119.15.109.137
Received: from www.nmnhosting.com (watt.d-silva.org [119.15.109.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78434606A31C
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 00:53:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78434606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=d-silva.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=d-silva.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=ERtjtr47
Received: from Hawking.lan (hawking.lan [10.0.1.4])
	by www.nmnhosting.com (Postfix) with ESMTP id DC6DA42A36;
	Mon, 30 Nov 2026 11:52:42 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=d-silva.org; s=2025a;
	t=1795999962;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=PMGp7j+VZMALPuEDefoXKdyreuPF7vCsQwC/AC4sT0o=;
	b=ERtjtr47EaCPawk/tQqUF5DG/sS3u8fPFgkggEFvcyeeLDlyaEsBxaOYcY169ykcXmwarr
	ItQcm8eBgGt+ZNodPzxtwHxe1xq3yNZuZX9s+VwCWEvD4S3mDS8JSTvlaxePXqx8mKzDHB
	lnGwVwpjQRM8aJ2SJfX4urFpotjqzGv962kpHRhSMINOqhgw9PxeOdziJ5r6M8JoEcNJbP
	TMh7DEArcEex14DvaKS9FaWoD7+2IMU2Robvj6PCwJlDjduUyLACgZgh/gzLOd83DemaTP
	XYP1oSfmtde+IZ7gU/31iE0zXlUQJB1oKJUO0i+KtsalljMUxHilDE9bfciJOw==
X-GPT-Reason: legitimate; this is a technical software patch submission
	for the Linux kernel, which is consistent with the recipient's
	personal/professional domain (alastair@d-silva.org) and the sender's
	identity; the content contains specific technical diffs, a signed-off-by
	tag, and a link to a lore.kernel.org mailing list; there are no
	indicators of marketing, phishing, or urgency, and the presence of
	kernel.org links aligns with standard open-source development
	workflows.
From: Alastair D'Silva <alastair@d-silva.org>
To: Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Andre Przywara <andre.przywara@arm.com>,
	Daniel Golle <daniel@makrotopia.org>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	Alastair D'Silva <alastair@d-silva.org>
Subject: [PATCH v2] arm64: dts: allwinner: sun60i-a733: Add PCK-600 power domain controller
Date: Mon, 30 Nov 2026 11:52:42 +1100
Message-ID: <20261130005242.3366676-1-alastair@d-silva.org>
X-Mailer: git-send-email 2.53.0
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

Add the PCK-600 power domain controller node to sun60i-a733.dtsi.
The 0xb000 register window covers the 11 power domains (0x1000 each).

Signed-off-by: Alastair D'Silva <alastair@d-silva.org>
---
Split out from the obsolete simplefb HDMI series:
https://lore.kernel.org/r/20261127080649.1982883-3-alastair@d-silva.org

Changes since v1:
- Shrink register size from 0x10000 to 0xb000 as recommended by Daniel
  Golle (11 power domains x 0x1000 each).
- Drop the unused dt-bindings/power header include.

 arch/arm64/boot/dts/allwinner/sun60i-a733.dtsi | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/arch/arm64/boot/dts/allwinner/sun60i-a733.dtsi b/arch/arm64/boot/dts/allwinner/sun60i-a733.dtsi
index e062b08006da..fe62d0e0b013 100644
--- a/arch/arm64/boot/dts/allwinner/sun60i-a733.dtsi
+++ b/arch/arm64/boot/dts/allwinner/sun60i-a733.dtsi
@@ -595,6 +595,13 @@ r_i2c1_pl_pins: r-i2c1-pl-pins {
 			};
 		};
 
+		pck600: power-controller@7060000 {
+			compatible = "allwinner,sun60i-a733-pck-600";
+			reg = <0x07060000 0xb000>;
+			clocks = <&r_ccu CLK_BUS_R_PPU>;
+			#power-domain-cells = <1>;
+		};
+
 		r_uart0: serial@7080000 {
 			compatible = "allwinner,sun60i-a733-uart",
 				     "snps,dw-apb-uart";

base-commit: 3ce19e522a53b81f208b340b30534515f7f12b9c
-- 
2.53.0

