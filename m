Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796394535;
	b=2R10EbSRBY0YbggovL2I1paVzW9hCUHqInn1MOQ0bMnJ3cXwfLhJ26TfjIm41zRNff/d
	 AgHq3nW4oIuTdlR3x/zu6Rblb37kyIGKep/7I/zXVo6HDCJCTtLvvHGsNNepNBLv1BZiK
	 n2fTPoGlepA/lTGDJfOqGH7f8CrePducF1sDfvNsgbE3T4cm+Biq5qDnPgjmZCjpnUS+X
	 U95i5ZCwM2tslQd6kKQMFYbPKcg/WrP0IbDY1vxTK9bPaIhjOdigdR8wPissBy8sqI1r9
	 iHFnOg8CBBjtN8TSC/nOk6NadKcwuQ35uW4BVvSBjCKqfRgXtmr0te1aTRJyqbx/xNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796394535;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=1VBRDqcHt2mhINg0GWtS/jFrH3vPdeVvBrzmi+p2094=;
	b=lKWo/mp2HzBkI/z1I+369XU9zQ18sgrpwYmys3srYBczNTZ70ttsqGb481vpsKREENhx
	 IyYoltkSHZDvjSr1gw+YL0VsZuJ/5tLeMUZFwbKeg7jeI4t7A3j/5HXvBddVg32GdFLb9
	 J/5e1kAUOuA+qTzIp7Sv2bL9iLUe6ut6pZxHUcYBQINbEj7a7kGtD+qMcOsQnwy9CDRuz
	 Md+FoChHd2bJyErAqnGmu+vYQnFmUlLZ70T09ye8MrRCmy3iNp1iGDB6qOUN4ZXZ5+deA
	 6pbmNDFRI6AUbgmhJVJrNyeQVBW1RJUc+Ezp6qIlG1j7mnsZ/+gYJHUeenS3ZF4PR9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LujLqhPx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57B1A606A330
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 14:28:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LujLqhPx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9B7871F00931;
	Fri,  4 Dec 2026 14:28:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796394534;
	bh=1VBRDqcHt2mhINg0GWtS/jFrH3vPdeVvBrzmi+p2094=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=LujLqhPxtzHUu0aFtAkr5e7JzW3jZb7scgWsl1efUtIyCT3nY4Js8QXglfbTqlhvs
	 RVOv1trIdKiURi/jvsi22+oSLQXEsTLDSSB/hf2PyvRDN3kpkF22wVpcg9Q4gPiJbb
	 BE+8N4MOd+vrNUsmvFSM9oL5tXE5VAcVy0V3zNwD56pEzIzvsAQrB3a/FiZzjVLzRq
	 V1AkfcOiGb2UatPgvzATnKVWKC1KFUFdb6b4RP2m8xyj4eH9eoi44eJCdVkIQ7Q/Fh
	 FEqnG6ZJST+J4N0YZSBJwYoP5sdZhT8FnBpkuEKeqheM4skq1X11Y4IXY6zhZSxUA1
	 Tk2UrrDgKnDnw==
From: Linus Walleij <linusw@kernel.org>
Date: Fri, 04 Dec 2026 15:28:47 +0100
Subject: [PATCH v2 03/20] ARM: dts: ux500: Correct HREF thermistor and pin
 group names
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
Message-Id: <20261204-ux500-dts-after-powerdomains-v2-3-989e676de581@kernel.org>
References: <20261204-ux500-dts-after-powerdomains-v2-0-989e676de581@kernel.org>
In-Reply-To: <20261204-ux500-dts-after-powerdomains-v2-0-989e676de581@kernel.org>
To: Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org
X-Mailer: b4 0.16.0

The thermistors have no address and must not have unit addresses.
The pin configuration container named gpios is mistaken for a GPIO
specifier by the generic GPIO schema. Use descriptive node names
without changing their labels. Found with CHECK_DTBS=1.

Fixes: 695055861a36 ("ARM: dts: ux500: Add thermistors to the HREF")
Signed-off-by: Linus Walleij <linusw@kernel.org>
---
 arch/arm/boot/dts/st/ste-hrefv60plus.dtsi | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/arch/arm/boot/dts/st/ste-hrefv60plus.dtsi b/arch/arm/boot/dts/st/ste-hrefv60plus.dtsi
index b23966c16a32..c9e9ef830988 100644
--- a/arch/arm/boot/dts/st/ste-hrefv60plus.dtsi
+++ b/arch/arm/boot/dts/st/ste-hrefv60plus.dtsi
@@ -49,7 +49,7 @@ map0 {
 	 * Thermistors on the board, formally to monitor battery temperatures
 	 * but what they measure is the board temperature.
 	 */
-	therm1: thermistor@0 {
+	therm1: thermistor-0 {
 		compatible = "murata,ncp18wb473";
 		io-channels = <&gpadc 0x06>; /* AUX1 */
 		pullup-uv = <1800000>;
@@ -58,7 +58,7 @@ therm1: thermistor@0 {
 		#thermal-sensor-cells = <0>;
 	};
 
-	therm2: thermistor@1 {
+	therm2: thermistor-1 {
 		compatible = "murata,ncp18wb473";
 		io-channels = <&gpadc 0x07>; /* AUX2 */
 		pullup-uv = <1800000>;
@@ -361,7 +361,7 @@ hrefv60_cfg2 {
 					};
 				};
 			};
-			gpios {
+			dangling-pins {
 				/* Dangling GPIO pins */
 				gpios_hrefv60_mode: gpios_hrefv60 {
 					default_cfg1 {

-- 
2.56.1

