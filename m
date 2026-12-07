Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796668319;
	b=RDHOflO3tjpQzrOZ6SQnH+quVKZbf3q9/HXM+N0pCifphzwLr/N7gCtd4IHT1Z1ekttP
	 E3XQa0z/jZcUWXqWgjelJDfBJeKVV2O4mVBct2nHv5bv15dEzqWKtUra7sqvHt45Hdc71
	 DCf8iNWJmD+tJvq4ewF6u/GhfXejUJyxDxHHDmOyeKozV/IT7lAa4fn62UNoAz6yv2L5z
	 7AmqHllOniFpUKlGREe80cGUgvfZzFVTZPVR6/aTY7HWTPFzORqi1p30kSr9SEaSdnHzf
	 Vin610eXZObyUznZXzkH7ghvzQRA/WY2S5ocSZFq4FgwYrOU/TYNlQsbAGtEid93chQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796668319;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=fgJrhL6nR6tcZxhITGFbmyD9XFibAL8KFFQnHy8MhuY=;
	b=VjwBy9nYJUuJySx2wZU43ZwkOVPuSmjF96ED84WWgMOKUM8ngVqipYV3cte+0npqrZxp
	 B6HM7OSZu3DYZxUy0lsZGoAe7Ns/SgFSDI1YVZrVyxaWi7BT/ZjGq5hIu2rvrLk6gZVMN
	 Rf0z1suUtuWSGAZA05WS4IP1ZPj+5o7zqHhZlwbFx7Kh34PQ+PROwon9HJdvw78ip0MSY
	 nZ8PQ7pdVLDSItMMeuqLg1AYv9GphjZFKyZqTZqVUBHWolERX5om0GH/dIk2PbngVVbHD
	 QRGjuXzZHcFDM/eH/PeIwPeM49tX5rp/XaQzMKUPBtVvtQulKvt6MZnbIlJ69MY489w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j1waXZCB;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75221606A333
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 18:31:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75221606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j1waXZCB
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-490d59c3edaso73723f8f.1
        for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 10:31:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796668318; x=1797273118; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=fgJrhL6nR6tcZxhITGFbmyD9XFibAL8KFFQnHy8MhuY=;
        b=j1waXZCBFhIhKa/S3a21jYi4SpHLoUBvsc4ISfdENwP7QwFN7jm6s/H8M9FhDySV17
         2eQXNlHCjUTlIOnZhLPJPeSW+zob1ZkmrMvfxjhiaLxrdmv2NWvMAjtKe3ZHkK5D+7WL
         62qCq7AqNwOt0W5z+yxXRIHlOXurGxnQNEWJicVOH21ih4pV9livNXH+g8YuqahYcvx7
         uZT8ZmooMAdqgKNjUqUIVMgggc0AouusxZuIJKV9q432Hsc3kz7SRRohxqgNIRqjNWRc
         m+BCNbC+PQqbk91KiUwLPX0VwQ8uLywFdGWViicRmKYaQrTH6ZmJL8hFPqwR8UuGnuON
         9WKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796668318; x=1797273118;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=fgJrhL6nR6tcZxhITGFbmyD9XFibAL8KFFQnHy8MhuY=;
        b=Bvu5PXR04lxPkWAWrr0RpIfhyyCp2HNReZD/A/9I1maAp1ZhFV6LR4BbuaMBCe+akv
         9hDcOJ0ATjuIlKgvSxtO5Rnz8kabSbucTSut2mvTKNz68F/K7Km1sOOzgTLMnCGHV2JY
         Xu9LfchzbJjQbbPjfQSFsCHqN7kRgW6+FJJ1QNuqgStR3DKr0FPM47uVzSkZj+FntPla
         E+VQYD7Npfi85ve0uUDFelKSy1N70fkACfbSaI55GiJUkq9oIXDbNwW56fpiQVaW5Dve
         hCYk2JZojoA6upChKGetkUa6oPk5s5j3yf7zIJT+cbm/2wVhxlaoHULN92jOw46Lbm17
         azzQ==
X-Forwarded-Encrypted: i=1; AL+hErG+okcWCqEUr5NCyiEmpMm45XDZM/X25vC/YNOKYr3oPxfzc6LwzX01UwhWWpVnWiygHtxgTq1TbSGQ@vger.kernel.org
X-Gm-Message-State: AB4q+uF7oqArczS4ekexZx2nJ4EsFwSiSw2LjKv5LVd5795FtGSQuQIV
	2+RdzMVCVIttr79ACXC/Jrum0JbQ//xOLUCJUdkGPhI54WYwNV2AhWf+
X-Gm-Gg: AZFdTZeKZcNopSvz57Rq160iOeWmRQjdVUa2+Sgys1+dKUVP9IHbcEYQ3YANoDFv5Dt
	HSb1aQBUa/bf6Ckb465QVlxCXi2/na08bFyxT+LcXQMxU+GrObqtv4QrUdA15+bGR6DLmLD1ieL
	FRIuD0TRNMTNLd2EQoTU2D87WxetFWPAXVSTTeIzJGNmCEEEnZdcoISSE/bf2q/Um9YoM6o6Bta
	9a4+XIvAoOjX8VQf07dBYyFMzgESlh36vxvPUUgRVK4l8xy89dqdfF3bVWtE34BV4Y9/XayGsFP
	GC743m0XcYo61mo/aLvvHj4tvhBTMu3vckKzBWLZF7/hQdalCLXfrf1Hiqm0pIpeQk2yb5oM6yr
	3AsOLW34aXe7gvyyFERoiEuNUbHf128l8NCQ3rP8V0nSxrbz4JwEqFWFxt+9vit9MIN033pSffn
	QlS9cHBNJR2TUbEsAb+zh3uD+saFUzUn/MZYsL6apKcKAHSRqI3ohcbkHIQXUGjzlT3BYGEn7Bo
	1s6fU6aQaa7frj7TnTMvV8S0v3pByYtwuc9UOp71iR9wd5IPwifQKTtuPQP9W24dVbtMj+8wPJj
	jLjg+e5An25YTg8qXIXapPTeTWenpmxkzvZ7y6Fds6hS2v6eDlbjQ9v72bRIP8Ge
X-Received: by 2002:a05:6000:4b16:b0:48e:60a7:e0bd with SMTP id ffacd0b85a97d-4dd7c107e67mr850603f8f.17.1796668317838;
        Mon, 07 Dec 2026 10:31:57 -0800 (PST)
Received: from [127.0.1.1] ([2a00:23c4:a702:d301:69d8:d62:76d0:75a6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d172f363b8sm25744065f8f.22.2026.12.07.10.31.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 10:31:57 -0800 (PST)
From: Biju Das <biju.das.au@gmail.com>
Subject: [PATCH 0/8] Add RZ/T2N minimal boot support
Date: Mon, 07 Dec 2026 18:31:55 +0000
Message-Id: <20261207-t2n_bringup-v1-0-16d01baa330a@bp.renesas.com>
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
X-B4-Tracking: v=1; b=H4sIAJv7FmsC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDIwNj3RKjvPikosy89NICXUtTI8tUc7NkExMDYyWgjoKi1LTMCrBp0bG
 1tQCqR2XqXQAAAA==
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
 linux-serial@vger.kernel.org, Biju Das <biju.das.jz@bp.renesas.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796668316; l=3056;
 i=biju.das.jz@bp.renesas.com; s=20261205; h=from:subject:message-id;
 bh=t0v/Z0SAAmLHtY5FfuddVo767xV6xM91ftNnLpz+dsw=;
 b=2v2CARIelEkXhiXARB9muKUlMZrDMfTVXhHzA/5I9IJCZ+jp32CxmoXbJ/+qhFkKNBlgsfjc2
 IwmZFXhrgKXBAnNl7JxpmMLZR8/RGR0UwUhkumrc9e5IF0AMOqD97Gd
X-Developer-Key: i=biju.das.jz@bp.renesas.com; a=ed25519;
 pk=wpRHOgCByxZTTs+qorVps0x0LsJ7aUCGsJMLE38BkeA=

This series adds minimal boot support for the Renesas RZ/T2N
(R9A07G076) SoC and its EVK, enough to boot to a console shell
on both CA55 cores using the RSCI serial port (SCI1).

The RZ/T2N uses the same CGC/CLMA clock scheme and MSTPCR access
method as RZ/T2H, but with its own register map. So the series first
refactors the RZ/T2H code and then adds the RZ/T2N clock driver.

Patches:
 1-2: DT binding for the SoC/EVK and the ARCH_R9A07G076 Kconfig option
 3:   cpg-mssr binding and clock-ID header for RZ/T2N
 4-5: Preparatory, no functional change. Add cpg_is_rzt_layout(), and
      move the common CGC/CLMA code from r9a09g077-cpg.c to a shared
      rzt2h-cgc-clma.{c,h}
 6:   RZ/T2N CGC/CLMA clock driver (PLL0/1/3/4, LOCO, CA55 dividers,
      PCLK factors, SCI1 module clock and async mux)
 7-8: Initial SoC DTSI (EXTAL/SCIEXT clocks, 2x CA55, RSCI, CPG, GIC,
      arch timer) and the RZ/T2N EVK DTS

Dependencies: the serial series adding RZ/T2N RSCI support
(dt-bindings: serial: renesas,rsci and sh-sci) was posted separately[1]
and is needed for the console to work.

[1] https://lore.kernel.org/all/20261205-t2n_serial_bindings-v1-0-7d98125dce02@bp.renesas.com/

Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>
---
Biju Das (8):
      dt-bindings: soc: renesas: Document RZ/T2N (R9A07G076) SoC
      soc: renesas: Add RZ/T2N (R9A07G076) config option
      dt-bindings: clock: renesas,cpg-mssr: Document RZ/T2N support
      clk: renesas: rzt2h: Add helper to check for RZ/T-family MSTP layout
      clk: renesas: rzt2h: Move common CGC/CLMA code to a shared file
      clk: renesas: Add RZ/T2N (R9A07G076) CGC/CLMA support
      arm64: dts: renesas: Add initial SoC DTSI for the RZ/T2N SoC
      arm64: dts: renesas: Add initial support for the Renesas RZ/T2N eval board

 .../bindings/clock/renesas,cpg-mssr.yaml           |  30 +++-
 .../devicetree/bindings/soc/renesas/renesas.yaml   |  14 ++
 arch/arm64/boot/dts/renesas/Makefile               |   2 +
 arch/arm64/boot/dts/renesas/r9a07g076.dtsi         | 117 ++++++++++++++++
 .../boot/dts/renesas/r9a07g076m48-rzt2n-evk.dts    |  42 ++++++
 drivers/clk/renesas/Kconfig                        |  11 ++
 drivers/clk/renesas/Makefile                       |   2 +
 drivers/clk/renesas/r9a07g076-cgc-clma.c           | 151 +++++++++++++++++++++
 drivers/clk/renesas/r9a09g077-cpg.c                | 105 +-------------
 drivers/clk/renesas/renesas-cpg-mssr.c             |  51 +++++--
 drivers/clk/renesas/renesas-cpg-mssr.h             |   2 +
 drivers/clk/renesas/rzt2h-cgc-clma.c               |  78 +++++++++++
 drivers/clk/renesas/rzt2h-cgc-clma.h               |  69 ++++++++++
 drivers/soc/renesas/Kconfig                        |   6 +
 .../dt-bindings/clock/renesas,r9a07g076-cpg-mssr.h |  24 ++++
 15 files changed, 592 insertions(+), 112 deletions(-)
---
base-commit: 792f9781b4715dfea58b4b9ce453690ba59ec10d
change-id: 20261203-t2n_bringup-9529e76c4403

Best regards,
-- 
Biju Das <biju.das.jz@bp.renesas.com>

