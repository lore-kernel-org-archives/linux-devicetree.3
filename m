Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797907595;
	b=h2dFrdx3/Jk+jxZas14EBOTfCUulqBthHRpiLQzTwyls38LKzZ0nB+es1j9iFxImHecw
	 lC8jWb79XweFa20y/GK3fSV37JKHTW7nroCggfkXpdA//c3DMotyeD0gKImPCQDYneYwN
	 9hXNmBQQsz5IFlEa9EZ7M+peEtDOiZO1kvJHWD6p281yuqMvHM2VZ4DrN8pQdxBnZMaca
	 hscbtwNi6Kl5M8+5oXwkJTZIY3h3oPeMoY2E6ByGksIPE1J7abK8pE+xhbJn3r3eceArG
	 I/jE/7Y31/to2Db5qUM3Tt4hrVHZz/L3y5bBi4gMDuLr5F4jJluJ3hLGDWVNC6tmH7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797907595;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=MwkZp4B6UaoSZ1yTBB3O7PpUa7ppUiybKBnA75BwQ8k=;
	b=i8GOmGn37NsAO89IMXhpDh9HsnfbeDYlxvURfEBPoLE3j9ok9JyzA3rDp3Rr7ZTGhenz
	 TOUdpsfHDt5OS9Q1La1r5Tz+7KRdyJJtWz7xcb5MVv0jxMcnjtwfoXPlQS48H4FXEQgPk
	 LAUKnkhNDekQ/VWkFVCGG+81cyhjxLsNXAMBn6lidakLrlXFQlyhKaMx88FHmO7fTu5nP
	 x4eWmnoK3UWok+cQFSOIlicUMjUY0Cr6rwgOgtx/RkFQyMJXlaVIZTREfWKHbCKcuZQBR
	 VnrxQHVUYG1TOa1EY8wp2+CnXkB/0jf/Y10N0mzSCzzjxTl8sKGIVm/s4kh/BOFGk2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wkennington.com;
	spf=pass smtp.mailfrom=wkennington.com;
	dkim=pass header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=NHpR7jrl;
	arc=none smtp.remote-ip=209.85.210.182
Received: from mail-pf1-f182.google.com (mail-pf1-f182.google.com [209.85.210.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83F59606A33B
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 02:46:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83F59606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=wkennington.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wkennington.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=NHpR7jrl
Received: by mail-pf1-f182.google.com with SMTP id d2e1a72fcca58-8e1602a5d15so139887b3a.2
        for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 18:46:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797907594; x=1798512394; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=MwkZp4B6UaoSZ1yTBB3O7PpUa7ppUiybKBnA75BwQ8k=;
        b=NHpR7jrlNwamHcXe/ZsQMoykrKvi85RIZpzho+56K8HsHW8wm8sjzBKyfQuyPFOSNV
         a5OonJsAjlmIfbKAO81qmbe9TMivp6v/J2oHby/voNfhHRTvwqiy9Nco9tYfToOSuxWK
         /5sjrMe+8zQh2Np6sz4TBtiQc7l2FCulW3bzpRAgaVeSQ0dTqEwfH+PvFPMoDLEOi5TK
         P523Q5tEZYJwJyChsrBInmlD8OaTssiLAatfCzYxagmLU2N2PC2TtTfCTFoU/lAwqAUO
         zLAgRHDLmirgGfXEtrKnRGZO2hQIPZnNv2Rsy8Go8/g6Cr9Ud9HFPHTX3RNC55y+Jjzu
         OMHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797907594; x=1798512394;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MwkZp4B6UaoSZ1yTBB3O7PpUa7ppUiybKBnA75BwQ8k=;
        b=bbuOEg8WsS/AufvFA/Z38IRPel3sdzIiUU+WxSgaTbf6aWZjne9aJp3fZxqcAOqT0E
         mTd0yb5HheRBkZ9wstbmUnve8unbTquOei38kIK5RiihW9h7Gcw9QqSVg1B8/5QKMRsY
         ZoZkMQ7avHcwvXvLKPcY4KNe5T9ZuG7g/KEeMvv2SwvVMONujLmNz3txw9VwFkwjS5b2
         XPhWkAxyIkle4j1cPU2HVg+kGgJF5gmTThUmTyJPVRTVTbGT+Jm4KDr56v74XqrAQrAN
         W/dNYhh60aL+rTQfxKJX1IOnmQtByhrZEu1PMohnjZR+AkCcWzLCweM2Z/vb0Ev1Q/o4
         UI1w==
X-Forwarded-Encrypted: i=1; AL+hErEtTMdYen1uwpyqbbHwd/iKK17D0+MoOZ0amQBKqG84dx7K64S8cwZ5ENViMSXkuExs7RmYegTFpvyR@vger.kernel.org
X-Gm-Message-State: AB4q+uG8nH/Z7cX/tZg3SAFhYJQIvaZxpOxZ/EqPs0hxor8EFj810ZA9
	fpp3R9Ex7JCu+/R3LsKqLWWxgHSyRDE8EP1MLGU9x9cr/Uhy+wmrSRJyez53WugnXyo=
X-Gm-Gg: AZFdTZesRlH+KZVZT3EfemqNJJ/YKH5U8fMZPNWmxzu55TlDis30r2QWQ50ffpJyYmo
	fWRJvQ4DPNT3/Sd94m3UWmIamGP9F92VYbemeNHGalHlglkSvioBZNrY1fVGewpDuWHzvHDvaSD
	4GE2ojCOhgXkHk6fgPtGDkMOYhg23KKF4afKtcO5jdnkpRBrD5aXU2Am1UL20YFZdygrODP1xxe
	cJjdb0gvZlCc+/u5sIQraM5WPJQipBw54fm5rfk56DYRtgNqFYhdU+7NoJrEsdGx70+lMkVtLqv
	3t2ESuU1GlkI//H5pxRjHaKBkB3ipNm/CgpJbn7nd9X8Q9/Lu2FwHkQBbZ3+TEscRpJrVy1Cp0s
	yGP7liiWGn0AboCC8P7LaWcptp104J+cp83MC6WP8j6gOKJ3BWB4qhGaauvUhehTvdUkrKVvfQW
	sJ7Er3uf+twKCRkxXLCFGG2MbMLXAEkNzVyf37CnmVK2l0nFX+RwVU/d/kVAFjLynGBhgZRHNCx
	M30S6G2hwwtvRp2qbtUpPaIIYADZSxDjToMadBhOKuqg7hsRTEhzqhua+xFqIXjmuSxDeTLkSp3
	MZHDg6NXhqvJW9+hNdc27lzJ4d+hCJtV4bBUS79CafeH34yV28yIKtxEddAwJfhxk8j6xXFYFgV
	6kQYT8hq6jRDzRXjWMhAdb+59WTqM3nIvZFw=
X-Received: by 2002:a05:6a00:3011:b0:8f2:39f0:5d77 with SMTP id d2e1a72fcca58-8f274e21ca0mr486210b3a.53.1797907594355;
        Mon, 21 Dec 2026 18:46:34 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246258b96sm6810895b3a.29.2026.12.21.18.46.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 18:46:33 -0800 (PST)
From: "William A. Kennington III" <william@wkennington.com>
To: Andrew Jeffery <andrew@codeconstruct.com.au>,
	Avi Fishman <avifishman70@gmail.com>,
	Tomer Maimon <tmaimon77@gmail.com>,
	Tali Perry <tali.perry1@gmail.com>
Cc: Patrick Venture <venture@google.com>,
	Nancy Yuen <yuenn@google.com>,
	Benjamin Fair <benjaminfair@google.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	openbmc@lists.ozlabs.org,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] ARM: dts: nuvoton: npcm7xx: Add stmmaceth resets to GMAC nodes
Date: Tue, 22 Dec 2026 02:46:32 +0000
Message-ID: <20261222024632.2155150-1-william@wkennington.com>
X-Mailer: git-send-email 2.56.0.567.gdb80ae8cd5-goog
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

Wire the IPSRST2 GMAC reset controls into the NPCM7xx gmac0 and gmac1
nodes so the stmmac driver resets each MAC on probe instead of relying
on the bootloader to leave the controller initialized.

Signed-off-by: William A. Kennington III <william@wkennington.com>
---
 arch/arm/boot/dts/nuvoton/nuvoton-common-npcm7xx.dtsi | 2 ++
 arch/arm/boot/dts/nuvoton/nuvoton-npcm750.dtsi        | 2 ++
 2 files changed, 4 insertions(+)

diff --git a/arch/arm/boot/dts/nuvoton/nuvoton-common-npcm7xx.dtsi b/arch/arm/boot/dts/nuvoton/nuvoton-common-npcm7xx.dtsi
index e9765fd..af15079 100644
--- a/arch/arm/boot/dts/nuvoton/nuvoton-common-npcm7xx.dtsi
+++ b/arch/arm/boot/dts/nuvoton/nuvoton-common-npcm7xx.dtsi
@@ -143,6 +143,8 @@
 			ethernet = <0>;
 			clocks = <&clk_rg1refck>, <&clk NPCM7XX_CLK_AHB>;
 			clock-names = "stmmaceth", "clk_gmac";
+			resets = <&rstc NPCM7XX_RESET_IPSRST2 NPCM7XX_RESET_GMAC1>;
+			reset-names = "stmmaceth";
 			pinctrl-names = "default";
 			pinctrl-0 = <&rg1_pins
 					&rg1mdio_pins>;
diff --git a/arch/arm/boot/dts/nuvoton/nuvoton-npcm750.dtsi b/arch/arm/boot/dts/nuvoton/nuvoton-npcm750.dtsi
index 65fe3a1..59a7333 100644
--- a/arch/arm/boot/dts/nuvoton/nuvoton-npcm750.dtsi
+++ b/arch/arm/boot/dts/nuvoton/nuvoton-npcm750.dtsi
@@ -53,6 +53,8 @@
 			ethernet = <1>;
 			clocks = <&clk_rg2refck>, <&clk NPCM7XX_CLK_AHB>;
 			clock-names = "stmmaceth", "clk_gmac";
+			resets = <&rstc NPCM7XX_RESET_IPSRST2 NPCM7XX_RESET_GMAC2>;
+			reset-names = "stmmaceth";
 			pinctrl-names = "default";
 			pinctrl-0 = <&rg2_pins
 					&rg2mdio_pins>;
-- 
2.98.0.rc2.307.g244b56dba8-goog

