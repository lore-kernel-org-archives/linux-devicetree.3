Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796921788;
	b=zqFBCPiUcctTrDMD09fdNcJSb+68HRuLpbUHM07tIs48ZpLImB1/Kia3GZDsXGvXScir
	 lpCc6+/wTKY1kHchNSJ3hhyLyHxgy+URtNxOUpjLIYiCSTQi68ujehFkO0imLrFCgfMQu
	 KDE+D87IppIzW0gN3yxy1DErSDCWU2XLs628him+b7MDGe+2j0OSk1KrGBjN+xuOUNHdB
	 Y1Q7VuFD7kjcQuBqtV27uZVbzCg2dXx4DAlBdUUq+cN3UAvJaQopanRdDnOetGA3Un1Eu
	 kvL7A8deoVbzCSRk6CZJAgVdDGkFu8AR0ylz7WTZaOffEO9MsOT0rI55mMSRXGNeQwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796921788;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=d4Mt/sB7uaxDrId6zl85UI9AIRBNAWRHAZX1aTroVg8=;
	b=kkOaROJqNDkqTjSxwPMDx7vTkEtl+IDXpokZVymiSBCslHv91BXB3tom8YDd7phcOwMS
	 8TxynFt5lorJGoMqYfi5NIwRRRTOfrzt6wQPUzD0s10ovnFaFh+CN9wVAGJzN5K63eQgl
	 N29Rn6Fsqqpuj8VvEB+uoaxqfTwqmxtmTZJ/CWdSQ0obrWLoyFksvvlCSi6Ph/UCjmUbP
	 S9FvfsiFyHTo92DZjSc5QpTKo3C6LWdDwfjucFlkAHqBQJ2Bzm1VGnpTuMXHXTtPTT1bT
	 3TSKjYI3G9f0KPt9eh+WaciAAqlkE9GqqR6a/9BjWEJJYkQVlTNie1oAPxibM0/h9TA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c6zz2qD4;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 213B6606A325
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 16:56:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 213B6606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c6zz2qD4
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bc254f61cdso219975e9.2
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 08:56:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796921786; x=1797526586; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=d4Mt/sB7uaxDrId6zl85UI9AIRBNAWRHAZX1aTroVg8=;
        b=c6zz2qD4m/kAqPwH2JrOuclTmBNBD29dXIumSLvH4eWJ0x8kNgYuW7xZE3WyNyzb34
         65kk4FhTd+ejDubWZyrpPExETFed+7BkinY8TTfcjY3FxouitzLcDP7YUwH966goqDtB
         g9xUgiJGPTEXhbx2MOzJ664ba/8ZqqZsXDY5Cv7m6NaHGkLTlL4zNRaWo83lDcHmtkiU
         unahzSi0Pto0dB/JxcXR6kGkPYbHLrssmHZgOnVoK51o3DyYLXtkab27Lx7NwnSdrbu0
         /+XpLDk6XAeFZdeehyHH7J7QXikVxMumqHOGw/ozVJPYM5R2Ib6PguPVG6cGd0aX2B5i
         PjGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796921786; x=1797526586;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=d4Mt/sB7uaxDrId6zl85UI9AIRBNAWRHAZX1aTroVg8=;
        b=q9z9LH/W00WSeq6azzwNOp/PSscLbqXbkz1ojURXGU1iSY0q5XB1bkas6+ONUDZVg9
         BZzFXOC7evNnKqSiB53bYgUKP/icw0ILIS8z1LMrnCYzwI4U3aB99+ws7B96hsrn1z4r
         18t/xBx7uX8rnkPvNJ0w7HvOKX24GUk3+swuMD7aIQHrMt/Q4FG7a1bcPGIbtIzrMTJi
         53Bz6YcFC5vzUJcLHTVovsMlUjjPr39weUD2Pmx8vPJ+fldXHyUmBulEaaG3Fv8+9Sv0
         AleEzJ5eRFMe0bdkAjTmRNdPteWaWqyV6tbr5sfya8JxvgYmkcpwr/a0WwwKer94v2H6
         KuzQ==
X-Gm-Message-State: APuU4Z/N6CgJ9Asoum6xldRg9vSmoRG54AScPh9l/Mj0L9+e5+wz3AVp
	UilgGMF9gfOcNCz1VHMli0hXBeEAKE9DFVW9pA7Kff1CRO4XTRsZUYDx
X-Gm-Gg: AZFdTZdgZRQXDq6pe7uUQAkXl8ZneRVQXUAvA2gPdUaDpmGPlKp/EUX3vKAlRjZ7tEb
	7BcBmw0vKqv/pe7xP48TtJdczRq1lCF/TQw2PMPVJqsXzHuAt277+g9lfM89z0xzPIhBLKmpx9R
	EpPyatJz+cNvOZdGRE37avWBsmIKxsjT9rf7oH3Z7T9o96G4tJz3y/3H3kYfYaJhtN2eLDpPQzM
	wjzF7hWaG85fjQImrH8repztbE+vGe7Hkb1PBSRV5BkthbbU01eV4dyU88IKQk0F/HtJcKL95R0
	elSvd88dYWWmB7SGZspkJ8c+hJpDcP2rq8/tb45u5ugZTye2gqI6iwOHScs99T5RfQ5HpjedXGz
	wC09ApJS9xtehpP28jNg+rJg0sLWZbWFwmGMQIWyI+7/IFBWsbEOoqYQh4c/lxnne8ehTzsJt0Z
	m2JXhDASNlapRKDOWtjgeMTFTZTBZ5WV7Q7PN8alV65k/hrH8tATJ6wh09cHi/t+mzuWshHNKjj
	gvZLGXnbGUbNQkgxLCU95xr+8z4pr6Pq7RPGfAqg13xmD8W43zlm3GVf/7Po3S1RiQRrV7T5w3Q
	I4425v6JCmqz3/QboZJ0RzA6jsTKXsax2Vd7rzxBKvm3geUArKRMrwSWwLSwFviDu+AzKv6DsNX
	/TfkmwyW3xIMYSS9CaV1oL1T2xgSl
X-Received: by 2002:a05:600c:4f54:b0:4bb:d924:fc00 with SMTP id 5b1f17b1804b1-4bc0ed40223mr127991495e9.33.1796921786341;
        Thu, 10 Dec 2026 08:56:26 -0800 (PST)
Received: from ernest.hoecke-nb (248.201.173.83.static.wline.lns.sme.cust.swisscom.ch. [83.173.201.248])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e0291f151fsm14692121f8f.39.2026.12.10.08.56.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:56:25 -0800 (PST)
Date: Thu, 10 Dec 2026 17:56:25 +0100
From: Ernest Van Hoecke <ernestvanhoecke@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, imx@lists.linux.dev, robh@kernel.org, 
	conor+dt@kernel.org, Frank.Li@kernel.org
Subject: Re: [PATCH v4 1/4] dt-bindings: connector: Add Toradex camera
 connector
Message-ID: <3sdt7uhemzo2oiva3piagqfvkzz5axbc4h57gsreoqpvjdonsi@ihkograacajs>
References: <20261210-verdin-imx8mp-hmp-camera-ready-v4-0-cdd99c8793e2@toradex.com>
 <20261210-verdin-imx8mp-hmp-camera-ready-v4-1-cdd99c8793e2@toradex.com>
 <sashiko-outbox-261587@kernel.org>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <sashiko-outbox-261587@kernel.org>

On Thu, Dec 10, 2026 at 04:20:31PM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] of: property: fw_devlink does not traverse gpio-map nexus
>   nodes
> - [Low] dt-bindings: connector: toradex,camera-connector uses base.yaml
>   meta-schema
> --
> 
> commit f71219e77617983b4e772f46312d56eb51c457d2
> Author: Ernest Van Hoecke <ernest.vanhoecke@toradex.com>
> 
> dt-bindings: connector: Add Toradex camera connector
> 
> This commit adds a Devicetree binding schema for the Toradex 24-pin camera
> connector, modeling its sideband reset, power-down, identification, and
> power-control signals as a GPIO nexus.
> 
> Link: https://developer.toradex.com/hardware/hardware-resources/peripherals/toradex-camera-connector/
> 
> > diff --git a/Documentation/devicetree/bindings/connector/toradex,camera-connector.yaml b/Documentation/devicetree/bindings/connector/toradex,camera-connector.yaml
> > new file mode 100644
> > index 0000000000000..27fee3defde7e
> > --- /dev/null
> > +++ b/Documentation/devicetree/bindings/connector/toradex,camera-connector.yaml
> > @@ -0,0 +1,81 @@
> > +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
> > +%YAML 1.2
> > +---
> > +$id: http://devicetree.org/schemas/connector/toradex,camera-connector.yaml#
> > +$schema: http://devicetree.org/meta-schemas/base.yaml#
> 
> [Severity: Low]
> Should $schema reference meta-schemas/core.yaml# instead of base.yaml#?
> 
> Using base.yaml# causes dt-doc-validate during make dt_binding_check to skip
> the core DT binding meta-schema checks (such as cell, GPIO, phandle, and
> keyword validation).  base.yaml# is reserved for generic common
> consumer/provider schemas, whereas concrete bindings use core.yaml#.
> 

with core.yaml, dt-doc-validate fails with "'gpio-controller' is a
dependency of '#gpio-cells'". A pure GPIO nexus has #gpio-cells but no
gpio-controller, so it can only use base.yaml.

Since the binding has been discussed before and was Acked by Conor, I
think we're ok here.

> [ ... ]
> 
> > +properties:
> > +  compatible:
> > +    const: toradex,camera-connector
> > +
> > +  "#gpio-cells":
> > +    const: 2
> > +
> > +  gpio-map:
> > +    minItems: 1
> > +    maxItems: 4
> 
> [Severity: Medium]
> Will consumers referencing this driverless gpio-map nexus node stall or
> defer indefinitely under fw_devlink?
> 
> While of_get_named_gpiod_flags() resolves gpio-map via
> of_parse_phandle_with_args_map(), fw_devlink's GPIO parsers in
> drivers/of/property.c (parse_suffix_prop_cells() and parse_gpio_compat())
> call of_parse_phandle_with_args() instead.
> 
> Because a root-level toradex,camera-connector node has a compatible
> property and is not in of_skipped_node_table, of_platform_default_populate()
> instantiates an unbound platform_device for it, and consumers referencing
> it via *-gpios or gpios get a managed device link to that driverless device.
> 
> This stalls consumer probes at boot until the deferred probe timeout expires
> (10 seconds on modular builds), causes runtime overlays applied after
> fw_devlink_drivers_done() to defer permanently, and leaves consumers without
> fw_devlink links to the underlying GPIO controller.
> 
> Updating parse_gpio, parse_gpios, and parse_gpio_compat in
> drivers/of/property.c to use of_parse_phandle_with_args_map() would resolve
> the nexus to the real GPIO controller supplier.
> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261210-verdin-imx8mp-hmp-camera-ready-v4-0-cdd99c8793e2@toradex.com?part=1

All the fw_devlink comments are accurate but stale, since a series
fixing these problems was applied yesterday by Rob in his tree:
https://lore.kernel.org/all/20261209173417.GA3758839-robh@kernel.org/

Kind regards,
Ernest

