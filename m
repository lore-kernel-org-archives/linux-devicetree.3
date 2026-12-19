Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797666583;
	b=rhBmwh5YEjdm3hxSTUAfyVSQ+5VHNty1oEQ2CW8jH3LRueIi2jSzBoXu8WgHxkd7YTwH
	 WYteo1g4HaZVsMXJRing8Ad6u3aInsi5b1myF/JacpKNwt4Q+WQO4phujHcZ85ZDGnUrm
	 nm6cbq6IjMWMxT6q+b0inVQpItKzaXAT6vvyh2weOC31qmrOevtiEj3t4cQODegm6JFaN
	 BhtcJVEciFm48pIgXPm2cZvWMDPRu9oZuC6VdoiA0hxNCAvvqnAcq4t/4vpIXqgw9/j37
	 al+I9q2jL2kbo9yXBJCsdiykXVIbEeo5MG0ejfz1UwzQ2rS3pPV5Xum5cWCZloxaTCQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797666583;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=/CvHCdjh6cXlSDVNRknESs6MUgqsdpyQHBeUqJ8Vwjw=;
	b=dGD+J1tx9AMUvco/9n9RLvVJ2woYg3kwMV6sO4emUlozu5uncDju24w39QApbINMzdTM
	 v7TbL3yuA3U0dtYODx4LXiduHflTf/5VtR8pQYmqT4hRXjga9Zj6xIYPJWZKgeSHKlglG
	 PeodNa/acPOyjC1ajVL6PHbbURcYyn//TnzLZm0j3dRz5/PKe4bHULPOP0LUZyHsbqwYq
	 J0T2qkWiJxMag085x07ijFrjwwTou5eB+svXV139xb9rwKb0Le/w0wDLnJ3KkUSQUt74A
	 83e6zhs9fPkGfKlBLMFGOXIWIMAN3SK1fJCvmA/ULWivJ6EUBx0WXq9CbY5sYmcJ4Fw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amarulasolutions.com;
	spf=pass smtp.mailfrom=amarulasolutions.com;
	dkim=pass header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=PpwPeZSa;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.49
Received: from mail-yx1-f49.google.com (mail-yx1-f49.google.com [74.125.224.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3F3A606A32F
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 07:49:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3F3A606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=PpwPeZSa
Received: by mail-yx1-f49.google.com with SMTP id 956f58d0204a3-680b9ae988fso2657053d50.2
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 23:49:42 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797666582; cv=none;
        d=google.com; s=arc-20260327;
        b=Be9xvsQbVjquuTLaJ2PVtHz9Q7wfhSzAdQHrgIzR8aMFplEcH4L5vvNw391P8LK3sI
         vH/Bzkdhb93Aekvo7l1JIvDVAqWD8ixKoln7k7IS22HrUJ6FwwA1ve/iSEJc67D0obPh
         f3Imr50A9j6cg9Q1En6nsQ3h1cWyohAHT+aBFYOqNYJp6V5IWnx4fm2Ck6xiOrN7T+CO
         7u+7XrIix+49ujMrnU7Lu+huAh3Pw1CQD37BTbtorZr4BbV03comAwFxMStJ/QYg90+M
         /bT9KHnDqT+vO9SX9WS1uiwHEZc0GftRKzm1KFLALxSUfpFkCzstgwIUldql8KqBJxBc
         WtSQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=/CvHCdjh6cXlSDVNRknESs6MUgqsdpyQHBeUqJ8Vwjw=;
        fh=yDR/MTaLyMzCcUP8J/4JR8E/bANFxGZl9Hig5CHaStM=;
        b=PeRtDyzDGBcp/0/nGi/6kz5ogkxee4DNNpG+K6BYqVqc+1wCvI9PuFXv297wTh+63F
         UERZSPohaJMz1qfugbnaawU4CGySuTvhxLnOagKeZh1DAgLiRapSev4HO6oxCZg/FVCC
         KQHfddyYaOnP28eHYgJ2H73si77XmKHWM07O0yL5Y8VsPRTxRKcqE/ggLrUSLkTmR/Gb
         NiOWUOVhj4Nf/tv6sZEDGlPLh2arT2yQJPyQ1fjNXgTZJ/Cb0x9lxU0c/D4UACMAkkJO
         GiTRDkqt/iyD3sEbh7krFtbM57a2FTh6URU+WjBIDcagG+zbqDkZEcvcWt1aXi31XJgW
         bt5Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amarulasolutions.com; s=google; t=1797666582; x=1798271382; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/CvHCdjh6cXlSDVNRknESs6MUgqsdpyQHBeUqJ8Vwjw=;
        b=PpwPeZSao8H9OquBMKJYIriGZQDMH57hM3jFqNE/+0dg9SaAPOwqmPvFhUA7bL41Zh
         3GjBBZtC4NSdFoBMgqd697rs3qAHAmaMU14y4UoPaiqpMTjpWkgeanX8R/H7HlcRgBj8
         Y5flQFwYEu9o6krUNuGQI8QgezZXVlQrBnrIg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797666582; x=1798271382;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/CvHCdjh6cXlSDVNRknESs6MUgqsdpyQHBeUqJ8Vwjw=;
        b=SFDisuL2o4HRNMJqYUoW7NOSAxAnz3FOfx8yBHVPTrcQmujWTnh1x2gy4sJbLG2lrx
         pxzD1jHbjz7HIbdMLfHwY575Didjpe8svqA6lJ0y/aKi2hhtBj5U3EV1JWojz4sY6m4V
         gdDcH70I8Bvr8yAPLFDK02teHOzcJOZSAX6wHLbf484P9OaTFjTkk9w1Ni9f7NoUTgqc
         fWSuTsZIFHnSDt7Qm/mE1Z69lxQJis1roFFqFjVvarOckyLy+vWuBCM+CbB479lp5Jh4
         S4d4+eKOeNKVbiWpwTgMDyOgD/7WD/pOBsC5/Q0cjzpymnu3s71x1TfUHp6XSx//OzgF
         shzQ==
X-Gm-Message-State: AB4q+uGdLVRXdC4SxYT8ZgrLEXhn+De51y6Miz8Z3vGSXM6wIU82oeZG
	lo3V/YIouqoeGtvRgMJEQ3vqb3h/jgQVxGQQr4KgWBLWsAlIOke2M4Ix8vQncuS7dOxGnS2M36S
	EqJ9PH4Kc58FAG0uncryBmbNh1XsXfujiBsP7Z8bS5A==
X-Gm-Gg: AZFdTZcW+3nFyS+SsfOsxfZZlQWT/nFyUYj1v0G8nGbeeSciP94yNnppL3dqvqoeBCE
	dUIdcGdwWPu0OMX9NEQ88WXZlbcXgVRZVTNw/C9jMWCYc+2at3jIx6fwt+VP7K4drhrcwgahfEs
	E7MsWOdN8KaxTG4lXZBmzP4OcofUVikUbRxIcy62URHp13DtfM3iCuMYdxIryb8jHEHeNKI/Lyg
	hi1Qnfd0/pWseYT5qztGJSFTw2EPvdwCmUKxrSWCUE5MNo+MwHiOh61FhsE+deuywyqhkxrQNlo
	djQsfk39ph2CGxwEajojrD/PGqSiI5bZeLibQvRgzs2rgD508F28b9os6Fw0r106IWlRLQlAMti
	cBapcyEqrm4O6Qy41iIOjZD3jPy2CIJoraGO3sZ6rkH/mC0FOBVPEiyF8luuJeiAyO1ymtKmfNg
	ZxJWBxSZMlGRZIcQ==
X-Received: by 2002:a05:690e:4145:b0:67d:f3b7:4af1 with SMTP id
 956f58d0204a3-681d9fa4a66mr226836d50.87.1797666581836; Fri, 18 Dec 2026
 23:49:41 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261218195611.3026387-1-dario.binacchi@amarulasolutions.com> <sashiko-outbox-278613@kernel.org>
In-Reply-To: <sashiko-outbox-278613@kernel.org>
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
Date: Sat, 19 Dec 2026 08:49:31 +0100
X-Gm-Features: Aa3M54qh3lVG8i0EJ-GelqCWu_MMsFsAHrh70CZpYfcBd2jd-aEHUXJWn_Fg_yw
Message-ID: <CABGWkvq65uLMnEn0vE_EWvPFAU19ZWrCCSQo3wp=2JPcoEG0sA@mail.gmail.com>
Subject: Re: [PATCH] arm64: dts: imx8mp: Set arm,primecell-periphid in the ETM nodes
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, imx@lists.linux.dev, robh@kernel.org, 
	conor+dt@kernel.org, Frank.Li@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 18, 2026 at 9:06=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] arm64: dts: imx8mp: etm4_probe() can still stall on etm1-etm3
>   with CPU0 idle
> - [Low] arm64: dts: imx8mp: missing Fixes trailer for commit
>   ba345b77fae7
> --
>
> commit d23336c52b83ccf80b46f1f0aede67f5a41812fd
> Author: Dario Binacchi <dario.binacchi@amarulasolutions.com>
>
> > arm64: dts: imx8mp: Set arm,primecell-periphid in the ETM nodes
> >
> > With CPU0 powered down, a read of the peripheral ID registers of the
> > ETMs blocks until CPU0 is powered up again.
> >
> > Since commit 65705b18162b ("cpuidle: psci: Move initialization a bit
> > earlier in the boot sequence") CPU0 may already be in cpu-pd-wait when
> > the AMBA bus reads them. The boot then stalls or hangs until the
> > watchdog resets the board.
> >
> > Provide the peripheral ID in the device tree, as it was before commit
> > ba345b77fae7 ("arm64: dts: imx8mp: remove arm,primecell-periphid at etm
> > nodes"), so that the registers are no longer read at boot.
> >
> > With this change the ETM driver, when enabled, still binds to the
> > nodes and its probe does not stall.
> >
> > Closes: https://lore.kernel.org/all/20261030171910.2822677-1-dario.bina=
cchi@amarulasolutions.com/
> > Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>
>
> [Severity: Low]
> This fixes a boot-stall regression introduced when arm,primecell-periphid
> was removed from the ETM nodes.  Should this include:
>
>   Fixes: ba345b77fae7 ("arm64: dts: imx8mp: remove arm,primecell-periphid=
 at etm nodes")

Yes, I will add it in v2.

>
> > diff --git a/arch/arm64/boot/dts/freescale/imx8mp.dtsi b/arch/arm64/boo=
t/dts/freescale/imx8mp.dtsi
> > index bec64cbb36347..96d49defdd9b4 100644
> > --- a/arch/arm64/boot/dts/freescale/imx8mp.dtsi
> > +++ b/arch/arm64/boot/dts/freescale/imx8mp.dtsi
>
> [ ... ]
>
> > @@ -431,6 +432,7 @@ etm0_out_port: endpoint {
> >               etm1: etm@28540000 {
> >                       compatible =3D "arm,coresight-etm4x", "arm,primec=
ell";
> >                       reg =3D <0x28540000 0x1000>;
> > +                     arm,primecell-periphid =3D <0xbb95d>;
> >                       cpu =3D <&A53_1>;
> >                       clocks =3D <&clk IMX8MP_CLK_MAIN_AXI>;
> >                       clock-names =3D "apb_pclk";
>
> [Severity: Medium]
> Can etm4_probe() still stall on etm1 through etm3 when
> CONFIG_CORESIGHT_SOURCE_ETM4X is enabled?
>
> Setting arm,primecell-periphid skips amba_read_periphid() at AMBA bus
> registration, but the nodes keep their reg resources.  When
> coresight-etm4x binds, etm4_probe_amba() maps drvdata->base and
> etm4_probe() runs etm4_init_arch_data() on the target CPU.
>
> For etm1 through etm3, etm4_init_arch_data() runs on CPU1 through CPU3
> with local interrupts disabled and calls etm4_init_iomem_access(),
> which reads TRCDEVARCH, CORESIGHT_CIDRn(), and TRCDEVTYPE over MMIO
> without waking CPU0.
>
> If CPU0 is in cpu-pd-wait during probe (or during secondary CPU hotplug
> in etm4_probe_cpu()), those MMIO reads can still block until CPU0 wakes
> up or the watchdog resets the board, contrary to the commit message
> claim that ETM driver probe does not stall.

Yes, it can. In 200 boots with the ETM driver built in it never did,
because the probe of etm1 runs right after the one of etm0, which has
just woken CPU0 up. With a test delay of 100 ms between the two it
stalled.

I will drop that sentence from the commit message in v2. The patch
only removes the read done by the AMBA bus at boot. The dependence of
the debug registers on the power of CPU0 needs an answer from NXP.

Thanks and regards,
Dario

>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218195611.30=
26387-1-dario.binacchi@amarulasolutions.com?part=3D1



--=20
Dario Binacchi
Senior Embedded Software Engineer
M. +39 328 0625246
dario.binacchi@amarulasolutions.com
=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=
=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95
Amarula Solutions SRL
 Via Felice Cavallotti 25D, 41012 Carpi, MO, IT
info@amarulasolutions.com
www.amarulasolutions.com
