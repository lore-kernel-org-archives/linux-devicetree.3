Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797577197;
	b=UFG0wja3RE+OFDEWnjs2c3YJkqY2h4/DRake/Y9Fo550J9Q41k/IJxq4+Pl/OhvprHO9
	 HZNvIMXjU8v5VUUlQ8lohDvP+0clR6IfMduCzn27UxNif9oW/1Uoltn4cmqtk7MKtpPhj
	 5gYRz+j+ZGGGKZXOWMIo6od/OGmlswN/RWgpSCLe/fEeybT/uh/I+4AccvmpkBWYxLW/b
	 p72Na+b+GJ2h5faxgTHpwdZPzz9pxolqq0qlthFx9N/CnCQpWj65fdSQ3l0wD2I8ZyUda
	 U6JTGDoKPdVEjdJltqu+crrPOj6t5vVwqVfmC8FCZw+uB7Ac0h6pZ7oGxLqLuCpZiog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797577197;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=lEyYbQah6GKaX9zKgKcmDe415yH9mCprLPIY7HaOqG0=;
	b=gfcKyjOcWzjvaBn6sxnI6Xulv9NeOyIxug6Jc728P7AxEOi5oKudxSSn3tO4EgM7MYDD
	 tZPdqnu1ow3C9SrgHfz4mOP1kjCplOYAKzi+ojYE8BRTWQj7/a/6tp6lZ3gucqiIKiidF
	 bsUCRcTOwO4DPPx6fO0sxGRwVNkIInoZ7K1JxjuQHbR/c+r5Z3APkWToQAMCRyw7zv8Td
	 +3YLt5BvzGO+pgIAk3EF8q5TpBRHuoZVct6lztgRo0Gj7ZSL5cXVvZArunDCu/T885XHt
	 FRLWB6rbYhZKSRNnaJ9jnHTc/8x1UV7XSTorAf+yJw6yOPjWlgdNs4k89nPNuh+IlZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YbImg5uz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51055606A32D
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 06:59:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YbImg5uz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E4B4C1F000DC
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 06:59:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797577196;
	bh=lEyYbQah6GKaX9zKgKcmDe415yH9mCprLPIY7HaOqG0=;
	h=References:In-Reply-To:Reply-To:From:Date:Subject:To:Cc;
	b=YbImg5uz2zD38iJNeh9spUMSth2nL2foYMqHjDHQd2Xof4NRLVnxbz35ZbsH7fq+X
	 0X8eHhq0x52CENumAabLvSDMo5AgfzLbDUU1rgHBiSIDLqomI1k1N+C/mi1MqM89kf
	 hZ4chKxayZwHK/do8rj/yW0kjXuCd3FuG9GCgxNBwmqM2yHTOph/9JY8vZ+QoA9n3L
	 o75k2PsGj1vQU57/oXK26Nu/4ezz0OfWaZwRh7XiKFxOUqy+4cJdgbIc3dDBUBj6ry
	 IThaIbQxZkC0Sn2LBJRXyQILntUqjyOOKtWkyKrwK2Yo3N4xX7bc0Hj3MPs3kLd/zM
	 7EgzI3p03bgbQ==
Received: by mail-lj1-f174.google.com with SMTP id 38308e7fff4ca-3b049886bb1so12937271fa.2
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 22:59:56 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHnIEmnMUkKpDDfbid8njRLezLcGoO3mPEH0B96MUUfrINH0dynXPv1TMHOkTrf/oFcIh9vbWK/PiYH@vger.kernel.org
X-Gm-Message-State: AB4q+uHjxEPmIZcdGAgyW8RlZhLgedaHEU9ZVpDtTykXiWu2aPLbj0g1
	K3737Bdp3gDDvHhv/mF6zlvw/+t4yyPZy54Fl2GoiHlzeHQGLo2xyOvWgVw0P53723lmc5AfV7s
	DzY4WwZQ6ToCuadsFJ6iDno69mSCMyeU=
X-Received: by 2002:a05:651c:a0d9:20b0:3ac:dd62:754d with SMTP id
 38308e7fff4ca-3bba5cf31aamr6761421fa.17.1797577195373; Thu, 17 Dec 2026
 22:59:55 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261217-submit-h616-uart-fifo-v1-v15-0-61903c94db4a@gmail.com>
 <20261217-submit-h616-uart-fifo-v1-v15-6-61903c94db4a@gmail.com>
 <CAGb2v67wHb7FO5Vdg+G0o7N=HLtPY5+5A6w_G==1CB8b71Djqw@mail.gmail.com> <CADvTj4qM=XGUOaAdNqZFAY1dpPbkZk9K=79MMLBE2Qa7E5uhSw@mail.gmail.com>
In-Reply-To: <CADvTj4qM=XGUOaAdNqZFAY1dpPbkZk9K=79MMLBE2Qa7E5uhSw@mail.gmail.com>
Reply-To: wens@kernel.org
From: Chen-Yu Tsai <wens@kernel.org>
Date: Fri, 18 Dec 2026 14:59:43 +0800
X-Gmail-Original-Message-ID: <CAGb2v65itDu52u0Wfg-jz80b3KEReUr432JmNNa6FKU53WXmpA@mail.gmail.com>
X-Gm-Features: Aa3M54roh8zl7ZlvWoNq2OUVwNMtdHmqm8ATFc29RgiSfFdyAn3ZhNFo1YfruBg
Message-ID: <CAGb2v65itDu52u0Wfg-jz80b3KEReUr432JmNNa6FKU53WXmpA@mail.gmail.com>
Subject: Re: [PATCH v15 06/12] dt-bindings: serial: snps-dw-apb-uart: add
 Allwinner H616
To: James Hilliard <james.hilliard1@gmail.com>
Cc: Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
	=?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Jiri Slaby <jirislaby@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Jernej Skrabec <jernej.skrabec@gmail.com>, Samuel Holland <samuel@sholland.org>, 
	Benjamin Larsson <benjamin.larsson@genexis.eu>, Christian Marangi <ansuelsmth@gmail.com>, 
	Angelo Compagnucci <angelo.compagnucci@gmail.com>, Crescent Hsieh <crescentcy.hsieh@moxa.com>, 
	linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-sunxi@lists.linux.dev, 
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 18, 2026 at 4:40=E2=80=AFAM James Hilliard
<james.hilliard1@gmail.com> wrote:
>
> On Thu, Dec 17, 2026 at 12:29=E2=80=AFPM Chen-Yu Tsai <wens@kernel.org> w=
rote:
> >
> > Hi,
> >
> > On Fri, Dec 18, 2026 at 2:58=E2=80=AFAM James Hilliard
> > <james.hilliard1@gmail.com> wrote:
> > >
> > > The H616 UART has 256-byte transmit and receive FIFOs, but its Design=
Ware
> > > component parameter register does not report the FIFO depth. Its opti=
onal
> > > register layout also differs from the generic DesignWare integration.
> >
> > I had my coding agent go through all the datasheets I have and also did
> > some testing on the boards I have. It seems that the H6's and H616's
> > UARTs are the same. So this generation should start with H6:
> >
> >
> >   "allwinner,sun50i-h6-uart", "snps,dw-apb-uart"
> >
> >   "allwinner,sun50i-h616-uart", "allwinner,sun50i-h6-uart", "snps,dw-ap=
b-uart"
> >
> > I mostly mapped out the basics for all the SoCs for sunxi using the
> > datasheets. I'd prefer if we have a bit more time to do all the SoCs
> > together, and not have to have awkward ordering (in terms of the histor=
y
> > of sunxi SoCs).
>
> I was keeping most separate just to avoid too much churn when
> working on this series, looks like it's merged now so I can try and
> prepare a followup adding the rest of the SoCs.

OK.

> Should the driver itself have SoC specific matches for all compatibles
> or just ones that need different compatibles due to needing different
> size FIFO's for SoC's without FCC based FIFO sizes?

Just the fallback ones, so A10, A31, H6, D1, and A523.

Also if we want to keep it clean of duplicates, we might need to send
fixes for 7.5 to make H616 and A733 use H6 and A523 fallbacks, respectively=
.


ChenYu

> >
> > Here's what the diff would look like based on the current information I
> > have:
> >
> > diff --git a/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.=
yaml
> > b/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
> > --- a/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
> > +++ b/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
> > @@ -51,6 +51,30 @@ properties:
> >    compatible:
> >      oneOf:
> >        - items:
> > +          - const: allwinner,sun5i-a13-uart
> > +          - const: allwinner,sun4i-a10-uart
> > +          - const: snps,dw-apb-uart
> > +      - items:
> > +          - enum:
> > +              - allwinner,sun7i-a20-uart
> > +              - allwinner,sun8i-a23-uart
> > +              - allwinner,sun8i-a83t-uart
> > +              - allwinner,sun8i-h3-uart
> > +              - allwinner,sun8i-r40-uart
> > +              - allwinner,sun8i-v3s-uart
> > +              - allwinner,sun9i-a80-uart
> > +              - allwinner,sun50i-a64-uart
> > +          - const: allwinner,sun6i-a31-uart
> > +          - const: snps,dw-apb-uart
> > +      - items:
> > +          - const: allwinner,sun50i-h616-uart
> > +          - const: allwinner,sun50i-h6-uart
> > +          - const: snps,dw-apb-uart
> > +      - items:
> > +          - const: allwinner,sun60i-a733-uart
> > +          - const: allwinner,sun55i-a523-uart
> > +          - const: snps,dw-apb-uart
> > +      - items:
> >            - const: renesas,r9a06g032-uart
> >            - const: renesas,rzn1-uart
> >            - const: snps,dw-apb-uart
> > @@ -59,6 +83,13 @@ properties:
> >            - const: renesas,rzn1-uart
> >        - items:
> >            - enum:
> > +              - allwinner,suniv-f1c100s-uart
> > +              - allwinner,sun4i-a10-uart
> > +              - allwinner,sun6i-a31-uart
> > +              - allwinner,sun20i-d1-uart
> > +              - allwinner,sun50i-a100-uart
> > +              - allwinner,sun50i-h6-uart
> > +              - allwinner,sun55i-a523-uart
> >                - allwinner,sun60i-a733-uart
> >                - ambarella,cv75-uart
> >                - anlogic,dr1v90-uart
> > <------- cut ------>
> >
> >
> >
> > > Add a specific compatible to identify this fixed configuration, retai=
ning
> > > snps,dw-apb-uart as a fallback.
> > >
> > > Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
> > > Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
> > > ---
> > >  Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml | 1 +
> > >  1 file changed, 1 insertion(+)
> > >
> > > diff --git a/Documentation/devicetree/bindings/serial/snps-dw-apb-uar=
t.yaml b/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
> > > index f380cb0237a9..35555f3bd309 100644
> > > --- a/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
> > > +++ b/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
> > > @@ -59,6 +59,7 @@ properties:
> > >            - const: renesas,rzn1-uart
> > >        - items:
> > >            - enum:
> > > +              - allwinner,sun50i-h616-uart
> > >                - ambarella,cv75-uart
> > >                - anlogic,dr1v90-uart
> > >                - brcm,bcm11351-dw-apb-uart
> > >
> > > --
> > > 2.53.0
> > >
> > >
