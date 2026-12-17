Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797510781;
	b=r+Ow/Vo3Sgkb5kUjVocB8+nhDp4jEvtMzDLBkIIGfpVdLUIBQVfYRSTR+JKq1kefNmPU
	 g/JjeoNd+6SY/fAAJ2KFQ7dEOyQq2Ghc9Ou+5tI8wvHgnBs5SaoiR6mjwpOtjxnTwI29j
	 ZDRiMwRWTLkpyxHMjVkud+nceGYjaVHw83wAsMxH7/09dDlXHovjGLtS3eqEIKNCA106y
	 tqQIJ2LtGSgAg40Pd/4WPdyT3ht/7f02GnBZ2jdwChnUfaUk+GhJX6ankVSmWTunKwEhg
	 /xSRnV+FOX7VIu2C7Nj46epiKxcgvnk9QEKjNJDemaQZg9qqIvisypz5Gf4L/CVpm/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797510781;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=4weA8jKVp32KSCs+R7kTIRULXT6VLdAywhi2JtubKzw=;
	b=3VmO6DYsnHJuVGQK1x34apfFEBnMENYb7nePgiHCyqrEztoO7wM6Sdxmv13RBBjXZcSG
	 BV6pDsjPqAAxTuLEDPd9PLIx40YZANZaAbG9L41brCVAF6rDegrWY2dmLx8WBK5SlIAua
	 /zZA4fBG6M8AI0rOS1Iwcfq1SD8yQaFFIFTJ9GR9iJ92wb3HWr9Hrxh3pXDGz8nuTjV5U
	 kjbOpwPytbIWzgH7lymItB3wUuPpGIBqJxfibYtGpQUN29hOiGtY60zRJ+bmtDie6NSd6
	 HVuwFi4IY4iWtt1gB/3yjPd0yxcitMj557SAJtymyQu1m1SqbNe1UWuSZrSZXKFW/hw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O5NadCYg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CF47606A31D
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 12:33:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O5NadCYg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 141311F01567
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 12:33:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797510781;
	bh=4weA8jKVp32KSCs+R7kTIRULXT6VLdAywhi2JtubKzw=;
	h=References:In-Reply-To:Reply-To:From:Date:Subject:To:Cc;
	b=O5NadCYgUDSjQFqbiUZndaZp/p5MkTKgKhUoS9JXoVcCS9vm0w1J8nzY1W0h88n/J
	 paPV+obkxv8Tb78LJkxUPfGCzsvtfdA6O1/ikZoV5xRqLoKx1djsW2UyeQqXgC0TE9
	 1TvesIdiJvnCe7g1cCf/pV4YNY4kiAWmc5EecC9WQ5F/omgigeWdm9fmbEAXdHOLgH
	 2Y49Y6RevKvP2jTLk9XF0JmHqqMXKP5CunjJVFKLGvZdMnDfrD9Zd63Mhxj1dG7L54
	 +mEEBefun4R6xBXcWzb5ldPaQo9TCg+FIlHO+0eDk2DLqYGrjxIMHJqh0MGNNmnMrm
	 6YT3uzMeeyXQw==
Received: by mail-lj1-f174.google.com with SMTP id 38308e7fff4ca-3ae7d1ce1bfso6708361fa.1
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 04:33:00 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGMvbVra4CYJbjPBfZJODbwogJI14rHPCY6yOpJihH60+lYyWjzIi0w9jiyO8M8f9PgWZqzSlXBpMWb@vger.kernel.org
X-Gm-Message-State: AB4q+uF3YB25DwyodkoEz6UezscDUr4kModOO4s9vStgg8+lFR4PVNQf
	dY5Zb7UvS08OIhpkhJ5gMf9J8Oa7OWsLainSLf1FPOSgiqotk28CtkWO3HVxMV5waIi5JFWH4fW
	Ux3YagDg0G9iV6Cjh+bZ+6DlcKUFCoCs=
X-Received: by 2002:a05:651c:1613:b0:3ad:de02:e9a6 with SMTP id
 38308e7fff4ca-3bba5b02571mr4425921fa.16.1797510779529; Thu, 17 Dec 2026
 04:32:59 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215-rock5x-remove-uart-from-console-v1-1-944c7d6df7e9@pengutronix.de>
 <CAGb2v6773pQeU1kYPxrU5kybhTTrM3CerBxsfJHz4uaUDo=-=w@mail.gmail.com>
 <oYWO2mrqSriK2pQE3wW81Q@sntech.de> <87a4m5tzwy.fsf@pengutronix.de>
 <CAGb2v66+T8uqk4x_JX9v_cV7Q0zcz3FFpEy4-ezwB80Tc1QSGQ@mail.gmail.com> <877bh8t9qe.fsf@pengutronix.de>
In-Reply-To: <877bh8t9qe.fsf@pengutronix.de>
Reply-To: wens@kernel.org
From: Chen-Yu Tsai <wens@kernel.org>
Date: Thu, 17 Dec 2026 20:32:44 +0800
X-Gmail-Original-Message-ID: <CAGb2v64D0pmteRMzrZwYkHHHA-5+fY1kSDU__tT=DFTbMzFP4g@mail.gmail.com>
X-Gm-Features: Aa3M54peuw3gO8XWqbUsblUZ0Aq77Ir43ctq6LfP3tx-2MH-Pr7Pt8q4YlueeYY
Message-ID: <CAGb2v64D0pmteRMzrZwYkHHHA-5+fY1kSDU__tT=DFTbMzFP4g@mail.gmail.com>
Subject: Re: [PATCH RFC] arm64: dts: rockchip: Disable UART2 DMA on ROCK 5B/5B+/5T
To: Freimut Diener <f.diener@pengutronix.de>
Cc: =?UTF-8?Q?Heiko_St=C3=BCbner?= <heiko@sntech.de>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
	Pengutronix Kernel Team <kernel@pengutronix.de>, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, 
	linux-kernel@vger.kernel.org, Vinod Koul <vkoul@kernel.org>, 
	Frank Li <Frank.Li@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 17, 2026 at 7:41=E2=80=AFPM Freimut Diener <f.diener@pengutroni=
x.de> wrote:
>
> On Mi, Dez 16, 2026 at 04:19:10 +0800, Chen-Yu Tsai wrote:
> > On Wed, Dec 16, 2026 at 4:04=E2=80=AFPM Freimut Diener <f.diener@pengut=
ronix.de> wrote:
> >>
> >> Would it make sense to demote the console message to info level while
> >> retaining the warning for DMA channel acquisition failures?
> >>
> >> [...]
> >
> > I would go further and also demote the DMA channel failure message to
> > info level. There are platforms with dw-abp-uart that should have DMA
> > but don't have it wired up due to reasons (*cough* RK3399). It doesn't
> > impact actual usage so it shouldn't alarm the user.
>
> Regarding the second warning, if the RK3399 example refers to the
> PL330 limitations discussed in 2021 [1], I wonder whether a change
> along the lines of my 8250_dw patch could address this case as well.

It is, but I think ordering is the issue. If the UARTs came up and
hogged all the DMA channels, then the sound driver wouldn't probe.

> With a firmware-independent way to check for named DMA mappings via
> a DMAengine API extension, as discussed with Andy [2], we could avoid
> the warning on systems without DMA mappings while retaining it for
> failures to acquire described channels.

(CC-ing DMA engine folks)

Seems like a good idea to me. For many peripherals DMA helps lower CPU
usage, but is otherwise not critical. UART, I2C, SPI are among these.
On the other hand sound drivers almost must have DMA to be practical.


ChenYu

> Would that be a reasonable approach?
>
> [1] https://lore.kernel.org/linux-kernel/2163516.Xs4XyuuM7S@phil/
> [2] https://lore.kernel.org/all/ayEsfsfHKgkOdvaJ@ashevche-desk.local/
>
> Freimut
