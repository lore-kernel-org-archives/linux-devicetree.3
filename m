Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797206049;
	b=pqxtLtjK1r0NDYeGpRmufnWn6n9ton521vqqa/0zQf6eM2Ok1YuM/BbgKh/9eank4thz
	 qGf7ULob/IWLmt3Chr4a7vRiGIloWS873IYXRkq/eiAIJg87XuoaET6AWlqKYm6iF7HGi
	 9pXFdV8QzCuIDx2rpc/P/jFTaww+QLGDDQJAWRDPZXaVenHU3UmrjjG6lTMnPfbnnW+iu
	 r+Tro9GDX+jMxcMS3YJAPYwlU06PjmLaa6sRuJo6awgVV0GovoNyNlgUdHeNqfysYwYGb
	 WnpHN2XhEuRWnoVDiNVJiHo0MMEp/xU1lmjSLRvO6pAA40dBSTefw7cMXh4W5K32jow==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797206049;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:From:In-Reply-To:References:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=LE9DaV4ZwIStTjqWykDso4fqOgGqgvIRQqyohUw9Ask=;
	b=b3uCpOH2ZvM1O9/fxX/e8VfHPEZiYVf2N+lziyGTOrRq1rxjKB53TP+102oP9hfUsGjo
	 jJGVn32wLBljb1PSYTUjsuIbmfVIngyQfRIdgUKyaMCyGIJJcDJ+NE43BzpdtoGnKz8Q9
	 uES4MMFGaFLDfn9zVR5zLHqdinMqqrBVlUKkOs9SdsX446GpAYgdHf3GuEdrbXBeVwCHL
	 ny8o1jxtYUR+h+YRWuaMubYsxgrZjJ1iRWfhWUZ3ieXa1YmqH5FdLgnaKgsA+9GfRmndv
	 7eHk9YylFZ9lXfsFxMyJTw3+By/xtFsWRgfRFiAxLiTKsD3o4y5vyltXe5fzERjqjfQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Me6+o6Dh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.182
Received: from mail-yw1-f182.google.com (mail-yw1-f182.google.com [209.85.128.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B573606A339
	for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 23:54:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B573606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Me6+o6Dh
Received: by mail-yw1-f182.google.com with SMTP id 00721157ae682-8b724a664ebso24141477b3.2
        for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 15:54:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797206048; cv=none;
        d=google.com; s=arc-20260327;
        b=dHn8Sc2klenspS9xu3MZC9+Ri8ZCMpaQ6LpnViGe52bAIAlSrUXybjufWkJfFWNHwX
         l8GOA3eewWmcSnv0PoxRelllx6aeMvDT5Kr5pn8xbr+ekCw8EtVDq9nyw1RZEgWS+5Er
         omGnlG6rPLclqw99Cr5sOgIumBUshCAonaLd8gMus2cRDcNN+IA9mt7/aZQYnnsTxA65
         ugtfNl9ymY0LInsj5p5EyS6WV0zYKYWWcvWCKQ6unSaNU8WMjJpGCDd5VxnC0va1FmHw
         OCgpJ3yraR/LepBt7qI8u2CyFlYdex5fRx0CSxckQVv76+0MOGrMi35d6U0lzRLFl1Mf
         ipUA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:references
         :in-reply-to:from:mime-version:dkim-signature;
        bh=LE9DaV4ZwIStTjqWykDso4fqOgGqgvIRQqyohUw9Ask=;
        fh=NWEwpOaRivsRXf3c6Vqgi4vCVKO+zm9tMXtQwxJF9gw=;
        b=Cu1jiCwpke7+9s7io/tJ4YJfZ/aJkI6qHOHG0R33G6YWujwJ37V1ajsAJDA6s3JW9w
         wdFcPqG+EBQqmaUW8/F9o/fjO8sSG2xoFYU/qGap4pA24S2ZiwqMcHGqU7vEQEP8mkaN
         F4EMZG4okHjXbJSg0EXTSTTzDyeZPYMQKFffmLe+reUkMvqzJu5IC8t17q3+CgYGzfXN
         VINA5lGZoD0ZBbI4nOxO/Wzh7lf5lo94a8MAFCGAPZn4JFF0qHffWz+KTQKmb+X6MHhP
         v42eOoOJA2/hfaZhO90syzXuXTfLsLeAsxtK86t4Sa0CmnVX6fnZ1F87xmUWcPQAC3kG
         Oa4Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797206048; x=1797810848; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:references:in-reply-to:from:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=LE9DaV4ZwIStTjqWykDso4fqOgGqgvIRQqyohUw9Ask=;
        b=Me6+o6Dhkf9S+Q71MIwRfwyo7rVr3znQzuj7c/Cvycp/ySX+EeOv6pTgNobrrU1YvK
         +IRHxFy2r4U36AjXcLhYG7vVGm1FiPcnXizt/EVEMraoD5u500bGGGK6SsuPsKG5gokG
         G8/Ea1047/xJxzdPrwskeCMWREIffJaVK9KcwBJCGRBX5R9gZ6wj43JXkRD3qDDZJdsK
         1itECmEGeFf+cpCG8HuSSqhMSW9KIbn06w3SjRXkq188GvpR16TZLGERfwsApU+YM1mm
         rKDdq+H4tm7Mnvp2X8xxDFAALi9qV9b4VCucHJbpNgif8CIOuyUwOs52HNz/ZsWWyBt1
         ZStg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797206048; x=1797810848;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:references:in-reply-to:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LE9DaV4ZwIStTjqWykDso4fqOgGqgvIRQqyohUw9Ask=;
        b=AWfm9pNLClAhcAtvXHuwh5qQVPi8DpsnYc/HQC3ginlUpPqpsi8iBWZGino2Mr+Xgh
         NVPBSvCQrwWbWk2B5f2xZY7R8AiCkedgh5WUcEbVPILzek4MTmSFbi2/R0kd6eg6MkM5
         DT3nhSoKU7AtmFoO6qbVUjS2zDW8Y3dRO7KIaBHCGoFFdu0AuoqmZuQz9BTvRqrzlWnx
         Xi3+lNoXzbQZbOwlwIWwib6flTqFHMy7hgZEYP62iOdxmOL+gLIkudI8q5rkKPoGwYNn
         Y34Thl544vCFcC+4dnxPk2aAr9v7E1MiupuDzb/Wmolx6w1fn/ltR7HvKT8XdPZcW65q
         /TzA==
X-Forwarded-Encrypted: i=1; AL+hErH3cM5NGpKW7sGQ3g7W6lzXsBhOmoMup0XMC6nrlHMF2vvkkqtf3Ahh0O9ABducS2xn4ScpbRDFGzCT@vger.kernel.org
X-Gm-Message-State: AB4q+uGStVnOJSoJNJtW1lHxQ0EMNSSrQgwmWOmD3wnCR6s2NG+p9x7L
	iTxxHmKfUaUvILkyFmjt8xMRzlRqr3G8NdT0cZoQ9Qp94+tq03r8ETaQIh2D3/vUCjwvRnppMCX
	nLOEcs8CakEGKkIWthgdEWNWeQqTDBOM=
X-Gm-Gg: AZFdTZfcdwRpWGWetins40kroq29LnLvcRfIq1qN8XdIsC1/SSQcEzoVca/U4BO56Lf
	AAVdg7WgTefw5wGqb191pHCBtBrs7g/xKUo5TeHMeckg9+1BalUAH25poN3BrfcHZPYFBBbjtbf
	n34g3tD8RBZ7ogBUd+TeWgEkIPoM9dXIK1AcPha9eeJ0slU/VUiyIiNMIA8teRZx01DCZ6+ZXMm
	PDb1LIs0bzNIblV9DXkrrZsMBqtiZIUxzNXWsiLeFkN9oTAl8Nq51e8Dhy+MkyKsVuJyMKL6rUr
	v8GJv7PPsx/tjOogNGKVKInWZ4XGIY3xGzU0t9xDwa+7tPjl3rqJd9Uy+9PPsNgfspUyfp+8MGw
	2mugCIoZlRRfGuibZDa8VNpbyVvcxl1hCul2UIeCojAqxIVCTTwHG/SHstf16jaDdisGC3edEID
	+vRtEZys2Z9mPOw8d6H8Y80StJAWLR7rnHoBbsAtTt+gbbWu6ZR/ADAcxSCs6y5/HhCzp1XFeoA
	K+z3Y+U1jSMJ7XyAQ0dwO5Vn1e1IP0DyPoslcOoFw==
X-Received: by 2002:a05:690e:c43:b0:67d:eb6d:7429 with SMTP id
 956f58d0204a3-680644c84cdmr1447032d50.100.1797206048482; Sun, 13 Dec 2026
 15:54:08 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Sun, 13 Dec 2026 18:54:08 -0500
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: dormancygrace@gmail.com
In-Reply-To: <sashiko-outbox-267298@kernel.org>
References: <20261212-mt7620-dsa-rfc-draft-20261208-v4-0-a2e0513944e9@gmail.com>
 <20261212-mt7620-dsa-rfc-draft-20261208-v4-4-a2e0513944e9@gmail.com> <sashiko-outbox-267298@kernel.org>
Date: Sun, 13 Dec 2026 18:54:08 -0500
X-Gm-Features: Aa3M54pvK4vBURPfveA8l3699ZwjA3V00sKBgCIhQREZ6j4McaTLkiidqtIYODQ
Message-ID: <CAKb52URVSPn1K3h6XWeDhU0_HpHi8V8TJQO15xmFkgVUsf2PBA@mail.gmail.com>
Subject: Re: [PATCH RFC net-next v4 4/8] dt-bindings: net: dsa:
 mediatek,mt7530: add the MT7620 switch
To: sashiko-reviews@lists.linux.dev
Cc: netdev@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, 
	conor+dt@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi,

> Should resets in the mediatek,mt7620-switch branch use an items list
> with per-entry descriptions for the esw and ephy reset lines instead
> of only minItems: 2?

Yes. In v5 the items list describes the switch reset first and the
embedded PHY reset second. I also corrected the reset description,
reordered the required properties and disallowed reset-gpios,
#gpio-cells and #interrupt-cells for this compatible.

dt_binding_check and validation of the WE826-T2 DTB passed. The
validator rejected all nine malformed variants, including a single
reset, reversed reset names and each of the three properties above.

https://lore.kernel.org/netdev/20261213-mt7620-dsa-rfc-draft-20261208-v5-4-=
04f79bebed10@gmail.com/

Thanks,
Gleb


On Sun, 13 Dec 2026 21:39:22 +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 3 potential
> issues to consider:
> - [Low] dt-bindings: net: dsa: non-canonical property ordering for
>   MT7620 switch
> - [Low] dt-bindings: net: dsa: missing per-entry descriptions and stale
>   ethsys resets
> - [Low] dt-bindings: net: dsa: MT7620 schema leaves cells and
>   reset-gpios allowed
> --
>
> commit 630e2eeb28424066e2865005e99c6f716b2983a0
> Author: Gleb Pesin <dormancygrace@gmail.com>
>
> dt-bindings: net: dsa: mediatek,mt7530: add the MT7620 switch
>
> This commit adds the mediatek,mt7620-switch compatible to the MT7530 DT
> binding schema, along with its mediatek,sysc property, dual esw/ephy
> resets, and an allOf conditional constraining MT7620 nodes.
>
> > diff --git a/Documentation/devicetree/bindings/net/dsa/mediatek,mt7530.=
yaml b/Documentation/devicetree/bindings/net/dsa/mediatek,mt7530.yaml
> > index 80cda7ec5cb63..41cfa3fa87a8c 100644
> > --- a/Documentation/devicetree/bindings/net/dsa/mediatek,mt7530.yaml
> > +++ b/Documentation/devicetree/bindings/net/dsa/mediatek,mt7530.yaml
>
> [ ... ]
>
> > @@ -164,14 +168,25 @@ properties:
> >        reset line is used.
> >      maxItems: 1
> >
> > +  mediatek,sysc:
> > +    $ref: /schemas/types.yaml#/definitions/phandle
> > +    description:
> > +      MT7620 system controller containing the integrated PHY and Ether=
net
> > +      pin configuration registers.
> > +
> >    reset-names:
> > -    const: mcm
> > +    oneOf:
> > +      - const: mcm
> > +      - items:
> > +          - const: esw
> > +          - const: ephy
> >
> >    resets:
> >      description:
> >        Phandle pointing to the system reset controller with line index =
for the
> >        ethsys.
> > -    maxItems: 1
> > +    minItems: 1
> > +    maxItems: 2
>
> [ ... ]
>
> > @@ -273,6 +288,35 @@ $defs:
> >
> >  allOf:
> >    - $ref: dsa.yaml#/$defs/ethernet-ports
> > +  - if:
> > +      properties:
> > +        compatible:
> > +          const: mediatek,mt7620-switch
> > +    then:
> > +      $ref: "#/$defs/builtin-dsa-port"
> > +      properties:
> > +        resets:
> > +          minItems: 2
> > +        reset-names:
> > +          items:
> > +            - const: esw
> > +            - const: ephy
>
> [Severity: Low]
> Should resets in the mediatek,mt7620-switch branch use an items list with
> per-entry descriptions for the esw and ephy reset lines instead of only
> minItems: 2?  Under DT binding conventions, a fixed set of entries is
> documented with per-entry descriptions rather than a bare count.
>
> Also, the top-level resets description still refers to a single ethsys
> reset line, which does not match MT7620 where the two resets come from
> ralink,mt7620-sysc and there is no ethsys block.
>
> > +        interrupt-controller: false
> > +        gpio-controller: false
> > +        mediatek,mcm: false
>
> [Severity: Low]
> Can #interrupt-cells, #gpio-cells, and reset-gpios also be set to false
> here?  All three are defined in top-level properties, so
> unevaluatedProperties: false still accepts them on mediatek,mt7620-switch=
.
>
> This node cannot act as an interrupt or GPIO controller, and because it
> forbids mediatek,mcm it bypasses the separate mediatek,mcm rule that
> otherwise disallows reset-gpios.
>
> > +      required:
> > +        - mdio
> > +        - mediatek,sysc
> > +        - resets
> > +        - reset-names
> > +        - interrupts
>
> [Severity: Low]
> Could this required list follow canonical DT property order, placing
> interrupts first before resets, reset-names, mediatek,sysc, and mdio?
>
> In the top-level properties block above, mediatek,sysc is also inserted
> between reset-gpios and reset-names, splitting the reset properties inste=
ad
> of sitting next to mediatek,mcm in alphabetical order.
>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212-mt7620-d=
sa-rfc-draft-20261208-v4-0-a2e0513944e9@gmail.com?part=3D4
