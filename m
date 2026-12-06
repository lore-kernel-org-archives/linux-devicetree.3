Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796554912;
	b=s5KHpycz1iMKYaXAJr7G0hCfZMMEHRUWPxmxh8wr0WPIIpmkz0nwjHf8cLFV5TFvcC66
	 aN8VZDVWCbDOwGx9YDgJezmJJ3IsB7i+UyhDJ/MppCsTxTIkZwJ4XIoQftJGfCjJFtxW2
	 T/EfbfolDRwIKa3zqKXWbY2cx714b3Bf0Diev8I7YBburXArbMUH7cdSFZm+4zDZ09S67
	 1I1NBFqVcu9SekQQnzlgnfWejji378D0vY6WR+kJ/ZI7rn6gKtVUMS7+5VOJXxVpPJmCa
	 SOzA+QNP4qgsb77v+ul9q766N8uIp5eYmA2/qtn4QyozOZgnT6TBZ4cw3whc/Wk2Fag==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796554912;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=h9/YfU8hAAogatMrjbJ4n+NFjy89klzZE5sOYB9oooo=;
	b=Pvy4uzYEW2S8vgh/gyVg9W0f5PBMdkmHkwEt5aMAoFfbctwPmm8yxB7UCOFhlnHt/eh+
	 XmN8Y4P9oYBg5Wwuo2DO7nRZ/CVZsYoeYiZXHPoU4acH27kjy36VxJkMiOpvAASqoPjQD
	 eehDo/9CwgFv5wdEEdIeq+/ertUgVyIro/QnLg02ygcVSZ4C659GX8nmQfuNRrsuSRh71
	 vRVJwMtJzyNq2KLlVnVGhT1BeRXXbBiA5TMOL21m6M4wGYWq05I05SyLKSNkD+d333tbJ
	 2BfyKRKi/d/2iPkVaf0Yvo2gXAT3SSV1tS3PsNMA45pn4MSXbSTjSM0i8xxMsRZnNBw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DfxGsyTj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE71D606A31F
	for <devicetree@vger.kernel.org>; Sun,  6 Dec 2026 11:01:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DfxGsyTj
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796554912;
	b=Pc3pg22vB7bQFdPJMFBbKwY01aVGPZCUsqIQHN0Zzblvryyzx4m12s6XQDFKxuorlhW8
	 w6OCByJh1mieipw6QE267UudD063N0whm9omFnuVUp+tU1BK4VQvAcTJb6/OzwjE4IOVf
	 trCa2eGjeUZBjn1cvUsjELRT6fX17MTcmScKqRqXMf6p1tA5Yo99c7eN1cZcl2iADvOd+
	 T5yrq2OlDSIzs96qs2qwznJI5Yiaf8U3ZVC2EbmLCgNR77oK4ULhU1mOa0Fkda1SCEn4W
	 7bg/v2x1ZkGaHJSbFY57Q8hQiEWTLQyG76+flhJRFZlULNA2jZE31H9zrF+cVT26o4Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796554912;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=h9/YfU8hAAogatMrjbJ4n+NFjy89klzZE5sOYB9oooo=;
	b=0gLLWZVIvZ7IygoXqbJtJBcX4E2/PF7maEohIgNDPvrVzW7yxwHGhx9H3gRrcc80b3sW
	 WyaohBlTLc8Fbkwc2NT8QEiheWMmkTG2nuNZArhTwLedLqI6OPh13DvGmiiJtRfmaWDw5
	 KHUvNZ2ZuUt93LybmW4GLvZw7Lpi4ZX9qpjuEaHnkzf4Pb3AISd3D2584L/1MWm7PV5RK
	 0yzx2G0vNyMfzCk3YFPGUXnbg7MGMa2RLSt1xZ4x4naMLk3BvmYl3rfOo6Mulzy1V3tb2
	 3ln1YCnQeOtodK4cUSi+g3nSPMA7Pi5p47wBpIeCIZczgthIMaCde0R9iV0t/8vXmbg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 084421F00A07;
	Sun,  6 Dec 2026 11:01:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796554912;
	bh=h9/YfU8hAAogatMrjbJ4n+NFjy89klzZE5sOYB9oooo=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=DfxGsyTjeaaEYALPKeEBx1ms20Jv+NyqTwOSKkE+0KOc8c/Qn0R8QTGMuOvd1rNLz
	 AwCiQBHsuT6rzkRK9hCQ7ZOTCUwawRQHw0D0eOL1iitNvHlyRUL4+Ocyoc7KVLC7ni
	 AdgBXYcfDAm4sWGKPJa4s2vhPm9WtR9F7AgPPatuVOytfegIMtpCrp5dmz7aSYnZlR
	 YOInbSj/HIe/ySMvjBvKIckqHPhYPUkQhS09TRTNhkKAEskH+9my5ANggf4NMYloch
	 N7rpYkwtq1vKt5Y8ZZFwbzhm3HQLM5dF0t19s+rNPp/vgSPH/hYQrjDoZUr6/NxU+M
	 15fp9R/oQ3uWA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 59BA850711;
	Sun,  6 Dec 2026 11:01:51 +0000 (UTC)
From: Tobias Merkens via B4 Relay <devnull+tobias.merkens.bayern@kernel.org>
Date: Sun, 06 Dec 2026 11:01:30 +0000
Subject: [PATCH v2] arm64: dts: rockchip: Add SD card power-off delay to
 RK3328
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
Message-Id: <20261206-rk3328-sd-delay-v2-1-fb1262882ea1@merkens.bayern>
X-B4-Tracking: v=1; b=H4sIAIlAFWsC/yWNS27DMAxErxJoXQYkLctyV71HkQVtMY3axi5E5
 9fAd6/tzu4BM2+ezrRkNfe6e7qi12x5HBbgl53rTzJ8KOS0sGPkQIwByldVcQRLkPRbHkAUPVG
 SrorBLaufosd834zvh3+2S/ep/bRq1sYp2zSWx3Z5pbXnkJCRhDm12DY+AJNq1/ojNIICHmMHs
 a9rYF83nBoJXgVwy5te4KY2Ae3lLL/jYGr7fjy7wzzPf4UNByrgAAAA
X-Change-ID: 20261206-rk3328-sd-delay-118411dab386
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Heiko Stuebner <heiko@sntech.de>
Cc: devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-rockchip@lists.infradead.org, Tobias Merkens <tobias@merkens.bayern>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796554913; l=1603;
 i=tobias@merkens.bayern; s=20261206; h=from:subject:message-id;
 bh=rmIvEf2q6/f/zT7V3EkuiXfJ73FBJgRt46JedqfaFo0=;
 b=hF8RYwwvDaf4bborEw7gv85ooDExkQA7zLk25ST1G9r3Y0Rpg/EDAFAtBh+nz+rlZySYQYPVk
 biDA4CqMz1iBE+mBKNpQW3pKiJ1wtJCm5eo1a2GrRou5/Nx0rTmBrou
X-Developer-Key: i=tobias@merkens.bayern; a=ed25519;
 pk=NAfW9h4kOowd5pLzSpOvPBsYHMMgTrtHAni4dVWfe5Y=
X-Endpoint-Received: by B4 Relay for tobias@merkens.bayern/20261206 with
 auth_id=1761
X-Original-From: Tobias Merkens <tobias@merkens.bayern>
Reply-To: tobias@merkens.bayern
Content-Transfer-Encoding: 7bit

From: Tobias Merkens <tobias@merkens.bayern>

On a NanoPi R2S with a UHS SD card, every reboot hangs until the
power is cycled. The board boots fine when the MMC core waits 1.5 ms
or longer after it switched off the card supply.

Set power-off-delay-us to 10 ms in the sdmmc node, so every RK3328
board gets it.

Signed-off-by: Tobias Merkens <tobias@merkens.bayern>
---
Tested on a NanoPi R2S with a 32 GB UHS-I card, on OpenWrt kernel 6.12
with the delay backport. Not tested on a mainline kernel or other
boards.

The change and the commit message were prepared with Claude
(claude-sonnet-5-5). I reviewed both.
---
Changes in v2:
- Move power-off-delay-us from rk3328-nanopi-r2s.dtsi to rk3328.dtsi
- Shorten the commit message
- Link to v1: https://patch.msgid.link/010201a22d909746-21eeb94f-7a0a-408b-8c55-24572d7a64ea-000000@eu-west-1.amazonses.com
---
 arch/arm64/boot/dts/rockchip/rk3328.dtsi | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/boot/dts/rockchip/rk3328.dtsi b/arch/arm64/boot/dts/rockchip/rk3328.dtsi
index 26c9f4558e..d552131632 100644
--- a/arch/arm64/boot/dts/rockchip/rk3328.dtsi
+++ b/arch/arm64/boot/dts/rockchip/rk3328.dtsi
@@ -945,6 +945,7 @@ sdmmc: mmc@ff500000 {
 		clock-names = "biu", "ciu", "ciu-drive", "ciu-sample";
 		fifo-depth = <0x100>;
 		max-frequency = <150000000>;
+		power-off-delay-us = <10000>;
 		resets = <&cru SRST_MMC0>;
 		reset-names = "reset";
 		status = "disabled";

---
base-commit: b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f
change-id: 20261206-rk3328-sd-delay-118411dab386

Best regards,
--  
Tobias Merkens <tobias@merkens.bayern>


