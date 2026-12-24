Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798129161;
	b=v2BmCT1xYLTgn1ScJg5BCEI41fW+KXlzRa7cqzxdGse2TNplH6aAcTAFbu/CHZ7S8cC5
	 PTLRZAeQ4TEILcn3jlwhurjk5NOWW61sDwkY+eo0/xUywnRErABrPtDX1My9xFait5gFb
	 1k9NxZtABzwoUOO0P/SgKLZ53IfMZOIhHTn4fMz3Sw/g8RZtYpDWFpmV22RwsZ9KJ9EvW
	 1eev2z5LPisEKA3FVPS65xu8Zbjg/9KyxsLJI6YF+eCdFrjGNHqfXgNQ0Tg0RINjoW+CJ
	 qYr0heZi7+W8LU8uJi3XjBx9uQqUI3bbQKdfxnihhGOTChZDwTAg4A7FTnpZ7kRw10A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798129161;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=kmDzYiinSJThwQffhcRw1v+T9FGSUzgaXwvzR/7QRsM=;
	b=UDZ/bJSH7PMtTuRpV2ATk+fSNfifZIc502CBmzltBAIaJGb7IgZZUeWnjtyQBx+TaEda
	 1u6zY/AfRv59L3ePL9ObAB+OgVReKsUrXeiwFAQHAzYYPYakszliFTRdUcyr2hO35nxi5
	 wzjtzLDjhxl1V/VABD7IGfuPA8soaUNOXxG8VSnmZgE9O/IJkRqp2VOTy8ViBLWCv+LOb
	 TRByBJC531gwQphLtiBIwNtVV1jM6LBUuIknCeahgf7L+JjaEklFFZKd4isS4vLfkVj/0
	 HHkyNkTv8IONCoi74nD/Jb8TvbhOJhOuL8fEFlKPnD4ECobzyS+jlMoN3BSUKqmuXTQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Aqdfp8Gt;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECEB3606A333
	for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 16:19:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Aqdfp8Gt
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798129160;
	b=IqVuDilb2JAoVaIQe8j0ixgz3JQ+oGvC7cCLOP+2ofhNapufpJHCLkwhlF9FOZpvdRED
	 xo1gQctp29udLqfqqc8JM4qaCZA9eKjCZQWYTwV4TvRs186z0BSiw1BzKOTY6YJYi2P7z
	 HP1zbG9DHJuE8mgfdDRfwGhm2FFHZxVfvqHZrojLbqRKmcbVkSZBNqzJ0PG80XzCA/dwU
	 qwGLywXSgXHSchnWHsw6xUuRk0HJl3DuQAVo6JkR3xdRBAJOGUAd70TW69Tx9toEXugnK
	 N8iNpqKaiq3n4fYqnGe56MSq3jc9sib098sYTzpO3hIH8cU7O+pkAdf2u0redCx4GWA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798129160;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=kmDzYiinSJThwQffhcRw1v+T9FGSUzgaXwvzR/7QRsM=;
	b=VyUpSCJT80u0A8DoyOIJtQ8vDr8oVuigwQHgRlFEru5XG16K7uJqDy1PpKBJjHV7Pru+
	 Ro5/LCL0OICSRVsaOng1sm4cZuunlsiIkUNZF8eESm1EWuZOn/P/cggaFl2KIeYeceXYo
	 aMYAZ5D3s+89mmNEFAszw8HDjQCy8bCiJj4F8ZR+pslxPBrN4e8MSrYW+mIKJ7NmTXQGJ
	 9E98yZlOobB/BblusKT+CFm6GS8zh7W0ulm9jg+dX3deH6cfJHlEwcapEZlk6OULxMGnf
	 Cc+2IAEzgubAA3Tq6dxyQ3YKdMUk++9C9dxxYnvMw/4E8te+v/TBeJrJtcVWO8TAX2w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 009CE1F000E4;
	Thu, 24 Dec 2026 16:19:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798129160;
	bh=kmDzYiinSJThwQffhcRw1v+T9FGSUzgaXwvzR/7QRsM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Aqdfp8Gt9YxNEbi7pqHQ0yun+vcyKid7sTDWZfmPya5MDeBW2gOxgSdKYpq4ZJxRo
	 AeduPBlHkeMaC0IZUzB0yId5Z938lQwlFM5aIOs0oBvQQrET9YWo0rUN863esO8zCG
	 DAk3G5giJi4C95RFIbm8CmTnAyHN8XSOt0N/KQd/vjyZDrys4ZJk8wGAH2OS1GRpF6
	 TNrgahHH+WXYttt6sB2rXLM1qHso/09ULEwA0s7JVO1RWQ2T/KrzVYusfgOlRpP2h0
	 mg2kJt+J8RLv7WluvChcNHad5LMeF/U7WEeU99T4gv5+OuoVFOvaLQWCPjvZ51ChDE
	 nrkogxBChrrhQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8294E575FD;
	Thu, 24 Dec 2026 16:19:19 +0000 (UTC)
From: Ruiqi Liu via B4 Relay <devnull+Pnut.vip.qq.com@kernel.org>
Date: Fri, 25 Dec 2026 00:19:18 +0800
Subject: [PATCH v2 2/3] dt-bindings: soc: rockchip: grf: Add USB mass
 storage reboot mode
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
Message-Id: <20261225-b4-rk3588-reboot-mode-v2-2-0135b767204d@vip.qq.com>
References: <20261225-b4-rk3588-reboot-mode-v2-0-0135b767204d@vip.qq.com>
In-Reply-To: <20261225-b4-rk3588-reboot-mode-v2-0-0135b767204d@vip.qq.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Heiko Stuebner <heiko@sntech.de>
Cc: devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-rockchip@lists.infradead.org, Ruiqi Liu <Pnut@vip.qq.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798129158; l=1854;
 i=Pnut@vip.qq.com; s=20261224; h=from:subject:message-id;
 bh=6PcwazLLNTPl3UFvW0/Zaob62k+Fp0bYd7WIKwTQQGQ=;
 b=hgeHKaS9A/x3MSmGixuoxQuTSYxaguzg93svYZwZzg38w5YF/mJDtYaMVVhf+2bGCY3TFh4eu
 09zkwWXh3sZDssUXqQHmVItBFk2aOtrb+MtyvuHwKl0OH519p4svzQ/
X-Developer-Key: i=Pnut@vip.qq.com; a=ed25519;
 pk=CdIoF9l3A1vHgPJXQ58zcWntxB44bGqWSczMOfSm8Xk=
X-Endpoint-Received: by B4 Relay for Pnut@vip.qq.com/20261224 with
 auth_id=1990
X-Original-From: Ruiqi Liu <Pnut@vip.qq.com>
Reply-To: Pnut@vip.qq.com
Content-Transfer-Encoding: 7bit

From: Ruiqi Liu <Pnut@vip.qq.com>

Add BOOT_UMS (REBOOT_FLAG + 12, 0x5242c30c) to the Rockchip boot-mode
header and allow the "mode-ums" property in the GRF reboot-mode schema.

The +12 offset (leaving +10 unused and +11 for BOOT_CHARGING) matches
the fixed ABI already defined in upstream U-Boot
(arch/arm/include/asm/arch-rockchip/boot_mode.h) and handled by
arch/arm/mach-rockchip/boot_mode.c to enter USB Mass Storage mode on
"reboot ums".

Signed-off-by: Ruiqi Liu <Pnut@vip.qq.com>
---
 Documentation/devicetree/bindings/soc/rockchip/grf.yaml | 2 +-
 include/dt-bindings/soc/rockchip,boot-mode.h            | 2 ++
 2 files changed, 3 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/soc/rockchip/grf.yaml b/Documentation/devicetree/bindings/soc/rockchip/grf.yaml
index 25bdf1875..b781f8a71 100644
--- a/Documentation/devicetree/bindings/soc/rockchip/grf.yaml
+++ b/Documentation/devicetree/bindings/soc/rockchip/grf.yaml
@@ -248,7 +248,7 @@ allOf:
           patternProperties:
             # Negative look-ahead to disallow unsupported modes. The '$' has to be
             # part of lookahead group to work, instead of trailing outside of ().
-            "^mode-(?!(bootloader$|fastboot$|loader$|normal$|recovery$))": false
+            "^mode-(?!(bootloader$|fastboot$|loader$|normal$|recovery$|ums$))": false
 
   - if:
       properties:
diff --git a/include/dt-bindings/soc/rockchip,boot-mode.h b/include/dt-bindings/soc/rockchip,boot-mode.h
index 4b0914c09..6d4f55613 100644
--- a/include/dt-bindings/soc/rockchip,boot-mode.h
+++ b/include/dt-bindings/soc/rockchip,boot-mode.h
@@ -12,5 +12,7 @@
 #define BOOT_RECOVERY		(REBOOT_FLAG + 3)
  /* enter fastboot mode */
 #define BOOT_FASTBOOT		(REBOOT_FLAG + 9)
+/* enter usb mass storage mode */
+#define BOOT_UMS		(REBOOT_FLAG + 12)
 
 #endif

-- 
Git-157)


