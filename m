Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797540017;
	b=mT5NhQ7YdZppgglYHqPZMumG6prlIBWcjRUu4FWGIXXMpExBCjk5Mnej67zZWVa80h7s
	 7qYRsvllK1UH2fzUmyI7yMvMlQhSyt+lGQIXO0IqhT3cSMLD7Q9kohLSIhrHp4l+y/hKl
	 mDW7FsXgPQSAxqd0m9H+ZmY41aQ+B2GhJisyXmZkE9aId3koIAECRaBwVH7ij1wAxSx1e
	 E35AFC+IPi8aUnDrf8xjZ+MvgXnvYQxYXDY424powZ3Peudjm28RH/051vGsZEcmG5hxH
	 jqySrqWQxaY0aIva3OqdmRbqdtHhaCoZ1pjtEbiWLSZeq8ZRGZLNuLs9MZTSOSYEVLQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797540017;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=2kuu0C61k59pRCtI0i4jVLDjosgChY1JBnVz6x2Vc24=;
	b=NNdxS9KTJ2QlIiP77lH4/J17wjnmWMkkiQKfjcF48uIfxJvpOUDqYIwhY6amJkW1Yage
	 /6c1HwYsp3ZBGLDvd3afFYCXbb/mAzF6gV2Kpu5XnEu6101iicbm3TceeBtkvq+7/fICO
	 Gw1n3ib1etbEKgqYEiMP2utChYu4Zq9g2H7vIhyjGccZVoWCUagH4+SIBoF25N1Hp7rWO
	 mZ8ogiAQjDLA/BBUbWbVx5Cy43jOQ1e4MXSYquF6FGjL8+bYum3kUfzaQzGXw/GAjDQ6M
	 UCQo38qClFk7YdAnoPkFnDMnKtlgzu6esNNkE/i/iC0KSJ0lZsFLv/nUKKS1d1EKiuw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rI7yBAP2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.175
Received: from mail-vk1-f175.google.com (mail-vk1-f175.google.com [209.85.221.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4882C606A31D
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 20:40:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4882C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rI7yBAP2
Received: by mail-vk1-f175.google.com with SMTP id 71dfb90a1353d-5f04cf66b67so390549e0c.3
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 12:40:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797540015; cv=none;
        d=google.com; s=arc-20260327;
        b=e7z2w1NP5ryZEPpD4+3eHWaqrsw1bbZYzGemjbp/U/lfQk1neFP3revsvFuJo9Xc64
         RbyE3mrjsgTuhCMyoye31cA/CAU7Cnv5XFlGznbJqy4w/QUrdH9aa6XGnmXm5e2rTRd3
         2UNhOpGLGpxCVvrdJOBBF8PJe1Qfn3gLjmef3602O9yOj4yFGijiXKBuubMVNIRaVTaK
         hJkEouqUjGjFe50UxDzsUVaAPl4XtTtXq0Wqelsc9ODNJiSQv1VGouNBKB5gTe3pz8RS
         W5+SgnAbmnKZQ2U22jmwElrKLGpAvMEf9OqfS7CaBy5RyJlVxIWBG1kyRADQvm1qY+tm
         gdZg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=2kuu0C61k59pRCtI0i4jVLDjosgChY1JBnVz6x2Vc24=;
        fh=ytARwJNfR7MPvYWqsgiaSdvViggdu9U1KP4nx1NYKks=;
        b=JiHvW1y7Mt/vvkHUBUoy7QU/EbW5xeEIiBlLt4MFu5q1g7jrSKfi6kHLa3qLCu84Lf
         qBZqHry6BeElsTglYKOjSmDLkh4DLxo9wqApd8ZEd+fVr/j3DDP1IHOft8PoYRNb0hT4
         6i5cfvOeJuqVNa8wgu28s5Xo+kwOUO+Y//bd07+guqx6ndrNwM1y6q65Rg+r2nUqyr33
         xGH7CCmmQymiABxzHj92czzLegYEjMd1L7U8OaTzOIvcY7hCpVc25eNC6MzT10FEEndp
         e1zdG0BnY8WvnxCWH2OMuhm9ICdvO+1mUKOdraxmtv5afjmalOVWekaUYAMcXSVpV8Qo
         UiMQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797540015; x=1798144815; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2kuu0C61k59pRCtI0i4jVLDjosgChY1JBnVz6x2Vc24=;
        b=rI7yBAP2gmBXkBUjrr6X+wOGtRtIz/GyyHvl4EIAT2ryK6GwUs30xJY+pTL721I/J1
         PPKfBRhtMnpSS5TU+Tq8cBRKKqW753OXEuLaNgn0UqGeDaLlnj3cE6ioO0dcnCNyI9cL
         FGkLUzaFBErT5KvPx36KJK8vvfQEP/d7aS3XWby536FCpXyxI3GLu9wxPzZwTHWh9Rwb
         KMq8qBpGyRL2rw4tdY0lNc+f3K01phdrqSKhAkM5K+c2v1LUF7SiBrNv3O01MQdEcfuU
         blhffzIbJY6U5WO4ZoOgoO5hcraSbTCA1NuOzSSXaIxJilHZl/ytBCndbN+WQo5uCZOP
         qI1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797540015; x=1798144815;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2kuu0C61k59pRCtI0i4jVLDjosgChY1JBnVz6x2Vc24=;
        b=iY0FVX0+796UFRi19FKaukNVkdMgsxk0RsYfdeTImEgTcmT6wpyfH0DTTVZrzO1r5+
         Yu4AOgVxHNjYcZqCNbMQrAQ3DWmVjmGs/gQWnNNCZcfOedoIm3B2UFP3R2iRIu2leyd5
         MV5/MddEXi4zHROUnLBIR8i+XgMtdjOkc1OwVOgPxbpw2u4IfN0zelYAMUFU3xpd8Eil
         L99xK9K8oF5gjuVKcM2BrjpAvd9pRL0v6pCT1k9KP1Zg9cMx1lNL6OxDWBR9oGKonSRn
         t+eDSFFUDkmURJt1OPuXdZa7I2aeB8yVek2kfpHImZS3px0jVxMA/zUleur98kAIiXL8
         tcIA==
X-Forwarded-Encrypted: i=1; AL+hErGUWa3evpbUaapW5k7vQA8WTjZkg5R4CRkz1l9fkumqMgfbsRsPha9O87TtKCM94i0l3UYQZpJH/E6w@vger.kernel.org
X-Gm-Message-State: AB4q+uEy7PcWGj0l+3wG5mWB4bDr2ku+G6vTH5CJNjSLkreOQIbV8VZG
	Qm2Qattf3Un3kTXmX2C3TS5PjNer8Pe1eRRbd5+myogNPgdgZhVcG37ld92taub7ANI5J/MtAed
	eH0HAvdWp+PufhySEXvJNjKwBVZvJlG8=
X-Gm-Gg: AZFdTZcDEYiCzgUE5gCd52wkHTJie8H0Kj2YNO1ySRc4pBL0ej/fllBoV79gIVLoFvz
	txOdP2N9OAST6tHeeid3Z05uFZS4zY/dKE4pCjrHOivqnZFbVhDzGFYsflWUUK3BFLqQ2qOBgf4
	RTldg6Sq/1Ud1GOAHH2W/3QIDceUoUdsjxI+92QLKi33CO2piABdAuIR0IRpVYLBcTyQtbGR+h8
	+x88K6/rAecVJdu+1ReXPl8h7XpSPsMteCAkNpkvLUGEAEWbrP8c4P/x5rTp3vpMTiHf6Jvotku
	ERXVJ/GMh0oAvKtplrrdDNN4di4D076o8LV9ONuL9dDpykkdQH8w62ACVNXj2Og82Q07/Yni+go
	xnmrSeAU/pdFmEX1be3pKMCIKbaslk8HpfuhxjcBv3Xu8+iYbYmFJLVYXem54Ac9DJ8NI0y6LHn
	ulVno4+OZ0a3Bc+CvTTzGAxHaxbpuO4oo4au21Y7pSoyoc9LcwS3OR4p244V3HAVwL4KyHZw/C4
	3paXjs3Sls3yzxIcTy7IxKp4zDGoJRLTybBu7ins08zr8W3qF1E
X-Received: by 2002:a05:6122:ec6:b0:5f0:3a96:d156 with SMTP id
 71dfb90a1353d-5f1bfb65087mr1768925e0c.7.1797540015202; Thu, 17 Dec 2026
 12:40:15 -0800 (PST)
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
 <20261217-submit-h616-uart-fifo-v1-v15-6-61903c94db4a@gmail.com> <CAGb2v67wHb7FO5Vdg+G0o7N=HLtPY5+5A6w_G==1CB8b71Djqw@mail.gmail.com>
In-Reply-To: <CAGb2v67wHb7FO5Vdg+G0o7N=HLtPY5+5A6w_G==1CB8b71Djqw@mail.gmail.com>
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 17 Dec 2026 13:40:04 -0700
X-Gm-Features: Aa3M54phfNFWBdfQhZ4X7ymQM-5pPDc6gHV4E4AexVKvKHhanjjp4myNbJTHT_g
Message-ID: <CADvTj4qM=XGUOaAdNqZFAY1dpPbkZk9K=79MMLBE2Qa7E5uhSw@mail.gmail.com>
Subject: Re: [PATCH v15 06/12] dt-bindings: serial: snps-dw-apb-uart: add
 Allwinner H616
To: wens@kernel.org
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

On Thu, Dec 17, 2026 at 12:29=E2=80=AFPM Chen-Yu Tsai <wens@kernel.org> wro=
te:
>
> Hi,
>
> On Fri, Dec 18, 2026 at 2:58=E2=80=AFAM James Hilliard
> <james.hilliard1@gmail.com> wrote:
> >
> > The H616 UART has 256-byte transmit and receive FIFOs, but its DesignWa=
re
> > component parameter register does not report the FIFO depth. Its option=
al
> > register layout also differs from the generic DesignWare integration.
>
> I had my coding agent go through all the datasheets I have and also did
> some testing on the boards I have. It seems that the H6's and H616's
> UARTs are the same. So this generation should start with H6:
>
>
>   "allwinner,sun50i-h6-uart", "snps,dw-apb-uart"
>
>   "allwinner,sun50i-h616-uart", "allwinner,sun50i-h6-uart", "snps,dw-apb-=
uart"
>
> I mostly mapped out the basics for all the SoCs for sunxi using the
> datasheets. I'd prefer if we have a bit more time to do all the SoCs
> together, and not have to have awkward ordering (in terms of the history
> of sunxi SoCs).

I was keeping most separate just to avoid too much churn when
working on this series, looks like it's merged now so I can try and
prepare a followup adding the rest of the SoCs.

Should the driver itself have SoC specific matches for all compatibles
or just ones that need different compatibles due to needing different
size FIFO's for SoC's without FCC based FIFO sizes?

>
> Here's what the diff would look like based on the current information I
> have:
>
> diff --git a/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.ya=
ml
> b/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
> --- a/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
> +++ b/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
> @@ -51,6 +51,30 @@ properties:
>    compatible:
>      oneOf:
>        - items:
> +          - const: allwinner,sun5i-a13-uart
> +          - const: allwinner,sun4i-a10-uart
> +          - const: snps,dw-apb-uart
> +      - items:
> +          - enum:
> +              - allwinner,sun7i-a20-uart
> +              - allwinner,sun8i-a23-uart
> +              - allwinner,sun8i-a83t-uart
> +              - allwinner,sun8i-h3-uart
> +              - allwinner,sun8i-r40-uart
> +              - allwinner,sun8i-v3s-uart
> +              - allwinner,sun9i-a80-uart
> +              - allwinner,sun50i-a64-uart
> +          - const: allwinner,sun6i-a31-uart
> +          - const: snps,dw-apb-uart
> +      - items:
> +          - const: allwinner,sun50i-h616-uart
> +          - const: allwinner,sun50i-h6-uart
> +          - const: snps,dw-apb-uart
> +      - items:
> +          - const: allwinner,sun60i-a733-uart
> +          - const: allwinner,sun55i-a523-uart
> +          - const: snps,dw-apb-uart
> +      - items:
>            - const: renesas,r9a06g032-uart
>            - const: renesas,rzn1-uart
>            - const: snps,dw-apb-uart
> @@ -59,6 +83,13 @@ properties:
>            - const: renesas,rzn1-uart
>        - items:
>            - enum:
> +              - allwinner,suniv-f1c100s-uart
> +              - allwinner,sun4i-a10-uart
> +              - allwinner,sun6i-a31-uart
> +              - allwinner,sun20i-d1-uart
> +              - allwinner,sun50i-a100-uart
> +              - allwinner,sun50i-h6-uart
> +              - allwinner,sun55i-a523-uart
>                - allwinner,sun60i-a733-uart
>                - ambarella,cv75-uart
>                - anlogic,dr1v90-uart
> <------- cut ------>
>
>
>
> > Add a specific compatible to identify this fixed configuration, retaini=
ng
> > snps,dw-apb-uart as a fallback.
> >
> > Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
> > Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
> > ---
> >  Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml | 1 +
> >  1 file changed, 1 insertion(+)
> >
> > diff --git a/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.=
yaml b/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
> > index f380cb0237a9..35555f3bd309 100644
> > --- a/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
> > +++ b/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
> > @@ -59,6 +59,7 @@ properties:
> >            - const: renesas,rzn1-uart
> >        - items:
> >            - enum:
> > +              - allwinner,sun50i-h616-uart
> >                - ambarella,cv75-uart
> >                - anlogic,dr1v90-uart
> >                - brcm,bcm11351-dw-apb-uart
> >
> > --
> > 2.53.0
> >
> >
