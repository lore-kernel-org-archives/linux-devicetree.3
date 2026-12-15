Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797362304;
	b=V9m1Q2NQHkSywwg1imQZgLSgrEiuNe118a4dKuc1AVGHbAq81MJFzm3wnqRGnf1htC9E
	 jd1zEmleLHhxgNd0vPq1c6vZs4+pDNiVdwQOmC9leeonK72HhMpaLZWMGtTZvyB+sscTd
	 SXI6FXYsz0wSHysUS441Mq345MI2xvcSGTRYL9u/M1jzn1/j70ZmMTZBeZeNhDtgRmXny
	 C6l7tsOPjbAwDeTNbUpSfhJflNTytmfL47fvlvqR6sp6GkklTAZlR9KL6zGY2ns0lUDdM
	 YZwrVdfUcWNFuHzsXwOYIP2kIKfE0NhkKe/0xNKikN5kNtcrevjqbLOARYcosNL5Feg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797362304;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=x2KF+8yxLeQaGTAFsNkZwhhAZo2+a+b7lbtZAUmAaxw=;
	b=yMdqefdNqUul+64ByvsB8+u8HKEZaWLTyrQb8Dd+yLtgSxYH4oeJjQxgdv8UAo3Cx8im
	 bkaDTO8218vjoHVxFPNiz+vTh1Eo0nZx0T2VKz4GeXk9CaLBdJrU1pE6pOKpeValhnoLO
	 vOes3mZ9s8sW870SlmGmppFUonJSvXpXHQEWmd2VtpmvpKlF92C5np+qZaUVDhCCMbzb1
	 XfkHa7/PAckYz3qyRpQDuYmRH7VO+eNRJRNiIYdUVDmI3Avl8JhqeQ8GJvV7HdupwVJTh
	 H3hHJSrNVaVMWMuFNKV7UGGCyGcZ5x5ptRLdp5bX/b5ozLblz/2J/7dujAgXVVws3vw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="Oaw/zDeu";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.173
Received: from mail-qt1-f173.google.com (mail-qt1-f173.google.com [209.85.160.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F0CD606A321
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 19:18:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F0CD606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Oaw/zDeu
Received: by mail-qt1-f173.google.com with SMTP id d75a77b69052e-56020306a65so25221cf.1
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 11:18:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797362303; cv=none;
        d=google.com; s=arc-20260327;
        b=O3dmVFEG8ImK9Wef0a4AwBMHaSGYGqfnsj4zbssHlSn/oQFO+BSdkaRlvV09eHU1e3
         DZ8+xOtGG/+oVVEoUBinWwgRDEAGMI3+j2qoP8cmBq3X/j7XGGfRgZGakoj9+L74dT1S
         Rq3t4vNaMmsS0pFP+PrnbPPFhGw6aiwUFg50Bf7MOB7H53PNnbG1KdrwanF2RBCBOp/8
         tduuwnkpVy9rNCr2Nv1KezbvS6dYTYyJ7pgAFAsgGTH5gdRmJ29+pb4ZsWqwVUhPX1Ag
         e8xrf36SPlPAnwxk+bSWIPtJRG1/7IoAfPv1XeyopXEPymWodUsEsOxnI0R/LZCZxcba
         02NA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=x2KF+8yxLeQaGTAFsNkZwhhAZo2+a+b7lbtZAUmAaxw=;
        fh=eESpVRFoPtDw4RakDi2NuEkkTJPBO2QeeggplA0NVX4=;
        b=CHoXtPrgFr89ZAz/xd5RnXq6MD9ti5IzDtx/FZ92vk0g6PJIIdvHPnqVEFQ2hjY4yk
         qY6y3IazNJLJj18cG2AbEb4cWj7E/83dTrxwtw7QVp3bFyZFJa/IcVM9xsFywHeO2hvb
         JJ8bytPK8eNxSvr+y3ycwpzHZFyw6xm8jE/w+jyaoGBEgQN8jp4m11AOp3IqavMwR83e
         xJRGJ2wjgTbokUljOUAOc8GzfKh7BD9ONxFCvMLazo1vrncB+uQ3bapRa7cBVhK+s9AO
         Bx1rK07ea2MU6BK9fzci0FFr9xVa+UzNtosMbEbFr2sLEcONdALwcAOzXeJy8tOstK1i
         3HEQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797362303; x=1797967103; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=x2KF+8yxLeQaGTAFsNkZwhhAZo2+a+b7lbtZAUmAaxw=;
        b=Oaw/zDeuqMy5mqCfcHhpS7U5oAAI3Br2+x3ZMyYJ3ZZklW04qfgAczKeyQEaS0SzP3
         gwBUd41jhGU9bzQCG9nN6OvT+vHt4CbiDbFFtiqyK9N1O8nlCZ/LbNk6DY6iMpv31wCp
         NIJMtmLj8nsVtr57QMzY/nUXZRMh9g7F457upJW0ww/RIdYrOVtnfoDDRpiiHCP01i2o
         drNRG2wE10NH0CWAyny6wmTifg7etGHrNvYb+qgMzx+8nTWr4Tm0IEDKSrKznAhIZdL2
         8mOMX+c6noCzLSI7MjF9TlPiALx5vrK/XbF52cOZvfIiM3f5CPY84aHeI36Y3q1KIIBH
         KOIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797362303; x=1797967103;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=x2KF+8yxLeQaGTAFsNkZwhhAZo2+a+b7lbtZAUmAaxw=;
        b=DlYdsPjL8telgWMd5V252EkvyiCavjVALY1uEFT2smJs1y0u55PgMCHEgWb5MLT9Os
         /I/pOSBPECWvgGuxoYPq7dVZPzAAB+uAMU8/f7JagLuVZ6qUpAOw5kPlRDnLDMB5fkzx
         TVW3+vwO2hWoa/F/7YXSQU9M/QT2YXSmOdvMe7oGe7pFCsT5v0Nd1p2ZsJfmyMcOrk2Q
         8DoBIc5903usdPG11/SsnrEF0dkMlYynGicCMx0hYBPMB+cO2VUab4hpUv1iza4OwB0Z
         KFuiPUjDX66h6bu3sOeCrtqUy7FgX+GjbUNR4Yzseq15+8bAtB/Zl0z0yTaEWYe8H41k
         rYPg==
X-Forwarded-Encrypted: i=1; AL+hErHU/W6OoY2Krd1UCmmstiJYNTiBI3Yn0gi4C0HZx/o0Cj6EJpjvYJjCi1JtaYNJbR0oUODEfvX8YhGh@vger.kernel.org
X-Gm-Message-State: AB4q+uFRm3lTklQWJWFeV9tto3a/3q/wlp/Jz79jtbrfGXo/wwuqopd+
	be/6wgB4BOza+VOKE/1bzWX2Z5VXCGWJkGLj01r85dX7TO3o0brFl9IUoyHLy9RSLl8y9EqjWyt
	hh2f2ibC4nz17mxaMni+MqvnScCOOTvVfaOvpUnA0
X-Gm-Gg: AZFdTZfzS/78AR0qVUxxiwvP1wwkpmY3cvZOSkyubwre5kaPPDInjZkgz7HBA8mTvOt
	bdb4+L4y4n/fjAvdm7kkEFd7BMH6Hyjbr7pSJSXQwjXb3RmsiWYwT5XQBp6ml/qcIf3lf/3GLXZ
	tdZiKMtXok89wcw5jrrI6gW+jdGquMUxc2bLTlBqt8Bsz++SBGKAdYX2S/HZa+ZHEA/q0n93OSI
	KVH1Xc9Hck6PyzTKPdyaFeZ5Tgfp2yEfGa6souumgaMbi40cNiGb7fErIkdYR3PcJ/yg10W4xH/
	YT18pRzF2K/ukAHWTT3jbAgoBz4AZ4ycaFHo7k2fJC4v+Zi4lRGQsbH6rY78/x2Bpf9t6HjCBoD
	qcr62PHNHzQbJGfncaG0i3Rdwk794b5VOmXIcrlwg8n4mDJ0fD2tmDhd/TW/lT4cusaSQgHs/z5
	RmQT8IEpKICgRKzd38fp0Q3s6QOegR0nL7uRsDjzupfpQ/loym+ciJ
X-Received: by 2002:a05:622a:17c6:b0:536:6ae9:f55f with SMTP id
 d75a77b69052e-5603d7989a8mr2408261cf.7.1797362302103; Tue, 15 Dec 2026
 11:18:22 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261115180147.1208082-1-vamshigajjela@google.com>
 <20261115180147.1208082-2-vamshigajjela@google.com> <CAD=FV=VLjPe1U_6LOtxZO=Zkc0sRHH+28PgYVqyCGckEJ=nAtQ@mail.gmail.com>
In-Reply-To: <CAD=FV=VLjPe1U_6LOtxZO=Zkc0sRHH+28PgYVqyCGckEJ=nAtQ@mail.gmail.com>
From: VAMSHI GAJJELA <vamshigajjela@google.com>
Date: Wed, 16 Dec 2026 00:48:08 +0530
X-Gm-Features: Aa3M54rA36sN5sexiU0jGOCQ9PWb0J3PEyFcQUA28gTh04zojBmhJ6IL8QvPNnE
Message-ID: <CAMTSyjpR3y-GMVctTVW_UcaKzYWgxx6H3oTexKGHndQgFUdVFg@mail.gmail.com>
Subject: Re: [PATCH v2 1/2] dt-bindings: spmi: Add Google LGA SPMI controller
To: Doug Anderson <dianders@chromium.org>
Cc: Stephen Boyd <sboyd@kernel.org>, Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	=?UTF-8?Q?Uwe_Kleine=2DK=C3=B6nig?= <u.kleine-koenig@baylibre.com>, 
	Philipp Zabel <p.zabel@pengutronix.de>, Peter Griffin <peter.griffin@linaro.org>, 
	=?UTF-8?Q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
	Tudor Ambarus <tudor.ambarus@linaro.org>, Jim Wylder <jwylder@google.com>, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org, google-soc@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Nov 26, 2026 at 2:02=E2=80=AFAM Doug Anderson <dianders@chromium.or=
g> wrote:
>
> Hi,
>
> On Sun, Nov 15, 2026 at 10:02=E2=80=AFAM vamshi gajjela
> <vamshigajjela@google.com> wrote:
> >
> > +allOf:
> > +  - $ref: spmi.yaml#
> > +
> > +properties:
> > +  compatible:
> > +    const: google,lga-spmi
> > +
> > +  reg:
> > +    maxItems: 1
> > +
> > +  clocks:
> > +    maxItems: 1
> > +
> > +  resets:
> > +    maxItems: 1
> > +
> > +required:
> > +  - compatible
> > +  - reg
> > +  - clocks
> > +  - resets
> > +
> > +unevaluatedProperties: false
>
> Looking at downstream usage, we may also want to add:
>
> power-domains:
>   maxItems: 1
>
> Since at least some instances of this IP are power-gated by a domain.
>
> We probably also want to add:
>
> interrupts:
>   maxItems: 1:
>
> Even though the driver can work with polling (and I guess that's what
> you do now), the interrupt should be wired up and the DT should
> describe the hardware.
>
> Neither of the two should be listed in "required".

Agreed, will add optional power-domains (maxItems: 1) and interrupts
(maxItems: 1) in v3 without adding them to required.

>
> > +examples:
> > +  - |
> > +    #include <dt-bindings/spmi/spmi.h>
> > +
> > +    spmi@14853000 {
> > +        compatible =3D "google,lga-spmi";
> > +        reg =3D <0x14853000 0x100>;
>
> Should the example address match an actual instance of the SPMI on
> lga? From what I see, it could be:
>
> reg =3D <0x3a1b0000 0x200>
>
> ...you'd want to update the unit address on the node name too, then.
>

Agreed, will update the example node to spmi@3a1b0000 with
reg =3D <0x3a1b0000 0x200> in v3.

> > --- a/MAINTAINERS
> > +++ b/MAINTAINERS
> > @@ -25243,6 +25243,12 @@ T:     git https://github.com/cschaufler/smack=
-next.git
> >  F:     Documentation/admin-guide/LSM/Smack.rst
> >  F:     security/smack/
> >
> > +SMARTDV SPMI CONTROLLER DRIVER
> > +M:     Vamshi Gajjela <vamshigajjela@google.com>
> > +L:     linux-kernel@vger.kernel.org
> > +S:     Maintained
> > +F:     Documentation/devicetree/bindings/spmi/google,lga-spmi.yaml
>
> Instead of a separate maintainer entry, maybe just add this under
> "GOOGLE TENSOR SoC SUPPORT" ?

Because SmartDV is third-party controller IP that other SoCs may also
integrate, I'd like to keep the "SMARTDV SPMI CONTROLLER DRIVER" entry
for drivers/spmi/spmi-smartdv.c and its binding, and also list
Documentation/devicetree/bindings/spmi/google,lga-spmi.yaml under
"GOOGLE TENSOR SoC SUPPORT" so Google Tensor maintainers are copied on
LGA binding updates.

Thanks,
Vamshi
