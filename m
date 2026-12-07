Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796665929;
	b=Iilvzrf6ydDvUepRkOGP212ZqgNgp0FhTHA6PeT2+ZlZVrizHdxHFThkzanK+MNzareX
	 exff5yQw8tHcBexP5r+QnPZOrIvWBRYTK6eKdhf+2SBnZT25FtIsqZKohX9iUeKSUY7rh
	 uYTfTh4zz+D2NSy3xLsIDZMnUHvdCKT46iUEWsqIIL0WksNgcl/FBn7vL6Wl8EZpeu7wV
	 J3XYkoWFTdW/F8MutG8g/W1Fi1WyUvhNwDKC3mEhvwy7EXjq578yKy1JTEywdx4lZyUpn
	 cEbwKuts9GtSPVVrY+8+94RBg6Ao8XD6Tst6o2J4K9/ax0+Qz+zlwZ7u2iBxxPhKmtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796665929;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=JmMbAru76i3/EAV08D1zHQqIy9AdABlMufjy77cw/JQ=;
	b=qH5gYeZvah7uNhe6+X9gBCMpA2TZPQ8uwNYuBvvqg/fd0IyBITSUwBdLU39OPK4x+JlA
	 Z4Frv+qFMmnhQ/d4bL6r2zwhnPI+T5F3n5YUafifkkBYXwZY5ddTC2O8wtBGS5cvp0U3i
	 vBPcZAE625iy70mW2x78oJmMqcX7oNf2VQkRUZ4BwNduk2m5dFTcX1SofkzcpyOHObQfZ
	 4CpigdDcEIdWQca/f3zp6UEFdIkZEu+TyzQ5MOwSr5PAvQ+SD23erC7JfsS1s+lrn9bJ2
	 cyRwv+hY5nCfw6E/FXw0hVYpSsYXHaVJOZcT5m0Mc3K8IshFzzK7Yq6LrGXyWdX9c5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lSlVPPYO;
	arc=none smtp.remote-ip=209.85.210.47
Received: from mail-ot1-f47.google.com (mail-ot1-f47.google.com [209.85.210.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10DE6606A680
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 17:52:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10DE6606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lSlVPPYO
Received: by mail-ot1-f47.google.com with SMTP id 46e09a7af769-862b3938d98so1827946a34.3
        for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 09:52:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796665928; x=1797270728; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JmMbAru76i3/EAV08D1zHQqIy9AdABlMufjy77cw/JQ=;
        b=lSlVPPYOvxoZi7QxB3LyERlU98x1kEDshze4Zr4JCpzSa2asCcA3KvMJ+60kUejzl9
         XdEUz3If6sYsLhrUH90sI7OaqVgU/Ts8gyaD1PxOR4n4fDLgyUCr3fQbbuDLlAumxazE
         0kwRZdj6F++6QUccnIZqLHgtpLkdlHJuCGAh7sDqXzXLg/wb5Dg18TnS02U4KTzJIQxV
         pcGUr7g3J+7C0UuHnDlBPHvwc0jdCjh3yT+72AwceXoLeOpeJpTMhpkptdhHyobVPp1K
         l1O7f+2S2x1mHv2kdQ6V8Ox7YC1LM9LywW+r2W6rhqRNKmYSm0YH8N+J6fJwNSthM/3D
         4Nrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796665928; x=1797270728;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JmMbAru76i3/EAV08D1zHQqIy9AdABlMufjy77cw/JQ=;
        b=hB6HxwOD9YarvCX7BqxLPfNexg5GZjbxxWFvetC2zlB7faw0SD5yCvoEcG0/JQCiWI
         FNMAeaiGAxq+p6sn9HLKxG40p0p0BrckJ9JrVI+Dik108p8ebhK1lfvRuU6T7J9UWiY2
         oXb4hrd5glg4loRmUt+4BZXWJH1QAXtJs0wRz1qi/bckc/hG8jJ4FTFQdqYVB+2GOWvA
         uD9B+4lYoOcsVsiQ1LbZW9kxsDoXuJuvi18PKtGhjVdVCpLJLrD3cSTewWIcKS4pYvwz
         4scIIhKB3MSPrbATkpeyNf1PvXZgHxryQfRLprsFrNhTq8b4/khRHNl9mZlQo8WELk8l
         /4vQ==
X-Gm-Message-State: APuU4Z9ucyJU+2sgJoAuo+wL0EV5oTnPQvhf7GTAcWxYTMP08RCV3CzU
	b9sy+CQgDvqiygq2CzvUTmALKGVuYnGptZKDHxnNpaHChuftSp27+xKK
X-Gm-Gg: AZFdTZdjJPlEZ7VY8615I0vw9MXkgs2soBO9lrlJIGIhKWP7iHzQyYpfx5qpg29iDaM
	p1ERh7ecUN/oLPQtSCx24J6dPixxeDkGT9WOsxEdegT9CjCQXVGDypXNmzJSjliXfeJmOxOiTdU
	EYkfeBl4iJv2cCH5az7fUrNx401IaTb8SZILFEAz65WFm1kCjHTwtXy1MMG263oyKRrLCmPe2uB
	Mohrru3HB3mJ5pQAaJB7h0frMtniLXFPytJbZZjzHX7dAMmcGmVHzfKGFFP/D+iA3J9NZ5KggJb
	zYnb3vqIwyOinvbhg46b6npIKuB9OpTUI06CmDhhVa36VBEiiM/si5mGfnJjm+yo3unlKOmpdbE
	r/k34L8G3aD1VHGvcNTbvX065wNfWOou8UQNg8fQlJSq8enBCLGixyhhsLRlEOrAbCMVLktxu8l
	1d9/z+JCyNeNPccr3B6kz61UeUH5CvAkoVtAcvNT1b/HEC32Adi63xUgOrV+fZWMFJz2C8KfVlV
	dSbis5a3x964vE2lOCosQlJnu85bEMGP3z88k6dUnB6q3zM9ZoWQNWr1oHBU5J7sLs5FA5w2SWq
	IDL0iMgrUh2KYvEWPm8P58m+2j1opg==
X-Received: by 2002:a05:6830:44ab:b0:862:c9e8:576e with SMTP id 46e09a7af769-863f89dda0bmr10968796a34.21.1796665928087;
        Mon, 07 Dec 2026 09:52:08 -0800 (PST)
Received: from neuromancer ([75.28.21.198])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f8313e75sm11215911a34.18.2026.12.07.09.52.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 09:52:07 -0800 (PST)
From: Chris Morgan <macroalpha82@gmail.com>
To: linux-rockchip@lists.infradead.org
Cc: devicetree@vger.kernel.org,
	shawn.lin@rock-chips.com,
	linux-pm@vger.kernel.org,
	heiko@sntech.de,
	conor+dt@kernel.org,
	krzk+dt@kernel.org,
	robh@kernel.org,
	sre@kernel.org,
	t.schramm@manjaro.org,
	xsf@rock-chips.com,
	Chris Morgan <macromorgan@hotmail.com>
Subject: [PATCH V6 3/3] arm64: dts: rockchip: Add Battery Gauge to Anbernic Vita-Pro
Date: Mon,  7 Dec 2026 11:52:02 -0600
Message-ID: <20261207175202.3423121-4-macroalpha82@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261207175202.3423121-1-macroalpha82@gmail.com>
References: <20261207175202.3423121-1-macroalpha82@gmail.com>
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

From: Chris Morgan <macromorgan@hotmail.com>

Add support for the Cellwise cw2217 battery gauge to the Anbernic
Vita-Pro.

Signed-off-by: Chris Morgan <macromorgan@hotmail.com>
---
 .../rockchip/rk3576-anbernic-rg-vita-pro.dts  | 20 ++++++++++++++++++-
 1 file changed, 19 insertions(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/rockchip/rk3576-anbernic-rg-vita-pro.dts b/arch/arm64/boot/dts/rockchip/rk3576-anbernic-rg-vita-pro.dts
index e66803b5399c..d4abd497f355 100644
--- a/arch/arm64/boot/dts/rockchip/rk3576-anbernic-rg-vita-pro.dts
+++ b/arch/arm64/boot/dts/rockchip/rk3576-anbernic-rg-vita-pro.dts
@@ -954,7 +954,25 @@ hym8563: rtc@51 {
 		wakeup-source;
 	};
 
-	/* cellwise,cw221X battery manager at 0x64 */
+	cw2217: fuel-gauge@64 {
+		compatible = "cellwise,cw2217";
+		reg = <0x64>;
+		cellwise,battery-profile = /bits/ 8 <
+			0x5a 0x00 0x00 0x00 0x00 0x00 0x00 0x00
+			0xab 0xb5 0xae 0xc0 0xa9 0xa4 0xcf 0xaf
+			0x96 0xff 0xff 0xd7 0x9a 0x83 0x70 0x69
+			0x65 0x65 0x65 0xb8 0x81 0xd9 0xaf 0xd9
+			0xd2 0xce 0xcd 0xcb 0xca 0xc7 0xc8 0xc5
+			0xc2 0xba 0xa8 0x96 0x8a 0x85 0x7d 0x7a
+			0x7f 0x88 0x92 0x93 0x94 0xd3 0xff 0x5f
+			0x20 0x00 0xab 0x10 0x00 0x91 0x68 0x00
+			0x00 0x00 0x64 0x3c 0xa0 0x89 0x00 0x00
+			0x00 0x00 0x00 0x00 0x00 0x00 0x00 0xb2
+		>;
+		monitored-battery = <&battery>;
+		power-supplies = <&sgm41542>;
+		shunt-resistor-micro-ohms = <2000>;
+	};
 };
 
 &mipidcphy {
-- 
2.53.0

