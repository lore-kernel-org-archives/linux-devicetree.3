Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796394544;
	b=D27Qwwqk5pjqnOLQaoTfJ1viGz/FVkihoyeqPXuqG8aRlLlNECwqXDEWe3PcHzzzS/kV
	 BShjFCMTk+KVZ+HROvaGgCzct/P7MWjPIfeVZfWeZCE4gaH9C9RfgjPBfffqJ50GvIh8P
	 1zyVntjYOnsYCv0v0Dkq0KfnzQLh/OlRMWvsEyZGiI7jczd1JUi2dprySimLX2XviY/sV
	 HzgW4ja5UEpBp4S81FiO4hiILN/N/iVqY28TMOqLM8Es0H8wXtALhAxMWJcsuIgj1/pTr
	 1rnlKsrqEdjfaS4fidOujhz1cJqWpesXq38f2mjKc/4h4zDT8k+L+t4f/1V7FxbxFzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796394544;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=NCQTtxn/Sil4DrmbNSeKcCD6R/mM62YVDCQe+KaRvfk=;
	b=REcUPJYuOsEIduwpdEvdiCVSsYbDlzhG+emYyNC9TWtvDoE9KrRRasxyfh1MBGZNukKO
	 0YKohIpC/HnVAIeXwYggn4hzBWRQ3T80lhjVbfq0WhaNb55G9vYuGqIBnS+o99O/DtN2C
	 WvFnblpD5Wm3vZ2yc6y7Dj2XmY+Wc6b3BWaivTVeTOpLV5RU4KmUASHptdUWyzVOG28ZN
	 jdXmvrjiYqN/fbln4x5uIQ7c25tidi33OeQXWAdmlNOHu6Bvg8u46E224I3YEMeaN6Fuw
	 IvWTBOAbuX6UAGoagk6Ae1E41ipxr3GcOzHGPVC2mRm/WLmeEAVjBreOgHfvZe6kvaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h8uhEwG0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00799606A33B
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 14:29:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h8uhEwG0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4A7261F0092C;
	Fri,  4 Dec 2026 14:29:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796394543;
	bh=NCQTtxn/Sil4DrmbNSeKcCD6R/mM62YVDCQe+KaRvfk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=h8uhEwG0Q21AVdExbmwKYBitsoHDQVuJ2Z9TRs5HnJOu83/HQ1ezszd8vmZb7+f9k
	 VJeeTyj726Agr+gGdkSE0ZAbIDoRFBW9OlYN3QOHvla1wKKnZGuR9JCPJ0iCy1bRfe
	 U4s+TTGzPoMVwvbK78o2XJk5q2fqoCwpou/79dw57+hsvXmrZw2D65SpHRrgDptx2g
	 r2qt3Eg3B7AZtJ+mR5alYeTNWi+oDfJlej2R3M/OshTYWyLOtU/AkXoN9zlbh5ltNU
	 3x7q//RYIu2yYUmgG8SUlYKlzT9rHPYYT6mObXcwjA/znAt8euFgSTaBGOHuMKBA51
	 KTUVmrWc7cC+g==
From: Linus Walleij <linusw@kernel.org>
Date: Fri, 04 Dec 2026 15:28:52 +0100
Subject: [PATCH v2 08/20] ARM: dts: ux500: Give DSI panels their unit
 addresses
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
Message-Id: <20261204-ux500-dts-after-powerdomains-v2-8-989e676de581@kernel.org>
References: <20261204-ux500-dts-after-powerdomains-v2-0-989e676de581@kernel.org>
In-Reply-To: <20261204-ux500-dts-after-powerdomains-v2-0-989e676de581@kernel.org>
To: Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org
X-Mailer: b4 0.16.0

The panel children have reg = <0> and must be named panel@0. This also
allows the DSI controller schema to match them. Found with CHECK_DTBS=1.

Fixes: f4bdfcc29a8b ("ARM: dts: Ux500: Add MCDE and Samsung display")
Signed-off-by: Linus Walleij <linusw@kernel.org>
---
 arch/arm/boot/dts/st/ste-href-stuib.dtsi          | 2 +-
 arch/arm/boot/dts/st/ste-href-tvk1281618-r2.dtsi  | 2 +-
 arch/arm/boot/dts/st/ste-href-tvk1281618-r3.dtsi  | 2 +-
 arch/arm/boot/dts/st/ste-ux500-samsung-kyle.dts   | 2 +-
 arch/arm/boot/dts/st/ste-ux500-samsung-skomer.dts | 2 +-
 5 files changed, 5 insertions(+), 5 deletions(-)

diff --git a/arch/arm/boot/dts/st/ste-href-stuib.dtsi b/arch/arm/boot/dts/st/ste-href-stuib.dtsi
index a7a7146980bd..09c8be0ad7ea 100644
--- a/arch/arm/boot/dts/st/ste-href-stuib.dtsi
+++ b/arch/arm/boot/dts/st/ste-href-stuib.dtsi
@@ -199,7 +199,7 @@ mcde@a0350000 {
 			status = "okay";
 
 			dsi@a0351000 {
-				panel {
+				panel@0 {
 					compatible = "samsung,s6d16d0";
 					reg = <0>;
 					vdd1-supply = <&ab8500_ldo_aux1_reg>;
diff --git a/arch/arm/boot/dts/st/ste-href-tvk1281618-r2.dtsi b/arch/arm/boot/dts/st/ste-href-tvk1281618-r2.dtsi
index 391e69769941..fb9d796c77cc 100644
--- a/arch/arm/boot/dts/st/ste-href-tvk1281618-r2.dtsi
+++ b/arch/arm/boot/dts/st/ste-href-tvk1281618-r2.dtsi
@@ -214,7 +214,7 @@ mcde@a0350000 {
 			status = "okay";
 
 			dsi@a0351000 {
-				panel {
+				panel@0 {
 					compatible = "samsung,s6d16d0";
 					reg = <0>;
 					vdd1-supply = <&ab8500_ldo_aux1_reg>;
diff --git a/arch/arm/boot/dts/st/ste-href-tvk1281618-r3.dtsi b/arch/arm/boot/dts/st/ste-href-tvk1281618-r3.dtsi
index c5acb60c15c9..1764ddcdf08b 100644
--- a/arch/arm/boot/dts/st/ste-href-tvk1281618-r3.dtsi
+++ b/arch/arm/boot/dts/st/ste-href-tvk1281618-r3.dtsi
@@ -156,7 +156,7 @@ mcde@a0350000 {
 			status = "okay";
 
 			dsi@a0351000 {
-				panel {
+				panel@0 {
 					compatible = "sony,acx424akp";
 					reg = <0>;
 					vddi-supply = <&ab8500_ldo_aux1_reg>;
diff --git a/arch/arm/boot/dts/st/ste-ux500-samsung-kyle.dts b/arch/arm/boot/dts/st/ste-ux500-samsung-kyle.dts
index dad2844169b1..61023711f113 100644
--- a/arch/arm/boot/dts/st/ste-ux500-samsung-kyle.dts
+++ b/arch/arm/boot/dts/st/ste-ux500-samsung-kyle.dts
@@ -481,7 +481,7 @@ mcde@a0350000 {
 			pinctrl-0 = <&dsi_default_mode>;
 
 			dsi@a0351000 {
-				panel {
+				panel@0 {
 					/*
 					 * NT35510-based Hydis HVA40WV1
 					 * Apparently some Kyle models can have a NT35512 fitted
diff --git a/arch/arm/boot/dts/st/ste-ux500-samsung-skomer.dts b/arch/arm/boot/dts/st/ste-ux500-samsung-skomer.dts
index 9aaf42014efe..a10710beff32 100644
--- a/arch/arm/boot/dts/st/ste-ux500-samsung-skomer.dts
+++ b/arch/arm/boot/dts/st/ste-ux500-samsung-skomer.dts
@@ -472,7 +472,7 @@ mcde@a0350000 {
 			pinctrl-0 = <&dsi_default_mode>;
 
 			dsi@a0351000 {
-				panel {
+				panel@0 {
 					/* NT35510-based Hydis HVA40WV1 */
 					compatible = "hydis,hva40wv1", "novatek,nt35510";
 					reg = <0>;

-- 
2.56.1

