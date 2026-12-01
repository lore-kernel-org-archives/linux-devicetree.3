Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796093857;
	b=d9HMHcGWGhHEt1o9ehdi93vGTvU+CgHcDbQ/Zy23pAEWvW9zmrUm+CZbLy90E48YWOHl
	 o9AGrLiH163NklDEGnJatran6YFmOxxP2/Yr0MeiT3Yk5bG4io1AOp/Z7X4EW8uFVRxqU
	 zoREaEbHHcrdhSmxSQ/OVoLs2TNConiDbyjj+b6+T5WSDCZq3JR4WkNaecjsJUr/DBr1S
	 EOjnYOc2WL6CnYeMfBSd8SSqlyA4RQPYgLmfs3acjrTh3BmX37p3y4b9MKrrV/gOzeYEI
	 S9YlE+gQC5dxgLi/NKUszG3rwj85t2rDuidCDOPtPDEPTUJwzemyEBzLC3XKMZQgl9g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796093857;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=dggTIeWDTIjTIfK84MqQQK1Cvw5HilxNSi3ORsSolUA=;
	b=sP9vs4LjhYGfkPBgjuxSrbF2ykcvOo+Fb0wOOLty2UwcTEbijnxk7pppXpfHINdkfMGE
	 KlFFKum1FHFbDKNH28ndWBGrSKYkYgzUFUjOEIOtTgotVGNQpq5YFYtjeFg0ZiqmwLbIo
	 TIUmgwIpGRtvOiuzA7CBCPiIcnOACyyaIH8D3Ekl9/TCBPT1LNgiFobCm32+5Vv3hXcBT
	 bCCkbarvvRnQq0OtMG3LXTl/c7oGV6FbZ7Ls4e5z8C8HnANlTtQ2UD863Ck7OisrL6uqQ
	 h8U4vUw5mUjl2rU35BkEsa+nh9Hp7YGoxKI+eZst0i2pqbrDZe3iEiEJR+dd23l48Kg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="RV8/It41";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EC39606A325
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 02:57:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0EC39606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RV8/It41
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c5198302d38so1100505366b.0
        for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 18:57:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796093855; cv=none;
        d=google.com; s=arc-20260327;
        b=g55aaezk5D9/JcYPUzOfpDFRgzV8/5KgZE9WtkscA05VwSQqo9IhBghbBmpk0nh50/
         1JDoJvieVD+2SKgpA9wffBe14DFeX0VKVaCIDoJp1gzgiD/dFyl//nEGWi8NUOB8dObZ
         HPosyj4veQWUxps7Rb3VW5IrkqBIlJo7D+DdCSnFF8PPZ/Dsv4CqFy5JuQVbrDs13k2h
         LAitUyP5Erz4/WgaL20CixsjaDjIgMJNFWXJRu2OLfE9Ua2DB6KdmVvV7OB1zcjai00P
         ptu+0dlk9d4mXO6txXuXDeATLe2LouU5fAlV4t32f0s+v36qq+z3Uv1uJCxzBD5e77oL
         xGsQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=dggTIeWDTIjTIfK84MqQQK1Cvw5HilxNSi3ORsSolUA=;
        fh=wphK29vD/jAAb/qGxvo9Joctp36ZA/Du00AO4exu6Vw=;
        b=FIHws/iascwe+goutUcTo/koRkHABVfisUTjT9Fhe3EQKHnYnwR9q9S+hGgsc9oyG/
         GAsdo4Fx1myDUQjMzIQW5y8o+ekpBfYdtk+uWzsuUQm1hn6fByWNOCI4NRXnDdrFY87O
         HkVu57XHkE6qZYks6qGC6hyOV2jWYxoOe6f/JoJjKQHpomfpIe271tccONsUl2xRMV9S
         MaX7qr2W98vzqaQd5zGDk/BkSWUWTrOjrth+DQbWPwcGbLgaCEnpHY1+1YAAWnBvFYde
         nchsjGRlGS6Z+G4MVTv2UgfqNn934DD1LHDw0TRGv0ZuBso3qt5JrlQPAdnW+ygSRqRX
         Se7g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796093855; x=1796698655; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dggTIeWDTIjTIfK84MqQQK1Cvw5HilxNSi3ORsSolUA=;
        b=RV8/It41twK5VO2IJpWrdRNhRzBs7Gjw9Ea14wKP9flBePZtHmborHV2dvM/Ozw3wr
         sJ31IUqRLw38c8GzKDmrMtZJqiZs0FlXusi8SmaVGi/xcHyVfmem9tPmHzDzZrIG4xNr
         bmWGMMfYRWaTjUL/HuXVgdtcLWrfGhoyl0Xtmf7+OX5fWg68WfuhCu+ESrJgRr6hxyRL
         kGfPlPJvcL7tZzKWXZ5krbyVS3r9Ek7WegD6Q5jNTXyd9qeDTe3havBW9+CnUXd36GCv
         dU/hGZBF3nEwZnLpx4tNxIo+JhqKi4RSIIL6eeVnz8xCS1M9JriqcbxJ0f5FZgAa//20
         Sw9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796093855; x=1796698655;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dggTIeWDTIjTIfK84MqQQK1Cvw5HilxNSi3ORsSolUA=;
        b=PkUHNv/tbX6gqNJjPqXMrzVbl6csuDGEn8TY7KaQyBZ1YLZMqgeCb5of/TxDL1r5N9
         pUyUmp4zPox58JoEp+zOOUviQd/VBIm3S/clFgMuAAak1fJwRvsBDcgGijuadYG5tP2C
         22OmMkSrcTMWjA1/4hS4Be9dfTf/pDCTYarNiTy6jmH//HZEv3t6U9rzzZ/Gy7c0mMzB
         nQGz9QeFMzvYz5D2AxKY2M7DlG6QGdRpfxs4gCuVSFGBMICOwbo6cwmtIrJ4vcGNa0TQ
         LWx38E2BcddNQar5mCaQse7E2txioRK3SwiRdol/dsVKPveqfuL+cTwdFfxKiOIpV8Hq
         Z6Cw==
X-Forwarded-Encrypted: i=1; AL+hErH9f6PCJiEndpb9h0KPIue3QWVrcpziKRjeomxuZ6BrjW0Y5q0yUnxQLHCXvFoHdADu8ZtTMOu4J8Fj@vger.kernel.org
X-Gm-Message-State: APuU4Z9RehmPJCkvkdI81bQ9VZOIQVlI0fGAEICbDOM6cVUQ6k7IVfU6
	+NRE/wx1xFrjq+4OzCMtR9ep9XFTLskQ4Yr6YYiTR7um22MRaSne8pLCRqpVpyBPh6NckHlEjtI
	HT0+WaiOzN1C7Jhci0n728f77R5Vx0gsFmveyBhHb3g==
X-Gm-Gg: AZFdTZeKK1Xs5LiWxnXAE3NRz/ipgCTe8qOOQuCRtwR4sp2HFoM5BrsLsU/DvsngvSl
	JOoUMHR5RYfRG8jOOpv04I6lxdE5MhzYsvirEIpcpVe5JuZWRqIR6ljyiJGn32CXq1k61VAO8ai
	UhUAfdW93ysPoo/B12xF4N7ivJkevD2oXHAbSaWNNkKd+g4lw80Y6nYkeb9OQLJVNLSJI7fwxja
	1f/mtY4yQk6iPb1qwJ3L2idSYCjsdqLDJyn1E6wcWCfgRovkcVwXjUyeomH5mdoLRBr8GXvc4hF
	lql5jAu6PeSQMopG91a2XL/zX834K1HFjhnqR051Z8OSf1W0nGmG/7CLC+0fq/PO5x6twi/2x99
	mYTl73grL64lQ9wMR5hmWvahMrnyZ3DZ+zd737L8tMjyOE6iiffJK9gdr2A==
X-Received: by 2002:a17:907:9341:b0:c52:1b7a:5e57 with SMTP id
 a640c23a62f3a-c521b7a6537mr285565766b.4.1796093855299; Mon, 30 Nov 2026
 18:57:35 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1796005812.git.zhoubinbin@loongson.cn> <2e9e45a031c4b65e36756cfdf0e575b46ccb34ea.1796005812.git.zhoubinbin@loongson.cn>
 <20261130-rocket-broken-44afed17c091@spud>
In-Reply-To: <20261130-rocket-broken-44afed17c091@spud>
From: Binbin Zhou <zhoubb.aaron@gmail.com>
Date: Tue, 1 Dec 2026 10:57:22 +0800
X-Gm-Features: Aa3M54oahehobbM4jpgygTqTpiWmC_B693QoBa2VOQrIT_g99urlSMtEINBqP3Y
Message-ID: <CAMpQs4L-MO==Dh0PWx6MOO5xfNqU+KYAKXDYDVhD4dXAccQhLA@mail.gmail.com>
Subject: Re: [PATCH v2 1/5] spi: dt-bindings: loongson,ls2k-spi: Document
 loongson,ls2k0300-spi compatible
To: Conor Dooley <conor@kernel.org>
Cc: Binbin Zhou <zhoubinbin@loongson.cn>, Huacai Chen <chenhuacai@loongson.cn>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Yinbo Zhu <zhuyinbo@loongson.cn>, Mark Brown <broonie@kernel.org>, 
	Huacai Chen <chenhuacai@kernel.org>, Xuerui Wang <kernel@xen0n.name>, loongarch@lists.linux.dev, 
	devicetree@vger.kernel.org, linux-spi@vger.kernel.org, 
	Bingxiong Li <libingxiong@loongson.cn>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Conor:

On Tue, Dec 1, 2026 at 1:53=E2=80=AFAM Conor Dooley <conor@kernel.org> wrot=
e:
>
> On Mon, Nov 30, 2026 at 10:33:00AM +0800, Binbin Zhou wrote:
> > The SPI flash controller on Loongson-2K0300 shares the same register
> > layout and functionality as the one on Loongson-2K1000. Add a dedicated
> > compatible string `loongson,ls2k0300-spi` with
> > `loongson,ls2k1000-spi` as fallback to allow proper DT binding.
> >
>
> > Also add an optional interrupts property, now that the driver supports
> > interrupt-driven transfers in addition to polling.
>
> Driver has no relevance to whether or not the hardware can do it, so the
> explanation should use that as a basis.
>
> I assume 2k1000, 2k0500 and 2k0300 all support interrupts?

Yes, the SPI controller hardware on all three SoCs (2K1000, 2K0500, and
2K0300) support interrupts.

Actually, adding `interrupts` is something that was missed in the
series (commit bb8651fab896[1]). Would you prefer that I split the `interru=
pts`
addition into a separate patch in v3, and reword the commit messages based
on the hardware capabilities?

[1]: https://git.kernel.org/pub/scm/linux/kernel/git/broonie/spi.git/commit=
/?h=3Dfor-next&id=3D46764ef4de201e0de647bfa35f018d30fd80d3f0
>
>
> Cheers,
> Conor.
>
> >
> > Signed-off-by: Binbin Zhou <zhoubinbin@loongson.cn>
> > ---
> >  Documentation/devicetree/bindings/spi/loongson,ls2k-spi.yaml | 4 ++++
> >  1 file changed, 4 insertions(+)
> >
> > diff --git a/Documentation/devicetree/bindings/spi/loongson,ls2k-spi.ya=
ml b/Documentation/devicetree/bindings/spi/loongson,ls2k-spi.yaml
> > index de9d32feadf5..8a36dbece788 100644
> > --- a/Documentation/devicetree/bindings/spi/loongson,ls2k-spi.yaml
> > +++ b/Documentation/devicetree/bindings/spi/loongson,ls2k-spi.yaml
> > @@ -19,6 +19,7 @@ properties:
> >            - loongson,ls2k1000-spi
> >        - items:
> >            - enum:
> > +              - loongson,ls2k0300-spi
> >                - loongson,ls2k0500-spi
> >            - const: loongson,ls2k1000-spi
> >
> > @@ -28,6 +29,9 @@ properties:
> >    clocks:
> >      maxItems: 1
> >
> > +  interrupts:
> > +    maxItems: 1
> > +
> >  required:
> >    - compatible
> >    - reg
> > --
> > 2.52.0
> >
> >

--=20
Thanks.
Binbin
