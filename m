Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797784809;
	b=CK/ynHZbb/JEzvDDeY0mc4tXLglHeox6zjPs5Qd10nSISO6yJBK8u8M3DdMN9U7Tf9QI
	 5/FKZscsIIXsFJVSN21aDXbl2ovM51PajkZlVcES1YUBFEuXmrRmD0Ss3pImdYRl1I96K
	 LAPA6j/sqfldn0k3GqEi2MD4imLyOPAdTVE/s1SOP7qopT62fDHH47V30X0YluB3f2kTR
	 svcFfG8XksGivzYR5ihGEI1es8hMfEiTFVgMToqmW7c7/iq8BkdRqEMTvoUhz4s8Yc5q/
	 Ry6Nno0zy3brJBJG3b1iImU5gRqoh7MpaA707CLWcO9dCQBukvY0nd71yNyaGqjLawQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797784809;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=FYujcryv50fF9T5YVB6ZR+U8nutbj2LkCVbs1mj4+XI=;
	b=LySI7Rm1YGyNtTv5Sm503rjvI3I5G/9FQlFpIleR+Qyv9+AariGCyX8qVhNVVx8dij1y
	 99gsA5uBvvNNUDN4gxIaRh7WrsArH87v7JSYIk5jtyj2QnRHeBzcRd6hbjhVuCdl+Jwm9
	 4fnaSnWgCtFLaWsjbL2nGsXyf5GocLod6X8lCp3JscPxHtU8kL7ERGqVYhyeiu3eXqZsi
	 3U+32qbLH++JwUlizUo/H/Mn2fkefBzqFNWvGThAHEhXMT6a4eOzFhWWZQB8lK7629odq
	 kCAHnBfExQmIQ8pWIaEjkHh589SzefBaLRVCGX2qiWnaOHCaWZiipOQq7gFCr793/Og==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B6DxygD7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.180
Received: from mail-qt1-f180.google.com (mail-qt1-f180.google.com [209.85.160.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADC46606A334
	for <devicetree@vger.kernel.org>; Sun, 20 Dec 2026 16:40:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ADC46606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B6DxygD7
Received: by mail-qt1-f180.google.com with SMTP id d75a77b69052e-5607159eb85so11332511cf.3
        for <devicetree@vger.kernel.org>; Sun, 20 Dec 2026 08:40:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797784807; cv=none;
        d=google.com; s=arc-20260327;
        b=fbQ/Z3Wr2zIr0nUUJlV1zPShpeKOxd8wOeHQNQttU9jQfrXrnatCabwVgFnwvLE5Q1
         6aHGfmHpBZxEEKVCx+J1qRFjGjiRPKYEwdw+pB4U/hZghcfPPToYHY6lsBhlD9kQkvBu
         tmzLyHvlnm9MeYgTpZFTk1JEApxWG45DGSZzd9B++ywuIQDY05nO2Xeok0S2a7hJEvBS
         sOtsJ0yWPrcuL7L260INWHkdAWpUv6iCOObVq4DZXk2M5sZLfOmJYiB5em7N0v9cB2iW
         P3FDZkIqb8Vlcv9CdcKdjdL1tY74HwCHFTr7MNBy9XmlFvo8BAIJFyP1cbg9Zv+GSN1m
         x9SQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=FYujcryv50fF9T5YVB6ZR+U8nutbj2LkCVbs1mj4+XI=;
        fh=RsdDqxKeDVaIDRnjLTJBScOcIyvA2niDudK2DWSP74A=;
        b=ZnvcaU5I9c9m3GH31BmhiFA+2Lh9XctDsJLzwDAzMrARhZBR1xgJetEwT13zOsXYyb
         n57cZSsGR/AQEAxh516QPgodOlruxGOBahGna3Befa4OID6CPNaAzQD+hwwan6+ZQmfN
         jf+sQJyl2MatU7uSlDC73ByCYAeYt23u2ve2z4a1LlakUBxfwPPkIX1JrirvbDKoGhC7
         i+Xc9jG8dvEqWPic+PgdNSvL9EQVjeKcThrK7SSSOWKyOfk6+RSvBzbXeZvE9A7NhpBp
         Fi5pcm4ifVhOI/tY5sPMHFgpZK1AT/2O1BlO9R1jw++01wmPjwQ/RzbhiMSKU7Wmht4w
         GB0w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797784807; x=1798389607; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FYujcryv50fF9T5YVB6ZR+U8nutbj2LkCVbs1mj4+XI=;
        b=B6DxygD7imaqaSZBUimbUMIyt5ZPLSn+uJCbbUwU1RqjB/Y1lgpRrmj78PFKWo07z+
         210LVm01PgMIqsg4vOIRHnPkP3atLubpwsoLmK8Y+wsOSO7ivlCwAeSc2ZsrO70JvqZw
         jkeUYBcDZ6S7tbyJ8y7Hee9lK/HoRBSVLW5lABSocgPlUkjyhOVKRfg22kG5QY85FkNd
         wAKKRC7U4scmbnkTh5ftwEL5PNP63Mkj2KGeAaik/3dj2rxOE8NOqd/A2CVHi/wO+Rkt
         fVpAfx/dnb9iYyyV4sao88PxucXeXZxdn0SqyKoa9hXuZo/N3iw8IVWnYSggt8xy3t+E
         wTvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797784807; x=1798389607;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FYujcryv50fF9T5YVB6ZR+U8nutbj2LkCVbs1mj4+XI=;
        b=t8qdjgfQhgKjBfblxo2qbxEczByX0D+d+mfIyKGvkSY0dL7/SZZo36Jd01V+u2GA3B
         jmDkXMk5QR+GZkQuhHX/DhB6QEPaA20+RXR7dZo/KiN8OxxW4lbY/W1gNdXg7JSfTgpB
         hvqr1KiU9xSGmuhGZ8FeuyihfWRV4u4WROEiSam+mWhttHd2D+ftCrUv1kMWrcjCqZDR
         l0dgxJqzr1vFnY8NX7UsOZKsGWCm9LqC5xo1aVIX0iPNFiekuOJX9ZOnL1u2HIOsSr11
         M4LHvswh3tgdK32xihtCvGPcsaoTqLlFO/csL14f4A2c6oPZyJTfksZw+k4uKB5OUfat
         33lA==
X-Gm-Message-State: AB4q+uH1/wc3VlYgcc0SSpj8vBSQA0+N7CPn/9fMqGiaWDd/JlcgjJ6P
	UJUNcrvNdbwOLvTbUfrJsTEue6Aaivu2PIjYBkdI9xgVsmND5CErqGBKIFQ6/HpT5pvmOP8gn9K
	N0JXIV+A9wKyPb26Op9JNpXsiAanxckE=
X-Gm-Gg: AZFdTZdyCo4S/Mbv7A7jeWZnQvvCGCdUy2vxjBy89VGnP3YqZOeixUyNVh5zWvnhK8v
	vlBHUQ5wxlt0Cnjn0FAVGFEbaEOuHdsknbWG06EIMAKVmN2O4hhJF1Pb1CL9TOOVHlw2ItHfKK2
	9wUWKbItK6XhGYAx4coGNgryi0OvaP0MtFYdxAsDF5rFfyljEgoiR+hK6CvFaIU7nAOI2sdaDgN
	J4qin8qE2WPt1L+xk2enJyMir5Edz15g6r5Jpy0xewOQ0gxo8SF/w+vn2sYtBIZp78NxiIgyZ7d
	gLr2kP3sgn1fTvURKAKZmD7QIB7THfR0l3tCp85Mvw5rZDoC+1e2Y16XLHZRfQ2h1MS+4sAot/0
	1j8KznGxT7h3OmNIaioLopCnFbQM97Ab7VRqbHysRCkxntkwpRbspZQEDGyXEknR3H1JCjWsCJW
	C/84rvxd+kgW9aa5v+XNp0MeXlLJpUAMrE439T
X-Received: by 2002:a05:622a:1b92:b0:560:1f8e:14f9 with SMTP id
 d75a77b69052e-5606a62aae1mr83722761cf.44.1797784807559; Sun, 20 Dec 2026
 08:40:07 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261218-t2n_bringup-v2-0-ffed55f99d27@bp.renesas.com>
 <20261218-t2n_bringup-v2-4-ffed55f99d27@bp.renesas.com> <sashiko-outbox-278628@kernel.org>
In-Reply-To: <sashiko-outbox-278628@kernel.org>
From: Biju Das <biju.das.au@gmail.com>
Date: Sun, 20 Dec 2026 16:39:56 +0000
X-Gm-Features: Aa3M54oCUpZOoTrsG_1u1xRQDJ7eB6twL58un_jkvrFbsR3RdY7OT-z5hjWzoWA
Message-ID: <CADT+UeBHUF0yV05B_6v3meU27vWZD0TDbFoadb06Ag61BirP8g@mail.gmail.com>
Subject: Re: [PATCH v2 4/9] dt-bindings: clock: renesas,cpg-mssr: Document
 RZ/T2N support
To: sashiko-reviews@lists.linux.dev, linux-renesas-soc@vger.kernel.org
Cc: devicetree@vger.kernel.org, linux-clk@vger.kernel.org, 
	linux-serial@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, 
	wsa+renesas@sang-engineering.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 18, 2026 at 8:15=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Low] dt-bindings: clock: renesas,cpg-mssr fallback allOf drops clock
>   constraints
> - [Low] dt-bindings: clock: r9a07g076: CR52 macros omit requested
>   underscore
> --
>
> commit b09588b16065fa63aca8530a773f024d745824ea
> Author: Biju Das <biju.das.jz@bp.renesas.com>
>
> dt-bindings: clock: renesas,cpg-mssr: Document RZ/T2N support
>
> This commit adds the Renesas RZ/T2N (r9a07g076) CPG/MSSR binding, updates
> the clock constraints in renesas,cpg-mssr.yaml, and introduces the core
> clock ID header for r9a07g076.
>
> > diff --git a/Documentation/devicetree/bindings/clock/renesas,cpg-mssr.y=
aml b/Documentation/devicetree/bindings/clock/renesas,cpg-mssr.yaml
> > index 655154534c0f1..7693bceadf3d0 100644
> > --- a/Documentation/devicetree/bindings/clock/renesas,cpg-mssr.yaml
> > +++ b/Documentation/devicetree/bindings/clock/renesas,cpg-mssr.yaml
>
> [ ... ]
>
> > @@ -65,16 +66,18 @@ properties:
> >
> >    clocks:
> >      minItems: 1
> > -    maxItems: 2
> > +    maxItems: 3
> >
> >    clock-names:
> >      minItems: 1
> > -    maxItems: 2
> > +    maxItems: 3
> >      items:
> >        enum:
> >          - extal     # All
> >          - extalr    # Most R-Car Gen3 and RZ/G2
> >          - usb_extal # Most R-Car Gen2 and RZ/G1
> > +        - sciextclk # RZ/T2N
> > +        - tck       # RZ/T2N
>
> [ ... ]
>
> > @@ -119,10 +138,21 @@ allOf:
> >        properties:
> >          reg:
> >            minItems: 2
> > +        clocks:
> > +          maxItems: 1
> >          clock-names:
> >            items:
> >              - const: extal
> > -    else:
> > +  - if:
> > +      properties:
> > +        compatible:
> > +          not:
> > +            contains:
> > +              enum:
> > +                - renesas,r9a07g076-cpg-mssr
> > +                - renesas,r9a09g077-cpg-mssr
> > +                - renesas,r9a09g087-cpg-mssr
> > +    then:
> >        properties:
> >          reg:
> >            maxItems: 1
>
> [Severity: Low]
> Should this fallback branch also re-constrain clocks and clock-names for
> the remaining SoCs?
>
> Raising the top-level maxItems to 3 and adding sciextclk and tck means
> all other compatibles now allow three clocks and RZ/T2N-only names during
> dtbs_check, contradicting the commit message.  Setting clocks and
> clock-names maxItems to 2 here and limiting clock-names to extal, extalr,
> and usb_extal would preserve their previous constraints.

OK will add constraints for non T2H clks.

+++ b/Documentation/devicetree/bindings/clock/renesas,cpg-mssr.yaml
@@ -156,6 +156,15 @@ allOf:
       properties:
         reg:
           maxItems: 1
+        clocks:
+          maxItems: 2
+        clock-names:
+          maxItems: 2
+          items:
+            enum:
+              - extal
+              - extalr
+              - usb_extal

>
> > diff --git a/include/dt-bindings/clock/renesas,r9a07g076-cpg-mssr.h b/i=
nclude/dt-bindings/clock/renesas,r9a07g076-cpg-mssr.h
> > new file mode 100644
> > index 0000000000000..047a40641a764
> > --- /dev/null
> > +++ b/include/dt-bindings/clock/renesas,r9a07g076-cpg-mssr.h
>
> [ ... ]
>
> > +#define R9A07G076_CLK_CR52C0         3
> > +#define R9A07G076_CLK_CR52C1         4
>
> [Severity: Low]
> As reported by Geert Uytterhoeven on v1 [1], should these macros be named
> R9A07G076_CLK_CR52_C0 and R9A07G076_CLK_CR52_C1 with an underscore to
> match Table 7.2 of the hardware manual?  Fixing the names before merge
> avoids locking in the mismatch as part of the DT binding ABI.
>
> [1] https://lore.kernel.org/r/cc4eedaf-626d-428b-b1c2-ed0922e3488d@app.fa=
stmail.com

Actually it is Cortex-R52 CPU0 clock (CR52C0CLK) and Cortex-R52 CPU1 clock
(CR52C1CLK).

Cheers,
Biju
