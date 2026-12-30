Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798670203;
	b=19OwjmOZtl21k7w+O9zQRX2Os8eiUcaIXsw2wmlezGRr+hvXm6c7V3P+U1PQnotgOPsK
	 3UsixGXX5pbOelAgdnEYduxAdXRyphTzc0BvgP+FSLcaCItnXHVhBrUOPXXH5PHhWNPfC
	 2RtM3Kyzd/lf/Q14aQblQYTEsiaDX8RknHbQ5vRfQPsRKPXJA9JzzT1xwAMFLh37sLdHo
	 uBNGFDnXdSbC6aKQcvaXPMAj/iZsGRmPrZbWC2DWuHufTFX7rfYT2dorP8Io8W3uV19TA
	 65nr1cvCJGObMYHwJFV2h+Spce1FTczoifdMn9CBfb31F67TCKEZyVAaj1O/8qQH93g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798670203;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:MIME-Version:References:In-Reply-To:Reply-To:From:
	 Date:X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=jE6HV3oozC/+oUPj5N7YIuD7mUUpBPNjgG6HAywxvJc=;
	b=w3fPf3cP9QYz/SZdKvE3F9LGoMHpj3+BOV+r+cwPxcxOUhOvcX/1Ba+XRl9B5FJ+c7X/
	 zBUgjRbvysui/WYsEvmqhuqcQeP6V692YVh+8/dgRSnzHkORmEESzF/mvHDC8BwcoADzY
	 fy9OIOCsdvnhrJHOSgViIfQVC/Sk4VjOyy8JhmDIFXHaAEFV4farou19EFBy/fncDFBdz
	 1lMzB3uiX76glrmE1V37UK0tjDmH3kOVdRc7jrzR8nrRlrY4SsKntq1IdeTgJUtpgyEaz
	 rmvmm65D8IYHjpYF8dgbKLAyyOrXeUvkDbTkZJTTs5BGx/04zu0fgjRvZpD6bMnV8XQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=danga.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.54
Received: from mail-yx1-f54.google.com (mail-yx1-f54.google.com [74.125.224.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0C2E606A683
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 22:36:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0C2E606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=danga.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-yx1-f54.google.com with SMTP id 956f58d0204a3-682574db753so3722805d50.0
        for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 14:36:42 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798670201; cv=none;
        d=google.com; s=arc-20260327;
        b=elP0t1QbtUcUFONWodG4Gx6j5oRtQlGPD/1EZ3zI5r9fya1GYqVZvaEywqtLwO/NoY
         lylvlbvCNTu7jbLTlN2AbBxIPxmiwedEc3z5IdUvohVw9XrKpFDyHojGU+U85K0VkVwk
         isJiaV617rdcqlxxZHOfUu2qA7Q8T1xE0vdmXFMNib/tOk0jVR5V/NEN+A7MzAZK/9e5
         UdrLiEA91YI3obd9g40uxmNWhCu0/9EVcf5OqVeP/85sFzSw4T+UV5pIzd7X7xp2WE3Q
         IYzQE72LhfCZ7BKNNjOBQ/9YZIc9JgbkqpVu0eQDy5wVyl75Rscyna9YEbhT5U3JIYt7
         i3XA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :reply-to:in-reply-to:references:mime-version;
        bh=jE6HV3oozC/+oUPj5N7YIuD7mUUpBPNjgG6HAywxvJc=;
        fh=Je5kR1NTo06qX7nR1XixkCUPJHMVSJVWU42vj/FymPA=;
        b=VKRC54r0hU4HiT0yA24HXUzz0SHygU+ejnONPSjmAg9Euy/bIx2uMfd70ex4f2iulT
         0fcnMAcZcT5GWfO2kjExmUFkdVo3xV3+19evkdTth1K8oo+SxeNSCTanw5PhLlKSdApz
         i9n7Szep/k2zxRelyCZlulg9zgTqkkX+fSYfPi7oimLmwSeEATrBENFuRsp+TwEEMgRG
         1WkE+wOjy5yEzDO5K5rKt6Vs432Mu11PGVZHPmCiOekG4msCKtgeQCmQSoJTGtCpe0kk
         R3aj/T4o9tyRNLcgZwibNQNb7C4KoxSUK3L4MALR9Ep61UCWS++aJQBfi/GAR13nEjjX
         V2Mg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798670201; x=1799275001;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:reply-to:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jE6HV3oozC/+oUPj5N7YIuD7mUUpBPNjgG6HAywxvJc=;
        b=xSx7CiK6z2OAmEMz0xthW8OTLOqHoaiNHIrsN4rGQfadMKfc9Qrm11jg9Ntoszi9Jw
         Cbo7X5HNt6NtO3Ocry/XVyfWwrxKnj7KEWMcZ/KDd2hnPtaz4+wwarQN5VCMAUJvSFaV
         KnWKJpu0AwaI50CmAavl1IeoyZ2UcPBym3m+JKECO8cyLVQglAKLZa+UX2dPU1/4iUGq
         HpiBBHBuCfDnxJR7ZFmcZlRXQ465AkM+ASakgeX6XS8G/yteD1QMutWtTY/SOC+VOgj5
         kOsIZWfiY/y+F3o4kAbBedSzbxRJn2x33bI96aXPVBvDmGbu9Ew2t0rQtI3QdlN1Tyaf
         DdWg==
X-Gm-Message-State: AB4q+uH0ASyYBZu0sO8wzuqc1h43+XsjWHShz0348Irlvz1F4tfPWeC9
	zbOajtzv1VqSE9eJ+mYQEZVfGLpzRWMKtOPXndhJ6EAGVwM25kvI4FXZkh9aMOQDpJfl0b4EZV9
	sCfgtG4UiDpELAw31s2LHlfTEVz8fn54bfg==
X-Gm-Gg: AZFdTZc5tCUfQZxI4gYbATGNCrUTcivM8NXGl6xsl7ng6SO3hGYpflRBZTK3zjGN8CD
	1+2tmCK5OP84U6iyhYx4YC2ByDnDMX1mh35KHM8llNZHV35Q8sKraaFjVvlJlhvrMx1sAglM0/s
	aZNt5jFctMVf26kONylUi5+X7B9AP4wMxzEfmJf0rCQFyW/wORjPXXhXdloTre0xQpo7XN0QY7o
	fJxUCs1W/Yj6W7t32qi5Rkb2Ihcu1DR+03Sl66gAy1Op9i00AQAbHsBQvMCHIGSnIA+IGzO/Ca6
	sp/cHO173NsW1M9aZdt2m87atXlcvnlsru8Lb6p0PssYYisYlu+GkxMVfsi5MoTWyTMjnvZnC0f
	tD3pOLTPCMVzWPA59ZlWcy+i/WXZ6fMIrzqd30p5RZTbOjdRDqW/GlSooHwM9lTUEGo6jwPIsnr
	D5OJMfzcmRal+DhGnGu+2QJyp/Zr55tFuoE6XpeQdLH8Y42A==
X-Received: by 2002:a05:690e:4411:b0:67c:1e37:2a8a with SMTP id
 956f58d0204a3-6820eb7e213mr5449200d50.41.1798670201557; Wed, 30 Dec 2026
 14:36:41 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261230-bradfitz-vop2-endpoint-interface-id-v5-0-b5e00755bbb9@danga.com>
 <20261230-bradfitz-vop2-endpoint-interface-id-v5-1-b5e00755bbb9@danga.com> <sashiko-outbox-293063@kernel.org>
In-Reply-To: <sashiko-outbox-293063@kernel.org>
Reply-To: brad@danga.com
From: Brad Fitzpatrick <brad@danga.com>
Date: Wed, 30 Dec 2026 14:36:30 -0800
X-Gm-Features: Aa3M54p648qsSLTyKJhS5lvqScD_kne1JYTNgdeXW_q2md_ExpV0C0g3RWL-23A
Message-ID: <CAKPOmqNea1V0y+ZeKArxK7moRJ9aHb7e9vNzOBn13qyVAbLirg@mail.gmail.com>
Subject: Re: [PATCH v5 1/3] dt-bindings: display: vop2: require the output
 interface id in port endpoints
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org, 
	robh@kernel.org, conor+dt@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 30, 2026 at 8:25=E2=80=AFAM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] dt-bindings: display: vop2: missing upper bound on endpoint reg
> --
>
> commit 26a315a6ca99c8ee4441526c9c70b36a3805a1f9
> Author: Brad Fitzpatrick <brad@danga.com>
>
> dt-bindings: display: vop2: require the output interface id in port endpo=
ints
>
> This patch adds an endpoint subschema under VOP2 video ports requiring a =
reg
> property with a minimum value of 1 to match the ROCKCHIP_VOP2_EP_* output
> interface IDs.
>
> > diff --git a/Documentation/devicetree/bindings/display/rockchip/rockchi=
p-vop2.yaml b/Documentation/devicetree/bindings/display/rockchip/rockchip-v=
op2.yaml
> > index 93da1fb9adc47..0ad3a7ba79425 100644
> > --- a/Documentation/devicetree/bindings/display/rockchip/rockchip-vop2.=
yaml
> > +++ b/Documentation/devicetree/bindings/display/rockchip/rockchip-vop2.=
yaml
> > @@ -112,6 +112,19 @@ properties:
> >          $ref: /schemas/graph.yaml#/properties/port
> >          description: Output endpoint of VP0/1/2/3.
> >
> > +        patternProperties:
> > +          "^endpoint(@[0-9a-f]+)?$":
> > +            $ref: /schemas/graph.yaml#/properties/endpoint
> > +            description: |
> > +              The reg value is the VOP2 output interface id, one of th=
e
> > +              ROCKCHIP_VOP2_EP_* defines from
> > +              dt-bindings/soc/rockchip,vop2.h.
> > +            properties:
> > +              reg:
> > +                minimum: 1
> > +            required:
> > +              - reg
>
> [Severity: Low]
> Should reg also have an upper bound such as maximum: 11?
>
> include/dt-bindings/soc/rockchip,vop2.h only defines interface IDs 1 thro=
ugh
> 11.  Without a maximum (or per-SoC constraints in allOf), an out-of-range
> endpoint reg still passes dtbs_check and hits the default branch in
> rk3568_set_intf_mux(), leaving the interface mux unprogrammed at runtime.

I answered this question already on a previous patchset version.

It'd be nice if the bot remembered context.

(I tried it but it wasn't worth the maintenance cost. Protecting
against zero is the best bang for the maintenance buck.)
