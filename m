Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797501028;
	b=2ixz+UZoRQqFw2kWnNnHsiRXyOX+QeQggqAxxLfLgwzVPdrslfrwGz/CnIIK9qdTgyXd
	 ngrWE6g70QfEl7tp0c9Xz0REDfidt5e0Poa0gMQA/OvhLKZC2aPaW5A6wHri/oRhAsmuo
	 rW6Eu15yBDn53Ic4jAjcveefxidm7iJRiRhvSucfM4DMqd+8k5vNTw0lxFMV+oSPvm83V
	 H6yJHFo9fGk5KnoCqUC4C8KaghfI9cKmJ1elQf0cKc+kNVPeo4ofH0mTJafAO07N6H3bG
	 zILcTLe5cKARMl6FnmRTtE1U6bc1K0Q2aWZ8bcxNTloGiENOepOETbbzY2Q3zZ/EjSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797501028;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=uzMsUtRTihZgfBlXElW6D/IS+1C2sAulJQfj04MBOjE=;
	b=pGh0vJLBGmVBCty9uwxzrrXjaqPhb0fXEyWKegWFY/aqyHtrjgyhD8tJbehldSWUDKhF
	 TxUk1E6MS8JBhxLbeVFkutcugSLw+x+xGxpw8mRIsGMQc7gv+HGTI6xVa8754C2UK05s7
	 GC5dZqKdVlLNmsoR3oaqEG9hh/uViqQMmZ2DgDXmLABcuJk5DHche9U9EIz927fHXosVV
	 mXeZUcf/gadkUq2sNT/2MOGwTYaKizB7AXPsAI0B9P5JinWiaLd/U1Q0h+1dCbHhmSU3q
	 DSNN0TgqY0DOBjMQznSQH3b8zoPsOKntOKHxbGIl6mx18PGyoe0c3YisjEaqHMvH9Bw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="a/ELf/TM";
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27CC2606A31D
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 09:50:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27CC2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=a/ELf/TM
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4a5024b3c28so610376f8f.0
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 01:50:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797501026; x=1798105826; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=uzMsUtRTihZgfBlXElW6D/IS+1C2sAulJQfj04MBOjE=;
        b=a/ELf/TMUA9CUWCez5HhWlOIbNYypZXkmbkMprendKi9ai3Cj3taMHjUrwPme8Tun7
         wrsrCjC5JKK2ltfRK/dAteDy6ccTnVp8eqKwBDWV2n6FuuDa9Iwf6CQgJC/h70Z/AeOs
         smDRS+MeI7kRyF2yXGTIuitVqE0D93ViUlmkqR/AChssa9EA55C9lIomH5lKhaWN1yft
         OtFpC45UbwTS939p1mLwhPvXAx2WZc44Hy6RGxhOqwFEpQy/vZ0WlShkqA4rtr7QNBQa
         KFycvFLJ8pbuA0IZidLZ5CcB/moo0rVDr+RfhUSKvuVTZeSXY1OReFnQBVnH3ic8UxwA
         YMoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797501026; x=1798105826;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uzMsUtRTihZgfBlXElW6D/IS+1C2sAulJQfj04MBOjE=;
        b=cXjTIn6NkZJTU0i5p9PFggWxndUVY+KIfPzRFbGSqc1TiJzh1tFZqxYfZVkm++A682
         3+7Zb24GaB6Ggvm6tUvwdRQDdu2e3FuN14z1eQRf4aulKUmMeMx8pbQnHb0nWEFmcTQs
         fG4sMSmrBtbYZGJWPGhE+Q9CCVMIkbQsgZjJw5LjsOueedAioAwkrShX1StaHnwuIjwA
         0whBe7Jns+MPLSRTG6wSSmjortnt368ex0IyiQuKlH/xurj+0ehEDGa1jrxfO0w/fjWl
         R6VFvS+0/rambXaXJJMnsnR9DEVNwejYcxU55EFGLST8r0wV5aZhSssKeaX7wcO6nemh
         OKmg==
X-Gm-Message-State: AB4q+uFNDu52Uhuy380wonUNE/UoG24VKgxlGCGaZQETKloJrRZwaKAc
	o9mwCEz8euEgL7ef4ePrD1/PVZhDi4XV8GDlLmsldKmbEWvSsfzC+sIUtbq1XpS40oU=
X-Gm-Gg: AZFdTZdFjE12uxuVT2/4jGt5N34Bk5S3D5ManVFG2Cru2DQnM2xySAk0pqYPv3ZnR7l
	L5fOaH0rpJuHccycGs2fPFMbUbc6S3y39/w5ImLeYDLLZDsrDD1ZThSJgdRdBVa5UhRFYG1+UIO
	KOsYo5UzW3iMyjOAa3t0AtVSYjRBy0Y6R8UkSYyBoX7Ou/6c854Bf6hb+XARghIgcHeO6+8dgSS
	m+C5WHfqAl+LonwO+c/Vgei0CQLZ9n9vuKoz/cpAv/nHYX4mw8dxQ5fyrllXuYgyA4O9UPTqDuq
	fd62OeDUrOc4e9BSYnINjztNK4hwwEStQUDz6LQUB17pQloyoTJ60/uXykSDCIKHiT+u9VbhKKA
	P1mzh2+pMJzArl6OPNomVe4zHblWDTN5NFX+dcRfGpywQnfOS5F+lXxQhPJs3qS7IeFFOojCYwg
	jn/NIBLwvcDOtWJwYMmw76tMwbq31yhXrcm0Gj6QW5WUdpmdMt/sHSzIVGTgRU9onQKrFKdT+Hx
	/RvZNylz89ZgK6E7q3IEXq1vpBA4ZR3ubrScKUui9KBoYqlmPcOgAWRt5sPCCaIsQ4xwqN1EWVs
	+c/0FXXZiYdSAdFfRes+j2JD8bGACV4sXSoV3cRjlVM/7yvC6F6FVgy+Ktrtpw==
X-Received: by 2002:a05:6000:2613:b0:492:aff5:da4d with SMTP id ffacd0b85a97d-4eb83cae129mr5659291f8f.7.1797501026525;
        Thu, 17 Dec 2026 01:50:26 -0800 (PST)
Received: from linaro.org ([2a02:2454:ff25:4f10:43a9:ca72:f45c:1602])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c41cf49sm10830969f8f.43.2026.12.17.01.50.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 01:50:26 -0800 (PST)
Date: Thu, 17 Dec 2026 10:50:11 +0100
From: Stephan Gerhold <stephan.gerhold@linaro.org>
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org,
	Mark Rutland <mark.rutland@arm.com>, Marc Zyngier <maz@kernel.org>,
	Daniel Lezcano <daniel.lezcano@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
	linux-arm-msm@vger.kernel.org, Jack Matthews <jack@jackmatthe.ws>
Subject: Re: [PATCH v2 2/3] dt-bindings: timer: arm,arch_timer: Allow ARMv7
 timer without interrupt
Message-ID: <ayOvyILqoa710rGH@linaro.org>
References: <20261217-arm-arch-timer-mmio-early-v2-0-2e3365a99012@linaro.org>
 <20261217-arm-arch-timer-mmio-early-v2-2-2e3365a99012@linaro.org>
 <sashiko-outbox-274884@kernel.org>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-274884@kernel.org>

On Thu, Dec 17, 2026 at 09:26:37AM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] dt-bindings: timer: generic arm,armv7-timer allows missing
>   interrupts
> - [Low] dt-bindings: timer: interrupt-less branch omits interrupt-names:
>   false
> --
> 
> commit 7c0c52f65871d380e893ca37c4e491dbed520e50
> Author: Stephan Gerhold <stephan.gerhold@linaro.org>
> 
> dt-bindings: timer: arm,arch_timer: Allow ARMv7 timer without interrupt
> 
> This commit adds a oneOf branch to the ARM architected timer binding schema
> so that nodes with the standalone arm,armv7-timer compatible are allowed to
> omit both interrupts and interrupts-extended.
> 
> Link: https://lore.kernel.org/r/akKN8EKAOT7GTzdV@linaro.org/
> 
> > diff --git a/Documentation/devicetree/bindings/timer/arm,arch_timer.yaml b/Documentation/devicetree/bindings/timer/arm,arch_timer.yaml
> > index c65e48a155ab6..34364b78fa184 100644
> > --- a/Documentation/devicetree/bindings/timer/arm,arch_timer.yaml
> > +++ b/Documentation/devicetree/bindings/timer/arm,arch_timer.yaml
> > @@ -108,6 +108,15 @@ oneOf:
> >    - required:
> >        - interrupts-extended
> >
> > +  # Some ARMv7 SoCs (e.g. Qualcomm MDM9607) have a functional architected timer,
> > +  # but there is no visible interrupt in the GIC. The timer can be only used as
> > +  # a counter, so the SoC must have another working timer to function properly.
> > +  - properties:
> > +      compatible:
> > +        const: arm,armv7-timer
> > +      interrupts: false
> > +      interrupts-extended: false
> 
> [Severity: Medium]
> Should the interrupt-less exception be gated on an SoC-specific compatible
> rather than the generic arm,armv7-timer?
> 
> Allowing missing interrupts on standalone arm,armv7-timer weakens dtbs_check
> for 76 in-tree ARMv7 DTS files using that compatible, letting omitted
> interrupts pass silently.  It also conflicts with the binding's top-level
> description, which states the per-core timer delivers per-CPU interrupts.
> 
> Existing kernels and other OSes matching arm,armv7-timer fail
> arch_timer_of_init() with -EINVAL without an interrupt, while older kernels
> still enable vDSO clock symbols in cntvct_functional().
> 
> Scoping this mode to an SoC-specific compatible such as
> qcom,mdm9607-armv7-timer (without an arm,armv7-timer fallback) would keep
> strict validation and backwards compatibility intact.
> 

Yes, this is a valid question. I justified my choice in the patch notes,
but also mentioned I'm happy to change it:

> My thought to make interrupts optional for arm,armv7-timer instead of
> a custom compatible was that the timer itself works as intended, only
> the integration in the SoC omits the interrupt. This is somewhat
> comparable to a generic I2C touchscreen or sensor without the
> interrupt line connected where we need to fall back to polling.
>
> I'm happy to make this conditional to a qcom,mdm9607-armv7-timer
> compatible though if you prefer.

I don't think we guarantee compatibility of newer DTBs with older
kernels though, questioning that seems strange to me. Taking the I2C
touchscreen/sensor example again, if I modify an existing binding to
make the interrupt optional, I wouldn't expect having to add a new
"myvendor,i2c-sensor-polled" compatible. It's still the same sensor that
can be alternatively used with polling, even if that's suboptimal.

> [Severity: Low]
> Should this branch also set interrupt-names: false?
> 
> interrupt-names is declared in the top-level properties without a dependency
> on interrupts or interrupts-extended, so an interrupt-less node with an
> orphaned interrupt-names property would still pass schema validation.
> 

This is a false-positive as far as I can tell. The core interrupt schema
already covers this. When interrupt-names is present, it requires either
interrupts or interrupts-extended:

  timer (arm,armv7-timer): 'oneOf' conditional failed, one must be fixed:
      'interrupts' is a required property
      'interrupts-extended' is a required property
      from schema $id: http://devicetree.org/schemas/interrupts.yaml

Adding interrupt-names: false would duplicate the common check.

Thanks,
Stephan
