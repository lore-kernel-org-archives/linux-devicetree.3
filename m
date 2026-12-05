Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796495893;
	b=4S3EeEg1Fg2RGgWqEywQUlP8VSIcTx2HW5WWzNlRFmAPEe+6ufuWxsIx5fkg40SXBNIn
	 AeayF1+CHRWAggNlP0wDOweZH/xO1VwXt2q/rCTiwNezH59W6reL07dNv5rO6X64xIrj6
	 cBtPPU50lB7Lp8BOqz0NqAj+qUhzpNQivsb63kkaMkxUzvgjY8vmtnAeTrIsuYRFhbsW/
	 j6XOHLM1P8gJNBhbcKlNppH+7lOFLCfnPVA+vckUcgJuYIvBVN39Ib4uHyUUQm58qll0N
	 dQN++A27oXrcq1if/o5k6eeZC1vpGB0g3bTKwCtviXra45RHHH4s93p+4BvJ/rIV6kQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796495893;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=8CtKPbrOhqEnjg3pJsasIS6mFtvE/H+7sic0nCz22Tc=;
	b=ilWj640lcY7Rn31rSC3eoZS3zXaXBdFuSiXyNNaroYd+MVAZuGsgjR6SsrLdBy7ljOVh
	 NU3+zkMffdYoS7ZizRDo+wTTa8pj756F+KogFJMI3nOHHCllSOq892WsdppARbf2iHkiB
	 p6oHqfT0XhUQyoE0sHfKoqBFfpHI+T2KLvlhKewzRuSbr+sYWWyIm1iYmHBgR4hBJE7m2
	 y5jxmltkChp6F3DK281HxuP62s/Jmsa5pnF2F2IXg9E5zLoThUm4aiISzdxBvaFzJvuaM
	 tkoSr0MRg7ZgGLe7aPXAAIB65VoDisAJg6zqjZGRVQrUiQuKVfrgqh83YPOCrQfe/Mg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s7CH3Lwz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.173
Received: from mail-qt1-f173.google.com (mail-qt1-f173.google.com [209.85.160.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A55F606A31F
	for <devicetree@vger.kernel.org>; Sat,  5 Dec 2026 18:38:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A55F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s7CH3Lwz
Received: by mail-qt1-f173.google.com with SMTP id d75a77b69052e-5361e313e63so23365541cf.3
        for <devicetree@vger.kernel.org>; Sat, 05 Dec 2026 10:38:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796495892; cv=none;
        d=google.com; s=arc-20260327;
        b=RI8QNJNIdg9GD7zH/9vPwiPd0Sjx7qW/6IcY29w5m3EikaAz5s0sbJmuR3XbSFSxrG
         KXl8dejfSnEb7hV4UKxFWpJ6JvVqwnAnQGqORYCzvjG8aS7PY56dRPtxxu7HXpErATR6
         ucaxwNDG2OTbbZsnp4KHlR7mbhODnh1z3z45Qr+RxnOkgPhFmBvRdQjrTM+k/0///Qx3
         Gf25j3psj/cXeAkIuN8cW6UbRib+Sgtq3DqTBLpJ760NMH4ZmpT2QO3scc7KU3y89ac5
         rbaLx1Z+psh0StGbX90m9vpaFyAV1g82NlJaGqhlZDH5+NEpl6rg+HGKZlr460yv6t/T
         /nSg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=8CtKPbrOhqEnjg3pJsasIS6mFtvE/H+7sic0nCz22Tc=;
        fh=05uQN8adsRZWkPNcupDTUQ2BYacYUacXMQFC6twQSqI=;
        b=YkR/953plIlMuN9XxzGPzjXk8mwIXN0vaTTscHHh5t08InQuN/56GK8s7Kzh4j2/No
         DpvbwDUd1mbgpUpch4CmJ+5JkClK6EKw0G/Sic0nJDg+Qk8rDJrtnKC8R9Q3HygZ9E8f
         yEVnuUzYRFtQSQv7D6bht32K5+wuT0GC2AumbDRkSNfWpTN7sCOD5gecR/CoCR2IWFUc
         T9htmoEGh8YGSuBi6aFCqRouVw7twSgqAQridQ2ST0XJ2blqLbjh49qoJh2fD1vCCzqj
         Vgk2hhK25ye/PxKneV8B2fn0FRzMLVtszzMylU6z9hszGqDl+UChKICDKcORV/UJT+gK
         hEpQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796495892; x=1797100692; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8CtKPbrOhqEnjg3pJsasIS6mFtvE/H+7sic0nCz22Tc=;
        b=s7CH3LwzUMroWuvjnOcV99c0HxujCvxjWorXjkH+MjSSRXHjjr27lfpVaa9ghm6uo7
         xdrJJQjEaEeQHUQzJ6pknsXQNwxP5g9UtwPEFepSJcPERkQNQSKOwP9F38w/EVT7bGTf
         c+9Ltc2N6zy5WkbtVbWIHCeTHk1dj6ZjdefbmLeBQYV2xulhFupv0j6G1F9srD35yIuE
         +M7a/k9fCIktk3oKqgWv2+5YmiPiK0MsvCF6niR42GYZkD4eIavQeMHCarhWzNBSRKoy
         08855I5VPJoESxRqtKqZYbHMEik5S8fSYmNvwf3QXQkh8a8cLq3qj2fQsxtY6A5rCiDH
         2QYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796495892; x=1797100692;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8CtKPbrOhqEnjg3pJsasIS6mFtvE/H+7sic0nCz22Tc=;
        b=MhFf3RPcvWg2dNgG9wKT4TxNsachn4O3lubci/U8qW3Q5ibrmPR1RF4xJ6e8SlHJCv
         /SYR5X0OTgqrbNjMndsrTWkKSO638LR4tzDyomnp20g2vxVogw7ZrHj4XZiDoFVzB+o4
         5JZ9Wnxpi6Fm1BJMgehoxatlCyGN/GiPcYDauB1gFGp5g/GTPVuhAJqKu9UvcjALgIld
         J2qDktWFIc/SnvZHnW+KqsvlCRsElsu69a1miSFnTZDlesP5rDkrPLmBTh7W13iyt3dS
         6VLxZ76ata0BD07FRAHzUF/YuEKGP5pjKYMTWtHAazgbDyGt5dzltlLCxpaERWeKSaJh
         e8Jw==
X-Forwarded-Encrypted: i=1; AL+hErH6XvIuCBWNFcUVthFAN/iQIhrYU91BQ0uNQiW6Gue7acock23PPtXGfEM7yVWmfqAZFWxdlk97dF0H@vger.kernel.org
X-Gm-Message-State: APuU4Z8so/20Ybs0g9Nb+SHXwT17qdGhIywqTAEmInf3GNqqkXnPfFuo
	GJrIC09q+eZsqXpCzLxX/xaQ7F7VQ8kDV4i1EEsbC9nJj2jFPClxAkiGGDkPRiKT8XhmIXCUnPr
	57+UqWrsn2HdFZVxHVS3/axPGYe+DNx1e+A==
X-Gm-Gg: AZFdTZd6bfLWla4tp5ur5u+PKAJ6yEP0ziskEYNVr0E7FSEVibkD8Xb5uZnKi7kpNj/
	aZAD7hS47w6E65mzTrFUqZOAkmv39dei37mR6Su8HWpQ9YxNWg5w3yBWVa5zN7euVlS5IW2niAa
	oiq5TbIur92w0V8bqrUfu01+ukDA/YfUOjZncRtlytbyVskoakIrsy5l/s68ihGwuGNip31AGO7
	EUwz5ZkWvHjH82Da1yvZm0ZQfxrvzkNGkwBLp0W10GEWK2j4nCoe+OEOyuGx0Oqrg8qqc+/WXc9
	ikgpbEDXRPWPqBdGhZBwUQT1DOJhv1JHTICVEoG7WUynq0iFzeezKtsDWr8+b8zCb4q3ZGZpeGc
	2CbG2JVvk1ulyRM1Nt9Wffzo7WgKEbLou/u/5nTgqgwoOfeCct908ERf72nOQcUyMqq6d8UyFoS
	j31Lm5Odwzj/dTMVEGxUCsfR4489M=
X-Received: by 2002:a05:622a:4d47:b0:55d:6cfa:3e66 with SMTP id
 d75a77b69052e-55e38c64c7fmr89769201cf.28.1796495892502; Sat, 05 Dec 2026
 10:38:12 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261205-t2n_serial_bindings-v1-0-7d98125dce02@bp.renesas.com>
 <20261205-t2n_serial_bindings-v1-2-7d98125dce02@bp.renesas.com> <sashiko-outbox-251755@kernel.org>
In-Reply-To: <sashiko-outbox-251755@kernel.org>
From: Biju Das <biju.das.au@gmail.com>
Date: Sat, 5 Dec 2026 18:38:01 +0000
X-Gm-Features: Aa3M54qj03DFtycANcSufe6XcRXyNQ9UfG7RYtL0_GBy8MePd9RuhmZMEq4iMMQ
Message-ID: <CADT+UeC+0feNaf3ULja9wKRfd7rvtdCns1ZDDYB=Emmsn+9BDQ@mail.gmail.com>
Subject: Re: [PATCH 2/2] serial: sh-sci: Add support for RZ/T2N RSCI
To: sashiko-reviews@lists.linux.dev
Cc: linux-serial@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, 
	conor+dt@kernel.org, wsa+renesas@sang-engineering.com, 
	linux-renesas-soc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 5, 2026 at 5:12=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] serial: sh-sci: RZ/T2N clock claim unsupported by
>   rsci_set_termios()
> --
>
> commit 05c1400238002902941cd903784bfd2cd2a1ac11
> Author: Biju Das <biju.das.jz@bp.renesas.com>
>
> serial: sh-sci: Add support for RZ/T2N RSCI
>
> This commit adds the OF match entry and earlycon declaration for the
> RZ/T2N (R9A07G076) RSCI, reusing the RZ/T2H RSCI configuration data.
>
> > diff --git a/drivers/tty/serial/rsci.c b/drivers/tty/serial/rsci.c
> > index 40db9daa4272d..fe947826f52cc 100644
> > --- a/drivers/tty/serial/rsci.c
> > +++ b/drivers/tty/serial/rsci.c
> > @@ -725,6 +725,7 @@ static int __init rsci_rzt2h_early_console_setup(st=
ruct earlycon_device *device,
> >       return scix_early_console_setup(device, &of_rsci_rzt2h_data);
> >  }
> >
> > +OF_EARLYCON_DECLARE(rsci, "renesas,r9a07g076-rsci", rsci_rzt2h_early_c=
onsole_setup);
> >  OF_EARLYCON_DECLARE(rsci, "renesas,r9a08g046-rsci", rsci_rzg3l_early_c=
onsole_setup);
> >  OF_EARLYCON_DECLARE(rsci, "renesas,r9a09g047-rsci", rsci_rzg3e_early_c=
onsole_setup);
> >  OF_EARLYCON_DECLARE(rsci, "renesas,r9a09g077-rsci", rsci_rzt2h_early_c=
onsole_setup);
> > diff --git a/drivers/tty/serial/sh-sci.c b/drivers/tty/serial/sh-sci.c
> > index bd58bbfa65aa7..5ae02b88699eb 100644
> > --- a/drivers/tty/serial/sh-sci.c
> > +++ b/drivers/tty/serial/sh-sci.c
> > @@ -3667,6 +3667,10 @@ static const struct of_device_id of_sci_match[] =
__maybe_unused =3D {
> >               .data =3D &of_sci_scif_rzv2h,
> >       },
> >  #ifdef CONFIG_SERIAL_RSCI
> > +     {
> > +             .compatible =3D "renesas,r9a07g076-rsci",
> > +             .data =3D &of_rsci_rzt2h_data,
> > +     },
> >       {
> >               .compatible =3D "renesas,r9a08g046-rsci",
> >               .data =3D &of_rsci_rzg3l_data,
>
> [Severity: Medium]
> Is RZ/T2N external-clock handling missing here, or is the commit message
> inaccurate?
>
> The commit message states that a separate compatible is needed because
> the RZ/T2N serial clock is fed by a CPG mux selecting between PLL1/PLL4
> and an external clock, and that the driver can determine from the clock
> frequency whether the external clock is in use.

Currently the driver does not support external clock. Plan is to add this
later when we have a board with external serial clk to test the feature.
So driver is using t2h device data for now, later will change to t2n
specific data once we have external clk support.

Cheers,
Biju
