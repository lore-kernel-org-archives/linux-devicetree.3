Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796394546;
	b=Ysfiwr/NfBXIYxHOQZB7qn8CF2nDk+KKnAzUZ/jPJO0xbL925dVPgI9VdcNQgtXTWcps
	 UKRoBWaPpn5CKIm82uVLsE9jR00OmzlYLdMv1jklXzbC5tzwm1TQFGGdgR6C/MsgnGaOU
	 OlDpqX0nyw3/Z26cBFFJ7YwJL64QuU1MkrpVsBefPflLSy9ex87GYk4HYeX3rv4VaYgwR
	 nNXvT+ZidmC0T4PNChffNXogSNRrP9zHANvpNzMst68jl5vq/Ap4Zcl45ISs/Nz9HxPt2
	 GpJ1B8x0VNu+1+4L63ykAT7QbMWyapIxFKp86PKYOEG2Gglf/ATY4eQte+/LR3BUZcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796394546;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=RJJEKth71su8ijwD4sLTXvMtrVDCPMMgyByFqaz/oQo=;
	b=KKO3RbL2WBhDqNKjKmL/wWYj6I+k5CpHu05xjK9/6xvLu/YwPlt0MlsziENNhnJpxR3l
	 YDcj21avFazPsu7P4tZ0SVlyyFfwAFWc1dVWYpvgIzp2Bvw1+pzKg888Hg3SE8SKeT70c
	 z4uv+B0Xhx5iVoABQhHfiuanKdyL4Zr47mPhx9ADsiSQWylCvO0zjZIaa4wIvV5Ywcche
	 kvG3kSW7Ys99E1NtdsiLmkORIVitJH0+NbZ0bXBj74wpbYDr+gtNVNAHlJGB+nU0nfi7u
	 cF3t1i1bqoLBKHeBGmfJRKyl3JaD0ecfPtVNXPRgKS+g7t8XHDurXNSXv5pFEDxiT1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JNlcWYBe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AF00606A336
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 14:29:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JNlcWYBe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6BF0D1F000CE;
	Fri,  4 Dec 2026 14:29:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796394545;
	bh=RJJEKth71su8ijwD4sLTXvMtrVDCPMMgyByFqaz/oQo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=JNlcWYBe3FF1Tb6w10c8ApWkx2MSYjgUgaVRtODwc+vtxVpEUt/JRaqEg4vZOYhfV
	 VNRQQed2JCbvub1EacxHCwbxCx2P9fXHp0TyAkEDCIybOxY1xAQ5+CKTqYuKnzteoo
	 R85d0LSqdLY0e2dz4MkkE/PMrdlUr4brcwLUPX4puokpO5s7ooikjaNkkUH3CNPG40
	 PyKLRSiGEaSdKyAKCK1HkB4Zec5Zt8tukmENWMhpuLz0cZCCLEtxdNvyIGxX4+IP45
	 En00Qi7Do/I0IhBTpfLRBjIvqZiyULiLFhFQ4XzKYKS483S6I84xtC7TAaZ15TqdVf
	 OIc99EctARR6g==
From: Linus Walleij <linusw@kernel.org>
Date: Fri, 04 Dec 2026 15:28:53 +0100
Subject: [PATCH v2 09/20] ARM: dts: ux500: Remove unused IIO channel
 inheritance on Janice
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
Message-Id: <20261204-ux500-dts-after-powerdomains-v2-9-989e676de581@kernel.org>
References: <20261204-ux500-dts-after-powerdomains-v2-0-989e676de581@kernel.org>
In-Reply-To: <20261204-ux500-dts-after-powerdomains-v2-0-989e676de581@kernel.org>
To: Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org
X-Mailer: b4 0.16.0

The current-sense-shunt provider has no child consumers that inherit
its channels. Drop io-channel-ranges, which is not part of its binding.
The proximity sensor references this provider directly. Found with
CHECK_DTBS=1.

Fixes: 78894adedd87 ("ARM: dts: ux500: Add a device tree for Janice")
Signed-off-by: Linus Walleij <linusw@kernel.org>
---
 arch/arm/boot/dts/st/ste-ux500-samsung-janice.dts | 1 -
 1 file changed, 1 deletion(-)

diff --git a/arch/arm/boot/dts/st/ste-ux500-samsung-janice.dts b/arch/arm/boot/dts/st/ste-ux500-samsung-janice.dts
index 1ab09e8d8d2d..f0ccf370710f 100644
--- a/arch/arm/boot/dts/st/ste-ux500-samsung-janice.dts
+++ b/arch/arm/boot/dts/st/ste-ux500-samsung-janice.dts
@@ -321,7 +321,6 @@ gp2a_shunt: current-sense-shunt {
 		io-channels = <&gpadc 0x07>;
 		shunt-resistor-micro-ohms = <15000000>; /* 15 ohms c:a */
 		#io-channel-cells = <0>;
-		io-channel-ranges;
 	};
 
 	/* Bit-banged I2C on GPIO196 and GPIO197 also called "TOUCHKEY_I2C" */

-- 
2.56.1

