Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796394554;
	b=AKuk27F5ZeJp51KJTp5BOr4wnEMIZOYARx+rAwl3j+DHn3bK8kKc/LVh6bhIqLJxpHeI
	 8D75HrAgCkCEqM1MdIRGZ0u+eAMD93DTli57wVOu44FDcR0Cq2ilRi+PsdQ3+FRqQOAFF
	 XguxlUA5SNuIpN2FUE3/2BUlIztM9nkPqgITKIFYeKhBmM5p9k6Hu8AI7W5hS+iDmsY1H
	 96ZVis52VqZVNQt6Psml5n0kazKs1cBKAguiaBj0XynaCw/L2DBZfcVAXGcP0mEL5kN0+
	 enuN0t8YPF6pT6NT36Gm7Y7yIhKUNaF8JU0v24GDoVWpP8NGIzGN2qD1SkHrOcDeR2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796394554;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=Tbi2vc3SqSMDLHCg8Te6QgtUp7KZltcKCj3PZMnxid8=;
	b=BiReaMFtjk1zFzAeGdrKhF/EpQdUgDpXE6FLhO1hXUON/Io9bueVNX3JLFnlOHzPM8kn
	 T0RR92b7vDog8Rc/MnYAckmwI7NIXozC4MLKMn8FIaovYOt+QBi+9gXUylqaAR9dJHxBI
	 JzyGVh+PUZ6ahJmffsgF/hVq08zlQC4jvMcixaekvCH7u/YyG0+Odqzc2zeWOESAlpr3M
	 PmLli8w7zEiUfpNRqnsYgsB/5xJlrYiyB85koAiZBTCVruskFPyrnG0bOsUNu3u8UgHRD
	 PAnaa8PbbdsMo4w/z/omX0GsDCNhf03OLmhLe+4rN7Xf5ySBNRq2j1EXm2CYhv2+T8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="SdD/oXTJ";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80115606A32C
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 14:29:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SdD/oXTJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 191A51F0092C;
	Fri,  4 Dec 2026 14:29:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796394554;
	bh=Tbi2vc3SqSMDLHCg8Te6QgtUp7KZltcKCj3PZMnxid8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=SdD/oXTJ/cW+xwYDlKpeo+x2aGG3RUHylHQ6b0gCwiHQW8vod7J5FNjGZEpcw3VB9
	 iUzMXJnkMJPGcyKAcVqrJ0mheE/d+I3nlWotmqmLJEuBBw7SHI9v6/3VUMSfIvL3JJ
	 2RinCSVud+8Cc0x2xY9WxFmq7ZyiJknLhvQluFX2jUbK7uTlVyq0EpLgRp1POgSTh5
	 O4vCXf0rAycSYeLj53aGwjP2uxc4Rxia21PAeCIKB8QOHKnAk+U4GG8s5ZGxRazmpC
	 BLTl4ozK/2ajrRoPqhL1E71XOUMRlXHdt+y3AQbtXRQNrYJAERMaJHP4QBBBjgxY1v
	 MVuu6ahXMskjw==
From: Linus Walleij <linusw@kernel.org>
Date: Fri, 04 Dec 2026 15:28:58 +0100
Subject: [PATCH v2 14/20] ARM: dts: nomadik: Correct the camera I2C unit
 address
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
Message-Id: <20261204-ux500-dts-after-powerdomains-v2-14-989e676de581@kernel.org>
References: <20261204-ux500-dts-after-powerdomains-v2-0-989e676de581@kernel.org>
In-Reply-To: <20261204-ux500-dts-after-powerdomains-v2-0-989e676de581@kernel.org>
To: Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org
X-Mailer: b4 0.16.0

The camera node has reg = <0x10>. Match its node name to that address
to fix the I2C bus warning exposed by the controller node rename.
Found with W=1 CHECK_DTBS=1.

Fixes: 09e02f4d1d3b ("ARM: nomadik: add I2C devices to the device tree")
Signed-off-by: Linus Walleij <linusw@kernel.org>
---
 arch/arm/boot/dts/st/ste-nomadik-stn8815.dtsi | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm/boot/dts/st/ste-nomadik-stn8815.dtsi b/arch/arm/boot/dts/st/ste-nomadik-stn8815.dtsi
index b90c15352c13..b7c3bb5717dd 100644
--- a/arch/arm/boot/dts/st/ste-nomadik-stn8815.dtsi
+++ b/arch/arm/boot/dts/st/ste-nomadik-stn8815.dtsi
@@ -728,7 +728,7 @@ i2c1 {
 		pinctrl-names = "default";
 		pinctrl-0 = <&i2c1_default_mux>, <&i2c1_default_mode>;
 
-		camera@2d {
+		camera@10 {
 			   compatible = "st,camera";
 			   reg = <0x10>;
 		};

-- 
2.56.1

