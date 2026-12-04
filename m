Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796349109;
	b=xzl3E+2mte0k5LpRTGVHivF1Blv6p2YO6h9uEcDRBx7XIYOdAyjs3JfNsr/+MqV+RgaX
	 WryXfLv9eKt20B/dsDgOaNtfD+kqs57u5Nbv3sCFZS4H3JUE+rTS3ba6QuIxhmBqRFMZa
	 BJEozf6fyAwe9lwXQM/77tlyBMMzbeFpM+4UniCNqbl4mMfCSRkt1rCJv9gHqgNa/rjD5
	 sTRmC2/uxLqvM+BctIfJbh5QlHBhW98sMCczIemdPNr5s+g/Hx2gUNKku1X/jmqJHE/4q
	 PBISZEvIkndlCEUM5TAidy5XF5C1yj93nMCZd6Vj+7/rfXWZNMv0yKAbi4lpuvSEeVQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796349109;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=NyxPPSf04LpTye158Zt/j7U2oud/Gz0HEHRUYxBP8vk=;
	b=5HG38zO4X8qBX8Sw+yUVapxuEwDssNM4nrhoD8yEE1yYgwtUBuJCr99jfHgkk9PbD4Ge
	 gNpZle7q4YQw1ltt7ZljZsie3/XAv21XL1J+mcpJaoSnfpYI6ncTWFA78Igc82Pc4S4+S
	 o9+WbuwupHHR0WquUdo/HKEV1lgH2s+9FFwGqwlXKcZ9SVfWKzx6LSzh9Hm3H8Nh7N/0f
	 zRCkkuG05Q3vGw5nog6UEbD1qv07/hU5WDgVIhmkb0z/ZcnedJJm6j84Id9FfDrKLsBbD
	 HhRC6XUHYTxC9SajjoubGW6wkoAAxDBYwX/9bGSb7y1G3ehP2Jd+KxPSPwgRXb62Gpg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ExLbMd89;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.181
Received: from mail-yw1-f181.google.com (mail-yw1-f181.google.com [209.85.128.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01BD6606A322
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 01:51:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01BD6606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ExLbMd89
Received: by mail-yw1-f181.google.com with SMTP id 00721157ae682-8b4e18369c8so2902087b3.2
        for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 17:51:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796349108; cv=none;
        d=google.com; s=arc-20260327;
        b=koqrdB/gIgtkyp/20DoCqaK5vBlOVQVOVdw5Q+paQah+HpwXzI17FJhZKTEzg5xnvC
         +ibf9y0Ip90jDCvxlJWww70oYVfFRosceMmHXi63vJIB3oD9yaNoMQnRlO4Wwq+lwBwf
         PnsNojx8qHfRhfFe3IwN/2zevx7GxVdO7iglewrsC0Of/i9iq3QfFE2jJ/BIUf2KudVd
         HNGwt2hBRZUTLIkLzBy0G7LrvVFk1IbCN16mREeWtBTMJlCOlAo9nDcoq46NK6LsZYur
         wCwravwAZ5YItMdZG65dGwYLLhBlb/8f9VZn1CqLqb7X9hHiELj+xHA7g1C66hfn/1Ev
         qpFg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=NyxPPSf04LpTye158Zt/j7U2oud/Gz0HEHRUYxBP8vk=;
        fh=gzQCU+MmiPQxnmIvV0QFBqgmXdxnQg+6O06ip+4Dl1M=;
        b=KtuIqBHEgczwpc4BFFQCHTw9GGtHsihC++GJOTXDmbozSHaCSv7AuaJXhIZ8O0oGUX
         hiHjpC5zu1mhypSEn4dEMci6Cq/j8sszoAeqiw4T7O1Q8YlcHUunhNbUNdRY+8igfmUv
         X3ffX9VmQclfNTFFHNpNWUvxlDCX1Acp0i9O1SSbEKQFmKAV2iEAmojFNJViTz2rAPgr
         i5tRuJu7yL7uxX3C3nbfWFCOA5r8j8r1kY1aPcHRlSGuSdBWJ1TGG/D+X+5rUI67rhR0
         oyJOREW0rcUF/i+xs2dp/5N362qKxCTeUOoHEi5VjGWEQbe+RESWKXArefAKd5oNErF7
         CnfA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796349108; x=1796953908; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=NyxPPSf04LpTye158Zt/j7U2oud/Gz0HEHRUYxBP8vk=;
        b=ExLbMd89EK9s97fCAq5ZG0u6ikrsfRAr1t6IYGwWpTmJ0pGJ6EEZ5V9ehgcm46nOUZ
         K3Xn3s1zLcI7Iv5mGNoFBDfGyBK2UUX7p5LWKUx8d2yAze7QbHAbnak7/6j0kZkey3+O
         jP9xoqoAB0GBBurRFXJoVoNu7yqzXIKcYqGPFs+3yMMdTkj9x4XGBqtn11IBQaGNvVYP
         OKpTdyvsnZgaM65nvA6z52Bpp6ewka0NzwWKbGI7wgzkLzvN7ZNm+g0VkLyA1KLGELGk
         6hynNDZxbzgB8LHUkR7AYB8CAw+1WzJikVHVGP3n8WQoX37bCJyppJC6bJFag9kQJ7+m
         +pDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796349108; x=1796953908;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NyxPPSf04LpTye158Zt/j7U2oud/Gz0HEHRUYxBP8vk=;
        b=CBnZ4nBP8EZo9OH7Do8jBAZyIUm2oomQoukgJPXQWgxMVeNpJnO7qv+vMgyxAU6Jz+
         Ip7D3HQIwgKy8eASxkz96v/KZzGRuxfDW/FlDTIHR8khxFLG+YLRLF3WvOsyyyLxgBle
         r3WDHvWLfS/BuJcSD+OL7mWheNRwnKodudEYsyyddZCBq5Bju5MKKlP+zLkbzqquJID/
         TVnPPnr65sjnKhjEXd/ERIiT+MTJN7c5Lvjoy0taOe0DGYys2KqqxA6/wILD2EPU8bvJ
         ohZmFqDvApVwLa37+RxlaB2Fm+Xzaq8WrqBvA2MyTIUrOeDoT7Bj7XurMikZzRS1j6Bb
         1hxQ==
X-Forwarded-Encrypted: i=1; AL+hErETR/3NamXbNVtYvuEj5gKQATVoqMhs7NMhuLXzdaCbTRRy9jObxuzXHBNyevQTFwL4nkNikJnDTqKx@vger.kernel.org
X-Gm-Message-State: APuU4Z80873MgSPJLzxteIzdSYoBDJwhCHVNzLn26NqGIZN35syL8u8I
	JCSPCN1W4v52nBfin3rmi4maAxyLFY8X+1HnfBRofn+mwC61lDdunYkEaRTva0K1Zl4Gnw8R5PV
	UZWUZsMU+bEmyZjq+F16GvEEn0Ef8hnA=
X-Gm-Gg: AZFdTZcv3H34z4aqwknpi0WwoAscLkHEfJugYZsIMzj9W7a+y4rtTZCNcS+0FO6d/pl
	fF1XcZw6G1CLM/k4aY4Z+A8/i+2o/whwN3aCKKReU/R5zKTIXISnu4/xe+sLlT+5yR2/EnSDyxL
	T3ZwYk3Ax6Bsh+5GPIye1VDlVLz5QzXBRqm4AGZ70dZSjFEHc7uxw4+BY0sCkcfBoqnB8V7NJ/c
	34n5dWkODArIETHDULR0lYgHDx4uszafBdeR6aF7YCzv/+2vDO4B8ksS17hp7Zyxlxp/4uMp/Ww
	3STanJYqnS140gN9Du93HJkE+IcglCbeG3PWZMnCqoHFr3C3XBWKhMtXAEwLLUZamjdJWn3bECI
	QtOW3AQjqN+2jsmGrmFIjCBWue2KiPbsR30F77yU=
X-Received: by 2002:a05:690c:297:b0:8b3:7f47:8ad4 with SMTP id
 00721157ae682-8b660d67be6mr2874607b3.41.1796349107981; Thu, 03 Dec 2026
 17:51:47 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261127025817.20090-1-prasanth.padarthi10@gmail.com>
 <20261127025817.20090-3-prasanth.padarthi10@gmail.com> <9c7e2c877422850b71221efc3c1316157e563a90.camel@codeconstruct.com.au>
In-Reply-To: <9c7e2c877422850b71221efc3c1316157e563a90.camel@codeconstruct.com.au>
From: Prasanth <prasanth.padarthi10@gmail.com>
Date: Fri, 4 Dec 2026 07:21:36 +0530
X-Gm-Features: Aa3M54r6-ZzoOz13WwL9yaq-ts5BzsywY1Yjx6Ozfp30cHYz6AY7uYc3YbzvWVs
Message-ID: <CAMFFDGgU2rVreDZp53e8Kviy247omqNJCLTRZrVv03nfCm7-SA@mail.gmail.com>
Subject: Re: [PATCH v4 2/2] nvmem: aspeed: Add read-only AST2600 OTP support
To: Andrew Jeffery <andrew@codeconstruct.com.au>
Cc: Srinivas Kandagatla <srini@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Joel Stanley <joel@jms.id.au>, 
	Ryan Chen <ryan_chen@aspeedtech.com>, Billy Tsai <billy_tsai@aspeedtech.com>, 
	Neal Liu <neal_liu@aspeedtech.com>, Tan Siewert <tan.siewert@9elements.com>, 
	=?UTF-8?Q?Uwe_Kleine=2DK=C3=B6nig?= <u.kleine-koenig@baylibre.com>, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-aspeed@lists.ozlabs.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Andrew,

Thanks for the detailed review. I=E2=80=99ll address these points in the ne=
xt revision.
- fix the continuation indentation and unwrap the short bounds check.
- use readl_poll_timeout() for idle polling. The 1 =C2=B5s delay will
remain only after issuing an OTP command, as required by ASPEED=E2=80=99s
clarification.
- reject odd addresses in the internal pair-read helper. Public reads
may still begin at an odd word by selecting the containing even pair.
- move offset and length validation into the helper that performs the
arithmetic and copying, while preserving zero-length success and
overflow-safe bounds checks.
- ensure the failure latch is checked before any further controller
operation. Probe already stops after the first initialization failure
and only performs relock cleanup.
- consider the mutex annotations and context-analysis support for
state protected by the mutex.
- inline the single-use initialization helper if that makes the flow cleare=
r.
- use devm_kzalloc_obj() if there is no compatibility concern with the
supported kernel baseline.

The probe-time NVMEM keepout covers the fixed CONF0 range. Neal
confirmed that SEC54 can increase until an ARM reset, including while
Linux is running, and recommended checking it on each read.
https://lore.kernel.org/linux-aspeed/KL1PR0601MB3986A356BD06F98D0FF9AD5E807=
92@KL1PR0601MB3986.apcprd06.prod.outlook.com/
If SEC54 grows after probe and a request falls within the newly
protected range, would you prefer the driver to return -EACCES before
issuing the read, or rely on the controller=E2=80=99s response?

For the SEC00 readback, I am not aware of an AST2600-specific erratum.
It was added as a precaution the relock write has completed before
releasing the mutex to another caller. I=E2=80=99ll either document that
ordering requirement clearly or remove the readback if the controller
does not require a completion read.

Regards,
Prasanth



On Fri, Dec 4, 2026 at 6:30=E2=80=AFAM Andrew Jeffery
<andrew@codeconstruct.com.au> wrote:
>
> On Fri, 2026-11-27 at 08:28 +0530, Prasanth Kumar Padarthi wrote:
> > AST2600's secure boot controller provides an 8-KiB OTP data region thro=
ugh
> > paired-word commands rather than memory-mapped storage. Expose permitte=
d
> > words through NVMEM for privileged userspace bring-up diagnostics, whic=
h
> > compare raw OTP offsets with reference reads; no named cells are requir=
ed
> > by this consumer.
> >
> > Earlier firmware may leave the OTP macro in programming mode, so Linux
> > must establish read mode before using it. Programming protection does n=
ot
> > prevent reads, but the configured secure prefix and SEC54 restrict the
> > readable region. SEC54 can increase until ARM reset, so a probe-time
> > snapshot alone cannot describe every later read restriction.
> >
> > SEC00 relocking does not cancel a running command. Since there is no
> > documented safe retry after a timeout, stop issuing commands rather tha=
n
> > risk overlapping an outstanding operation. Normal reads take less than
> > 1 us; the 100-ms bound is deliberately generous, not a specified maximu=
m.
> >
> > The read sequence is adapted from ASPEED's downstream driver.
> >
> > Link: https://github.com/AspeedTech-BMC/linux/blob/769f62b7baa84d699872=
3b0ea60280e380183553/drivers/soc/aspeed/ast2600-otp.c
> > Link: https://lore.kernel.org/linux-aspeed/KL1PR0601MB3986A356BD06F98D0=
FF9AD5E80792@KL1PR0601MB3986.apcprd06.prod.outlook.com/
> >
> > Co-developed-by: Neal Liu <neal_liu@aspeedtech.com>
> > Signed-off-by: Neal Liu <neal_liu@aspeedtech.com>
> > Signed-off-by: Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
> > ---
> > Changes since v3:
> > - Drop linux/mod_devicetable.h as requested by Uwe; platform_device.h
> >   already provides the required declaration.
> >
> > v4 validation:
> > - ARM driver-object compilation with W=3D1 passed.
> > - Strict patch checkpatch: zero errors, zero checks, one new-file/
> >   MAINTAINERS warning. The existing ASPEED matcher covers the driver.
> >
> > Earlier v3 validation, before this include-only change:
> > Tested on ASRock Rack B650D4U (AST2600 A3), Linux 7.4-rc1:
> > - ARM zImage build with W=3D1 completed.
> > - Repeated 12-byte reads and cross-pair/final-pair comparisons passed.
> > - Four concurrent readers completed 40 matching reads.
> > - Bytes 8172..8183 matched the saved ASPEED-derived reference fingerpri=
nt.
> > The kernel was RAM-booted with the working OpenBMC DTB and initramfs.
> >
> > Host-model checks passed 4096 protection combinations, 200 copying case=
s
> > and 24 timeout cases, including unlock-failure cleanup. Strict source
> > checkpatch passed. The existing ASPEED MAINTAINERS matcher covers the f=
ile.
> >
> >  drivers/nvmem/Kconfig            |  13 ++
> >  drivers/nvmem/Makefile           |   1 +
> >  drivers/nvmem/nvmem-aspeed-otp.c | 298 +++++++++++++++++++++++++++++++
> >  3 files changed, 312 insertions(+)
> >  create mode 100644 drivers/nvmem/nvmem-aspeed-otp.c
> >
> > diff --git a/drivers/nvmem/Kconfig b/drivers/nvmem/Kconfig
> > index d2f5bb2..65f6a88 100644
> > --- a/drivers/nvmem/Kconfig
> > +++ b/drivers/nvmem/Kconfig
> > @@ -164,6 +164,19 @@ config NVMEM_APPLE_SPMI
> >         This driver can also be built as a module. If so, the module
> >         will be called apple-nvmem-spmi.
> >
> > +config NVMEM_ASPEED_OTP
> > +     tristate "ASPEED OTP support"
> > +     depends on ARCH_ASPEED || COMPILE_TEST
> > +     depends on HAS_IOMEM
> > +     help
> > +       Say Y here to enable read-only access to the OTP data region
> > +       on ASPEED AST2600 BMCs through the NVMEM interface.
> > +
> > +       This driver can also be built as a module. If so, the module
> > +       will be called nvmem-aspeed-otp.
> > +
> > +       If unsure, say N.
> > +
> >  config NVMEM_BCM_OCOTP
> >       tristate "Broadcom On-Chip OTP Controller support"
> >       depends on ARCH_BCM_IPROC || COMPILE_TEST
> > diff --git a/drivers/nvmem/Makefile b/drivers/nvmem/Makefile
> > index 5e70bad..ca62940 100644
> > --- a/drivers/nvmem/Makefile
> > +++ b/drivers/nvmem/Makefile
> > @@ -23,6 +23,7 @@ obj-$(CONFIG_NVMEM_APPLE_EFUSES)    +=3D nvmem-apple-=
efuses.o
> >  nvmem-apple-efuses-y                         :=3D apple-efuses.o
> >  obj-$(CONFIG_NVMEM_APPLE_SPMI)               +=3D apple_nvmem_spmi.o
> >  apple_nvmem_spmi-y                   :=3D apple-spmi-nvmem.o
> > +obj-$(CONFIG_NVMEM_ASPEED_OTP)       +=3D nvmem-aspeed-otp.o
>
> In my editor it looks like this needs another tab indent to align the
> assignment.
>
> >  obj-$(CONFIG_NVMEM_BCM_OCOTP)                +=3D nvmem-bcm-ocotp.o
> >  nvmem-bcm-ocotp-y                    :=3D bcm-ocotp.o
> >  obj-$(CONFIG_NVMEM_BRCM_NVRAM)               +=3D nvmem_brcm_nvram.o
> > diff --git a/drivers/nvmem/nvmem-aspeed-otp.c b/drivers/nvmem/nvmem-asp=
eed-otp.c
> > new file mode 100644
> > index 0000000..cbe05fc
> > --- /dev/null
> > +++ b/drivers/nvmem/nvmem-aspeed-otp.c
> > @@ -0,0 +1,298 @@
> > +// SPDX-License-Identifier: GPL-2.0
> > +/*
> > + * Copyright (C) ASPEED Technology Inc.
> > + *
> > + * ASPEED AST2600 OTP Controller driver
> > + */
> > +
> > +#include <linux/bitfield.h>
> > +#include <linux/cleanup.h>
> > +#include <linux/io.h>
> > +#include <linux/iopoll.h>
> > +#include <linux/module.h>
> > +#include <linux/mutex.h>
> > +#include <linux/nvmem-provider.h>
> > +#include <linux/platform_device.h>
> > +#include <linux/unaligned.h>
> > +
> > +#define AST2600_OTP_PROTECT_KEY              0x00
> > +#define  AST2600_OTP_UNLOCK_KEY              0x349fe38a
> > +#define AST2600_OTP_CMD                      0x04
> > +#define  AST2600_OTP_CMD_READ                0x23b1e361
> > +#define  AST2600_OTP_CMD_WRITE_MODE  0x23b1e362
> > +#define AST2600_OTP_ADDR                     0x10
> > +#define AST2600_OTP_STATUS           0x14
> > +#define  AST2600_OTP_STATUS_DONE             GENMASK(2, 1)
> > +#define AST2600_OTP_COMPARE_1                0x20
> > +#define AST2600_OTP_COMPARE_2                0x24
> > +#define AST2600_OTP_EXTRA_READ_PROTECT       0x54
> > +#define  AST2600_OTP_EXTRA_READ_RANGE        GENMASK(5, 0)
> > +
> > +/* OTP macro addresses selected through AST2600_OTP_ADDR, not MMIO off=
sets. */
> > +#define AST2600_OTP_CONF0_ADDR               0x800
> > +#define  AST2600_OTP_CONF0_SEC_SIZE  GENMASK(21, 16)
> > +#define AST2600_OTP_MR                       0x1000
> > +#define AST2600_OTP_MRA                      0x3000
> > +#define AST2600_OTP_MRB                      0x5000
> > +
> > +/* Normal reads take less than 1 us; allow a generous bounded wait. */
> > +#define AST2600_OTP_TIMEOUT_US               100000
> > +#define AST2600_OTP_DATA_WORDS               0x800
> > +#define AST2600_OTP_SIZE                     (AST2600_OTP_DATA_WORDS *=
 sizeof(u32))
> > +#define AST2600_OTP_SEC_SIZE_UNIT            (32 * sizeof(u32))
> > +
> > +struct aspeed_otp {
> > +     struct device *dev;
> > +     void __iomem *base;
> > +     /* Serialize the complete unlock, read and relock sequence. */
> > +     struct mutex lock;
> > +     struct nvmem_keepout secure_keepout;
> > +     bool failed;
> > +};
> > +
> > +static int aspeed_otp_unlock(struct aspeed_otp *priv)
> > +{
> > +     writel(AST2600_OTP_UNLOCK_KEY, priv->base + AST2600_OTP_PROTECT_K=
EY);
> > +     if (readl(priv->base + AST2600_OTP_PROTECT_KEY) !=3D 1)
> > +             return -EIO;
> > +
> > +     return 0;
> > +}
> > +
> > +static void aspeed_otp_lock(struct aspeed_otp *priv)
> > +{
> > +     writel(0, priv->base + AST2600_OTP_PROTECT_KEY);
> > +}
> > +
> > +static int aspeed_otp_wait_complete(struct aspeed_otp *priv)
> > +{
> > +     u32 status;
> > +     int ret;
> > +
> > +     /* Wait at least 1 us before the first sample of both idle flags.=
 */
> > +     ret =3D read_poll_timeout(readl, status,
>
> Perhaps readl_poll_timeout()?
>
> > +                             (status & AST2600_OTP_STATUS_DONE) =3D=3D
> > +                             AST2600_OTP_STATUS_DONE,
> > +                             1, AST2600_OTP_TIMEOUT_US, true,
>
> aspeed_otp_wait_complete() is used in two contexts, the common case is
> after issuing an OTP command at which point we do want to wait a short
> period, but the other case (e.g. in aspeed_otp_read_data() and
> aspeed_otp_init_read_mode()) it seems to guard against commands issued
> outside the scope of the driver. I'm not sure we want to wait a short
> period in those circumstances.
>
> That said, the delay isn't significant...
>
> > +                             priv->base + AST2600_OTP_STATUS);
> > +     if (ret) {
> > +             /* Relocking SEC00 does not abort an outstanding command.=
 */
> > +             priv->failed =3D true;
> > +             dev_err(priv->dev,
> > +                     "OTP completion timed out (status=3D%#x); further=
 reads blocked\n",
> > +                     status);
> > +     }
> > +
> > +     return ret;
> > +}
> > +
> > +static int aspeed_otp_init_read_mode(struct aspeed_otp *priv)
> > +{
> > +     static const u32 mode_addresses[] =3D {
> > +             AST2600_OTP_MRA, AST2600_OTP_MRB, AST2600_OTP_MR,
> > +     };
> > +     int i, ret;
> > +
> > +     ret =3D aspeed_otp_wait_complete(priv);
> > +     if (ret)
> > +             return ret;
> > +
> > +     /* Earlier firmware may leave the macro in program mode; restore =
read mode. */
> > +     for (i =3D 0; i < ARRAY_SIZE(mode_addresses); i++) {
> > +             writel(mode_addresses[i], priv->base + AST2600_OTP_ADDR);
> > +             writel(0, priv->base + AST2600_OTP_COMPARE_1);
> > +             writel(AST2600_OTP_CMD_WRITE_MODE, priv->base + AST2600_O=
TP_CMD);
> > +             ret =3D aspeed_otp_wait_complete(priv);
> > +             if (ret)
> > +                     return ret;
> > +     }
> > +
> > +     return 0;
> > +}
> > +
> > +static int aspeed_otp_read_pair(struct aspeed_otp *priv,
> > +                             unsigned int aligned_word, u32 data[2])
> > +{
> > +     int ret;
> > +
> > +     /* The hardware reads two words starting at an even word index. *=
/
>
> Perhaps we should enforce this and error out if the address is
> unaligned?
>
>    if (aligned_word & 1)
>       return -EINVAL;
>
> > +     writel(aligned_word, priv->base + AST2600_OTP_ADDR);
> > +     writel(AST2600_OTP_CMD_READ, priv->base + AST2600_OTP_CMD);
> > +
> > +     ret =3D aspeed_otp_wait_complete(priv);
> > +     if (ret)
> > +             return ret;
> > +
> > +     data[0] =3D readl(priv->base + AST2600_OTP_COMPARE_1);
> > +     data[1] =3D readl(priv->base + AST2600_OTP_COMPARE_2);
> > +
> > +     return 0;
> > +}
> > +
> > +static int aspeed_otp_init_unlocked(struct aspeed_otp *priv)
> > +{
> > +     u32 data[2];
> > +     int ret;
> > +
> > +     ret =3D aspeed_otp_init_read_mode(priv);
> > +     if (ret)
> > +             return ret;
> > +
> > +     ret =3D aspeed_otp_read_pair(priv, AST2600_OTP_CONF0_ADDR, data);
> > +     if (ret)
> > +             return ret;
> > +
> > +     priv->secure_keepout.end =3D
> > +             FIELD_GET(AST2600_OTP_CONF0_SEC_SIZE, data[0]) *
> > +             AST2600_OTP_SEC_SIZE_UNIT;
> > +
> > +     return 0;
> > +}
> > +
> > +static int aspeed_otp_init(struct aspeed_otp *priv)
> > +{
> > +     int ret;
> > +
> > +     /* The provider is not registered yet; there are no concurrent re=
aders. */
>
> Given this, the mutex will be uncontended and there will be negligible
> impact on taking it :) You could then remove the comment, and annotate
> the relevant fields with __guarded_by(), and enable context analysis
> for the driver.
>
> > +     ret =3D aspeed_otp_unlock(priv);
> > +     if (!ret)
> > +             ret =3D aspeed_otp_init_unlocked(priv);
>
> This is the only call-site for aspeed_otp_init_unlocked() - I'm not
> convinced there's much benefit to breaking it out, but, not necessary
> to change it either.
>
> > +     aspeed_otp_lock(priv);
> > +
> > +     return ret;
> > +}
> > +
> > +static int aspeed_otp_read_data(struct aspeed_otp *priv, unsigned int =
offset,
> > +                             void *val, size_t bytes)
> > +{
> > +     unsigned int word_index =3D offset / sizeof(u32);
> > +     u8 *buf =3D val;
> > +     u32 data[2];
> > +     int i, ret;
> > +
> > +     ret =3D aspeed_otp_wait_complete(priv);
> > +     if (ret)
> > +             return ret;
> > +
> > +     while (bytes) {
> > +             ret =3D aspeed_otp_read_pair(priv, word_index & ~1U, data=
);
> > +             if (ret)
> > +                     return ret;
> > +
> > +             for (i =3D word_index & 1; i < ARRAY_SIZE(data) && bytes;=
 i++) {
> > +                     put_unaligned_le32(data[i], buf);
> > +                     buf +=3D sizeof(u32);
> > +                     bytes -=3D sizeof(u32);
>
> I would much prefer the validation of the value of bytes occur in this
> function rather than aspeed_otp_read(). Currently it requires we look
> across both implementation to ensure correctness.
>
> The same can be said for the alignment test of offset.
>
> The only downside of that is doing the tests under the mutex, but I
> don't see this a large penalty given the task of the driver, especially
> when we need valid arithmetic here to ensure memory safety.
>
> > +                     word_index++;
> > +             }
> > +     }
> > +
> > +     return 0;
> > +}
> > +
> > +static int aspeed_otp_read(void *context, unsigned int offset,
> > +                        void *val, size_t bytes)
> > +{
> > +     struct aspeed_otp *priv =3D context;
> > +     unsigned int secure_size;
> > +     u32 extra_read;
> > +     int ret;
> > +
> > +     if (!bytes)
> > +             return 0;
> > +
> > +     if (offset % sizeof(u32) || bytes % sizeof(u32))
> > +             return -EINVAL;
> > +
> > +     if (offset >=3D AST2600_OTP_SIZE ||
> > +         bytes > AST2600_OTP_SIZE - offset)
>
> I don't think it's necessary to wrap this.
>
> > +             return -EINVAL;
> > +
> > +     guard(mutex)(&priv->lock);
> > +
> > +     if (priv->failed)
> > +             return -EIO;
>
> Would we not want to test this prior to any operation?
> aspeed_otp_init_unlocked() performs multiple operations, and if we're
> admitting the possibility of failure, then subsequent operations
> shouldn't be tried.
>
> > +
> > +     /* SEC54[5:0] can only grow until the ARM cores reset. */
> > +     extra_read =3D readl(priv->base + AST2600_OTP_EXTRA_READ_PROTECT)=
;
> > +     secure_size =3D FIELD_GET(AST2600_OTP_EXTRA_READ_RANGE, extra_rea=
d) *
> > +                   AST2600_OTP_SEC_SIZE_UNIT;
> > +     secure_size =3D max(priv->secure_keepout.end, secure_size);
> > +     if (offset < secure_size)
> > +             return -EACCES;
>
> This looks unnecessary? Nothing in the driver writes the read protect
> value, and the nvmem core handles keepout ranges itself:
>
> https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/tree/d=
rivers/nvmem/core.c?h=3Dv7.3#n90
>
> Essentially, we should never hit this early-exit, and the calculations
> leading up to it are redundant.
>
> I don't think we should try to account for changes via e.g. /dev/mem...
>
> Even if we did hit it ... the OTP shouldn't return valid data for the
> read, right? That's the point? Can we not just issue the read and
> report whatever the OTP reports? Is -EACCESS necessary?
>
> > +
> > +     ret =3D aspeed_otp_unlock(priv);
> > +     if (!ret)
> > +             ret =3D aspeed_otp_read_data(priv, offset, val, bytes);
> > +     aspeed_otp_lock(priv);
> > +     /* Complete the lock write before handing the mutex to another re=
ader. */
> > +     readl(priv->base + AST2600_OTP_PROTECT_KEY);
>
> Okay, but the level of caution there has me curious. Is this addressing
> an errata? The unlock write shouldn't overtake the lock write should
> it?
>
> > +
> > +     return ret;
> > +}
> > +
> > +static int aspeed_otp_probe(struct platform_device *pdev)
> > +{
> > +     struct nvmem_config config =3D {
> > +             .name =3D "aspeed-otp",
> > +             .id =3D NVMEM_DEVID_AUTO,
> > +             .owner =3D THIS_MODULE,
> > +             .type =3D NVMEM_TYPE_OTP,
> > +             .read_only =3D true,
> > +             .root_only =3D true,
> > +             .word_size =3D sizeof(u32),
> > +             .stride =3D sizeof(u32),
> > +             .size =3D AST2600_OTP_SIZE,
> > +             .reg_read =3D aspeed_otp_read,
> > +     };
> > +     struct aspeed_otp *priv;
> > +     struct device *dev =3D &pdev->dev;
> > +     int ret;
> > +
> > +     priv =3D devm_kzalloc(dev, sizeof(*priv), GFP_KERNEL);
>
> devm_kzalloc_obj() ?
>
> > +     if (!priv)
> > +             return -ENOMEM;
> > +
> > +     priv->dev =3D dev;
> > +     priv->base =3D devm_platform_ioremap_resource(pdev, 0);
> > +     if (IS_ERR(priv->base))
> > +             return PTR_ERR(priv->base);
> > +
> > +     ret =3D devm_mutex_init(dev, &priv->lock);
> > +     if (ret)
> > +             return ret;
> > +
> > +     ret =3D aspeed_otp_init(priv);
> > +     if (ret)
> > +             return dev_err_probe(dev, ret,
> > +                                  "Failed to initialize OTP read mode =
and secure prefix\n");
> > +
> > +     config.dev =3D dev;
> > +     config.priv =3D priv;
> > +     if (priv->secure_keepout.end) {
> > +             config.keepout =3D &priv->secure_keepout;
> > +             config.nkeepout =3D 1;
> > +     }
> > +
> > +     return PTR_ERR_OR_ZERO(devm_nvmem_register(dev, &config));
> > +}
> > +
> > +static const struct of_device_id aspeed_otp_of_match[] =3D {
> > +     { .compatible =3D "aspeed,ast2600-sbc" },
> > +     { }
> > +};
> > +MODULE_DEVICE_TABLE(of, aspeed_otp_of_match);
> > +
> > +static struct platform_driver aspeed_otp_driver =3D {
> > +     .probe =3D aspeed_otp_probe,
> > +     .driver =3D {
> > +             .name =3D "aspeed-otp",
> > +             .of_match_table =3D aspeed_otp_of_match,
> > +     },
> > +};
> > +module_platform_driver(aspeed_otp_driver);
> > +
> > +MODULE_AUTHOR("Neal Liu <neal_liu@aspeedtech.com>");
> > +MODULE_AUTHOR("Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>=
");
> > +MODULE_DESCRIPTION("ASPEED AST2600 read-only OTP NVMEM driver");
> > +MODULE_LICENSE("GPL");
