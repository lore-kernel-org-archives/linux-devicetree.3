Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797790000;
	b=YUkg+x4cJK5D6Sc9MbJ21q5OPKRuwdo0OEXDG24zmZ8kIXMnjItDj89Gn/UkYPaHnduH
	 SKR+rmHXX2R+RlU6vjUwpubJABttthcxuvAoNB0SWVefkS0wWtiFocDcQaBuezxqnu5wb
	 wzipV9t2yvoACcggenXAx7CHNVKVyq5AxkDZ2NURDZogiP9hLq+h0EmXYaym5fflzlMQf
	 mX1TlkLpF1ceGiOIYFEg4kcsa9bV40hoE1wjfbxTc2tQ8dEt2J4er5VXS21Q0zljFZ7oh
	 83gUUohfbebWit9p13phxOQVOo8YGh9DO3UzTQtMR1THvsrDVAjBEnsawK/K6UoST2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797790000;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=PM32jR4ewca25UY8TRCeDk6go04S71x4Cdm4B/auyM0=;
	b=j0b9dE7DHCqy/n04aKfG4r5bXXAaTI7Ca5Br2ux0F/fnriX+AdqbQNsjB00LpvRPa792
	 QnTFcBF/303pzlrVnNCT5Y2snJBWAJ+agGtwo8IDOvFDbtSlYLRUmUx96jFDVISN/9OHw
	 NqfT+fWFVMLy10DXNmDP2nEYCxaEhgQb2gj25t/iUlduogPGATtps3H5vxA/pNa0QnREc
	 LdS+7A5OaTs1XoGMTOP8YGqVz8llLq5suBU9uXbGKuMhzYxO4+70ApPVmdouncfHIXWmT
	 KxUmJoEQ81G/gELIB0lBvC/mgicMUOoGDixEXDAmFIObyJM23NyYi/9e+Ic/Z2sahsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ACeMhnid;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CFA8606A31A
	for <devicetree@vger.kernel.org>; Sun, 20 Dec 2026 18:06:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2CFA8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ACeMhnid
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bc2a925194so30376555e9.3
        for <devicetree@vger.kernel.org>; Sun, 20 Dec 2026 10:06:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797789998; x=1798394798; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=PM32jR4ewca25UY8TRCeDk6go04S71x4Cdm4B/auyM0=;
        b=ACeMhnidDRTPQRh/9u2m/OE2v5Y2PmqTMTHl5TSl+zd/rurOhXMceHW57UETb2tbVE
         lukK1YwuW6pglTXacHEEUfx1kNG/wLZ87UHp7s9z2cQwT6EcpEUTqgxiuDuXTSvbwtQY
         X4tQF5jJ4Xl/d/buOSY/rU8lSkTZiiOISul0qncl6iD5zrycu1IIlJcklTyMGO9NE7Ah
         pCg0MKZngriNfHSIdmNknVzHn8hVnNd+SqPzerTG/wUYdJheukCuKoZAo9KYmWf74HmW
         ERhSGsel+PHeLTo0x4gCyzH6sfcD+dPorhP0HNMkrLe8W4nGBm3d5B9kOFv8IPdKma0C
         q9fQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797789998; x=1798394798;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=PM32jR4ewca25UY8TRCeDk6go04S71x4Cdm4B/auyM0=;
        b=WLnlHIdHpm0Ac78AohFWSLQ+xiutHMze9QLC+QOZI7EyeRfZpmb6EjCyBAH8850QnB
         IX0WcNPWxBUWNKO3enD7U+mHrCG8XDpt2K1DJGIKbE/5sl+5okH9egpDzHlIyWtchxXL
         YK6BMcDVIG5QPwGDPeDZ7r7PjHCmZ07EjQInNFSW5OkvxXOP4/LYXifbgeg5XKNPsUnQ
         8fs5TzS8Vo/+FNjRG9Va4hJxRVE2uipA4W9CvCh2p2ZbWF2Zf/lEQEK+LkOj/WL6hRvM
         CWgnuvRZpT63ZMnnMHROHfrhHAr0K0l+QRgcgIKPIrKVoAyDSRCuEBTudfdppSkNrgMi
         7Nzg==
X-Forwarded-Encrypted: i=1; AL+hErGNddmlgNBnM8t95OB3NsSn7v3RrSPGkyQ0yhNmR+G4Zv8+dXEOESuCWsheDnkUBRDrXRA4G92PCQ4s@vger.kernel.org
X-Gm-Message-State: AB4q+uFHamWn10gKkuvbslHU13oDWoHPzp0KsdDehEBj6C4Sp3q05NEL
	TntD1cB3BaxV4pjIlDwe/pG5khrhBEjMb3WiSM9twh7fg6IBrSco6sj/
X-Gm-Gg: AZFdTZdeBiQaeHh/dM3ul9lxoLRuldRYmwR5gSV4NhB8J0QA8RLynRWCXOgX+skDdml
	TOkjdzEXsyZ++pR7m3D0lfXTR1x4iN6iyP01ETPUS+vbryCPQ+MHO1gHssV1T8qVOF6PCjtT7BW
	rlaQPL0zz+lfpKkSPes89Nhbf/A4O92HY/jcxP6kDavOqGftyXZ5zHP8fPcWbOgTqoqTcrtwYcx
	dUfGxBOB7S9+9kafhkPLtTv6Lp3fy/V7/1tb+WmjaLEPKFZfjySPZnt5AQgWGBeoZw9qd2BmgQc
	PRU+4Eq+KpDxe/MTB6zGbKNv8ztAcvJAGC83onwkLwkTOQebTnkcEruKdG4exvLeFmwGTmyi3MS
	rZi+VLie0+cGTg5elccZeUlvva/FRnFKmc72e37vS3I6pruwEHhrjWwPt6Gh0uDRAjD3aEAgk+4
	zKKn6lb99s0R2Bvc7QlVbQNa903g39sXTDWLVufgWiKQCHMS34NlCUoisvPe2iiJbK5F7Qpw/Iu
	aCc/qGT0LYnmnRciZ55b+7d7db6WC12psdZ4tsZro99YktoFViDpIBFnSF1+qqVpJl2rC2OE1XY
	7lKl5KL4vgXUWNExsWuZPUW9mh7RpVpRPqubiqHgJf2EKpohZys5uTWaIFHaNX640zHXx7sw8GX
	78X2q0aVycTk=
X-Received: by 2002:a05:600d:1b:b0:4bd:b2e4:98a1 with SMTP id 5b1f17b1804b1-4bdb2e49a36mr62672105e9.14.1797789998444;
        Sun, 20 Dec 2026 10:06:38 -0800 (PST)
Received: from [127.0.1.1] ([2a00:23c4:a702:d301:74a5:2255:ff69:8a97])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda84c0980sm78881545e9.1.2026.12.20.10.06.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 10:06:37 -0800 (PST)
From: Biju Das <biju.das.au@gmail.com>
Subject: [PATCH v3 0/9] Add RZ/T2N minimal boot support
Date: Sun, 20 Dec 2026 18:06:34 +0000
Message-Id: <20261220-t2n_bringup-v3-0-0c49efc7d5f2@bp.renesas.com>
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
X-B4-Tracking: v=1; b=H4sIACoZKGsC/2XM3QqDIBjG8VsJj2foax+zo93HGMPytTyYhTbZi
 O59FgwWO/w/8PwWEtBbDKTJFuIx2mBHl0KcMtINyvVIrU5NgEHFgQk6g7u33rr+OVFZgsS66oq
 CCZIek0djX7t2vaUebJhH/97xyLf169QHJ3LKKK80461SQjB1aafco8OgQt6ND7JhEX4Afj4Ck
 ABjUJelkVJD/Qes6/oBMMYMuuwAAAA=
To: Geert Uytterhoeven <geert+renesas@glider.be>, 
 Magnus Damm <magnus.damm@gmail.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Stephen Boyd <sboyd@kernel.org>, 
 Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>
Cc: linux-renesas-soc@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-serial@vger.kernel.org, Biju Das <biju.das.jz@bp.renesas.com>, 
 Conor Dooley <conor.dooley@microchip.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797789996; l=3811;
 i=biju.das.jz@bp.renesas.com; s=20261205; h=from:subject:message-id;
 bh=xXjtwb8AUgIt9wxxwagvj4QPAh04hkKrtOOfixILT6Y=;
 b=i3xslRMrB5W8qfu/nSk6uTI/WuQEAfuSClJVjkW+uTWb6RIVOylq8ZbigdzzOjIsYRRDCI7a8
 OB5DrLjqo4HDIy83DohUcVQsVjfuoOJ1f1DccyNV+IsHEmiuuPMyn3p
X-Developer-Key: i=biju.das.jz@bp.renesas.com; a=ed25519;
 pk=wpRHOgCByxZTTs+qorVps0x0LsJ7aUCGsJMLE38BkeA=

This series adds minimal boot support for the Renesas RZ/T2N
(R9A07G076) SoC and its EVK, enough to boot to a console shell
on both CA55 cores using the RSCI serial port (SCI1).

The RZ/T2N uses the same CGC/CLMA clock scheme and MSTPCR access
method as RZ/T2H, but with its own register map. So the series first
refactors the RZ/T2H code and then adds the RZ/T2N clock driver.

Dependencies:
(dt-bindings: serial: renesas,rsci and sh-sci) was posted separately[1]

[1] https://lore.kernel.org/all/20261218-t2n_serial_bindings-v2-1-043164b3527a@bp.renesas.com/

Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>
---
Changes in v3:
- Reorderd patch#1 and patch#2 as patch#2 contains Fixes tag.
- Restore the previous constraints for the remaining SoCs by limiting
  clocks and clock-names to two items, and clock-names to extal, extalr
  and usb_extal.
- Reject reset indices that map to a zero register offset in
  cpg_mssr_reset_xlate() as the mrcr_for_rzt2h[] array has
  zero entries for reserved reset groups.
- Dropped the "RZ/T2N only" comment from mrcr_for_rzt2h[] for
  consistency with mstpcr_for_rzt2h[].
- Sorted sciext_clk in SoC DTSI.
- Link to v2: https://lore.kernel.org/r/20261218-t2n_bringup-v2-0-ffed55f99d27@bp.renesas.com

Changes in v2:
- Dropped SoC binding patch as it is accepted
- Added ARCH_RZV2H and ARCH_RZT2H helper config symbols
  ARCH_R9A07G076 now selects ARCH_RZT2H
- Added patch to handle RZ/T2H reset registers in the second bank
- Dropped the CLK_REG_LAYOUT_RZ_T2N layout and mstpcr_for_rzt2n[]; reuse
  the RZ/T2H layout and mstpcr_for_rzt2h[]
- Added the tck clock to the clock-ID header, CPG driver and DTSI
- Renamed CR52 clock macros to R9A07G076_CLK_CR52C{0,1}
- Added *_clk suffix for external clock labels in the DTSI and DTS
- Serial node now uses the fallback compatible
- Updated commit descriptions and collected tags
- Link to v1: https://lore.kernel.org/r/20261207-t2n_bringup-v1-0-16d01baa330a@bp.renesas.com

---
Biju Das (9):
      soc: renesas: Introduce ARCH_RZT2H helper config symbol
      soc: renesas: Introduce ARCH_RZV2H helper config symbol
      soc: renesas: Add RZ/T2N (R9A07G076) config option
      dt-bindings: clock: renesas,cpg-mssr: Document RZ/T2N support
      clk: renesas: cpg-mssr: Handle RZ/T2H reset registers in second bank
      clk: renesas: rzt2h: Move common CGC/CLMA code to a shared file
      clk: renesas: Add RZ/T2N (R9A07G076) CGC/CLMA support
      arm64: dts: renesas: Add initial SoC DTSI for the RZ/T2N SoC
      arm64: dts: renesas: Add initial support for the Renesas RZ/T2N eval board

 .../bindings/clock/renesas,cpg-mssr.yaml           |  45 +++++-
 arch/arm64/boot/dts/renesas/Makefile               |   2 +
 arch/arm64/boot/dts/renesas/r9a07g076.dtsi         | 124 +++++++++++++++++
 .../boot/dts/renesas/r9a07g076m48-rzt2n-evk.dts    |  42 ++++++
 drivers/clk/renesas/Kconfig                        |  11 ++
 drivers/clk/renesas/Makefile                       |   2 +
 drivers/clk/renesas/r9a07g076-cgc-clma.c           | 153 +++++++++++++++++++++
 drivers/clk/renesas/r9a09g077-cpg.c                | 105 +-------------
 drivers/clk/renesas/renesas-cpg-mssr.c             |  71 +++++++---
 drivers/clk/renesas/renesas-cpg-mssr.h             |   1 +
 drivers/clk/renesas/rzt2h-cgc-clma.c               |  78 +++++++++++
 drivers/clk/renesas/rzt2h-cgc-clma.h               |  69 ++++++++++
 drivers/soc/renesas/Kconfig                        |  29 +++-
 .../dt-bindings/clock/renesas,r9a07g076-cpg-mssr.h |  24 ++++
 14 files changed, 624 insertions(+), 132 deletions(-)
---
base-commit: ed57a8fdc59c78887f243323672b6f24f27952e6
change-id: 20261203-t2n_bringup-9529e76c4403

Best regards,
-- 
Biju Das <biju.das.jz@bp.renesas.com>

