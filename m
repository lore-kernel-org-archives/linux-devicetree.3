Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797286301;
	b=NUdpdId5jS9K6RvPoQEcK7SpTUPsfGe52dbSs/piGZ0x+ryzGOHC/m0Ycep7HSQrvt7k
	 HfYb/lfdd8p/k+SHNm99QeI+gzHXWG63O+wiS1YDugC/j4eUH/meKwxA3rYkF9Glqrkvm
	 f5Em/kmBxx0KQzpPNKOaLpmCMoS62Vnmycd8BrrDFt1yyrx1vBdO9i2q4SstzH4mnFNiN
	 IAHbqnwGxMH4lsDBQ7J9PpUEhsOnp+HeAP1pawIf3Yh8yGVpQk11mO3xTMwlxKX7Vq+l0
	 fowZ7X0vNp/JmVO7TZaR1U6jWFOKTtAZD6MeP7JKNZ8Ob8iLZOuhs72yuCceU2KAIiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797286301;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=C3T9XtXDQF+A3eEAdiOA/XdAPc1at8YpmtysFvdZvE8=;
	b=OVKe5reD5Ti4r78Um6jV45i1MLzPzy5Qy9ndBpisxb9ixXEWX2CdXqLAqkz2PtjIuD5a
	 ut8RESia4E4umPYfHFY58/rekVXOAb+ruHXg5oYYQD4ySpbFZ7gftoCVJ5mQ87l0vr8mR
	 ulhjd5bZHf29X2cikeIbBD+UMxmShhREdH7p5eytph4rV+x9qkWgqRStkAYXFRczDVzLY
	 0S8Ca5EpXM/36cAizEPjQpK5/1CiEBc7EWbFlMPI9ph8n0OYOksoAzsdG0gScyZcBqiai
	 OSPi/7bxyb4HVF56WdSBobjGGVUa4XyhkTUj/AnnufsV7rG/BkhgJqbuS4wWaz8lzxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yiDKPCf9;
	arc=none smtp.remote-ip=74.125.82.45
Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D61B1606A321
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 22:11:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D61B1606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yiDKPCf9
Received: by mail-dl1-f45.google.com with SMTP id a92af1059eb24-1b546061d58so204864c88.1
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 14:11:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797286300; x=1797891100; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=C3T9XtXDQF+A3eEAdiOA/XdAPc1at8YpmtysFvdZvE8=;
        b=yiDKPCf9yt/mLitX+7+g5zp6x7p2UOdHIjyA0l06iNDPanLLdXqy+gJ8ATIYvbsDIC
         vefehiIhK0t1mXIF12ypL6X0EPuqIFo2jOvcA87JU1RiCfLK1mbSQlu/yAjL2XOsqMXk
         DlH4ak/Q/wmCMB+RM9gQu5BEFS8zI2FgFOsL7ZCnyWMaXR3F/6jSuxqLUmSsB0OEIiKH
         auBRiwszEzGJ1ow40n4S0cyhHa4yPmWBBYR4Ty2vlFfSZLhiziSTMoJ6gvqOL19B9Kle
         CoAS/ZtjJXeeKXyde6O2ijqwFUZDb/BDvvyM/0s1E+mGtP4SqmGjWLCHpxna9RsBfnVS
         BoDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797286300; x=1797891100;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=C3T9XtXDQF+A3eEAdiOA/XdAPc1at8YpmtysFvdZvE8=;
        b=TVYZdtuvhWQNqRWMQGDg5waqxCgCmDxiWy0nASIWwpheerQP8nP5XQ1t8wZ3Oen3gu
         Vqrr1iFej3qODL6emryLgibgznbpkvb2GVQpfgZQaCqjdpPkzaTQemPfVyKxS/izDCBX
         pbaCot8ZRq9dXsTa98eAgNA4odI4w8GfB8+YyiDpcqOwTeXOW1VBuDeNh5auyKGR4NyE
         0tc5KynQMftY8FkOnz5QcM+v77jsZmZpgePeZM1fBPAD3Rb8qtsmOnaXDVwET4P3Y4gz
         qH455Idgu2Av5dy/QgIMuphDcOFOCB37FrME6t7yXMb7BaXtcARStmvIlXnBi4Biffu4
         f6dA==
X-Forwarded-Encrypted: i=1; AL+hErEFdFpejnoV1L0KCJqaB39UTJVcX6JK7uNa6ymcqEdl5/6p3wO40HUlctLhVYXn7KDmRE01jlVBMDfb@vger.kernel.org
X-Gm-Message-State: APuU4Z84OMjpP9MbJVQ58mqIyYNv0Y0mXwnmzSunT1+7+uwjU02gOPFI
	6W9pEMrpjI+DL//7Qfne6Eoj+Gi7eVo4QroY5IFqyw7v3lXiu8SYot0Z
X-Gm-Gg: AZFdTZfRfinxYCUy/KeL+EdXHMUNBUGwuHW6bNE5Lv8b27pTAjahP8j+H3Eu9F+izyK
	OjhtYNffu41AoHVqNcx34HjuZbgYXEKdVw2Wq7UZ3pymV6QFZiAcz9WxHj8zhEjp5a5LMy5DI1B
	RJ+mdohx/wRT3C1ogDFSOprs068cbfSc3jKzfosf9ivzWWxa5J8fgsgA2FlqTFhiYBp7GTW75JU
	7ujMlLkfwIZVQMQkNwZKTEgRp1K/AQ0XYmfZZBELF/4qb4xJa75c4EEUW16zlzVEcXsCLG+4ZBW
	nH6qj1fxXNVhp6A5sfCFCxHDvot0MCuE6bqqfJW4+V0TWnuX3Wm30C4cPWX9VkpV90tEK/vynQ2
	fC2IcmGcc8nYzNU7fzgFI4xUacse+Onu4YPfW8WjYsKTcU2MXmS59pGrF3utv+t7qxw4ck4jsUZ
	zH6A1ppQawjws9lbNlvEXE3RUu0oTLSQnQ/9edVMcWTg66QI9pBIRmm0E5Ki+X0cPbnES8B3bqr
	Pm6Q60swgWBBlHbGG2YXheS6FlEofiLV9omiQ9JbXs55RL/G+OJ2FN83IR56pWysjGyBSHeNVoN
	a9KDPytyyPUj9Un7pf/0RgBZcLzw4vVHfvzWkysmpvK7+Adr0jT6u6eszViwzThnutvrAGKN9R0
	R4UEjdMaxYbuGrmeXEO1teQ==
X-Received: by 2002:a05:701b:465f:10b0:16d:1e24:5cc3 with SMTP id a92af1059eb24-1b62529ee36mr5553551c88.19.1797286299802;
        Mon, 14 Dec 2026 14:11:39 -0800 (PST)
Received: from localhost.localdomain ([177.37.182.76])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622068077sm27162302c88.2.2026.12.14.14.11.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 14:11:39 -0800 (PST)
From: =?UTF-8?q?Paulo=20Jos=C3=A9=20Rolim=20Braga=20Filho?= <paulojjj@gmail.com>
To: Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Andre Przywara <andre.przywara@arm.com>,
	Enzo Adriano <enzo.adriano.code@gmail.com>,
	Alastair D'Silva <alastair@d-silva.org>,
	Nguyen Minh Tien <tien.nguyenminh@embeddedlinux.blog>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH] arm64: dts: allwinner: sun60i-a733: Add watchdog node
Date: Mon, 14 Dec 2026 19:11:38 -0300
Message-ID: <20261214221138.17409-1-paulojjj@gmail.com>
X-Mailer: git-send-email 2.54.1
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add the watchdog at 0x02050000. The address and interrupt (SPI 106) come
from the vendor BSP device tree. The vendor driver programs this block
with the same register layout as the A523 watchdog (control 0x0c, config
0x10, mode 0x14, key 0x16aa), so the A523 compatible is the fallback.

Tested on a Radxa Cubie A7A: systemd's runtime watchdog drives it, the
board keeps running while the watchdog is pinged with a 10 s timeout,
and it resets 9-10 s after the pings stop.

Signed-off-by: Paulo José Rolim Braga Filho <paulojjj@gmail.com>
Assisted-by: Claude:claude-opus-5-5 [Claude Code]
---
The compatible was added to the binding by Nguyen Minh Tien's patch,
applied by Guenter Roeck for the watchdog tree:
https://lore.kernel.org/r/20261129162118.4157045-1-tien.nguyenminh@embeddedlinux.blog
Without it, dtbs_check reports the compatible as undocumented; with it
applied locally, dtbs_check shows no warning for this node.

The same node (address, interrupt, clocks) is in the A733 dtsi of
Alastair's U-Boot series, so Cc'ing him in case he planned to post it.

Tested on v7.4-rc6 + sunxi/for-next (c9700803), with the A733 series
this board needs. Patch based on sunxi/dt-for-7.5.

 arch/arm64/boot/dts/allwinner/sun60i-a733.dtsi | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/arch/arm64/boot/dts/allwinner/sun60i-a733.dtsi b/arch/arm64/boot/dts/allwinner/sun60i-a733.dtsi
index e22223797..1bb30bd6d 100644
--- a/arch/arm64/boot/dts/allwinner/sun60i-a733.dtsi
+++ b/arch/arm64/boot/dts/allwinner/sun60i-a733.dtsi
@@ -214,6 +214,15 @@ ccu: clock-controller@2002000 {
 			#reset-cells = <1>;
 		};
 
+		wdt: watchdog@2050000 {
+			compatible = "allwinner,sun60i-a733-wdt",
+				     "allwinner,sun55i-a523-wdt";
+			reg = <0x02050000 0x20>;
+			interrupts = <GIC_SPI 106 IRQ_TYPE_LEVEL_HIGH 0>;
+			clocks = <&hosc>, <&rtc CLK_OSC32K>;
+			clock-names = "hosc", "losc";
+		};
+
 		uart0: serial@2500000 {
 			compatible = "allwinner,sun60i-a733-uart",
 				     "snps,dw-apb-uart";

base-commit: 2f8e02bf2c902f1cd995dbd770c6c13ee8e65349
-- 
2.54.1

