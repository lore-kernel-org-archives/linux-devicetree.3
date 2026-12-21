Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797854241;
	b=do8sL0NlcCH66V3MOgeqiRMsY1E4e4ALNgAqUJ7Uva4QMfxq5dNLgUmKdNiQyaTDkobp
	 fjIV8qV10lYBilwUbi6JpPnO2VUlJVeFq92ZDoyrQX9CylUO2PqdGTCBwkXT8EfhRGk5/
	 ZGKy5iQektpWG05nQuh/DU47lXrxoA51ARkv4MPmEz3INsC0qEE6S+9HTbWGEUCGA9GhM
	 Jy23DIG0jwtrv5GQlOck2HDbPDd+vf4FDz8Pr5lzFup34dJK2qWWg9TXqTfyFR2fXaq/B
	 85yHj6cxLcU/sP8fruO7P23iqqRUA3Iz726d/cJWYOpH9YQKEp7C9TdD4+ewHoElByQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797854241;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=qlLaOM3RO+JeGToxgc0bxFSWnlkE8EIWtYa7d7nxPkI=;
	b=igkjTSdE9ZgF3ZTgJxliPLauf/pgN+f2WmTAKvYl1rkz9KGnyiVYXVDohYhbT+DPT3jY
	 7wPrr2QMfuH+Cf9KzdeVt2f2jwdngNt+0UXYjlB4l4DmJDG/QP6HzqK6mi79qr3p24M7A
	 ruCDF23eJdP7d84jY80ArXH9e/dcaMXNt0Xrv8n5SCMMFxPLVI4t269fQz6x6fYUIUa+g
	 LdOg3qyaV6caMWQM2b3EFuGyQo+q6s+vXPa86JjWvBzUIpHM820cZvL5HCTzQ0KD6ngMw
	 Bp8bn5XI2Lvh92I7aqH/03ssxx8AuCd3CeyBza5X7QGzF9DtAqmwhBkCku38PAwn1mw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="vV/Xg2EL";
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A13C60A260D
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 11:57:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A13C60A260D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vV/Xg2EL
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bd999df950so29423115e9.3
        for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 03:57:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797854240; x=1798459040; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qlLaOM3RO+JeGToxgc0bxFSWnlkE8EIWtYa7d7nxPkI=;
        b=vV/Xg2ELi707lpk3V2eqxZrq+KSs74AOfkAjPZ92Eq/4gV6GBkHBSXbG+8Co85SKZl
         Gyra2DiFWKIlr8/t2UzSS93Cz1rgpZntQ6UtSWU2dJIThYAq5hOf1KbAfzRlKM0om70c
         oV24plp1ohyyUl8PSziNGdBBKYZEGNHXYh2p8bbhwVBK0Um2V0U3iOm+CyTeKhcJAVgJ
         7znTuwR0dgVakVpONzVoY/LT3LiX2shNWr7jGI6+3ut4UZOeeob3piPvRHN9c4wOFP4k
         OEwzvPQnS+lXAiRrKlZVsASqanUee7z4Zcym7cE7U3lTg43AQC0B5hLEnWt0pBcD58Ri
         SaqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797854240; x=1798459040;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qlLaOM3RO+JeGToxgc0bxFSWnlkE8EIWtYa7d7nxPkI=;
        b=WdlKIZPXGpSWtBYe4G+yKstyzNLcr1A4ceYdGLpbBkFgmPmR2bJJAIvovZkF38J/wo
         gx2js+YwIAZ14KbJejXaTyL4Z/bLm87MdaKMGYBDrna/JRwDLcE0xQCcEkSubAKlPtAy
         RgqWczNJd8vgtLc4euF2bC0Kt4Ijuvn+EN5MccD78hFg/GKJLE6oc09Y9s2Gmj9h+vK2
         lTuMpOaE44d72txqc71aC4kk51tk1R+tA9O+qppxr/EjflWtUWHmu+d9VRF5Xbo7a0oX
         PjNKJ95RuAeiNC8y+JHFqEXQ2JFckclIhHHrRqj/KwY0m1yFV7zfhBsELMXrWemTMUjN
         FI+w==
X-Forwarded-Encrypted: i=1; AL+hErGvakljYf5/sZy7EV+ySlLzWlTNv6A0XmISnwAXK3cDFvZaYZL2Iecz4QAyHhoOt6fau5BjhdvEy4Fb@vger.kernel.org
X-Gm-Message-State: AB4q+uGuEHV1I3gDMJMVxQd1qwJEZ4QgZoLiUBYuIS3N68EvpaT6N82Z
	feY9hbBFNzocc462YG0HcMRzmJlRC9JuxMc9xxDIMgsyzJRnfbN/PVux
X-Gm-Gg: AZFdTZdoTCGhQKn6oZ4oS0KWuUkyA4H5xc0qgVEnJOkSQgpYW6WgQ3oRGXnQ6LOiw9U
	Ev5wnJje2uI2XezWZPcTNWtXpn/6kyzpRdb4Qzy6ZVBiGiZCbwyta1MhGCTIVk4B0qgXUC7jdH1
	xIQtyMOe1M6C7wN1EVfjQCtRZ0p0gEb+Nv7BOjEApaEeAzOEo1ETI5fmylv+kybXXdueo7JYd95
	XH953KmO+iYHy802ZENRIajGDqwK9aNyqYTL5OqosHMVEjp8IhDD2lKLW5j+URwewIwPmj4Mnvi
	/cCg0idEZQhZS1prcfygg21sUXigRuVA3LAZDKqI3NUKL38RjnF8yxKMbta2Oe1qtpBCOxbPQ02
	NZOB4FeeEXEScgPKezWeCNPn2/xbjcc/CRsCW51CKyOwq/shkgAV7maUtrpfsk4/3BvCnbfizo/
	rJh7dEQ1KS5ryvVFGptwjQa1Y6kHUuhf6iUPH8NEuzh47vHZKQt3+VMS9FJeySLEaC8G8vDA7Az
	h5E+aUBWvCH0AM527My0TJVJxfgBtmmG2Ik20FxGFAp6h1v2Rei6C/JKTPORBxOdug6d6cY8LkB
	ufL1M0QO9NptzNB7Z7j3PwMnmZfL/gYU/UVttjnRB6TZIMG1k0Gdmm9gOQR426JblXimoPrxRk9
	msJUlpnkrrmKqUfMqec/DQBHpdPQsQ9XOdJb0dCsH2Q==
X-Received: by 2002:a05:600c:3b0e:b0:4bb:e992:1ddc with SMTP id 5b1f17b1804b1-4bdb2567e7dmr115503145e9.31.1797854239970;
        Mon, 21 Dec 2026 03:57:19 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4edd25sm210194635e9.11.2026.12.21.03.57.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 03:57:19 -0800 (PST)
From: Midgy BALON <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Cc: Heiko Stuebner <heiko@sntech.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chaoyi Chen <chaoyi.chen@rock-chips.com>,
	Jonas Karlman <jonas@kwiboo.se>,
	Midgy BALON <midgy971@gmail.com>
Subject: [PATCH v11 05/05] arm64: dts: rockchip: rk3568: Use the NPU-specific IOMMU compatible for the NPU MMU
Date: Mon, 21 Dec 2026 12:57:14 +0100
Message-Id: <20261221115714.99826-6-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261221115714.99826-1-midgy971@gmail.com>
References: <20261221115714.99826-1-midgy971@gmail.com>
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

The NPU's MMU is not the same revision as the other RK356x MMUs: per
Jonas Karlman and Chaoyi Chen (Rockchip), only the NPU and ISP MMUs are
an earlier (v1.0) revision whose page walkers fetch the DTE/PT through
a 32-bit bus; the v2 MMUs (VOP, VPU, ...) behind the generic
rockchip,rk3568-iommu compatible support 40-bit DTE/PT addresses and
work fine above 4 GiB (verified with Fluster on an 8 GiB RK3568).

So give the NPU MMU its own compatible, rockchip,rk3568-npu-iommu
(binding added in the previous patch), so the rockchip IOMMU driver
maps it to the constrained (GFP_DMA32 page tables, 32-bit DMA mask)
ops.  Leave rockchip,rk3568-iommu untouched: RK3576/RK3588 DT nodes
list it as a fallback compatible and must keep the plain v2 behavior.

Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 arch/arm64/boot/dts/rockchip/rk3568.dtsi | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/rockchip/rk3568.dtsi b/arch/arm64/boot/dts/rockchip/rk3568.dtsi
index 7d16dbb27..2117ce4b7 100644
--- a/arch/arm64/boot/dts/rockchip/rk3568.dtsi
+++ b/arch/arm64/boot/dts/rockchip/rk3568.dtsi
@@ -29,7 +29,7 @@ rknn_core_0: npu@fde40000 {
 	};
 
 	rknn_mmu_0: iommu@fde4b000 {
-		compatible = "rockchip,iommu";
+		compatible = "rockchip,rk3568-npu-iommu";
 		reg = <0x0 0xfde4b000 0x0 0x40>;
 		interrupts = <GIC_SPI 151 IRQ_TYPE_LEVEL_HIGH>;
 		clock-names = "aclk", "iface";
-- 
2.39.5

