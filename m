Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796370673;
	b=ydXhAkcleEmVNq/kLL7KisgNjA1qqJQfBgH7HjwKVlohXIh3CKfSIrw/4t9VTJNfrtYq
	 TYVQHNQ96IrkJ2U2kQC/mtf37GlHZKnsFwz9JBi6dCy19/thWRj0WkcRf5LriLSsmaAXq
	 tAacfEoyUjocQwD+V+mPS139A44u1DJyADwFG4ekTykTnCeNlyr+tkDYgftadtNebc+KZ
	 u4xAo3PzABg27Sr9yDhllqZnh5c1EIIWzon2X8wkB3Rx+Xx7PDSIuObOkqe/n76tVDphb
	 8Og1Gv7nZ2L6yvWyLrYkT4+azT07UbeXsKQtLcqXtXuI2mErj3q4gYOC2Ii+FqNMcOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796370673;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=N2Qab4UaBQWpVlql9LCyeeGMf0/rT7NopfTt/8zwVNA=;
	b=3GwRrt9uQFGQuSJG3jVlzKMNjDqfOSmYlp6a+k9NtnaVFZZnz7sWwPGgi0RC0rNXiBsr
	 +MyKoVs8c6zeMlUrp3s5MZM+ZuP+o4bBtvz3IjjVxG2LyTQdEhLQNj47fLcvto8RmSroe
	 9n5AJMkpIAUIbMweZQJ2mHrWxmh+hf/RgHJp+AU2sepaF0lkaoRMZe/6qoi2vDOO/y/Rl
	 SJBFP1EXQEiEfNCGDPBbuaywfnEZEIeKfHb+ZT5WktBGmFWm9rKgJC3YnKlUCkLMuyk2L
	 b0UpD78IeBF9M8Q1HPeblmxxzUjmOGtH7kyrOe5w1PBqn9ixXsHzTVVMK2p35VzBW+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytesatwork.ch;
	spf=pass smtp.mailfrom=bytesatwork.ch;
	dkim=pass header.d=bytesatwork-ch.20260707.gappssmtp.com header.i=@bytesatwork-ch.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=G38lnx3d;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A435E606A690
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 07:51:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A435E606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bytesatwork.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytesatwork.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bytesatwork-ch.20260707.gappssmtp.com header.i=@bytesatwork-ch.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=G38lnx3d
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-491846221ffso518540f8f.3
        for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 23:51:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytesatwork-ch.20260707.gappssmtp.com; s=20260707; t=1796370671; x=1796975471; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=N2Qab4UaBQWpVlql9LCyeeGMf0/rT7NopfTt/8zwVNA=;
        b=G38lnx3duJ29H+PCmuOVnLqq+QKmA3K3YRa76WM4e0K2OZRd3farzhU/nLDuQEiImM
         p33GZop9ZgQTdTpgmLJueGN1RehQTnWtkpSkKyyfzfNwvrUpJCGwTJwzOu9uHC6LA1Gs
         vG8HfzIssiNkQDvPeSOvrQtxfMlTMIe0IgZkUODlc5YUTGFSgkeWmpGuUtbmKqGaHJ2c
         dbYYxBEuobOZuN/a4VeU8YkrdjQ6S5yZp6tgrU9M8YkvXFqBEvI3svQ2k04B9jt+NsxL
         Qq17nhtZM4AdpxTfQVl2mVnb5cuafSMCpNgFhcPs8KiUpg/0YX9NsNNu1sU3u5AjYn+i
         vZ0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796370671; x=1796975471;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=N2Qab4UaBQWpVlql9LCyeeGMf0/rT7NopfTt/8zwVNA=;
        b=ONZAYb8uScTAHOSPfKuI/nGqVVjgRy/uzsbZtrDFOZ/HO95QVB2IGFXIavJFwB1Yyb
         mBRNAjzNLXO0hb5rVCdNukgS6F5yVSrJ9lHPMCthQmbVo6VWMSnjRTnj9uwfhsjl1YBe
         lsOJxasswz4PThJkDptgaJU+KAPznJ/Yt/4vOABQC7S0lkz45/5D8Q0+OLJq+iCWktMD
         9UsXZVEgMbvguY59iWAbmuJORGtOX6XXC5lBMAxJGCQ/51IYGQNfGop7xmVw+qQfedbo
         nihru8pBV49yfLou1r8xe2rRfHCmXX6gIdldId0jVfdI2sLF39kss8vQBxJOhS4F5Np3
         Dnvw==
X-Forwarded-Encrypted: i=1; AL+hErGJkybQ0FIkP2b39EIQ3Jsvg10mjJXz8WkMEBneg/yJHlOxJcsXklkplGFKl6M03aesQ5rTGjjsSFSM@vger.kernel.org
X-Gm-Message-State: APuU4Z+LXBoo68C5L0yLY1OoaTnmFHHFLKifCaxwCNGwMOdCf/jn6VOc
	C9XgStu3zaMQLE6Jw/fus9bwNQfbvBJeWUGdTYys9jUgX9Mj3BlAKbjLT++Paq/grFytrTt11ey
	qqmhk
X-Gm-Gg: AZFdTZdqeqj/IBBDAw9ZhH988LlVBrJ1/Y2tut2S27qvS6hUsZhPSQfl2Enf8YfisWm
	c7e8B3yNO9GGU9H39zbElAW2qzspTmzeNoqYAKIyRh4xHUTqi6xIpXQENWSctfUDTEa8AI3B/9E
	a/epZIFMZxAjxPEEqNvkhSp1bIaKRp03VnhXhYQsPY862vEWgOg/29QLAxd5U3dZx8GsbbEq8MZ
	dyUwRuvCqDJlamLcFtYtkM0ZnmgVCzdUJRuBnYub4+8rRWeTMSi6xeJr6mAVMmOmwt5AEolLet6
	3rZqhbLc+TDfvNvH5sSdoRaWHM0ipogzWoJZjI3tm3N6cOu0+C5QleZyvq4e3iLNQSVO0fBpQBk
	2rsuUvs+WZ4njxDzzi2a7At6c8nrhdELWkfjbOzSKph1sBZc9Y4fnwLEHdpLfyz91BcS67+yDDG
	yu6tk5b2PcnYrkq3sqFdz0u4iirOsL5YZvrY14FowY8AxLOjtXxVzrvdjguE2Vy6vU3rJ9YHJ3W
	M1vCsznAN57qXPOMVF/VbWOiIjedc01LGrdFcGN8xCKtAFgcRqkKbibDToFE4X9PaXJbnj0poEh
	tq+Qib41pavFcDdONYT9v7NgCjgbVDVcxRqOaIw38qvl+SpbCC2DqJNWRaQfoZq93TuE3BDISD8
	bMg==
X-Received: by 2002:a5d:4441:0:b0:490:50c1:f359 with SMTP id ffacd0b85a97d-4d1eb7d7137mr1504980f8f.39.1796370670874;
        Thu, 03 Dec 2026 23:51:10 -0800 (PST)
Received: from frobdeb.bytesatwork.ch ([213.55.198.19])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1723b8aadsm3933884f8f.18.2026.12.03.23.51.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 23:51:10 -0800 (PST)
From: Frank Obergfell <frank.obergfell@bytesatwork.ch>
To: Nishanth Menon <nm@ti.com>,
	Vignesh Raghavendra <vigneshr@ti.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	Alexander Forsch <alexander.forsch@bytesatwork.ch>,
	Frank Obergfell <frank.obergfell@bytesatwork.ch>
Subject: [PATCH] arm64: dts: ti: k3-am62l-main: Fix sdhci0 clock parent and DDR52/HS200 properties
Date: Fri,  4 Dec 2026 08:51:04 +0100
Message-ID: <20261204075104.335817-1-frank.obergfell@bytesatwork.ch>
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

Without assigning the parent clock (<&scmi_clk 124>) to clk_xin
(<&scmi_clk 125>), the eMMC controller on sdhci0 fails to initialize
the card with timeout error -110.

Set assigned-clock-parents for sdhci0 and add the missing DDR52/HS200
capabilities and TAP delay properties required for reliable eMMC
operation on AM62L.

Fixes: 5f016758b0ab ("arm64: dts: ti: k3-am62l: add initial infrastructure")
Signed-off-by: Frank Obergfell <frank.obergfell@bytesatwork.ch>
---
 arch/arm64/boot/dts/ti/k3-am62l-main.dtsi | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/arch/arm64/boot/dts/ti/k3-am62l-main.dtsi b/arch/arm64/boot/dts/ti/k3-am62l-main.dtsi
index 5ee30565b3e3..3a5a9968ebdf 100644
--- a/arch/arm64/boot/dts/ti/k3-am62l-main.dtsi
+++ b/arch/arm64/boot/dts/ti/k3-am62l-main.dtsi
@@ -286,11 +286,16 @@ sdhci0: mmc@fa10000 {
 		clocks = <&scmi_clk 122>, <&scmi_clk 125>;
 		clock-names = "clk_ahb", "clk_xin";
 		assigned-clocks = <&scmi_clk 125>;
+		assigned-clock-parents = <&scmi_clk 124>;
 		bus-width = <8>;
+		mmc-ddr-1_8v;
+		mmc-hs200-1_8v;
 		ti,clkbuf-sel = <0x7>;
 		ti,otap-del-sel-legacy = <0x0>;
 		ti,otap-del-sel-mmc-hs = <0x0>;
+		ti,otap-del-sel-ddr52 = <0x5>;
 		ti,otap-del-sel-hs200 = <0x6>;
+		ti,itap-del-sel-ddr52 = <0x2>;
 		status = "disabled";
 	};
 
-- 
2.47.3

