Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796715116;
	b=GI6GR4S3cJSGxCnCxrCt3sXDrDE9NaNlwQjR+6t194rR5FX24zYePHCD7USosS4/+4Gl
	 sVX8y046kXpnv0gnwKZt4yro04uDzy0/lB2ncQ6jnM0XGGA9S0pMfBxYyggsIeQr61SWU
	 OD9hqOYzEl3sqBat2I3yBDh7B+CM4QCJ7Qm4S76QI01nGSdCUt1KXEWKFqFT+Dpo19cFT
	 tnZDdzZn8hSFByXs9i6Rt13tv+pFJCX/ifmSUpQ2X9D/LfZxRSUwfzcEyDQVYWp2w/KQG
	 49uo6sNKJGm5ce3e6Dd1nuPPpoKYBFe7Wpi30s1b73rGi5gU7Tcjbbv+T6DPR6+dYxA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796715116;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=RWOPnqxLwd7K/8WR7jslSh/goYnadfkjdPwzimkA+Ns=;
	b=X1086paTxdgObFTQluC/vQGjXEB9rcALe8QodD2ux/fVJVC464Jz/zLN2aiPEjTFqtXi
	 JGb3ZbMGMSteIDl2xJ5qf88bzsbinT7vMJWbIXhg9IgY2f83QrAqSmYpAaO4zz/M6C4Sk
	 o0ZRftEvL8djjpcLpr471UTy7ygubcND3oUMQmdEXOr3+7Cpl1B/y/PEWt6rD/sep+mRu
	 DhXQwoadyIvnqjSN4c9hMcbnPSMgsm1yQa8ck7+F0h5qPJwtQ4wESQ0oSLwG8UTBuMxc5
	 1GwfzrKeqJsCEDAdzMB1i6S6YTsCcC40f/loHqJm+xcpkDJ+xsoMQllGkOPyX2xP5rQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Nw1mq3PK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.178
Received: from mail-qt1-f178.google.com (mail-qt1-f178.google.com [209.85.160.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84D6D606A336
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 07:31:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84D6D606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Nw1mq3PK
Received: by mail-qt1-f178.google.com with SMTP id d75a77b69052e-537548b811aso33168651cf.3
        for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 23:31:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796715115; cv=none;
        d=google.com; s=arc-20260327;
        b=f+bVFeeGKN3yTPxxHCDWc3cG/tPdTZqGEA43plhyl1RnfyNcLjQbYhF95qjVnPg89Q
         bP1NaF/qN/lDUPuEaKS/ILkOSoZNYW9hzmQdf1/tBUdPm0PgwrG9/ZBMuDeQSZ+u/qac
         JPhF0zlxZ6SeNma8KEa5SrR8xqx2VJKknVrFCs9aOfOVHJNkspXe45I4443jWHMLZvTL
         uq97XpnjNiDh2WSJ5SjpKaZlMB+hlAxjnbFYC0BWjrdhUjRpkgbdMIQqdwOOzZooEKtK
         vkbRW886h9YLHTu3X6LkDRWeFLY9EavALnXADRgVPw6A1100FCbOownKAN2ay7CQWq0o
         OuWA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=RWOPnqxLwd7K/8WR7jslSh/goYnadfkjdPwzimkA+Ns=;
        fh=RsdDqxKeDVaIDRnjLTJBScOcIyvA2niDudK2DWSP74A=;
        b=UMlTFTZtbmkK9F9GgF4+n22wuXpMIt2aHhojrdEtHpGIb7wz1/fgon9H6dkhP5gVF9
         TMGBgn8FZE50yxxNrFzcVC/lFg4aVT0NQjS6UhwWO3bZs6y4Jeo9Fd58M6ssZZTqiiZG
         7Lid66sOU0xaPpDvXtjenkY3+VFmYvqHfrDIcx9BjMotyFlLbNarOkvzBRIG7H9bO5cI
         V1XGAfWHlhBSBuNaY+7hApZMjvVIJgBUW70f2P8dN7KNGyuynRa1+HoAZMgOFKuWLGwU
         L50cJ5JWfSoVv7xXiN/7E6S3vKS7BmnK2SX8kcTRd6vtEZm34F6/eWzzHbeDzj1at6H1
         kcCA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796715115; x=1797319915; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=RWOPnqxLwd7K/8WR7jslSh/goYnadfkjdPwzimkA+Ns=;
        b=Nw1mq3PKT5hpg49C28+5t40ok8OV7yagf5lrL1oayBtLOn3U58+OnUb5ROgM5T/GoU
         WHo2Lt4rd8Z89BoLkJZ9PjFxASshpUWFklY3nguhvtos3LoqZ5zTOhBWT+Y1QZoRzPIf
         xe6i3u4Do0uH6GZSmsxfEYuhOaB1ecBPFiEQUwfdQNnGzx3Gk89obtxzwMLZ/iAE8SXG
         ckRBEFLvsYQfwV/tXCX58IuWxULB95tqISiRTSDdytEZjO9Rm0inIbntnYzE+Z3jkoil
         LdxRrrr8FQ2HgBR9C+2KKVvBAyasjxsuaNDUOPkshT2/kBunxZmcyuRA1cA+SUOQucL8
         8wew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796715115; x=1797319915;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RWOPnqxLwd7K/8WR7jslSh/goYnadfkjdPwzimkA+Ns=;
        b=mOKObtm42apgohC1J2Gxtc1nBxp7cvYFL5MpzmRsOm5wFeCDODwB9Ssf67S4s+ayN1
         YdVtitJWfRAPB2ll5tPm/PTbItLhmGI51EhE0tDSHEbUPWVLlDd162Z0TRmYI+Zhz2vU
         CeqqnAXvGAmRjmJ/8EQwExDb4LllbKFapYaAxhHyytMlmkLqLBIebeuDhimPYYX8Iy++
         vGGVLn9u93R8zzgKxvord4YKzQVe1Utqn67FV8WdsExyZVHQmwo5d1XQNvYNefnkw5XS
         QjX1Px5WxEab1z+XyS65YkWZDiwJBqlswhFVJZArO0Zn/0CRoQM15xeKLj4fkif+WeDr
         iBZQ==
X-Gm-Message-State: APuU4Z95JT1tsTsh+B0zz/9/ClS6a2tq3Z6xNwEyVgnu2FuW1uHKUE94
	Mjeccl9HOJKoPZJIMYM7SEeLxvZOZnXpohHxpVfcJOvMYMnpskk1OZOy/06EI8JkEZhhhk/Ob5K
	OZSGMM57bAUGMRzFvR/YCJtT7Vw8J+c0=
X-Gm-Gg: AZFdTZdiSgEiGf8x0FqB+fhOk34O79NAA+hQZ7FuqylMHkdLYwllChH4gQt+iueOo+/
	hD47GJYqgGkR8ugNEjoQIaocZJDXGh2wyHNWvD+/vKZUrLnGy5opjSy086N9UvQAFSIKh4es3HF
	MAZVmvAQHNJ1/v7q64kEJ29jqD56AEw8rImKk1qErOE0E30/5krL1M3Ge9bnynbjV06dsCmeFcp
	tzD4Sc4tGrjVWGPB5D7tPkYRLQ1pFM21UQcbQO8CxzfBnpzI+UJ0zijVTrR5rgH3V0lW9bCWyaR
	KQLvYllLXwIIXto6CoAn+o+r3m+yd1i6f9DmU+j9gqG4I7YIXfrhpVJnCtHTxFWQ7/7n2wPiYUh
	vGnHuMaqBNktDDLr4GDAaZdmhr0DX9S3m5hKvX/HsRKpA4LIvKKl4u3uZSIgTFK5LcQzWm2A=
X-Received: by 2002:a05:622a:248b:b0:55c:37c1:aef7 with SMTP id
 d75a77b69052e-55e38f9e864mr168737171cf.77.1796715115472; Mon, 07 Dec 2026
 23:31:55 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207-t2n_bringup-v1-0-16d01baa330a@bp.renesas.com>
 <20261207-t2n_bringup-v1-6-16d01baa330a@bp.renesas.com> <sashiko-outbox-254969@kernel.org>
In-Reply-To: <sashiko-outbox-254969@kernel.org>
From: Biju Das <biju.das.au@gmail.com>
Date: Tue, 8 Dec 2026 07:31:43 +0000
X-Gm-Features: Aa3M54rqFUKm_B34PB4Y3prvWrkQOZK360Q6YrRFZacWTwvJ587GQIlWAY1w8nY
Message-ID: <CADT+UeDne0oqAd-bii-wzMXfHM5nomx5iZJ3LsnhDAqvq_YMog@mail.gmail.com>
Subject: Re: [PATCH 6/8] clk: renesas: Add RZ/T2N (R9A07G076) CGC/CLMA support
To: sashiko-reviews@lists.linux.dev, linux-renesas-soc@vger.kernel.org
Cc: devicetree@vger.kernel.org, linux-clk@vger.kernel.org, 
	linux-serial@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, 
	wsa+renesas@sang-engineering.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 7, 2026 at 8:04=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 3 potential
> issues to consider:
> - [Medium] clk: renesas: r9a07g076 lacks optional 0 Hz sciextclk
>   fallback


> - [Medium] clk: renesas: r9a07g076: sci1async mux bypasses DT
>   clock-names for sciextclk
> - [Low] clk: renesas: r9a07g076_cpg_mssr_info missing __initconst
>   annotation
> --
>
> commit 8dd3473645aa760659e5b9da2a1041879739a699
> Author: Biju Das <biju.das.jz@bp.renesas.com>
>
> clk: renesas: Add RZ/T2N (R9A07G076) CGC/CLMA support
>
> This commit adds the r9a07g076-cgc-clma clock driver and wires up the
> RZ/T2N MSTP and MRCR register layout in renesas-cpg-mssr for the Renesas
> RZ/T2N (R9A07G076) SoC.
>
> > clocks and the SCI1 asynchronous clock mux. SCIEXTCLK is optional. If
> > the board doesn't provide it, a 0 Hz fixed clock is registered so the
> > mux still has all its parents.
>
> [Severity: Medium]
> Does the driver actually register a 0 Hz fallback clock when sciextclk is
> omitted?


SoC dtsi by default adds 0HZ fallback. see patch#7.

>
> [ ... ]
>
> > diff --git a/drivers/clk/renesas/r9a07g076-cgc-clma.c b/drivers/clk/ren=
esas/r9a07g076-cgc-clma.c
> > new file mode 100644
> > index 0000000000000..5ca732b199037
> > --- /dev/null
> > +++ b/drivers/clk/renesas/r9a07g076-cgc-clma.c
>
> [ ... ]
>
> > +/* 75 MHz, 80 MHz, 96 MHz or the external SCIEXTCLK (up to 20 MHz) */
> > +static const char * const sel_sciasync[] =3D {
> > +     ".pll4d32", ".pll1d20", ".pll4d25", "sciextclk"
> > +};
> > +
> > +static const struct cpg_core_clk r9a07g076_core_clks[] __initconst =3D=
 {
> > +     /* External Clock Inputs */
> > +     DEF_INPUT("extal", CLK_EXTAL),
> > +     DEF_INPUT("sciextclk", CLK_SCIEXTCLK),
>
> [ ... ]
>
> > +     DEF_MUX(".sci1async", CLK_SCI1ASYNC, SELSCI1ASYNC,
> > +             sel_sciasync, ARRAY_SIZE(sel_sciasync), 0),
>
> [Severity: Medium]
> Does .sci1async bypass the DT clock-names lookup for sciextclk?

Clock binding defines this clock and is ABI, moreover 0HZ fallback
clock defined in
SoC dtsi.

> [ ... ]
>
> > +const struct cpg_mssr_info r9a07g076_cpg_mssr_info =3D {
>
> [Severity: Low]
> Should r9a07g076_cpg_mssr_info be marked __initconst?

Will add  __initconst

Cheers,
Biju
