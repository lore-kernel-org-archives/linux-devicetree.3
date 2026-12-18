Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797624494;
	b=SCiNm3QAZ6bLi0APEVNRjza6vQLOe75kBj7rvXntbJhQkbjulEs+EdaUpIFuhE4eVz1O
	 3zO1sQ6C4Lix8SZApoZHuf1uuaH+jmuDXHfcimV1TdiCD+LFoVv0M6zE8eYo4XSZHOvYL
	 JuyBwYgzoaqZSPR749K4l9TZgwQUjk5NolmH8K6RzGGxc9mfUgKhfRUYKTwMLrX+D/AtP
	 32sZj/IZ9THf28effjEb5hzmRnwfGqPhULueO2Am0AlzdX6j76LcZltDaDoVjBAcGxZGn
	 KQCD9qmo7FxI9A264XqmPkZzkJsccAeC+y7DpvqFelTeZw17/WNeTOkHapnC1UePrVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797624494;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=Otme3gYljo9bR4zryfT2kbEbnQV/Zs+UpGSINRYOsz8=;
	b=i4gYUO8cGKdGRH6rLUMxA/YjwKwcpmL1AYjb+j8weOeEhLWgLqZy90CfXU1xHPwNU1g2
	 3gOlGmQxvwt3YwnMB9tzDEt95CcjEuWCOGxOc3a/BK3nHwwpqYeQ2a6f1C+Y+JaCww2Kj
	 u7Cf+Zls6GxNCta0/RDEVoKHeRKPXwEbAsWImFjYgcBjBuO1nE13TRoayPdDa3lwVzL34
	 uReJrISj4GOH/xSDuXqHvG5imI3sCyOKt8NdZpPv8gXMzJLKuAgDNImmiZY+RavpZaj2m
	 jO3oeu1/cmEXSY+I6apekmFblpc32ouaCthx1QNOuNcUTVQYnZ4bSoUk1AV1K6nypsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IKVobB8v;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAF22606A32D
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 20:08:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CAF22606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IKVobB8v
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4c4b8e58c9aso1659583f8f.0
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 12:08:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797624492; x=1798229292; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Otme3gYljo9bR4zryfT2kbEbnQV/Zs+UpGSINRYOsz8=;
        b=IKVobB8v0wxPb9fLknktdZ4/C8DQxztPdBQVYPGiHh2rHEG/kgFxRgYzGuRbySZlFF
         m9Fsj4Ircx4pjet8UogI5g4tENbAu32L7dNx+DqQFxNWI6fwR4421ppFyV4lbrGnXyKH
         PC96XzHKJw6TXLhTH4NgrA7N+V/xyT7mYsCHaIGDYjv/Trgb2boT4A7TsEdw62aScBjY
         Hh15X1+Ml+Zr/DBCSq1Nh1uJE6H9m1v8TJ2K8VSH/YCLgcCk/WEHsekoO/Et54zD7xOa
         bF2f5smWjVG+x8brILmUd39zMxdQTOy4mhSSWfLOyz4+2vmbGd+whybkam2A5Wm5EKVM
         BKtQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797624492; x=1798229292;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Otme3gYljo9bR4zryfT2kbEbnQV/Zs+UpGSINRYOsz8=;
        b=2slLyoWLwUQTCWRnJvYFcHdi9XztaI/Hp+TR9jVfk2d3jeBkxPCcPrydAprmS1ONUz
         aKVWqjeEJu573tOJtHJh6ApQDNUzkm8ytHm/PiMHKSlaREuavWZ30Y4qxZuSu8jh3QlC
         xgaqpT95IVPcMOn6fVdTtS+wAMTZ2344VkmToncL+BsWsS5BlCmo98irhg2vt1Rwmfaa
         RjFIiC7pFUAFgd0SbCNbZaBDj2D/xDYNxbPOSB0kAS+0dHyWjYeebV2BE48NtZTFlnIX
         Y26WQ8zTrLVUL1uSqeSncKqaZ/2IIyZUKxDidNhwOYs/dTiyCEVf0NuMv/lVDML6hDTr
         ClZQ==
X-Forwarded-Encrypted: i=1; AL+hErFkeYb+K0nsitOQ5v11o95fZQXEDWsGGIYLbvZOtKTsyZdWy7Gv7I9Q9jp8zIRQEOawOxPiMEknAVbR@vger.kernel.org
X-Gm-Message-State: AB4q+uG9uCsA7fOFynXU0TEOXdip/7zHdFFu8Melrz4W3QnChTzd+zmc
	pBI0NJ4Q42gvmyR5GycsGVjbNFzjjAzEZcaNBwwE37ASoVW6yJ9jWbnw
X-Gm-Gg: AZFdTZdeVVaVxqgU6BzqJnwERUUNSL5thmsBcrdblF+11gZdM/Dc/Rnzvqjg/36TmXH
	lynhSZ4qijHlQn2HLEGFOrAKyLmYnmwCN1osnwrkXJZfrrcxx4q9gqvqeCD8ocx8GTzLrRLeo68
	gK2rISgfdNUqotdbvChuYwWnug1SaAmsROjKK5pKJdvCQkptObaNvdu6iiT0U95WD3B/fEFgGBy
	ul66vfkA8+WSGBzzLoQw1aV+1c8slbiVOesiPw8kZ8osBH8LNXXzyymnVe6972y+Y7benOGoPXJ
	pD3lsDwVTYvQCrKNCW7CMkfmv+kKqlrCgAj8vTkQ0oSthndKSh/y49B3+HbS8eopQMiwaf3FPtr
	3V1Lk2f/Q3rs/PiVvytUMZghpChHnfwego72gf3PoZuGj3bOS5G8qMgQ8Upy3H5WuDldcOO/07E
	xPFh77gaD031sDBQQsVZKRPG8/CwSl1zh/1YODh+W1+WoScGrgB33WG2R5moGLnzdYO/dk40rbt
	3XhqZRn5WmI8FIKjZ47cU+jbciZJHGCvi5z7jR2Wvm96AE9kyTB58mLZ3QXsYCMMvsZcPpqA9AK
	Ts3UXgMV/qvNAaFxYXjuDs+3mb/lS1/nctJZCX6/nUlIFYWCk27vfqHrGVpHnIL2B8WMV9SWLjY
	bkV7qbqaLlR4=
X-Received: by 2002:a05:6000:290c:b0:4a8:a1fe:ea94 with SMTP id ffacd0b85a97d-4ec1a883bb9mr11848571f8f.3.1797624492097;
        Fri, 18 Dec 2026 12:08:12 -0800 (PST)
Received: from [127.0.1.1] ([2a00:23c4:a702:d301:ccf6:690b:d30c:896b])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea58396485sm21946571f8f.8.2026.12.18.12.08.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 12:08:11 -0800 (PST)
From: Biju Das <biju.das.au@gmail.com>
Subject: [PATCH v2 0/9] Add RZ/T2N minimal boot support
Date: Fri, 18 Dec 2026 20:08:09 +0000
Message-Id: <20261218-t2n_bringup-v2-0-ffed55f99d27@bp.renesas.com>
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
X-B4-Tracking: v=1; b=H4sIAKmSJWsC/1XMQQ6CMBCF4auQWVvSThGCK+5hiGlhhFlYmhaJh
 vTuVhIXLv+XvG+HSIEpwqXYIdDGkReXA08FDLNxEwkecwNKrBVKLVZ0NxvYTU8v2jO21NRDVUk
 N+eED3fl1aNc+98xxXcL7wDf1XX9O8+dsSkih6lEqa4zW0nTWl4EcRRPLYXlAn1L6AOl+V1OrA
 AAA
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797624491; l=3169;
 i=biju.das.jz@bp.renesas.com; s=20261205; h=from:subject:message-id;
 bh=XKqQAWxyhdDzUK0ltBAA83zqKSXLzUeAEW0wzos22Tk=;
 b=4wlD1zduDeTBXESBLBymleGHuIxokzxBO0jVkQD5PS0iBEtoZT6tISfbWpizA6tfxipEVHtW3
 Ye3k1WlGF2wBQ91LfICkfj1qQmfc9OqEjTn8R5Y60Fo4HpGmiLmXd5o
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
      soc: renesas: Introduce ARCH_RZV2H helper config symbol
      soc: renesas: Introduce ARCH_RZT2H helper config symbol
      soc: renesas: Add RZ/T2N (R9A07G076) config option
      dt-bindings: clock: renesas,cpg-mssr: Document RZ/T2N support
      clk: renesas: cpg-mssr: Handle RZ/T2H reset registers in second bank
      clk: renesas: rzt2h: Move common CGC/CLMA code to a shared file
      clk: renesas: Add RZ/T2N (R9A07G076) CGC/CLMA support
      arm64: dts: renesas: Add initial SoC DTSI for the RZ/T2N SoC
      arm64: dts: renesas: Add initial support for the Renesas RZ/T2N eval board

 .../bindings/clock/renesas,cpg-mssr.yaml           |  36 ++++-
 arch/arm64/boot/dts/renesas/Makefile               |   2 +
 arch/arm64/boot/dts/renesas/r9a07g076.dtsi         | 124 +++++++++++++++++
 .../boot/dts/renesas/r9a07g076m48-rzt2n-evk.dts    |  42 ++++++
 drivers/clk/renesas/Kconfig                        |  11 ++
 drivers/clk/renesas/Makefile                       |   2 +
 drivers/clk/renesas/r9a07g076-cgc-clma.c           | 153 +++++++++++++++++++++
 drivers/clk/renesas/r9a09g077-cpg.c                | 105 +-------------
 drivers/clk/renesas/renesas-cpg-mssr.c             |  65 ++++++---
 drivers/clk/renesas/renesas-cpg-mssr.h             |   1 +
 drivers/clk/renesas/rzt2h-cgc-clma.c               |  78 +++++++++++
 drivers/clk/renesas/rzt2h-cgc-clma.h               |  69 ++++++++++
 drivers/soc/renesas/Kconfig                        |  29 +++-
 .../dt-bindings/clock/renesas,r9a07g076-cpg-mssr.h |  24 ++++
 14 files changed, 609 insertions(+), 132 deletions(-)
---
base-commit: 4c91ce6673f337919bd8270f69a806216b4b46b4
change-id: 20261203-t2n_bringup-9529e76c4403

Best regards,
-- 
Biju Das <biju.das.jz@bp.renesas.com>

