Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795994864;
	b=EZRDLFo+byE54m23OS878s1qf+zUKzP7yczMLrykavLWqWwSjH7t5d6czuIUSeJYfMFx
	 tvsnNanyjLMUL91265PATvJv6leXFHyaVozCJSKcwQ3AT2h/UN+05aXaX0HMyuoO/HM1X
	 C5/ynqvywPf4X60Q1OijOUOtjs2hCkjo5KCG64neFsbtVNDZn6U+HYfdlsSfkRzDnuk3j
	 lqrXETATPC4jpAGtCdZrM1TmJFk5VfKU7rGZ+TAb9efgsZ7L6Vmuq02oVJ+sku4BlyDfL
	 yD8bEX/vC3gzl/kO2UXKTOczZzJlgRzwI0y/uDBx/qYjoFsJBbwrhQdVZV3T2bUar+Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795994864;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=bhTDThRTlFNpVbNwnjSSjfWsWs51UEhB9tlfgJZa5/0=;
	b=ByyDvKMmh6pcKzXsvpznjBzzW1/OlmZ+GtFMHwETUqa86lxn69hRKLZbP2RzHLz12p4J
	 ZJFQ51XFZiRb+ypOqqZcQyw1LmKpQjCUpP1yZX9Cw8KdLJoaJ86pi97figcdDrTjsNA5y
	 1oS94qad8Z1H17wzA0y4QVaX5xz7g5w2Xkv6O5cWrdXlCD3M7QuFVmWW/AncgvMBgyuGL
	 u2iyvwTm21Gz23m6BYCORP+k7LDmwm3bqd4RezkAkGZAIOXwvBlZJttIM3pkF7aGDdfAC
	 vjhYM6LgHeGD3MpUc3MCk4Weo7TpStt9dCbJNtmU+MD45/1kb83yi+92P94f+evK+IQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lyeHCRuv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.177
Received: from mail-pf1-f177.google.com (mail-pf1-f177.google.com [209.85.210.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0638D606A329
	for <devicetree@vger.kernel.org>; Sun, 29 Nov 2026 23:27:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0638D606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lyeHCRuv
Received: by mail-pf1-f177.google.com with SMTP id d2e1a72fcca58-8b2382bf051so5005451b3a.3
        for <devicetree@vger.kernel.org>; Sun, 29 Nov 2026 15:27:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795994863; cv=none;
        d=google.com; s=arc-20260327;
        b=cs4Dkzx5AbyyWa2mnuY7CB1+b5bBEZwja+QqBSKckdMwk++lfr7AGE5KhfPSY6pMQn
         9dyDr5aSKHHwQwT1Tmzr9FLONfPJk30rfnt+WG9t8dNXAtOK1n8KH54WwlGfIYWkZ1UG
         O89suedDltlwWZS/leV9DZrFbc09ijsE87rP0sXWwqhVHLNWk6k9amgS2sC16lj6lhFU
         WuawU4WckSWY2OlSezJDlxnhzcot97e3UTKot8rfKUi/MMizNTqaglwL4khXEhGm6j7R
         Qrw0Lz2AZnBbpqQxT4iLvOx/1VHA5LR5ZhP5rlLMH+CBilqopxA0iJ5q+GNDBw30eE+u
         VfZw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=bhTDThRTlFNpVbNwnjSSjfWsWs51UEhB9tlfgJZa5/0=;
        fh=SoKj5A/41IxuPd871eauEhLH5BeSgRE+YOnC/CF+9y4=;
        b=sdlS+OBujw1ZtaKCzYlFmQUDmub98YmdTXSL11sVKrcGgPz18RDW45o14txsOHSIsy
         RxMyJwVmunYqFN8Lf+9bdQKYbqy3SgCuXwLdCLvX85NKhw5232ymUPdmDlaJBHWFV2b5
         n+sK6GSsOfXJjXwVlhusSKcDnmyxqJ9vBIe9c5GJGkxrABGJcis5Ch2+uFCqoVu8bvDJ
         mKRKbI5ImyLNYhIJVaFaXW81Oa0gTCbZUI56waNxgoui3nyZlX5X/9dkCn9N/0I21BD0
         iCFMqxNG9X2SB0WrDctEIJEdVIV6RT31gwOEx1maq0CseHSzj2uL5mGTgVEcu6TEkbuv
         h1yg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795994863; x=1796599663; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=bhTDThRTlFNpVbNwnjSSjfWsWs51UEhB9tlfgJZa5/0=;
        b=lyeHCRuv43oy/QOPMT2MOAtQ/LRe5wYoPy0mxDCMtod/X172QvVjaRpQ6ecQe8szB/
         1KfK7eywbS42IZcJn77zNZC/wC8DBad4rupHqelKrqwSfqJRfQB1rLQwQvlZNYG6H6Ec
         aNfur/sEj0y3gnfSK1Cjxsr5k1c513kjZFhNjmZNIROtiuJRWTmeVVnBrcPQaWv59Hw/
         dk/bSfHRgDEnVV442gdnh3n7LXpLAThzzKJJHjmqyVJ6aXnc5jUEP2KtMzC1/z0gbVeS
         bsoHb5VSGZaG60uId8dJ2r0aYcaYjbVgdJXApB+0tosa2Na+mJNizmvX7yjnE9PXjp/0
         /WEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795994863; x=1796599663;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bhTDThRTlFNpVbNwnjSSjfWsWs51UEhB9tlfgJZa5/0=;
        b=NfMc+ef3CrQc6EWBtg/5vz0KhI53bf0T6LgYW6CgIPx1DBY4CWk8QXDIH9e16d68ax
         Jo8ZnDZv9ZVct/y1oiU4RdPG6YKxl3fIJm6ekdL56obruy0dYYKTRdwyr7c06NUzMQqP
         SizEEeaotO28gj3cO84H8asL+mrXjgMxm4m43SC5P4NL5y6xzg+E6yIODVfM54qCnqUC
         ay1tz3ZtAAgT0y/atWWlIuvNCnt6oleTAJKRxrPRm6m53x8mJmbR237JC0aRsOLZhWC4
         YaZ1BAn/RZiuzlzNfjqk2fMvJ6CSI7aoXXL2xx36zsHI3SIgxBYRQv1zYEGRbnO06bet
         NKnQ==
X-Forwarded-Encrypted: i=1; AL+hErHyLkEMnUUQBqtTMhRw5yzAly7P/6R93JW3kwmkQxJt3/bCb5BRmvl/8xx0v0lVmYvxjD+JDggEHVtg@vger.kernel.org
X-Gm-Message-State: APuU4Z87kwSiw7McZ/KEpIcRJDOMt/pz4BhFcPgA5iRlsdw5nWaJ4q9l
	nyotRqn9EhC3x/GFWAplpSO3dYy7rADb89F8xTgpEZ+7E1Bm2z1ldggDVL+U7K+4STPG9dJ3E+t
	kdjDFijtfQYpfITd1abgyVtss2TANqkM=
X-Gm-Gg: AZFdTZfB2ahQk5KhPbP7hjGHpG12YCM6we9k6CjwUED1U2/jYQ4wT2BRxqdMRXnHzkY
	q1Cjj+msE6p8TGqoQRwSRtVYKuyKWLo0Kvh/KbcgKSvwTe4zkFOZjmxP4Mczv1497mJx0pVYKkd
	pMlTJXSGAgowmTINVCGZr6igCHSn/Bm3YnVgCEoWyMwT0ng+uGUb1JchT+9/urM2Jic12tk8RgG
	SJMg5sYN+ES6AuXE42UceF4YLXJY0dGaD3wQKC+0D7LuEG7uB7hlFTHOEh90Gk9HMQJ0jigYvRI
	XE3M1l7U+qt1UNmWlONh11Wmn+d+LZsnK7r7lRz/SP/NN6lpAwyzuoirFT+qHFoUqflLnO4D8t9
	EO0luIBbd5EhZjSPOeHruJF8gCpcx7G1lGMV8Qyt9xyH548JTHeMt
X-Received: by 2002:a05:6a20:6a05:b0:3fa:adeb:3986 with SMTP id
 adf61e73a8af0-401493a669amr37314891637.7.1795994863099; Sun, 29 Nov 2026
 15:27:43 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261124215048.42074-1-pmazzini@gmail.com> <20261124215048.42074-3-pmazzini@gmail.com>
 <49872d49-ddcb-4cd9-b4a5-ae6ab95e115f@arm.com>
In-Reply-To: <49872d49-ddcb-4cd9-b4a5-ae6ab95e115f@arm.com>
From: Pablo Mazzini <pmazzini@gmail.com>
Date: Sun, 29 Nov 2026 23:26:47 +0000
X-Gm-Features: Aa3M54qu5Xac36jYYrXFRy3v0DQ91EGXTvDrN4_dHr_Yt7Y3vfSpkLqbpvqcht4
Message-ID: <CAAxh=jvgZ78nFb7AQ7TsrXFus1BNuahnrQAK5f5KezDk17SpPg@mail.gmail.com>
Subject: Re: [PATCH RESEND v3 2/3] dt-bindings: pinctrl: sun55i-a523: one
 interrupt per implemented bank
To: Andre Przywara <andre.przywara@arm.com>
Cc: Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>, 
	Jernej Skrabec <jernej.skrabec@gmail.com>, Samuel Holland <samuel@sholland.org>, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-gpio@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-sunxi@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On 11/27/26 15:01, Andre Przywara wrote:
> I wonder if we should have a Fixes: tag here? Pointing to the revert?

Yes:

Fixes: 11f25ac56372 ("dt-bindings: pinctrl: sun55i-a523: increase IRQ
banks number")

Thanks,
Pablo

On Fri, Nov 27, 2026 at 3:01=E2=80=AFPM Andre Przywara <andre.przywara@arm.=
com> wrote:
>
> Hi,
>
> On 11/24/26 22:50, Pablo Mazzini wrote:
> > The A523 and A733 have no PA pins, the A523's PA IRQ bank is not
> > implemented, and the driver no longer counts it. Go back to one
>
>                     ^^^^^^^^^^
>
> Just for the records: some Linux driver implementation is not relevant
> for a binding. This (or rather the changed, but undocumented semantic on
> how to count the IRQs) is a breaking change, unfortunately (and it's me
> to blame), but I think it's the more sustainable solution than the
> existing one. And since this is a revert, it's somewhat confined, and we
> can backport the Linux changes to mitigate the problems. The A523 IRQs
> were broken from the beginning, and my original change just somewhat
> papered over the problem.
>
> > interrupt, and one debounce period, per implemented bank: 10 for both.
> >
> > This reverts commit 11f25ac56372 ("dt-bindings: pinctrl: sun55i-a523:
> > increase IRQ banks number").
> >
>
> I wonder if we should have a Fixes: tag here? Pointing to the revert?
> It's somewhat debatable if that makes sense for a binding patch, though.
>
>
> The actual change is fine:
>
> > Signed-off-by: Pablo Mazzini <pmazzini@gmail.com>
> > Acked-by: Rob Herring (Arm) <robh@kernel.org>
>
> Reviewed-by: Andre Przywara <andre.przywara@arm.com>
>
> Cheers,
> Andre
>
> > ---
> >   .../bindings/pinctrl/allwinner,sun55i-a523-pinctrl.yaml   | 8 ++++---=
-
> >   1 file changed, 4 insertions(+), 4 deletions(-)
> >
> > diff --git a/Documentation/devicetree/bindings/pinctrl/allwinner,sun55i=
-a523-pinctrl.yaml b/Documentation/devicetree/bindings/pinctrl/allwinner,su=
n55i-a523-pinctrl.yaml
> > index d7d0ba32ced4..c04b04acf6e4 100644
> > --- a/Documentation/devicetree/bindings/pinctrl/allwinner,sun55i-a523-p=
inctrl.yaml
> > +++ b/Documentation/devicetree/bindings/pinctrl/allwinner,sun55i-a523-p=
inctrl.yaml
> > @@ -36,7 +36,7 @@ properties:
> >
> >     interrupts:
> >       minItems: 2
> > -    maxItems: 11
> > +    maxItems: 10
> >       description:
> >         One interrupt per external interrupt bank supported on the
> >         controller, sorted by bank number ascending order.
> > @@ -63,7 +63,7 @@ properties:
> >         bank found in the controller
> >       $ref: /schemas/types.yaml#/definitions/uint32-array
> >       minItems: 2
> > -    maxItems: 11
> > +    maxItems: 10
> >
> >   patternProperties:
> >     # It's pretty scary, but the basic idea is that:
> > @@ -133,8 +133,8 @@ allOf:
> >       then:
> >         properties:
> >           interrupts:
> > -          minItems: 11
> > -          maxItems: 11
> > +          minItems: 10
> > +          maxItems: 10
> >
> >     - if:
> >         properties:
>
