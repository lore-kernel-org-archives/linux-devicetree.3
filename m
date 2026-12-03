Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796291118;
	b=h8xfvF82Y0nXIOlOdRwdjMB6EKLPSHyCySN8R7MVk4KOtOG2im4fYA8268bmdpOq0Lrl
	 uZeWYk6G4nY0L/2QWr8t+AK+6q+MyWCYorvJp4m0feQ0/bNULEgbnMbzi4ETipbb6qyKE
	 pHmpGfm/04inS5MUFYj3M6DC5ngzx/Mjehjo8Ghudrcjj17gv5g0QS5mgQccD8XWF/jdV
	 Jscs3itXnAnNokObP3I6L00FyuvQ/9p9Ks6EvhnTUoyvz3fnHFsNlCrXwUrzlA/UcgVGS
	 t1n3EOrvls2lrV/5+udgctrmNdDNLMm6PZJw1neXfHcowvtt4+ElBOhjrMUkmwBa2bg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796291118;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=GumyUR6Jph5FbofatqyaQr7/mQ42nZNodcZ/hYziq+4=;
	b=5m91KrIfiz88BpdbEIf0ppOvjACxJuBUprjRmoVVXd1FvG2Hmveg3X54jh00dblo4FsC
	 TJ6QGs+qmKP3ckxjF8TE3gPRfSZgaV1F7N4Aw4jn0EZ7ZV0I41aNgkvNNWcuhLWBtIE5n
	 giQG67tsKEDj6QTqc1KEpz6qKR3hNh6F57DlJAtB5z4lRH002cyKN0lqIcl/8L7CugCrB
	 +E7CPQ5iCiZoj6tpLbCvU4EEF7xtSOz2AtJ8KCRFabPPXUG2oKcv7J/QcjICKTul6nZuF
	 ryuInubUjCdD4jNXwinTTBSwg6hWdZivRyzRacjjnkJcDxKR6XsRTJK54qmX1f+/sIA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y5GFWyfU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0F25606A322
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 09:45:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0F25606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y5GFWyfU
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4b79502c27aso142661365e9.1
        for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 01:45:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796291115; cv=none;
        d=google.com; s=arc-20260327;
        b=f+haoZyw8Z3TtWMI3TGmX/e3+beNCWIOLeZBticPZ65aK6/cZ9FFqXic4eiU6yo6+I
         jiYxXD5DbgI+7ooWU1VEEMpi6gO8dGNVJ1xHi4V0cXxx4/pyAO77UaL7SSLudE0MR9tm
         bzrz/C5ngZiWj1Fot6yYyL5AiH4GxCjHuQ0RHw9ehNXM1VblgS7E5D2gvYyjf9IDElMv
         e68PDP/mLkKN97hFmF/VgYnsbrhJBXbnOXURMMlHTL3xOZVDDttCbvlfCMiDJcQ/+YBF
         ntjc8+IHca5dZiAMiQ9/z/kAz08PuNE6lRs7hIhRiFRAayA2tvvwSMS4mlvWENj1krUo
         tWfw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=GumyUR6Jph5FbofatqyaQr7/mQ42nZNodcZ/hYziq+4=;
        fh=TcQrol+bXgQALigFTfxmauAfG6xdQEjipbt2nFdtlR8=;
        b=PjKSKVk80rqLqARrG090jIifZIVs8kvAqP/S7H31RFJaohwV1rUrzU2qnenJSD/Pt1
         84VfjixocDqxoRSimPH9TcYEnJ3LPswb9COVoIWig+89xaThDsOYrGmlf4DxD9MaL/ep
         X/+E4wvrTjekbGnTUQa6U8LQXmue0QASj7qC5ldxcuBMmbnB6SfCutc96Z/kO11GXl9Y
         RYE02FFqmC4ql8hWC3y9VovfaHfz9P/j/cIG56hE7DF+eZumigT4Rok4HkOmoMwgKAK9
         6kw7+I1V6aBm0m8zsHtCYt/UpgrEvQqsAswvqsSwYs3bqTgsnXn6yMUDfnLttdJRCfto
         1H6Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796291115; x=1796895915; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=GumyUR6Jph5FbofatqyaQr7/mQ42nZNodcZ/hYziq+4=;
        b=y5GFWyfUbzVSCPeOnAlmfK6jXFqfgxrkPTAYG1MGreupOirFt14NqVw6kyhUBMfjSl
         CLJmXc3lnAMG1pW8hsRE7Hg+Jv9WsBR2BFwVH/kYneWKhlKzFXuZ9KH1ez8qNmghslvU
         GEisOmdrcBoo9hJXQez8aOlwEA6pYq2Fyawk2ixspBKe8isTxStLQlVP5iPZyiS5yzNh
         USHq93hBoPeY0pkFKEZ/RaHQXmBmbH9Eb7L9gHUyogto1nFK/iDS9tc7uL/BFJzxOBNR
         wmx1quHwfFVGWXBw0DRarR/aUVKTHdFTDuaSz1MxJsdUS2DhFBwyDyX8uJh/2IvYPI3V
         7/sA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796291115; x=1796895915;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GumyUR6Jph5FbofatqyaQr7/mQ42nZNodcZ/hYziq+4=;
        b=ufFzSDCWsIEMaVUPAEJ39d25EsC1U+9QyrJ+a0Jbo9RVeoPGgC5iqioloqP+J4Yeyx
         IMzsTDJJrvg/pc8mbUBjXvti4U8+yitkf7txfaW08TDyT4cx2MgyEU0CtNfHN8dPJm0d
         aX3rnbmq+29DOTCsTnPmxy9PGb4fg7NzoKSxERtB1wkXvwYDtw6bRJpZQKIA6Hy5uIGe
         iKK1Ja/GHQ/h8bSppg7WK1q/mER75o24k4dhkQ6E2J9cGtf47VkBGIRmZ/5R1/BRynGD
         DBCmpeyV90HNEPsGrXp61klXtfyEEjFe02x+eiFbNtFc3EeWuoyld2HKe4IqUPFllGoi
         gRFg==
X-Forwarded-Encrypted: i=1; AL+hErHe+qftRCwxh+D4/CAFnfrd7OdG6mCYhhClGR/rSPQnEsSaSyco+jBEy5btiOwqQ8cPbUgWHAJNwyAD@vger.kernel.org
X-Gm-Message-State: APuU4Z9rVtFmp8tJB4qOXDS3h1iMeOK5zZ+Gpr2MJQe+WqoMmhWlPA0p
	NY9GEZyidLAmYwBdy6vExBlR2kzNHAVeVVFQWNaGbE4pGoss6Jv4hHZzZwB/ay7g5JzJuntB6+h
	yup5FHD4gYXZiEW17IZ1nkfXBChTShVc=
X-Gm-Gg: AZFdTZcB78Pd/YjVc7nonWvjypOeoBuVbUScXgWGzdHtxtbW+lDiR2b68u3YB173Uno
	SF5zvED6zgvYr9QMfo3E5dlc6QFQDc63KDzzmG9aiuiacMrqH2lVk9wQOpgzWYe+5S2zvpsmuXs
	shcUz7JnyvWfF5+iMez4d3chLK7lDtnW/iXHS83uUASQjmwOnMsrnwrpeU73ivqStykqW4sqhvo
	s6bEjvvHNAu+cgWs3UxOL1wiuOsO+TCgJb9VlaxuedLzTjC9QZMppe2UaySHzuunA1UKTXKIC3v
	oQHaRhl19hg6Q85QHWCLj112Hcqss77cTZNyC3+C34dEV/lyspJ8p2l9CmJ4zFICEhbf7DCS455
	Ey5+DeigdHXkViuE74aPZUSIb+P39o3ZQSTCntWywXPuJXPGaL0YbfWjPeTGerD+lZnZZu9PaGy
	zMfaoDmmkXgB4hdFrSoKqW86mdLbiTxxbBUZCrhnp+TeUwjyg/LyacdSWvN0E=
X-Received: by 2002:a05:600c:3b83:b0:4b7:6b96:e431 with SMTP id
 5b1f17b1804b1-4bb88822242mr977397005e9.28.1796291115256; Thu, 03 Dec 2026
 01:45:15 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20260929124829.237997-1-prabhakar.mahadev-lad.rj@bp.renesas.com>
 <20260929124829.237997-3-prabhakar.mahadev-lad.rj@bp.renesas.com>
 <CAMuHMdUCfhgLT19hyARVdQMkpv-=5ULPpaG4=631NXDoYxCz6w@mail.gmail.com>
 <TY4PR01MB4439297A38953121F8BA3837DFAA4C2@TY4PR01MB443929.jpnprd01.prod.outlook.com>
 <b044bcee-efaf-4d44-8870-060e2b436120@app.fastmail.com>
In-Reply-To: <b044bcee-efaf-4d44-8870-060e2b436120@app.fastmail.com>
From: "Lad, Prabhakar" <prabhakar.csengg@gmail.com>
Date: Thu, 3 Dec 2026 09:44:47 +0000
X-Gm-Features: Aa3M54rw57QqfIvG3Qxr-HMmd6oqVGs7_20OUAWTvhKgf7pans7WUTqAW-MdyHo
Message-ID: <CA+V-a8vN9e3GMrLhTE+vVZ1hH6wHyHCYCDLRZuK9PU2jup4QVQ@mail.gmail.com>
Subject: Re: [PATCH 2/4] arm64: dts: renesas: r9a09g056: Add ADC nodes
To: Geert Uytterhoeven <geert+renesas@glider.be>
Cc: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>, 
	Magnus Damm <magnus.damm@gmail.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>, 
	"linux-renesas-soc@vger.kernel.org" <linux-renesas-soc@vger.kernel.org>, 
	"devicetree@vger.kernel.org" <devicetree@vger.kernel.org>, 
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>, 
	Prabhakar <prabhakar.csengg+renesas@gmail.com>, Biju Das <biju.das.jz@bp.renesas.com>, 
	Fabrizio Castro <fabrizio.castro.jz@renesas.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Geert,

On Thu, Dec 3, 2026 at 8:26=E2=80=AFAM Geert Uytterhoeven
<geert+renesas@glider.be> wrote:
>
> Hi Prabhakar,
>
> On Wed, Dec 2, 2026, at 17:51, Prabhakar Mahadev Lad wrote:
> >> From: Geert Uytterhoeven <geert@linux-m68k.org>
> >> On Tue, 29 Sept 2026 at 14:48, Prabhakar <prabhakar.csengg@gmail.com>
> >> wrote:
> >> > From: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
> >> >
> >> > Add the three ADC device nodes to the RZ/V2N SoC DTSI.
> >> >
> >> > Signed-off-by: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.co=
m>
> >>
> >> Thanks for your patch!
> >>
> >> > --- a/arch/arm64/boot/dts/renesas/r9a09g056.dtsi
> >> > +++ b/arch/arm64/boot/dts/renesas/r9a09g056.dtsi
> >> > @@ -626,6 +626,150 @@ wdt1: watchdog@14400000 {
> >> >                         status =3D "disabled";
> >> >                 };
> >> >
> >> > +               adc0: adc@11c00000 {
> >>
> >> Please preserve sort order.
> >>
> > I will fix that and send a v2 (along with patch #4)
>
> No need to resend, I will fix that while applying.
>
Thank you for taking care for it.

Cheers,
Prabhakar

> >> > +               adc1: adc@11c02800 {
> >> > +                       compatible =3D "renesas,r9a09g056-adc",
> >> > + "renesas,r9a09g057-adc";
> >>
> >> > +                       dmas =3D <&dmac0 0x25b5>, <&dmac1 0x25b5>, <=
&dmac2
> >> 0x25b5>,
> >> > +                              <&dmac3 0x25b5>, <&dmac4 0x25b5>;
> >>
> >>
> >> > +               adc2: adc@11c02c00 {
> >>
> >> > +                       dmas =3D <&dmac0 0x25ba>, <&dmac1 0x25ba>, <=
&dmac2
> >> 0x25ba>,
> >> > +                              <&dmac3 0x25ba>, <&dmac4 0x25ba>;
> >>
> >> I can't find the MID/RID values for the second and third instance.
> >> Largest DkRQ_SELn value documented in Table 4.7-22 ("DMA Transfer Requ=
est
> >> Detection Operation Setting Table") is 0x1b4?
> >>
> > This info is missing in the current HW manual the next updated manual
> > should have the updated info. I got the below info from HW team[0]
> >
> > [0] https://github.com/prabhakarlad/img/blob/main/adc-dmac.png
>
> OK, thanks!
>
> Reviewed-by: Geert Uytterhoeven <geert+renesas@glider.be>
> i.e. will queue in renesas-devel for v7.5.
>
> Gr{oetje,eeting}s,
>
>                                                 Geert
>
> --
> Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m6=
8k.org
>
> In personal conversations with technical people, I call myself a hacker. =
But
> when I'm talking to journalists I just say "programmer" or something like=
 that.
>                                                             -- Linus Torv=
alds
