Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796868720;
	b=ufCK3UPA3dOG8CDXldr9QqcrP+hRKJDgPPZUe7pjNPi7tVUNsiprUFvuRTWSzxTUaVU1
	 kt1fJA5JkDcmzQZnAbeoywj5/7q6uh0lZB8246btmgbBwjfYxwnh3RskcR84YOQB4iJho
	 MKw8xCvR2dm3/MurN8GEsb3o69Nh+QlOvGL1CpbFGS4UgyryQtXE94PzQ0Y0eM2EF2jS2
	 jfeOH0OptW5DDNzt935ckfh/gJQQqyqEm8h2GPmMKxeL9L19eQjq15/EpwqzLtX70eluT
	 DZeyafDStZq2eyroRWn4jdSgotvOqp776gifc2T+3S5tVhYnKrIPVNHp0QVYgZU400w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796868720;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=IwruIEeWEMEZAv4jn2zmWjvdSPWJF4zsZHKKx6mIdI4=;
	b=Tqju8TQMnfKhjuIqpRONP6MCpLN2M7GX+yoEa9L9zT10MOoF2wVSchPk/Y3KQAOL4iUO
	 JGchz4/rkqSeKVcZnbfLsrLB4cZC4FtCeL4LRD0Q5+FvWBKdIdNULI6GNWx2SOQZa83yL
	 25H06KQBX3y+Uaxwumj8OGP2TQVwE7FmfjdyxixfcHHQdkCX4+Qd+5Cb9q+cGVZOdkDhh
	 R2eNjhcQnC01aXoPsk8Jgf7uE5L0ypkjHUIy/vdr0AMOwqRTFSkt3B/1gwuk9SuVmJQ70
	 TP8zZgqI0Z2V2vSpFFHslA3iBMP0MU/zQfqb5IQEHwV/uD4acPrXw1CS5FqMSygrGVw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=avnJ6N4K;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.53
Received: from mail-ed1-f53.google.com (mail-ed1-f53.google.com [209.85.208.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 926F2606A323
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 02:11:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 926F2606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=avnJ6N4K
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6b8977f2785so2152953a12.3
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 18:11:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796868717; cv=none;
        d=google.com; s=arc-20260327;
        b=nDDF3Y/SWeAoTaixeW2WROr2gTKTtDSlcqo4dryx8W0PUzzc3CCGrwxC8F52Wp43Q3
         OEEHs68UoqIlmuGl8mR0cf3GOy6e5Lq4A8eqnTRoWVLwFGwSSQWVvGhZeGRNZpKuMqv6
         k4XMa2VSrQ/Rpi0sFoYJfRGH+EjRm1QT+vcJ3zJh+V1YZN0pJsKyE0E1QII0AWW1OOty
         8n1FHRLmfuI8r1XApW811ToO9awpxHUAk/ZVLNXer2zn3H99durWQmpuuoXJre30yPwb
         iMXS/VMi4DTDrVJq5kuQGV3tsyfOqQ43I/B5f5ua+RaN9i9p63n1y3KY3P/ppKuCauJk
         HWtA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=IwruIEeWEMEZAv4jn2zmWjvdSPWJF4zsZHKKx6mIdI4=;
        fh=tY1qzy3bZ4DUcwl3JjhBww71DVBz3dG3ThdpoJ+hIyE=;
        b=XtwfadaAJCesgbUr76ZO6jyF8UrMk69EOqByOC7cN/6X+st5STusqScigJMfZz4j4K
         XZOFQO4wSSxv61Yu/C+dxAVRZ5kAVYLujdWmHsTu8a7ZCm9xkr8oR7/fGDii6HppUqd4
         Oi3wMikQVnBazeMd0B5fvLla0yOwz1C9S4viCrxd5XRkln0PkQlnaLP6+pXdPhKFhRIQ
         2cs0k8bWs6efJgKks1EnBaEPiY0FH9HnUXNiRBTkBiUA/tZQqDDIui97BxPI08J8IX1Q
         OF3mFefzUnup8ZOKHlyBSSbx9NDgguoC4lbnoYZLOE/qV2CQPyiZbVQ+WbpeGMFUwgFw
         kALQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796868717; x=1797473517; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=IwruIEeWEMEZAv4jn2zmWjvdSPWJF4zsZHKKx6mIdI4=;
        b=avnJ6N4KDYsZF6ZAZumt2JTlXIc6lq5cTb+o7JEp+xTQZN+qAQEcZZCNctHAT5CUUq
         bytbK47vhcvGJkE14j6gh86PmCxgYpq+DS9YcSLnUyNyyMqj1BNPDr5/R+1rPWOitc8d
         ekedxVSj9Ubks1e6OaZ68lYMG7Zmms91gXtwg4A07YPIxmhztIeOTSG4toUjjm/ryHlU
         WJu96F3ghA46DgImdBI9smV414vJ53HuHRIfPtlPJ+ga/e7rT+Po+saLqeeWLgLDO0zZ
         qESkq3A2EyjYSDhnfsRU/+Rjufmya/HmgxiGRLT5NVnAWE8NLJsGsvP63S+JkrJpb/H1
         bz9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796868717; x=1797473517;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IwruIEeWEMEZAv4jn2zmWjvdSPWJF4zsZHKKx6mIdI4=;
        b=v6myGgokvBtKS4jJXmySKxWEckbOJkgjqI3ddcjPWwX+8stZqCtXxdYDSoHNgXoN5W
         rn4c14uPCRptqjJl6tEWoGf81haBsBdwXy6RHHiIBDOTyAO0iaxparJnaiA2oBm+bugY
         jH0APXtaCGI3ai9FwBFEGLaEekdZ9b1Uo3OSXGw3ANgOlesGptBg7wjCiskXFTuE+8j4
         aENZ5fDk6uJyR/c0L+zHIbftgEzb5HdXCBOWEElW78h0HAL6Y/Cx0PdOPR56a2SDRE/K
         iEKXk351VGhKeHi5nj6UaGFwLyrz4aP+VX2Os2BYHdSNqqHyCVjyCyieQaPP/zdut9NK
         3C7w==
X-Forwarded-Encrypted: i=1; AL+hErG7gY5XFHLxhK3/6jynL52/eFibayc9favqcCtTJP/W8fu1yhfz2JK5TnmcY+iHtXqE6Vzp7wt/SDgi@vger.kernel.org
X-Gm-Message-State: AB4q+uH7hayCCihTbnRqthdyurA7mx0T7L56UI2VP5yT5Q8ryouBteqo
	TtEtRNmHuVAN/y1d5KRLjQuC97l2/TsPQf3pUbzx3J14E5kux50Ti2CVUZ9EVegBrIbZZFKfARH
	0+0mXBohR2CPyWZdhvDkTGxqXKWU74L8=
X-Gm-Gg: AZFdTZcATpL61XVadBbq5Zu50VzBwj4nwYS0GGkGkv7S/Y6YvAuDLuVaifkZVR8ZP2n
	ciiiQ7225dkZuSJk5WCFWoKKeGgwYrlQ7qlDhufNa1XuNDNbsEQl/ZlGQbIFiHFD58E0M0k2NKu
	i03DUzqoY/kcU0kmss7K6wdl8RsFfbflQa1qRbxeQ+vew8HTmb4kVcZdy5jHk1HLLdmGIl9tWBQ
	nhZTu5OJA6QeKWIZ9GWwkkyMcydOO4NbShLuaOCFQQxARi8SeAQEezOAiGtaa8I5/JN0DpWKVw/
	/bTvxV76RYUVjKR/5WeyqDksYLHSfkNb3dGA0eDNFKFQ0SDp5fzom9oGKYvB8FRGVjINQQDTmhA
	eugda65PSh23zIrtk/W9pwGfKLb0ayeGIujdf0nztgsOuCcsCU2EVW1Wy/I9jf4Tuf1pIsheF8H
	ej4AlIqFq10T/ZyQ+Djp9Czq1fYHGXQzUqnQaTQGiSPloeHkjkQJwnUbO9ehkWqmIub1HJR91+w
	oPbOABpcKUTvYQXr9YYzc8xm5zhn7jWJMpltVZhrt9iXLMCgiBP8JS0XvHOXmCgtrhJR5I=
X-Received: by 2002:a05:6402:2788:b0:6bb:db98:d973 with SMTP id
 4fb4d7f45d1cf-6be65e16e77mr3003354a12.22.1796868717326; Wed, 09 Dec 2026
 18:11:57 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208232309.156415-1-rosenp@gmail.com> <axoGL6B8q5x8Teko@x1g10>
In-Reply-To: <axoGL6B8q5x8Teko@x1g10>
From: Rosen Penev <rosenp@gmail.com>
Date: Wed, 9 Dec 2026 18:11:46 -0800
X-Gm-Features: Aa3M54rJeLm72w_cjfg0jAfQWsZP08PgofIFt9dmPN-RFl2cp91444JmTQw0e2Y
Message-ID: <CAKxU2N_t+w_R2oCh0bZrd-evK7UYrC9LSuSeKXP1KDedMrNsJg@mail.gmail.com>
Subject: Re: [PATCH v6 0/7] clk: add a driver for the ath79 PLL controller
To: Brian Masney <masneyb@kernel.org>
Cc: Thomas Bogendoerfer <tsbogend@alpha.franken.de>, Stephen Boyd <sboyd@kernel.org>, 
	Brian Masney <bmasney+clk@redhat.com>, Jerome Brunet <jbrunet+clk@baylibre.com>, 
	Alban Bedel <albeu@free.fr>, Antony Pavlov <antonynpavlov@gmail.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, linux-kernel@vger.kernel.org, 
	linux-mips@vger.kernel.org, linux-clk@vger.kernel.org, 
	devicetree@vger.kernel.org, Nicolas Thibert <nithibert@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 5:53=E2=80=AFPM Brian Masney <masneyb@kernel.org> wr=
ote:
>
> Hi Rosen,
>
> On Tue, Dec 08, 2026 at 03:23:02PM -0800, Rosen Penev wrote:
> > The clocks of the Atheros/Qualcomm ath79 MIPS SoCs are set up by
> > arch/mips/ath79/clock.c, a CLK_OF_DECLARE driver that registers every
> > clock before the driver core is up. This series replaces it with a new
> > driver in drivers/clk.
> >
> > Only the reference and CPU clocks are registered early, with
> > CLK_OF_DECLARE_DRIVER(), because the MIPS timer needs the CPU rate from
> > plat_time_init(). A platform driver bound to the same node registers th=
e
> > DDR, AHB, MDIO, UART1 and PCIe clocks. Until it does, the early provide=
r
> > returns -EPROBE_DEFER for them. clk-mt7621 uses the same scheme.
> >
> > Patches 1 and 2 move the two remaining non-clock duties out of the arch
> > clock code, so that it only uses its own registers and the clk API: the
> > QCA956x timer interrupt workaround, and the reference clock that is
> > read from the bootstrap pins when the device tree has no rate. Patches =
3
> > and 4 drop ATH79_CLK_END, which is not ABI, from the binding header, an=
d
> > patch 5 adds the UART1 and PCIe PLL clock IDs. Patch 6 adds the new
> > driver, and patch 7 removes the old code.
> >
> > Tested on a TP-Link Archer C7 v2 (QCA9558) with an LLVM build. The CPU,
> > DDR, AHB and reference rates (960, 800, 266.67 and 40 MHz) match those
> > of the old code. The serial console, both GMACs, the PCIe PLL with a
> > QCA9880 behind it, and the WMAC all work, and no devices are left
> > deferred. The debugfs clk_summary, consumers included, is the same as
> > with v2, and stays the same when the clock-frequency of the reference
> > clock node is removed. These results are from v3; v4 only changes the
> > QCA956x rate calculation and v5 the QCA953x one, which the C7 doesn't
> > use. v6 was booted on the C7 again: same rates and clk_summary, no
> > deferred devices, and the PLL and watchdog drivers bound. The other SoC=
s are
> > not tested on hardware. For each SoC the rate calculation was compiled
> > in userspace together with the old code and fed 2 million random
> > register sets. The results are identical, except where the old code
> > overflowed 32 bits with register values that no real setup uses, and on
> > QCA956x, where v4 fixes the upper fractional part of the PLLs.
> >
> > The series is based on next-20261207, which has commit ee9a78f4e103
> > ("MIPS: ath79: qca953x: use the mean CPU PLL fraction when dithering")
> > from the MIPS tree. That fix is to arch/mips/ath79/clock.c, which patch
> > 7 removes, so patch 6 carries it over to the new driver.
> >
> > Changes in v6:
> > - Make COMMON_CLK_ATH79 impossible to disable on ATH79, so that
> >   COMPILE_TEST can't build an ath79 kernel without a PLL driver, and
> >   make it depend on HAS_IOMEM (review feedback).
> > - Take the early provider down while the platform driver fills in its
> >   clocks, and register it again, so that no lookup races with the
> >   update and orphans of the new clocks are reparented (review feedback)=
.
> > - Register the platform driver at arch_initcall, so that the DDR and
> >   AHB clocks are there before the drivers that use them probe (review
> >   feedback). The ath79 watchdog, which got stuck at -EBUSY after a
> >   deferred probe, is fixed in a separate patch to the watchdog tree.
> > - Register the reference clock from the bootstrap pins only for an
> >   available fixed-clock node without a rate, and skip disabled PLL node=
s
> >   (review feedback). A PLL node without the clocks property, which the
> >   binding has always required, is reported and not handled; the commit
> >   message of patch 2 now says so.
> >
> > v5: https://lore.kernel.org/linux-clk/20261207204207.55818-1-rosenp@gma=
il.com
> >
> > Changes in v5:
> > - Rebase on next-20261207.
> > - Use the mean of the dithered QCA953x CPU PLL fraction in the new
> >   driver, as commit ee9a78f4e103 now does in the arch code. Not tested
> >   on QCA953x hardware.
> >
> > v4: https://lore.kernel.org/all/20261114234222.88337-1-rosenp@gmail.com=
/
> >
> > Changes in v4:
> > - Fix the upper fractional part of the QCA956x PLLs, which the old
> >   code computed as (hfrac >> 13), always 0, and follow the formula in
> >   the QCA9563 datasheet. NFRAC[17:5] is not zero at reset, so rates now
> >   differ from the old code on QCA956x (review feedback). This part test=
ed on
> >   Archer C7 v4.
> >
> > v3: https://lore.kernel.org/linux-clk/20261111215729.10683-1-rosenp@gma=
il.com/
> >
> > Changes in v3:
> > - Register the reference clock read from the bootstrap pins as the
> >   provider of the reference clock node instead of with clkdev, so that
> >   its other consumers, such as the AR933x UART, find it and fw_devlink
> >   doesn't hold the platform driver back when the device tree has no
> >   rate. Drop the clk_get_sys() fallbacks (review feedback).
> > - Wait for the PCIe PLL update to finish after each write in unprepare
> >   too (review feedback).
> > - Add the UART1 and PCIe PLL clock IDs in one patch (review feedback).
> > - Drop ATH79_CLK_END from the binding header instead of growing it, as
> >   the number of clocks is not ABI, after moving the old clock code off
> >   it (review feedback).
> >
> > v2: https://lore.kernel.org/linux-clk/20261110013646.1582970-1-rosenp@g=
mail.com/
> >
> > Changes in v2:
> > - Post the new driver as one patch, instead of moving
> >   arch/mips/ath79/clock.c to drivers/clk and cleaning it up over six
> >   patches (review feedback).
> > - Register only the reference and CPU clocks with CLK_OF_DECLARE, and
> >   the others from a platform driver (review feedback).
> > - Describe the SoCs with match data, and read the CPU, DDR and AHB
> >   selection of AR934x and later with one function.
> > - Keep mapping the AR934x SRIF block from its fixed address. It lies
> >   inside the wireless MAC registers, which ath9k claims, so it can't be
> >   a reg entry of the PLL node.
> > - Drop the clkdev registrations, which have no users.
> >
> > Claude Code (Claude Opus 5.5) was used while preparing this series. It
> > wrote most of the new driver from the old one, together with the
> > userspace test of the rate calculation. I reviewed and tested every
> > change and take responsibility for it.
> >
> > Rosen Penev (7):
> >   MIPS: ath79: apply the QCA956x timer workaround in setup
> >   MIPS: ath79: move the bootstrap reference clock to setup
> >   MIPS: ath79: stop using ATH79_CLK_END
> >   dt-bindings: clock: ath79: drop ATH79_CLK_END
> >   dt-bindings: clock: ath79: add the UART1 and PCIe PLL clocks
> >   clk: add a driver for the Atheros/Qualcomm ath79 PLL controller
> >   MIPS: ath79: remove the old clock code
> >
> >  MAINTAINERS                           |   8 +
> >  arch/mips/ath79/Makefile              |   2 +-
> >  arch/mips/ath79/clock.c               | 688 ---------------------
> >  arch/mips/ath79/setup.c               | 119 ++++
> >  drivers/clk/Kconfig                   |  12 +
> >  drivers/clk/Makefile                  |   1 +
> >  drivers/clk/clk-ath79.c               | 823 ++++++++++++++++++++++++++
> >  include/dt-bindings/clock/ath79-clk.h |   4 +-
> >  8 files changed, 966 insertions(+), 691 deletions(-)
> >  delete mode 100644 arch/mips/ath79/clock.c
> >  create mode 100644 drivers/clk/clk-ath79.c
> >
> >
> > base-commit: 065bc586f60ad077f3887e9d1ebf3b8b9600aecf
>
> This series doesn't apply to my tree, and I don't know which tree the
> commit 065bc586f60ad077f3887e9d1ebf3b8b9600aecf is from.
linux-next
Turns out, it doesn't apply to clk-next since it's missing a commit
from arch/mips . I'll just include it in the new driver.
>
> I have a clk.md file that you can use with your LLM to help with some of
> the rules of the subsystem. Once this is merged, Sashiko will start to
> use this. I suggest using this on your new clk driver and see if it
> identifies anything.
>
> https://github.com/masoncl/review-prompts/pull/123/
>
> Brian
