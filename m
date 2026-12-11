Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796997522;
	b=Mn7Wqd75JGv7Vw3Bqbu3KQ8lSgDwcNjztAmC2kgxfsmLoJek4hcWSlKvPhMgDHG9bDD1
	 TA1p6vnj7heZ8k++4XFeyYq0NKSJymT2qk7whdHSoZBakhOGTlHcRjIFqlkxwmKMTiwMl
	 3bwtj5jH8kHc8H16wxGhWcZ5DPnIsByC5GE+j6S0KlPyJkCOX1SPOY2AVJBORkpmC7FeB
	 5Kjc0E8D6YE9erBLhuDqyyTj7DdlD+R8jv6l5msBywWtjC8zJg9rb//SDJAP7/jmKi220
	 akY3uimxU7k+aM5JPdeDFSf4urAKkxuC8qdMgtSj2VgAHP5S8/ENcV3gIqiJCqgYfUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796997522;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=rnpPGhgu656aV0+VSDeBLpSZYVOIamiIKqO7XiWGx3M=;
	b=f4BNbUzPAAe+ZZOG+O0t3puOc2QFU3ZPC05B0V3XPQwflF1eei+OJmBr/j1N5ANAVIZS
	 gqbjynj4/DJonw2vah3MF+96Z0NZUYHbvvYTBRVGgzkf2m8aousKkUnPGwQJLponxtByC
	 p98KuOi/EAhossRGZmB3Hgq3yU4QRw8aqFivhTvsMeyJeut02L1/ZaTDKbJ27hESm3Hdt
	 5WJ+tNnI2Wc2nHGb70jKt4m09gPm1v7WfxhGSaBeMM40+q7bCo4rjqIWequICk1of1vkv
	 mrMU2BWZGRSMGVkYJ8ofbFlVeXYHirk6/tmL67SlFk6TzevIrcH0zBACDUCrEvoORBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hPxw0MNE;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96EAD606A31A
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 13:58:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96EAD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hPxw0MNE
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bc287e4799so8363175e9.3
        for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 05:58:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796997521; x=1797602321; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=rnpPGhgu656aV0+VSDeBLpSZYVOIamiIKqO7XiWGx3M=;
        b=hPxw0MNENxokmhkL8JSUVXcdb6EgYBw2ZI+JrzKAQnoXskD5g6/SkNw5QuX5ODKVtv
         tXaVPyfDFhcDbfCVK7GRql5CJ++pmdlraLso/SEJRewo6cHwKOqQN0p0XpjqzKkiTV+a
         PogNRCHKEhSuFxDwGLv7akdsN/Kn0ak+W7lTXgRJsR4eTNV26yO9KoDWmMTkXciBcAQQ
         rd7/NuX9+UOgTZ4dFiaNZcjv3Vhv2eQx9AbySJUhzpru+Ym8Y19CEoSqiD2MUUzlGq3P
         a8omx+K1NCdE09vSd//R3zJQJQ4x1DRpPP9fr+xRuiHhZmdroDhPYI0GdoBpcRKaA30G
         clNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796997521; x=1797602321;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rnpPGhgu656aV0+VSDeBLpSZYVOIamiIKqO7XiWGx3M=;
        b=bJpkg08s6VQXyCt9oo7Og2JkQHTXVAPBrbGSkLTS4yvjV9a1rWSUpC4ZhRJ3kW3wkP
         M7F+c9KRopmKbdZZgt8W5NIZ+u721gpK9AKHc/idUunsTVKciqQigbeNwdY/I2fJAS3u
         Gj19aEu0yLcrJS7ylynPF1HWyVfH7YclnzFNB1V3UkXhcwBfNWYNwrDeJKdDgsrkfxiS
         eCNozT5/M7hsacbixILup8OYhacj7DTKatqMyPWzkzZVPNXGiAjueBGLFRrc+vJ5cnzC
         sug6HqTjMbj9poqW0BBfIRFyMvD3wWgfQ0OqNx7GA05NSZFHtNKCekI/TlXHHn22yCjM
         0psA==
X-Forwarded-Encrypted: i=1; AL+hErHRP+yw+oGScGoxtlHi7aBv1ThCbSc7gBqnkb40SfQn4+z5dgazQIn2V3txhT0xzNkfnFA5YuI4oNl6@vger.kernel.org
X-Gm-Message-State: APuU4Z9hyDFS8pjqvJ3zAlCMso6jxIh+SzjZVrdozcPPZJ6HIjeWGNHa
	DQedr6Y1PUAtvi5h0b+v+LeRYfCZlxNx7L8TArfObfRUml0sc1zhofYf
X-Gm-Gg: AZFdTZdg5riaEqIKlX+NTzcs51JDGVGePvSEy5myYx7p3VBXNwwWNpBNWw9zgvCRbkU
	GsSrqdoTzHfIfnG98BzyV0laQbebY62xjEMYu/60KYNjdr0koOyWxVSklbHXp7Kcy+iCntwmJgS
	4VOIwn5DVvS0ncFk08P6I0b1k5NUKlTJ135X9fXhB6Iu0MrdesNhVkfvzrIYGjmCP1N0Oaqc+p+
	vn0/9p8urrrKHD0+n3YxtCZhPDT5m9A/Pf1IjRCxXAEYivG4NlrH0BEofyWi+X9QXv2R+ucZLIK
	8T1EbWnj6wh+im4PGWdji+9ibrFur4oi3iHoiYPKJl5SB0zHrQyQOHm2N48uC37V2OYiNO+paBK
	f14rVSAaoZciDmcK+Nempxy/699DgPeIeImmAL4G+4BveMJKsY71TJzu6V905smoH2aZkxD5JQQ
	GN72xMeOjBwISmAuGyXRRU8Jnf3xaRvXhcb4RbA6qGhQLUdxjUDTQPzYGczEGHDRb76X5zigZL7
	rb2V1ZPMqEACWptGaGU61i4FVyWkbVWmxlcAKkh3QGIV86HXoSoilyroRc3BT/+CNdOJz+JR0AD
	O7dHO/W1VsB5WKDT5yDkA/MnTnUKGBJM8Ap8ZnMOwaErsvXomTY=
X-Received: by 2002:a05:600c:c4a6:b0:4a1:f720:74cd with SMTP id 5b1f17b1804b1-4bc27a471d7mr57704995e9.24.1796997520886;
        Fri, 11 Dec 2026 05:58:40 -0800 (PST)
Received: from angelo-Precision-7550 ([2.58.136.216])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc28b2dfe1sm42448275e9.4.2026.12.11.05.58.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 05:58:40 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Daniel Palmer <daniel@thingy.jp>,
	Romain Perier <romain.perier@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Daniel Palmer <daniel@0x0f.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Russell King <linux@armlinux.org.uk>,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Angelo Compagnucci <angelo.compagnucci@gmail.com>
Subject: [PATCH v3 0/9] ARM: sigmastar: Fix DT warnings, enable in multi_v7_defconfig
Date: Fri, 11 Dec 2026 14:58:28 +0100
Message-ID: <20261211135837.1216279-1-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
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

This is v3 of Daniel's "Sigmastar DT warnings fixing" series. v2 has
been idle since January, so I am reposting it with the review
addressed. I am working on the mainline support of the SigmaStar
SSD202D boards, like the Industio Purple Pi R1.

Patches 1-8 are Daniel's v2:
- Patch 1 changed. Its message now says why #clock-cells is 0 and what
  the change breaks, and its example builds again.
- Patches 2-8 are unchanged apart from the subject prefix. They already
  addressed the remarks on v1 (regulator node names, LED trigger).
- Patch 3 renames the BreadBee LEDs in sysfs: "red" and "yellow" become
  "led-red" and "led-yellow", as the LEDs have no label.

Patch 9 is new: it enables the MStar/SigmaStar Armv7 SoCs in
multi_v7_defconfig. It does not depend on patches 1-8 and can go in a
defconfig branch on its own.

Suggested merge path: patch 1 through the clk or DT tree, patches 2-8
through the MStar DT branch, patch 9 through the defconfig branch.

With this series, dtbs_check on the sigmastar dtbs reports one warning:

  serial@221000 (ns16550a): reg-shift: 3 is not one of [0, 1, 2]

The value is right: the UART registers are 8 bytes apart. The limit
comes from reg.yaml in dt-schema, which allows 0, 1 and 2 only. Cavium
Octeon needs 3 too. I sent a dt-schema change to allow it:
https://github.com/devicetree-org/dt-schema/pull/217

With W=1, dtc also warns that /soc has ranges but no unit name. That
warning was there before this series.

Tested on the Purple Pi R1 with the IDO-SBC2D06-V1B dtb:
multi_v7_defconfig with this series boots to a shell. The console, both
CPUs, RTC, watchdog, GPIO LED, cpufreq and reboot work.
Patches 2-4 change BreadBee files only: they were checked with
dtbs_check, not on hardware.

Changes in v3:
- 1/9: explain why #clock-cells is 0 and what the change breaks
  [Krzysztof Kozlowski]
- 1/9: keep the include that the example needs [Rob Herring]
- 1/9: add a Fixes: tag, use the "dt-bindings: clock:" subject prefix
- 2-8/9: use the "ARM: dts: sigmastar:" subject prefix, add my
  Signed-off-by
- 9/9: new patch

Supersedes v2: https://lore.kernel.org/r/20260101034306.1233091-1-daniel@0x0f.com/

Angelo Compagnucci (1):
  ARM: multi_v7_defconfig: Enable MStar/SigmaStar Armv7 SoCs

Daniel Palmer (8):
  dt-bindings: clock: mstar,msc313-cpupll: Fix #clock-cells
  ARM: dts: sigmastar: breadbee: Correct regulator names
  ARM: dts: sigmastar: breadbee: Correct LED names
  ARM: dts: sigmastar: breadbee: Switch from "activity" led trigger to
    "cpu"
  ARM: dts: sigmastar: infinity: Correct opp table name
  ARM: dts: sigmastar: infinity2m: ssd202d: Correct memory node name
  ARM: dts: sigmastar: v7: Move the reboot node
  ARM: dts: sigmastar: v7: Add sizes and ranges to sram

 .../bindings/clock/mstar,msc313-cpupll.yaml     |  4 ++--
 .../mstar-infinity-breadbee-common.dtsi         | 12 ++++++------
 arch/arm/boot/dts/sigmastar/mstar-infinity.dtsi |  2 +-
 .../dts/sigmastar/mstar-infinity2m-ssd202d.dtsi |  2 +-
 arch/arm/boot/dts/sigmastar/mstar-v7.dtsi       | 17 ++++++++++-------
 arch/arm/configs/multi_v7_defconfig             |  2 ++
 6 files changed, 22 insertions(+), 17 deletions(-)


base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
-- 
2.53.0

