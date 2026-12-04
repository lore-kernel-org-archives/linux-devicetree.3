Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796394552;
	b=wZVX9LkPqpSXqf8BLZNZ6cAOeVWS4+99FeSELZ2Pl6bGXAC+fo0PM1RHjoFTK8OqnjpQ
	 obS1slGhWKLnt1Lb1J8ZkBRaj+Dd8cu2JKqAKSgNS1awsDLUCBdEryTPJHhtKWmb+IPCf
	 rDHIapq/cGB2Vfajs/1VKek4WiuuY89b+lyIBcha1awlUBYGxe+tYsaDZKigNG3U3UBaL
	 yessMEpCj32GVHmyVM5C4jqNWoG28/deoOYcmO26YFlJ0sTtTEl+bIT7laD5pqVZN1MlP
	 kna1SHjCo4PAywOkase5oufzKDfjXxIwZ2I9CKq+PxOjxJ1bVuMzHcJIOofWk4OJBig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796394552;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=97qLk5qZEben3Ei0lHE03MZiWrEcGrpcpEHOGYx2x1I=;
	b=swGEHJVSKv9AaFwuEhhHjyHDHFOzZE5sONunpQwRC9oM8CVz6qX07hE7ZuCYUql8q8Oi
	 IIOnW/Z8SLiAfKLH+GsByQ9kQUMBX9LHwjVj7BL+SVeHLiuXcHgP9qzK6bDn3ZRQdwWbk
	 LnXpuahQqa6BRpfp42mPXnVY3496i19437yhwDdkpg3MoXdgtR9wXgIfbv72C7BnHcdC4
	 K/HDNf7GwPVqbUyPF7DLYZ44EKl0sKTUx+d/BhSLWzdTvu61W4Z8xzhiN2kZadlXASuWv
	 LSzFgKbgNySvh/LRKxazQhd3KMIQEsKPQIgbLY55YgZblKVuRPgqcAnnfOAWgl26fqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fqwD1ie0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF3AB606A32C
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 14:29:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fqwD1ie0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5B1AC1F00935;
	Fri,  4 Dec 2026 14:29:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796394552;
	bh=97qLk5qZEben3Ei0lHE03MZiWrEcGrpcpEHOGYx2x1I=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=fqwD1ie0yzno1Zvj6Zrs843rL3QBNjiTLrVA9QLa7JAfVhr5udxJYSm60SQHeXFEb
	 3As1EyqR5NXBYa55SuedOsRZr2VVlRoCaFDTbwvsgMTZrWJxjh0T3iCaCfAG9rpKZ/
	 4pLi2R+qaxUO1+YM4MnB7pFYtd2rvVpABR+daD4DXkvKEIOs5rwW/jlMeRY/6aiEAz
	 d9DZZoBhMhIeM99ilRZoHeRBVaVT80e1Bho8a90UeJoyB90FhL5MILtjBpfABfvjYL
	 aaub5YGre5P/K1BaWTIMaboGp2hNvD7+PTCA/z5EVUrfP7pBnG+c8b8QHXijiZnAkF
	 7WDFKdNVjxwfQ==
From: Linus Walleij <linusw@kernel.org>
Date: Fri, 04 Dec 2026 15:28:57 +0100
Subject: [PATCH v2 13/20] ARM: dts: ux500: Correct the STMPE interrupt pin
 property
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
Message-Id: <20261204-ux500-dts-after-powerdomains-v2-13-989e676de581@kernel.org>
References: <20261204-ux500-dts-after-powerdomains-v2-0-989e676de581@kernel.org>
In-Reply-To: <20261204-ux500-dts-after-powerdomains-v2-0-989e676de581@kernel.org>
To: Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org
X-Mailer: b4 0.16.0

Nomadik pin configuration groups use pins, not ste,pins. Correct
the STUIB STMPE IRQ configuration so its pull-up is applied. Found
while validating with the converted pin controller schema.

Fixes: 07523a6cb6f8 ("ARM: dts: ux500: set pull-up on STUIB STMPE IRQ line")
Signed-off-by: Linus Walleij <linusw@kernel.org>
---
 arch/arm/boot/dts/st/ste-href-stuib.dtsi | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm/boot/dts/st/ste-href-stuib.dtsi b/arch/arm/boot/dts/st/ste-href-stuib.dtsi
index 1f0f4ed74fd2..e2bd0418bb7a 100644
--- a/arch/arm/boot/dts/st/ste-href-stuib.dtsi
+++ b/arch/arm/boot/dts/st/ste-href-stuib.dtsi
@@ -128,7 +128,7 @@ pinctrl {
 			stmpe {
 				stmpe_stuib_mode: stmpe_stuib {
 					stuib_cfg {
-						ste,pins = "GPIO218_AH11";
+						pins = "GPIO218_AH11";
 						ste,config = <&gpio_in_pu>;
 					};
 				};

-- 
2.56.1

