Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798119582;
	b=fwp+qxokZBeXfbHaBostT8rQ3lsmY7EcDKaN8gjYhRZZ0oMtESPaYVCuLkOC3imN/7Ab
	 ZAmxWMm7gDm1wmi+7DMiRSO2YKokD4Mr7C7WYFTOff5pJLJbnPS3pwVdSmCzDbM6wh9Dx
	 6A9YV2DLpsXk1IBr21tbmpt4bcX5+csdT70JY86Pvn9ixOq6+MJ2Ipc14OiBctJT5D0XL
	 QEvCPvL0QtMC8Pxei7cCy98r4sB9DcinChv9snWncD6C7Ch8OtOjsqoGTd312KS153Bf3
	 AHG4hZzq3ebh4TmyrFhjlDnARy24nPiClYPYa60/wz/UVCUiRcL/S/XkGv8OdGMSWdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798119582;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=zYoGilN9BQsddpp57Sszr61N/uBZCtMPUAh5K8oUIHs=;
	b=30DUW+M264gzlEWjPHxnn6vmShUdLxsDHBCZwmALAeVslIjCMRY5XV+mBISNbG9Ybha8
	 4T1VkeqBIhDEr+wKbV45dNrJ7YiAqJWXkcTqxudyqX1ijwOqC05Dvqc1IyuyJKzc80jxj
	 F+qWKgFpfNaWAypJQmuj+3j7A4sGoKDL7BX7dbKSm1DWfIi6xGrTguWQBhem+QMDMBHIy
	 BNjnh2yZkKOgi5wczlNq8r1qqaraRla45m2/y45z5qJ1skdL6p8BsJ7SkydFr0Z73ZKbN
	 O/PuyQlQX7jLiVOixW1ckdhfWh11OMH4z3kMOSoi8AdkGgo0WQBJIcFxSK0ZKO4x6XA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hsb0+7MH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D741606A324
	for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 13:39:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hsb0+7MH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 478991F00AEB
	for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 13:39:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798119582;
	bh=zYoGilN9BQsddpp57Sszr61N/uBZCtMPUAh5K8oUIHs=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=hsb0+7MHfjb3namtUpUZwETVL28xzhUefX4Og+bQ301RZTlvUimVPuxmjPypsqzNW
	 5HkpsRJtQEUV2la6vhVznVMsIWI6a5b4Mt3eYDQ4yDNDjMfymLDqisFQd7WNTXEIyc
	 H6bY/bXRrXmF5YR5Skc0qZYxhZ/z8bPINYLqCt30VeEupMr5n2Q1DgH8mv429eH/V1
	 R3dYDHYWVDSnXzDZj/P5sfEJwxnVA+bEiku1fGxdNCuVQdha0N51oH9GvmXNFV5ua9
	 yGUe+KEg4XWzr1HbrKv76427UTtYtiJF4sdLzOz+wapMzCkhEEP+bdLNfOHbnd1SkV
	 +PlA/pyiDt9Qw==
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c5690bc00e9so474952766b.3
        for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 05:39:42 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEDaW7PJAVDzCEpS8KDucCuM8KbKHToyafj87j8RSJQya36mY45pDoAPSfrqCVmQZjs8VIlVDEd3rWb@vger.kernel.org
X-Gm-Message-State: AB4q+uFIcYK4OfJw+ylcy1zGu7/zDh27INyeXplqqvgM7H9M13OnOaEv
	ELeDvI/OUM0nfW5+ENwiux7/9Azq6/GvV70AMkh/dIF8nfAga4wF08+w8usga1r+iE3vlVLDxKL
	CdEPBXGGLJULlXQYdNB7AayRyVZeDHw==
X-Received: by 2002:a17:907:a0c9:b0:c56:c2ac:cd22 with SMTP id
 a640c23a62f3a-c59ea7f915cmr609509466b.26.1798119580757; Thu, 24 Dec 2026
 05:39:40 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210182619.377618-1-pmazzini@gmail.com>
In-Reply-To: <20261210182619.377618-1-pmazzini@gmail.com>
From: Rob Herring <robh@kernel.org>
Date: Thu, 24 Dec 2026 07:39:29 -0600
X-Gmail-Original-Message-ID: <CAL_Jsq+ZMV6XK6auQ=PjOm+RCycWPqm-_MSiWB7kEz_7S_gMsQ@mail.gmail.com>
X-Gm-Features: Aa3M54oyx2v4YYleaat6aIA4WxEeG1QfXohs13i_w5RMytESSHA77mNohm-Gjv8
Message-ID: <CAL_Jsq+ZMV6XK6auQ=PjOm+RCycWPqm-_MSiWB7kEz_7S_gMsQ@mail.gmail.com>
Subject: Re: [PATCH RESEND v5 0/3] pinctrl: sunxi: number the IRQ banks from
 the first one that has IRQs
To: Pablo Mazzini <pmazzini@gmail.com>
Cc: Linus Walleij <linusw@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>, 
	Jernej Skrabec <jernej.skrabec@gmail.com>, Samuel Holland <samuel@sholland.org>, 
	Andre Przywara <andre.przywara@arm.com>, "Alastair D'Silva" <alastair@d-silva.org>, 
	Norman Herms <dockseed@proton.me>, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-gpio@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-sunxi@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 12:26=E2=80=AFPM Pablo Mazzini <pmazzini@gmail.com>=
 wrote:
>
> The DT pinctrl helper numbers the first IRQ bank 1 on SoCs without
> PortA. The A523 got a DT interrupt for its unimplemented PA bank to work
> around that, the A733 would need the same, and on both PK is written
> past the end of irq_array.
>
> Number the IRQ banks from the first one that has IRQs, map them to the
> hardware with irq_bank_map on the A523 and A733, and drop the PA
> interrupt from the binding and the A523 DT. The B288 (IRQ banks on PB,
> PD, PF and PG) then needs no made-up interrupt.
>
> v5 RESEND:
> - rebased on the pinctrl fixes branch (Andre), so 1/3 and 2/3 no longer
>   carry the V861 context
> - add Chen-Yu's ack on 3/3
>
> v5:
> - rebased on the pinctrl for-next branch (Andre), keeping the V861
>   irq_reg_base in 1/3 and its minItems: 1 in 2/3
> - 1/3: add Fixes tags and Andre's tags
>
> v4:
> - rebased on the pinctrl fixes branch, where the A733 no longer sets
>   irq_read_needs_mux
> - 1/3: only start counting the IRQ banks at -1, comment the A523 and
>   A733 maps, and explain both in the commit message (Andre)
> - 2/3, 3/3: add Fixes tags, reword 3/3 (Andre)
> - add the review and test tags
>
> v3 RESEND:
> - rebased on v7.4-rc1, no changes
> - add Rob's ack on 2/3
>
> v3:
> - apply irq_bank_map to the A733 register layout too (Sashiko)
>
> v2:
> - give the A523 and A733 an irq_bank_map, and drop the PA interrupt
>   from the binding and the A523 DT
>
> Pablo Mazzini (3):
>   pinctrl: sunxi: dt: number the IRQ banks from the first one that has
>     IRQs
>   dt-bindings: pinctrl: sun55i-a523: one interrupt per implemented bank
>   arm64: dts: allwinner: a523: drop the PA GPIO interrupt
>
>  .../bindings/pinctrl/allwinner,sun55i-a523-pinctrl.yaml   | 8 ++++----
>  arch/arm64/boot/dts/allwinner/sun55i-a523.dtsi            | 3 +--
>  drivers/pinctrl/sunxi/pinctrl-sun55i-a523.c               | 6 +++++-
>  drivers/pinctrl/sunxi/pinctrl-sun60i-a733.c               | 6 +++++-
>  drivers/pinctrl/sunxi/pinctrl-sunxi-dt.c                  | 4 ++--
>  drivers/pinctrl/sunxi/pinctrl-sunxi.h                     | 7 ++++---
>  6 files changed, 21 insertions(+), 13 deletions(-)

There's warnings in linux-next related to this or something else that went =
in:

      4 (allwinner,sun55i-a523-pinctrl): interrupts:
[[0,69,4],[0,71,4],[0,73,4],[0,75,4],[0,77,4],[0,79,4],[0,81,4],[0,83,4],[0=
,85,4],[0,140,4]]
has less than 11 items
      3 (allwinner,sun60i-a733-pinctrl): interrupts:
[[0,69,4,0],[0,71,4,0],[0,73,4,0],[0,75,4,0],[0,77,4,0],[0,79,4,0],[0,81,4,=
0],[0,83,4,0],[0,85,4,0],[0,87,4,0]]
has less than 11 items

Please investigate and fix.

Rob
