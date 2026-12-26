Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798253415;
	b=O2KIvM3vqdgab/cipCN0V5OFM38VTdBUwHj0p5H047Z7FiDwQECzml6k8S8IZILo8fBR
	 UCfK0ZT89TM5r137IvX9FH17CQyeVPHYcCgMMxPtTqAjCublnZaPFW95MowF5txb33oRJ
	 97Efeve2u0IguXtiEpm03u/fRlLLjwptCaG33GUDzDCOIuXiuP1zGvTQTyh6z7zO+Ku9e
	 lWClWgKCyvitFwcnXtmE9CBDmwPEP83roW8D12BjQYoNcxA067PCxN0ZKXf6RQgnppE8I
	 WNlM/JL/W5kEaW96LmmC1KSH1+xbeIitagiOnqyVDmFBkyccuCBJUThj/MtVFOCBxvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798253415;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=B2EDDmQMr2yqgagGTJsSILnRoDa7OCRDDRchhG+In2U=;
	b=chHYY6dNh2HvVzVgez++iiLyc7G+h2yvYGsFWtoGpwVABzujyOuYvdxhKskEtzt2+ZAg
	 JJ99g1fsNOseHn9XXJvVHC30aPUxHzCPQVlUJAbYgL8MXmVSTT6kyl0vucXQrrIbNPqJl
	 2PDNFMNJbgfcWcBl5VkYUEvZM58rVG4a3zvrWZhrmzrkh3JdDIyQ/eGo3ayrJszPcIa1L
	 XjZ27nGgK6M2N68KwHRblJLZ6rclT1nzZTkGRagNqzHUrRsWDci+EKnX4oZEZ3yQTL2wb
	 7ZQoJBf1mgHkDV33Zwk90fFRuQqdtIxOyinGNZc49leQZGPPWmiGSz3mBFSj0h/CAng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qNldc6Le;
	arc=none smtp.remote-ip=74.125.229.6
Received: from mail-dy2-f6.google.com (mail-dy2-f6.google.com [74.125.229.6])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0AB4606A31A
	for <devicetree@vger.kernel.org>; Sat, 26 Dec 2026 02:50:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0AB4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qNldc6Le
Received: by mail-dy2-f6.google.com with SMTP id 5a478bee46e88-38d2a81304dso905727eec.0
        for <devicetree@vger.kernel.org>; Fri, 25 Dec 2026 18:50:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798253414; x=1798858214; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=B2EDDmQMr2yqgagGTJsSILnRoDa7OCRDDRchhG+In2U=;
        b=qNldc6LeHZ5yILJAeiM/6rAT5MRsFr2KSaS81moql05Cxhm2LwvAXaUTfAvzwRrSiz
         Z7qQig2JSBOJ4hBRSJR1CP4ASsqLZler08JHcZu9E575wK89yUYGvNpfQi0PLV6lgPZr
         LJUnfMXWY4RvXykVw8zIvLvY6jkz2ddRMFWirjc+LjAWUI1Fsnssp5vbID7lKdbvjfAo
         Zl8QzG3k6PNrbmr7OzuzWoR2T4Wj5KEQkfqjzubfWI25ef88tw2NNYRgtywKaZoTqu3R
         HJqtTv4G9JLjHeRQXbTrN+qodZRWMcdK2oXbcgeKgR3J7y3ke3lqhO6JS5st04Swh0T4
         /AeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798253414; x=1798858214;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=B2EDDmQMr2yqgagGTJsSILnRoDa7OCRDDRchhG+In2U=;
        b=J0zw/4/LjydniO0ZAjjeA2N/g7eqqI4yjN+K0fFgUHieSa02hW39qb90viIu+m96gZ
         uzrCQ9PHFn7wxZsCFQBajy019D4E5afKUwnujIrj3r4AvO1Qo+hP3FRfG9NaBAdbnDP3
         KGP4Qsm0WrjebZJCyt4aBx3889k0mwt6m63ZPiDh+coN8a937L9v6tHxtbKFVAmL2Oa9
         QxuygBivN9JXqw4jldu9mKZ/gZuQ8gCZepJHeoYC4gtPXJq8XbP+Qfv1vAo6eY/1RUKo
         tumSPpqlNOIoklqQvDjzJzX/lVmVb9KxwTEOOwyGMFqEzsSE419xU/bj7F3cTTYyxL21
         hZDQ==
X-Forwarded-Encrypted: i=1; AL+hErH32Y1MnFPyu3CxAw6sGSoom1HjzcM6UPXZa988LvNwIRci7XWJ7zJWh/vEfaAoQXNQV8neVr57uQhQ@vger.kernel.org
X-Gm-Message-State: AB4q+uEkuwInP8X9ELwSBbfhGYY6SOt866yhL/EXeW25f6Gg306u6TAY
	u4OAE9qG16usFcjeVJ4Cyhc7J8pWhGRZWRb4qhOUHTNoYdQS02C9rCYW
X-Gm-Gg: AZFdTZfivk50EJUFzlyMC1Qhig+OHn5tWZEMsQzNpNGW9dzQ5EWlLNfei/+mlpJ20Q7
	0WVRM1EymLF4Gnr6o7OZl64B7DmLbnmE0pKUbGm1ECgVrRBj4JsQGddZLzKpLrWiDeNJkpRV7xP
	DaiJg2WS3RWXTe/y37GUb8oWCYosS/KGts3YeJu9zSKx6YxoqQ+nRGeWhKuPNbCN6PZwTpx/R7/
	PAIoYZblNsCUaXvqKg0toUL70TiSffWpUpSXYRZmowcu9KifFRftNuECJysPxhIbsSWQvLUXErN
	Zak2xfs23Lj407VCjip1J350zLmTaTPGhLLyqAiLR3pgxtsAhO9SJ+NkvsKry7F2vzHddEZozwB
	rL/35wTiEOG25p3iV0fT6tOmSz5vnB3lTCGx+8GzDQF7eb0EnYgqihf3nJ3hpfNOSuE68pnq98X
	L1rPe3wEDxZk70586X1uByKCWhuJR7sQY6G6Rdu4v38/CUntmxvhqL6TfAptTYK0hNekf1OXX0F
	+3Y8AfF10Kr6WnKl3OSP7OYSrXyqYWbIiGKwxM1PvoZ833S90z7mNxVzbhL2zeXlI15fqaiGyKL
	6X9BZarNmPm1I1VXrY/JxtSZW9hc//EtIdCf3u6tpy8PyI0TKKVaRfBi95yuS3Bod65rf6r7x1h
	r
X-Received: by 2002:a05:7300:2302:b0:38a:c804:4572 with SMTP id 5a478bee46e88-38b278d06ddmr18714616eec.10.1798253413601;
        Fri, 25 Dec 2026 18:50:13 -0800 (PST)
Received: from server.lan ([103.213.4.52])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f6d75a8sm61127128c88.9.2026.12.25.18.50.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 18:50:13 -0800 (PST)
From: Coia Prant <coiaprant@gmail.com>
To: heiko@sntech.de
Cc: robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	Coia Prant <coiaprant@gmail.com>
Subject: [PATCH] arm64: dts: rockchip: rk3568-photonicat: provide PHY ID for SGMII PHY
Date: Sat, 26 Dec 2026 10:50:05 +0800
Message-ID: <20261226025005.3903917-1-coiaprant@gmail.com>
X-Mailer: git-send-email 2.47.3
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

The SGMII PHY on the Photonicat board (YT8521 at MDIO address 3) is not
reset by the bootloader on this platform.  When the kernel's MDIO bus
code tries to auto-detect the PHY by reading its ID registers during
registration, the PHY is still in reset and returns 0xffffffff, which
causes the PHY driver probe to fail with -ENODEV:

  rk_gmac-dwmac fe2a0000.ethernet lan: stmmac_open: Cannot attach to PHY (error: -19)

The reset GPIO is already described in the PHY node, but it is only
asserted after the MDIO bus has been scanned -- by which point the PHY
driver has already failed to bind.  This is the classic chicken-and-egg
problem for Ethernet PHYs on Rockchip boards where the bootloader does
not perform the reset.

Bypass the broken auto-detection by providing the PHY ID in the
compatible string.  The first group of digits is PHY ID register 1
(0x0000, the OUI MSBs) and the second group is PHY ID register 2
(0x011a, the OUI LSBs and model/revision), matching the YT8521.

The generic "ethernet-phy-ieee802.3-c22" compatible is kept as a
fallback.

Fixes: e977e7f46472 ("arm64: dts: rockchip: enable SGMII LAN port on rk3568-photonicat")
Signed-off-by: Coia Prant <coiaprant@gmail.com>
---
 arch/arm64/boot/dts/rockchip/rk3568-photonicat.dts | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/rockchip/rk3568-photonicat.dts b/arch/arm64/boot/dts/rockchip/rk3568-photonicat.dts
index 0de422d67342..22f1554d52cd 100644
--- a/arch/arm64/boot/dts/rockchip/rk3568-photonicat.dts
+++ b/arch/arm64/boot/dts/rockchip/rk3568-photonicat.dts
@@ -361,7 +361,7 @@ &i2s0_8ch {
 
 &mdio0 {
 	sgmii_phy: ethernet-phy@3 {
-		compatible = "ethernet-phy-ieee802.3-c22";
+		compatible = "ethernet-phy-id0000.011a", "ethernet-phy-ieee802.3-c22";
 		reg = <0x3>;
 		reset-assert-us = <20000>;
 		reset-deassert-us = <100000>;
-- 
2.47.3

