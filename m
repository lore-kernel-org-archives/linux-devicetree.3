Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796671716;
	b=bXvb9H67SEiHSfljwpJKTTI3UzS6X67i6b0B1sQq1c4CDZXDwFFWvKQkvxEFAugM18Qf
	 2Y74t6NAAQsO8ppp2I6H+6FaH8+OdmzUVcu59bm+u+HFXudP2vyGIGySSajGSmNjfvR6v
	 lvio8GcBg4Lh+a+CD9Ag4Km3GGR/4z9ZmlNSNSI74tUFNx/bLi68Q1srH8noW2jyI1mxC
	 z8pT/pFd6vxWmVy/n4SGm4DJXJBXLEC3tMKFRJnJ3w+MCPmGCGDKlLZMbmzzdPOLIy2v/
	 maMTh/UXCB1HkMKMXMsMRKKb6wFofwOjiPMEylB9I/8MWMCnBVuGIW5ixj16zeTRyfg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796671716;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=FJJJYZIvYuI/8RU+In8PuE1l8qxMQSMEOWxIsnWcW7w=;
	b=D9PqWCO65R+hXwzfUmrMdY1biYWIhJtaSlaKkooDUUsgx533A9h6bDlAKUwbHpIEQH0H
	 I7D//RIZ13kTkBtXaKZNksb4xsYS8mWJ3cHjJvwwIWH8v5I2wFWfsSr7xaJXsg6IYkm1h
	 D3yiExeMJVmaJZPvLoZ1aECInU9EsrXw/d7x8g1E1fHONy7pFOcAsmg879MGDBv1GhoYb
	 NQEfzgWzknP9P7GLk8ldrwr5bgf+PNU69K1gn8YowlPl35Qr3wG5JlmiYluM55+j0IuLR
	 xOTmAta3QHhYs72RtY/CoH1QNXnIIqtKC14hF7OKliMWal80/q6bcRh4YOLqxwy5aQg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WNLEpsR9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B80B2606A333
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 19:28:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B80B2606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WNLEpsR9
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-385c497bf94so3034055eec.1
        for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 11:28:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796671715; cv=none;
        d=google.com; s=arc-20260327;
        b=nYv/wpXmd6OcwN2Aqs8nLj2PK9h98jLieBET8brVMcM/PelMIeuzl92A2XbITyr5uB
         IOoAQ5mf48R31MgRdu7UAqG563hqyqo8rVPbOKONNzAQy4hQtiYbYCqgCFk49lv5hVXI
         UE0dOIfKcw7LvnBtuYjOUdl0hLOInESxo+aUzPXXUYfl1WNwck1w1QbH0hIoPy07J5cQ
         g0XatFKHSBR0KqbQQtXW/U2T15XrOUCs9MPS6wXq9oqzOOaZSn52NvKu43A4R9FmW1Xr
         tgvqzTStbKFsK7qNH1FODCgE9ScV/fXgJ3cO9lmEEDFD1dH+3+VBa80jjqunxyytUPGr
         +Ukg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=FJJJYZIvYuI/8RU+In8PuE1l8qxMQSMEOWxIsnWcW7w=;
        fh=gtR43qfCOfn0z205y8HW5DTYzQoF5g8o7+sBArV1HYE=;
        b=RS2Lz8FfoW2sMRJeSL1Waj2BOpf6A+O6nxCQLHceZpMNGPTEM/4vE3LpX38FLNOQqX
         UA7H/re/a2TRm13sjanrmYLLBHlTGkLLI/rxjn8tuqNQ5/LBgDRPlTIxzG78SlD3KOZf
         FcKIojwL19QNOQMILSyQ/BlWTFlinKA8/hY5Y+LzmzSH4VPfOGKsSFH+bhqBIm0hnDqG
         FmuFN3Kowo8zXhoNrVxEv7vuALSRRDqxwBImr4yMlsZCSj8sXzDLREwKyn5H80x3yl7T
         XiYYAjw2R99zrQis+K0s3ux6BlobmqyYXd+CJwb7biXTJSS0Lsh5auFq4Qqa69g3SSEa
         Jo2g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796671715; x=1797276515; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FJJJYZIvYuI/8RU+In8PuE1l8qxMQSMEOWxIsnWcW7w=;
        b=WNLEpsR9zXjDCPu7yppRbidInmZ5OIbnIYSDJx7PGp8ltwy5Caas8VGqWiwce/xFuw
         eJ7hPSYKcVoLHW9o1A2ScnOdoZhQzzhGJB+iu6jtIVFD7p9nvxogunZfWSpqQrKw4/t9
         ZNgrnhuztj6Ps8gNS3pf97Z2cL/muzOuivBPisoJr8OkuQQz9jRfMkGoZD+sOR9Ua7Ia
         X2MiPUfCeDqGlGGFO7OdcinEyfvX4ZCVJljNY2C+JIn4yI3vdWH36afG7js6fnj/QnAL
         1P072Kgo9hKLrRXogH+et6suh6lhCkj5r919mYolaz6rz66y/7zZGSK38UKfXALs+7Lm
         mPzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796671715; x=1797276515;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FJJJYZIvYuI/8RU+In8PuE1l8qxMQSMEOWxIsnWcW7w=;
        b=atv7zZsOyhkCfgiRgQvOv/oUU4e/j545XGWR74HtiT66CGEznx6yhEx5GXrZOjdx/O
         ArCOR6HhG42fy/zfHmm0Huo/TLpizqP8lVmu1mGi5wNQhLncVPTiRdPQ6BdbUYCbab9X
         nAwb/PoczuD5ZQ95aTmbX2GZlSCVvPCFYQak+te1RHKCrKaqaDgBH3sz6uPFqysy6Q4u
         pMpEiNrFhIpMV6MegFhPTjqPXsM06vcibJa/Yb+9hYO2JtR2Y0hH1e7HjGIc60rzceJ4
         AesGUkh21g+kHxPPLlmMqztUNrlzr10k9QyEnEhxvDxKxO1hv9ib6L/vuzixKcr8JxSW
         GeoA==
X-Forwarded-Encrypted: i=1; AL+hErFhy/Emou1hm/Bsss+xlbYFPyq5tx8rRs8J9wLTWRQJ8QUD+RAEjwwA4cwNehgrv++FPU+dKHu6LvfL@vger.kernel.org
X-Gm-Message-State: AB4q+uEeUU1LZ58wCn45lSpIRaM3ICWgz3NvTK6DI60li+g/oKAYOLRv
	dgbM7sV9Ia5lXzR04KWCQLQv7Jqf+FTfJ2UnEbLJxxlvf8SkQz5dderX5DC93teT/wcobDBHWgu
	Xj2JSRkYYF9gzQXwrq9I9FdmZcZpEq4I=
X-Gm-Gg: AZFdTZdedNh4X2gT/EtSdtc26Pn3LMJkZRLIpQ8IZP1FrV8YyME011LXLs8k7ujPE26
	NxYdNYp2hLVoioZ2tch0je7BJazl9bxGObdWRePwJJfKXKvpEGaP7k/JnlvoTn0uiY0cB3WYRmy
	3Ha5z7vsp5DAqbQYOfSUlOGOFx5jKAjJlZ9oaN6QeGwXYQ0sTVDEN/HVQN8P6jo87BV+YgX2WzX
	Y4o5uireQQ1uexaIKw+kR+A6qgiMKBdVHuWI/whnKqZIYnZeOEP2ji8Ed2ZoU2X7uqE18V3g1lf
	kIMDrBTRL1tnRvwjwnwPzPxaQv2B0yNft+CDSeZaBy30wI8OYBXR1cHR4CaDigRb3NRCcxi46nO
	ks9OvMrSuxqssu/NJVgoiOhqOSow2ljnT+7jonlt7FSUK5oBPZ9AKQxpo4RU8Kco4FELJ2z5tcQ
	NPzhrprVHvPPf9OkfHDf3v+IfMIZ7INA==
X-Received: by 2002:a05:693c:41d7:20b0:387:6345:48b0 with SMTP id
 5a478bee46e88-38763454b30mr9211878eec.31.1796671714865; Mon, 07 Dec 2026
 11:28:34 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130114155.72920-1-clamor95@gmail.com> <20261130114155.72920-11-clamor95@gmail.com>
 <20261203134100.GA2375065-robh@kernel.org>
In-Reply-To: <20261203134100.GA2375065-robh@kernel.org>
From: Svyatoslav Ryhel <clamor95@gmail.com>
Date: Mon, 7 Dec 2026 21:28:23 +0200
X-Gm-Features: Aa3M54oH3fIYhwj6L7lWfC2fFT1hosy9F1XrpDrAdTnGpSM1RypASyAK6HEwR60
Message-ID: <CAPVz0n0VNW-ovCRB6=iZjDjC7HJLvEqnRiM0Y7cNQV22__vKYA@mail.gmail.com>
Subject: Re: [PATCH v9 10/13] dt-bindings: display: tegra: Document
 nvidia,contiguous-rgb-pins property
To: Rob Herring <robh@kernel.org>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
	Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Thierry Reding <thierry.reding@kernel.org>, Jonathan Hunter <jonathanh@nvidia.com>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Jessica Zhang <jesszhan0024@gmail.com>, 
	Mikko Perttunen <mperttunen@nvidia.com>, dri-devel@lists.freedesktop.org, 
	devicetree@vger.kernel.org, linux-tegra@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

=D1=87=D1=82, 3 =D0=B3=D1=80=D1=83=D0=B4. 2026=E2=80=AF=D1=80. =D0=BE 15:41=
 Rob Herring <robh@kernel.org> =D0=BF=D0=B8=D1=88=D0=B5:
>
> On Mon, Nov 30, 2026 at 01:41:51PM +0200, Svyatoslav Ryhel wrote:
> > Document nvidia,contiguous-rgb-pins, which describes the type of panel
> > wiring used for RGB.
> >
> > Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
> > ---
> >  .../bindings/display/tegra/nvidia,tegra20-dc.yaml    | 12 ++++++++++++
> >  1 file changed, 12 insertions(+)
> >
> > diff --git a/Documentation/devicetree/bindings/display/tegra/nvidia,teg=
ra20-dc.yaml b/Documentation/devicetree/bindings/display/tegra/nvidia,tegra=
20-dc.yaml
> > index 69be95afd5627..4d14fae3d606a 100644
> > --- a/Documentation/devicetree/bindings/display/tegra/nvidia,tegra20-dc=
.yaml
> > +++ b/Documentation/devicetree/bindings/display/tegra/nvidia,tegra20-dc=
.yaml
> > @@ -127,6 +127,18 @@ allOf:
> >                $ref: /schemas/types.yaml#/definitions/phandle
> >                description: phandle of a display panel
> >
> > +            nvidia,contiguous-rgb-pins:
> > +              type: boolean
> > +              description: |
> > +                Type of panel wiring used on the board.
> > +
> > +                Default is MSB, which corresponds to:
> > +                LD[23:0] =3D {R[1:0], G[1:0], B[1:0],
> > +                            R[7:2], G[7:2], B[7:2]}
> > +
> > +                If the property is set, corresponds to LSB:
> > +                LD[23:0] =3D {R[7:0], G[7:0], B[7:0]}
>
> My default position on this kind of property is every display controller
> needs to describe the format of the pins, so we don't need any more
> vendor specific properties and need a common set of properties to
> describe it. Maybe this one is unique enough. Maybe not. We probably
> need either a mapping that could define any component bit on any pin or
> a property with values that encode specific formats (much like pixel
> formats).
>

Hm, this seems to be used in some parallel bridges, but does not have
a particular standard, unless I am missing smth. If you have any ideas
how to describe this configuration, let me know.

> Rob
