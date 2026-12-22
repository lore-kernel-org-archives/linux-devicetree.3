Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797939690;
	b=H6PAGdz1RQ1bgIQT2iM73oT2evsoHKzjBWmA/LRO4tuH+4Gd4eWQVnNbgXIm9MnaB8N0
	 a6/P63QApK1KWkHtSDeauUzd4feqlNuSk4S66WwTb4q3esng00x1xzbRCyKBxbpBFZZ5W
	 0PxDXICPa+UGf4x/okXqHwEEqxwGWERF+sXAKa6ka8YRMep9Pe/8kJ3k77uUVnlHS6yN8
	 4AoJKaNzCFglX8Qc9XUMf81/2U+hSuEBw8Rq8F2zw+s3pdbH39T9MQ7E2ZNER91TAUOA0
	 7DbUcrVqQtkiadAK26YcyibtbOmlvjcmG6mjQWwUTG/dDOQmVxQQBJEV023J8BiQzhQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797939690;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=7V8b/DPOiYEHbEvrNV5kPyeGOEDyjiyImyilVIEAfY4=;
	b=2TXXNnSx//SIfCY0Gc1xt0+W+EKbBjzksuMrNfwVUZdd5GKwQfUIGPUyyhtFPl4QJEmr
	 KAW2FkQHgpg0+mfXqu1h0p45xqKFwJpT3oqIG72tW5U49ng6z8VxnQJsM3yQ7DMN5MSx/
	 TyqAx1M/pK7OnErNigLJT/i/hoqLitQ86jObzMTdH/6tjkUBtQV9iiILncz8Jy4elLlMv
	 QUD+C2HfeuPu6iTbF4KcCtDMjVV2khE5qlk1GEOR2UCN5ttl0K5cfLquXjM0jCd9w/YG5
	 o/9mKtHrX94gw44n6qrPcCeFU6xmWATsqRHoFzP0Pg+RqBQGB8iAr4w90rSu8MmzTgw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pVUExNI1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6B83606A69F
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 11:41:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6B83606A69F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pVUExNI1
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so6217945e9.1
        for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 03:41:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797939688; cv=none;
        d=google.com; s=arc-20260327;
        b=PV2euKImN+eD6KN9Hc22Kx0z995lRK6la+4X89ZeS45ZT/T8Saczhd1+YtbEdTxmxG
         Gw/TQOQMzBrDyPvv/iXUqEGkBEPF+SPWJn1Nc0iTL7zbMTsPSjnAY8uybczlwSidijOS
         vZBD04hfu0ahMWcEoWHSikE7qXolPWXR7n7Who7VQdsCequIsiUmmSkyPmVeklsbuqv7
         WQtUEFr/BQGSzqaV/2ecQ6+ODp1k/omfXnissmNFQ6xa1EQtdfn1BzJdAtZGxZO4frmA
         DyAz9llEN3DCov0D31vt30uJTGppcAdb5xwebsm1DQCTEOxSqSyzKTlA66gWRmdgFJQZ
         +hhg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=7V8b/DPOiYEHbEvrNV5kPyeGOEDyjiyImyilVIEAfY4=;
        fh=P55aMHeLM264r27oPF+0u1ryZGgVg032IVfIvXzdSCY=;
        b=RF0JIRmEoKIDkexN8UPOBZgL+e7XQA5f1eyf+4RCwBr6O+397Xv1asiOQTRuRDj3KR
         aiSO/xHUwztv1hPIxxVYD8x4hepyysZGZyJrZ+a6/+JHRMW59d+4GBlzMsi1O1gDBrKG
         Op1a972zfKXPf1P0AfFPyFaKPsPlcLePbrTVDga9ex7/XqSikPCy0k2CcjomjXKbsxpk
         KHUuG5LAV5RGnA28ef6sX16OwhyWDyS5rJstNPk+xrYonVT6Te86auD2tUVtk4hreSPG
         lxckPCSGWRVLxZVinM5sWfnuIjuq+I9EUBDo7lQelLUCHWG0a6qxBxh5irHuNhb5f0Hj
         O/7A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797939688; x=1798544488; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7V8b/DPOiYEHbEvrNV5kPyeGOEDyjiyImyilVIEAfY4=;
        b=pVUExNI1cAJ/RLKTTs2PdcnwHCoFD+hNWXeIgbJIf/KmH/o1KOenIssYNvEx2uO/Cj
         ZufbH4qJSPBNu3TvQaFRwLNddVgfz9EJvIpFntviIgGhDLXV9IiGR2m3LllENlz9KssV
         n+A6YuxIt9mcqoHcu3f+xwY6qfQg/V3x97k7mqTOfuw5hYxD7M2b5aPJzd92Iy5338Ku
         6AJVfUH97dgGJACI0MkkkXPAgcap5ucSuFcCwvGawDAjwvbms3lxcTZjRqUHm7l7BK4b
         HyO7wkuB79r2gx/pindchH0/JQUh7qu252NkLa5hYK2e1I14kZMTyhTyUlXeEOWfmYjU
         ofzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797939688; x=1798544488;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7V8b/DPOiYEHbEvrNV5kPyeGOEDyjiyImyilVIEAfY4=;
        b=clljw0uZ5Ztoe1bIdt6YJfaUHKXrgOFBNHkkD9Ndrl+jW+5VKPFQtRwFOnmnTZ1ztg
         jXhni7b0BTL2fSIgD0CuOofOcb6pMrqalkMI+cSx/rtv0scXChL9CaFeBOv7fH0qxNhy
         KQITwVfpvU3U/YF87SBmxq/SENzojnUhAJM+KI8JcQ9vrNPKRgYs7654TIxeVj4234ag
         nhk8J2VZuC1K86PlCGkPQBD812L5wLLhxUn0WSClp+KxjlDIEl4kUkdIUhoCdd3ScEMv
         UYiUxQKFBhr2d5NXQWwJITRgDSL1bL7wNsEzfw4XsvET2oLYMzbuwUHab002WbDqre6J
         MpBA==
X-Forwarded-Encrypted: i=1; AL+hErGy0Sys1T77cmZhiLpnsCYKlHfH6cF+n4aatQErHoK+TZqpKWCvOE+TGrQ6Om/bXY1SSKBRTIT3ZcLs@vger.kernel.org
X-Gm-Message-State: AB4q+uHbo+mCLM+R/krLmglLgV2T02/MPR2TZVw2JDg7/x4tA+nT3lG2
	UDC2q4Kma+Pea0rxbL8Fus0hVF3jbtkjjXkM444r6IUiHcpY9+dNnwo1LWnE7EZtIrCI2H7gnMY
	n4kPizNyjn5FraUUpQZfsX/ps1MfCMhk=
X-Gm-Gg: AZFdTZeVU67P3yPL1CZbFqIV+q82TwnnV8kUwfxE89J7mQHVi7hQR+749JaH9Icfrzg
	8ZGI4Cs+KI6u2I9BwO65HzfOEclFtiga5VSN4Sa+844PPflY3ZCis054RepqYj+oQu0/JZtKaNf
	WzlfJ8auj5OtZ67jMll1X2EQOMa7G0wkdCc5UsUlVRMTY7H3S40Oh4MbllugknAiKW1+XTzmrcI
	FeQ8EoprkCMUR8WvhquMuWS9WvQEcTJbZIBcTH8+FZub2nhMOq/S05nper1k+XaJFkldqgWGq6K
	KUVzX//DXCUNhaiR/zrURKZiLQvFxdNqXKBQYudF/1dYmqI82BGZbf5BZe94sUIDr2PeMArMUq7
	tsOVqHUY2nC4Hj6NehbCf7S22eGIFPyBHX/gj1Xev3GQX8tMX1j7+Ug4OqFzypZsEjTRJbDC5t9
	wkIDGsvnj6jK1y/ObEbMQYLeUvplfHAyNHDtK+kQaaxB3QQmehSLwx3cEbxaM0zclHCYzhDPgyx
	2cppGHdwQ==
X-Received: by 2002:a05:600c:c4ab:b0:4bd:b9c9:52f with SMTP id
 5b1f17b1804b1-4bdcf8bb3e6mr36954145e9.31.1797939687788; Tue, 22 Dec 2026
 03:41:27 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20260909193640.8069-1-prabhakar.mahadev-lad.rj@bp.renesas.com>
In-Reply-To: <20260909193640.8069-1-prabhakar.mahadev-lad.rj@bp.renesas.com>
From: "Lad, Prabhakar" <prabhakar.csengg@gmail.com>
Date: Tue, 22 Dec 2026 11:41:00 +0000
X-Gm-Features: Aa3M54rOv1o3nMEpg0c5ej34iWX3NXR01o10BbVZEYlMkqKREm8x6oPBaxHCDvA
Message-ID: <CA+V-a8vCrag88r37Oqj73CUAE+TpS4NMJREVYkv_a-9bZBEVuw@mail.gmail.com>
Subject: Re: [RFC PATCH 0/3] soc: renesas: Add address extension support for RZ/V2H
To: Geert Uytterhoeven <geert+renesas@glider.be>
Cc: Krzysztof Kozlowski <krzk+dt@kernel.org>, Rob Herring <robh@kernel.org>, 
	Magnus Damm <magnus.damm@gmail.com>, Conor Dooley <conor+dt@kernel.org>, 
	linux-renesas-soc@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, dmaengine@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, 
	Prabhakar <prabhakar.csengg+renesas@gmail.com>, Biju Das <biju.das.jz@bp.renesas.com>, 
	Fabrizio Castro <fabrizio.castro.jz@renesas.com>, 
	Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Geert,

On Wed, Sep 9, 2026 at 8:37=E2=80=AFPM Prabhakar <prabhakar.csengg@gmail.co=
m> wrote:
>
> From: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
>
> Hi all,
>
> This series adds support for the SYS_AOF (Address Offset Function)
> address extension mechanism on RZ/V2H, and enables it for the SDHI
> internal DMAC so SD/eMMC DMA buffers are no longer confined to the
> low 4 GiB of physical memory.
>
> Background
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
>
> RZ/V2H contains bus masters (SDHI, USB, GBETH, VCD, DSI, LCDC, ISP,
> DMAC, ...) that can only generate a 32-bit address on their own
> bus. The SYS controller's SYS_AOFn registers let bits [31:30] of the
> address such a master issues select one of four independently
> configurable 6-bit fields; the selected field supplies the
> corresponding upper bits ([34:30] or [35:30]) actually driven onto
> the AXI interconnect, with bits [29:0] passed straight through. This
> splits each master's native 4 GiB space into four relocatable 1 GiB
> windows, letting it reach a 35-bit (DDR0/DDR1) or 36-bit (+PCIe0/
> PCIe1) physical address space. See RZ/V2H Group Hardware User's
> Manual, Figure 1.7-2 and Sections 1.7.3.2 and 4.3.3.2.88-90,
> reproduced here in text form:
>
>                      +--------------------+
>                      |       Master       |
>                      |  32-bit address    |
>                      |      [31:0]        |
>                      +----------+---------+
>                                 |
>               +-----------------+-------------------+
>               | bits [31:30]                        | bits [29:0]
>               | select field                        | passed through
>               v                                     |
>     +---------------------------------+             |
>     |         SYS_AOFn register       |             |
>     |  +------+------+------+------+  |             |
>     |  | Reg3 | Reg2 | Reg1 | Reg0 |  |             |
>     |  |  11  |  10  |  01  |  00  |  |             |
>     |  +--+---+--+---+--+---+--+---+  |             |
>     +-----|------|------|------|------+             |
>           +------+------+------+ supplies           |
>                      |    [35:30] or [34:30]        |
>                      v                              v
>               +-------------------------------------+
>               |          AXI interconnect           |
>               |        35- or 36-bit address        |
>               +--------------------+----------------+
>                                    |
>                                    v
>      +-----------------------------------------------------+
>      |               Physical address space                |
>      |  F_FFFF_FFFFh +-----------------------------------+ |
>      |               |          PCIe1 - 23 GiB           | |
>      |  A_4000_0000h +-----------------------------------+ |
>      |               |          PCIe0 - 24 GiB           | |
>      |  4_4000_0000h +-----------------------------------+ |
>      |               |           DDR1 - 8 GiB            | |
>      |  2_4000_0000h +-----------------------------------+ |
>      |               |           DDR0 - 8 GiB            | |
>      |  0_4000_0000h +-----------------------------------+ |
>      |               |  SRAM, peripheral, xSPI - 1 GiB   | |
>      |  0_0000_0000h +-----------------------------------+ |
>      +-----------------------------------------------------+
>
>      Four 1 GiB windows, each independently redirectable to
>      any 1 GiB-aligned target above; 35-bit-limited masters
>      must keep bit [5] of every field clear (1.7.3.2.1).
>
> In case the image isnt formatted correctly please refer the link
> https://raw.githubusercontent.com/prabhakarlad/img/refs/heads/main/Screen=
shot%202026-08-12%20162004.png
>
> Without this, SDHI (and other masters in the same category) are
> limited to buffers in the low 4 GiB.
>
> Approach
> =3D=3D=3D=3D=3D=3D=3D=3D
>
> Rather than hardcoding SYS_AOFn programming per board, this series
> derives it from the devicetree dma-ranges property already used to
> describe DMA address translation:
>
>  - Patch 1 adds generic AOF parsing/programming infrastructure to
>    the rz-sysc driver. Each SoC lists its AOF-capable masters as
>    (MMIO base, SYS_AOFn index, address width) tuples; at probe time,
>    the driver walks "simple-bus" wrapper nodes carrying a dma-ranges
>    property, matches the wrapped device against that table by MMIO
>    base, and programs the corresponding SYS_AOFn fields directly
>    from the dma-ranges translation. Devices with status =3D "disabled"
>    are skipped. Malformed or out-of-range entries (misaligned,
>    exceeding the master's own 4 GiB space, or requiring bit [5] on a
>    35-bit-limited master) are rejected.
>
>  - Patch 2 moves the SDHI nodes in r9a09g057.dtsi into per-instance
>    simple-bus wrapper nodes with a default, no-op (DDR0-targeting)
>    dma-ranges -- no functional change for boards that don't further
>    override it.
>
>  - Patch 3 demonstrates a non-default window on the RZ/V2H EVK:
>    SDHI1's dma-ranges is pointed at an 8-12 GiB DDR1 window, backed
>    by a restricted-dma-pool reserved-memory region so buffers handed
>    to SDHI1 are guaranteed to physically land inside the range the
>    programmed SYS_AOF17 fields can actually reach.
>
> Boards that do not override an SDHI instance's dma-ranges see no
> functional change: the default wrapper mapping added in patch 3 is
> an identity remap onto DDR0's native address.
>
> Trade-offs
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
>
> - Attaching a restricted-dma-pool to a device makes every DMA transfer
> for that device bounce unconditionally (is_swiotlb_force_bounce()),
> regardless of whether the buffer's physical address would otherwise
> have been directly usable.
> - Each master will require a restricted-dma-pool.
>
> Testing
> =3D=3D=3D=3D=3D=3D=3D
>
> Tested on the RZ/V2H EVK (r9a09g057h44-rzv2h-evk) with SDHI1 remapped
> to an 8-12 GiB DDR1 window, running repeated large-file dd read/write
> and mmc_test against an SD card, with no functional errors observed.
> While running mmc_test a loss of ~4% was seen for read/write tests as
> the mmc_test module allocated the memory using GFP_DMA flag.
>
> This series does not yet cover the remaining AOF-capable masters
> (USB, GBETH, VCD/DSI/LCDC/ISP, DMAC channels).
>
> Request for feedback
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> The ~4% loss above comes from restricted-dma-pool's unconditional
> bounce policy (is_swiotlb_force_bounce()): every SDHI transfer is
> copied through the pool, even when the source buffer's physical
> address would already have been usable without any copy at all.
> This is a direct consequence of using restricted-dma-pool as the
> correctness mechanism for a device whose real addressing constraint
> doesn't map onto the flat dma_mask/dma-ranges model the generic DMA
> layer otherwise assumes.
>
> Before optimizing this further, I'd like inputs on whether
> restricted-dma-pool is the right tool here. Suggestions and pointers
> to prior art for similar SoC address-extension/aperture hardware would
> be very welcome.
>
Gentle ping.

Cheers,
Prabhakar
