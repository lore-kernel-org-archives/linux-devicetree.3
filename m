Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796394558;
	b=Y1Elk42ovgx1/Gw2PLW78GW6M0Xout0zv/bSbm3ZDCTDducZK4rOXdVZwKm3sQhuvTUt
	 tAdQH7JESYbfsq0m3myLQY9CagxtUIe0QA8/7TVIQTxmr1aBry9LlZnZ0fAh75CzE8ika
	 e0sImrFQls4ZHtoUID1k/xy1EBZJyqsaYvqx47HMALx1yQ2cZJ6idLiWq/Tj5dc3D4E4G
	 gP640sjnegqm1fGTwhlPHI8XG/IsiEV3k/glV4GQIl7w3+dV2JodtP7mgbz7inKnuPR/a
	 kVJN/kqZ3BOMlXWwX+482YS/sThRkiy2l6vR7dVljWqU0SWVBMK1CnJX8Kn7bscK0aQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796394558;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=A+W+M4a0tpMPaBVhwCroEh09aBMO2K9r3DCCzGIO2EE=;
	b=KPwajhZ4FtKTYB9p0Cfo18BITtSCzpEZl8MYzdJANTJMZHkaQjruOQXoBgl0nMBRP+L7
	 u6UQ/kzreDv2jeOS4VcTa7rBYm/3CriITr+McyrLBtDvT2VqPDooNnR0lIVQT43H3weT3
	 Vy4blz9yWNzFjQ8EnW0w30I31H0Ol9UdP4b6yKSzEodoBl1oCVsh13a26Gyss0vbwrogL
	 ijt6AzCNDcZNFFSI9v1k6SJGRKhOOU8r+RAlTTsHLY+j5qK2VGguTnwGHyULiJZdnxWKs
	 cVn6WSeU+bKzNDoT2fEVmxh/cc3bsx/F1XP0M0IpNkjSCd9HYyds/zXx22TaDOAUOUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JxkCMsFp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F21F6606A682
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 14:29:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JxkCMsFp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8C5CF1F0092C;
	Fri,  4 Dec 2026 14:29:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796394557;
	bh=A+W+M4a0tpMPaBVhwCroEh09aBMO2K9r3DCCzGIO2EE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=JxkCMsFpzz+Yx0dhGTyyxPcKSsy55zLaZIpNOb/G3sOQEmjeYK+yZMWyOe8UGdRdW
	 Xh4nPY+Hc9JYaKvz8EUNHk3uPfgA0A7cxo5e8UAUlDfchOuLRVLwmdpkIjZXJw2Qki
	 wG4TpRe0U1wuUgupLLDHjemLGB/exo/W5YXby8k4yTpLv67zZI/4nco+5sI11ZOoZ9
	 ajtefTGdNdOSSXyS2NJVfmEDtr2S+b2/5rUxlB2XLcKL0YKvYhG0YZqLCjZW+syxy4
	 PD1eYOX5djZcqYBq1v+hZvPWJcu+C6nOiJyeuw/WXdjqDlDOb+1abO6YosrcR/azFr
	 TS2pbhUp9J9Yw==
From: Linus Walleij <linusw@kernel.org>
Date: Fri, 04 Dec 2026 15:29:00 +0100
Subject: [PATCH v2 16/20] ARM: dts: ux500: Correct memory-mapped controller
 unit addresses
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
Message-Id: <20261204-ux500-dts-after-powerdomains-v2-16-989e676de581@kernel.org>
References: <20261204-ux500-dts-after-powerdomains-v2-0-989e676de581@kernel.org>
In-Reply-To: <20261204-ux500-dts-after-powerdomains-v2-0-989e676de581@kernel.org>
To: Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org
X-Mailer: b4 0.16.0

Add missing unit addresses to the PL310 and clock controller and use
lowercase hexadecimal for DMA40. This lets the simple-bus schema
recognize their register properties. Found with CHECK_DTBS=1.

Fixes: f2b56a6b2b07 ("ARM: dts: ste: Align L2 cache-controller nodename with dtschema")
Signed-off-by: Linus Walleij <linusw@kernel.org>
---
 arch/arm/boot/dts/st/ste-dbx5x0.dtsi | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/arch/arm/boot/dts/st/ste-dbx5x0.dtsi b/arch/arm/boot/dts/st/ste-dbx5x0.dtsi
index 7bb09b45698d..920d07fbf00e 100644
--- a/arch/arm/boot/dts/st/ste-dbx5x0.dtsi
+++ b/arch/arm/boot/dts/st/ste-dbx5x0.dtsi
@@ -340,7 +340,7 @@ backupram@80150000 {
 			reg = <0x80150000 0x2000>;
 		};
 
-		L2: cache-controller {
+		L2: cache-controller@a0412000 {
 			compatible = "arm,pl310-cache";
 			reg = <0xa0412000 0x1000>;
 			interrupts = <GIC_SPI 13 IRQ_TYPE_LEVEL_HIGH>;
@@ -371,7 +371,7 @@ pm_domains: power-controller {
 						 <DOMAIN_B2R2_MCDE>;
 		};
 
-		clocks {
+		clocks@8012f000 {
 			compatible = "stericsson,u8500-clks";
 			/*
 			 * Registers for the CLKRST block on peripheral
@@ -637,7 +637,7 @@ usb_per5@a03e0000 {
 			clocks = <&prcc_pclk 5 0>;
 		};
 
-		dma: dma-controller@801C0000 {
+		dma: dma-controller@801c0000 {
 			compatible = "stericsson,db8500-dma40", "stericsson,dma40";
 			reg = <0x801C0000 0x1000>;
 			reg-names = "base";

-- 
2.56.1

