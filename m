Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.185.170.37
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796764499;
	b=1CjcO6p7laTIQj9Kbvqj90Ut1isM+/mZCvcUmBybXFGMYzClOGXD/jBzXzCFLoR6SwPl
	 HmgEecZZLGFeeW746f/ypc6Z5ouo5+wwC8eu0RQ5Yz8CrTyQqMXC4cmSYQSwqbC7unpY/
	 iOof53vBZzcIQycchjFrKnCwGb0eSJM5D14a02dMhZ9JPeHJ/m2IZtA4lFLWpMfuCCdvo
	 ALmx1f4fDQrvt2c0lAJ+8XKZ54Lbz0ybYjs0sFtWU0/S7vvW1Azg46uhNxgsDtOh+wlNX
	 qEBXk0774ecJgPoOm/Qnz8Eai6NYyl6UhHz84wrP/YNSbceEg3vyCq7lRqXUENp4j2g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796764499;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=s06+/wZxfMBn5BRsV8yYOfoq/jTQld41KAT2eChjZ08=;
	b=GtV9vD6AST4pTYak7PMpsoiIRCip2GSSi/C4Nzaas/YwUty0BJb4LxqJRrbyJ0gAK5SW
	 PizHH/EEqtzU/hn3ltgUHLfnYmMlvPCkb179bQuMeS53OJe27WK5JYgtK37IJ7d/I6mUr
	 tPM4LPdTztxMiatawzPapolZvMS0ZJg0XSnSvZqfhtLVr+rcOQ+dAG/9dVFE4va0lodQe
	 5FhQ4AifqQAkeeeJOoi+hA6Rc4We5btrpmm7VatGa7VPGChQtdt02Fes59LcFAmRf+7HZ
	 TpznjHxLIJvCLXmnqlcQClrvWhM+YhzXJ09hB5sm1OtFLDuj0T1tBTffI9Y2QMgGO1Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=iki.fi;
	spf=pass smtp.mailfrom=iki.fi;
	dkim=pass header.d=iki.fi header.i=@iki.fi header.a=rsa-sha256 header.s=lahtoruutu header.b=E2On7SYA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.185.170.37
Received: from lahtoruutu.iki.fi (lahtoruutu.iki.fi [185.185.170.37])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8042606A31D
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 21:14:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8042606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=iki.fi
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iki.fi
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=iki.fi header.i=@iki.fi header.a=rsa-sha256 header.s=lahtoruutu header.b=E2On7SYA
Received: from darkstar.musicnaut.iki.fi (84-230-207-251.elisa-mobile.fi [84.230.207.251])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: aaro.koskinen)
	by lahtoruutu.iki.fi (Postfix) with ESMTPSA id 4jkWvB2fbDz49Q33;
	Tue, 08 Dec 2026 23:14:46 +0200 (EET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=iki.fi; s=lahtoruutu;
	t=1796764487;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=s06+/wZxfMBn5BRsV8yYOfoq/jTQld41KAT2eChjZ08=;
	b=E2On7SYAYvS+sRu27rNvadXi2VztrKX7YRPUN0u5P5nUsPhMkDsg9OyQkNSvlEotuQKUeL
	5+trY3fWaS9/n84tBo2yNh+sONLeWQXXhMdHkQbFacTIjOxviABkXJ+yV6WrzxBT9EDwDR
	Z18qn8htSLVaXOMBw1jv+nYp+go58MmOUjeL/nCss2Vo/UZtNVJTrJU1qAEMmzSFCSB5aI
	5KEa49tAtlT7P8Fv2c/9GFQTbk7UrIJIT5ypSZePyZLgUV00UQjYHgw+XgcNhDXdm5zByG
	zAFftu2QNjfYVbKwXp0TZ7s2xMnywAUe5uAvhlyWpvYeq8AuigVjUSxlOiXtOw==
ARC-Seal: i=1; a=rsa-sha256; d=iki.fi; s=lahtoruutu; cv=none; t=1796764487;
	b=JE8iSe3Gnx+jw3Oq3u0kLHSxMgX4HJkjWNmlDL1+NSarYnvc8tAxbI329BXq2ZlDX09D+y
	3IEjX2DywZ7ARybESooDTjXLRQukPx7sglVTn6jUNMrKOFA3yTjSDl9uvJJtyekrOzcaVW
	NQWJpS9A0UR9R1m3yPhlX2VaRgnbh8F6KXNUvz/HiHUwQJUdSV/1RTSnKsyVYT3yRPqnk9
	QfENkQ7cZh7u5FoJJBtFqhGqvpJmZ9Ugl7W/wxkq/TDP6H2fQ9M4C+2Z167DGajHbM4TuU
	eocuA255BCZoRytNQKWDP/3iLv3NTyCJ1iELaqZ/iW+sIbSvjBcuYlY0g1NHmA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=iki.fi;
	s=lahtoruutu; t=1796764487;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=s06+/wZxfMBn5BRsV8yYOfoq/jTQld41KAT2eChjZ08=;
	b=gb0v/SQIcqXxGeOa3pfi401Bl6wmqnFdUy4qplHk2MK+GnHoCAvUyUVhejidLeznGSBKoQ
	e7Ltp41d5dqMCjN+HnSzy2T9J3z9aE1Bv4+F3Iw2c0VmWEngXMyZAbpapOw6Fzpmrwo7VG
	1+y3Lgs/CRNP4Xd2uyc5OjmOS057waTYJEVrnrm273okXrgLoO78rVSKE3QbcPrCGAgTgn
	h8KeSFvopj03uTw24EvwdQp9AN7ubUTjz4B687Trpd0UELQRa7y1elFvQ7ZGx8C2xJOjJ+
	R9rQyETmaI9hLuiEG6Qo1Q0HJD4nzYG3tLEP7GLYEFb4BBnjlb/n8DSS1ef86Q==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=aaro.koskinen smtp.mailfrom=aaro.koskinen@iki.fi
Date: Tue, 8 Dec 2026 23:14:44 +0200
From: Aaro Koskinen <aaro.koskinen@iki.fi>
To: Shaunak Datar <shaunakkdatar@gmail.com>
Cc: lee@kernel.org, robh@kernel.org, krzk+dt@kernel.org,
	conor+dt@kernel.org, devicetree@vger.kernel.org,
	mfd@lists.linux.dev
Subject: Re: [PATCH] dt-bindings: mfd: nokia,retu: Convert to DT Schema
Message-ID: <axhzRCKTODvw80YF@darkstar.musicnaut.iki.fi>
References: <20261207221902.425000-1-shaunakkdatar@gmail.com>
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
In-Reply-To: <20261207221902.425000-1-shaunakkdatar@gmail.com>

On Tue, Dec 08, 2026 at 03:49:02AM +0530, Shaunak Datar wrote:
> Convert the Nokia Retu/Tahvo binding to DT Schema format.
> 
> Signed-off-by: Shaunak Datar <shaunakkdatar@gmail.com>

Acked-by: Aaro Koskinen <aaro.koskinen@iki.fi>

> ---
>  .../devicetree/bindings/mfd/nokia,retu.yaml   | 52 +++++++++++++++++++
>  .../devicetree/bindings/mfd/retu.txt          | 24 ---------
>  2 files changed, 52 insertions(+), 24 deletions(-)
>  create mode 100644 Documentation/devicetree/bindings/mfd/nokia,retu.yaml
>  delete mode 100644 Documentation/devicetree/bindings/mfd/retu.txt
> 
> diff --git a/Documentation/devicetree/bindings/mfd/nokia,retu.yaml b/Documentation/devicetree/bindings/mfd/nokia,retu.yaml
> new file mode 100644
> index 000000000000..f3570cae4ff3
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/mfd/nokia,retu.yaml
> @@ -0,0 +1,52 @@
> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
> +%YAML 1.2
> +---
> +$id: http://devicetree.org/schemas/mfd/nokia,retu.yaml#
> +$schema: http://devicetree.org/meta-schemas/core.yaml#
> +
> +title: Nokia Retu and Tahvo multi-function device
> +
> +maintainers:
> +  - Aaro Koskinen <aaro.koskinen@iki.fi>
> +
> +description:
> +  Retu and Tahvo are multi-function devices found on Nokia Internet
> +  Tablets (770, N800 and N810). The Retu chip provides watchdog timer
> +  and power button control functionalities while Tahvo chip provides
> +  USB transceiver functionality.
> +
> +properties:
> +  compatible:
> +    enum:
> +      - nokia,retu
> +      - nokia,tahvo
> +
> +  reg:
> +    maxItems: 1
> +    description: CBUS slave address of the ASIC chip
> +
> +  interrupts:
> +    maxItems: 1
> +
> +required:
> +  - compatible
> +  - reg
> +  - interrupts
> +
> +additionalProperties: false
> +
> +examples:
> +  - |
> +    #include <dt-bindings/interrupt-controller/irq.h>
> +
> +    cbus {
> +        #address-cells = <1>;
> +        #size-cells = <0>;
> +
> +        retu: retu@1 {
> +            compatible = "nokia,retu";
> +            interrupt-parent = <&gpio4>;
> +            interrupts = <12 IRQ_TYPE_EDGE_RISING>;
> +            reg = <0x1>;
> +        };
> +    };
> diff --git a/Documentation/devicetree/bindings/mfd/retu.txt b/Documentation/devicetree/bindings/mfd/retu.txt
> deleted file mode 100644
> index df3005dd3e3c..000000000000
> --- a/Documentation/devicetree/bindings/mfd/retu.txt
> +++ /dev/null
> @@ -1,24 +0,0 @@
> -* Device tree bindings for Nokia Retu and Tahvo multi-function device
> -
> -Retu and Tahvo are a multi-function devices found on Nokia Internet
> -Tablets (770, N800 and N810). The Retu chip provides watchdog timer
> -and power button control functionalities while Tahvo chip provides
> -USB transceiver functionality.
> -
> -Required properties:
> -- compatible:		"nokia,retu" or "nokia,tahvo"
> -- reg:			Specifies the CBUS slave address of the ASIC chip
> -- interrupts: 		The interrupt line the device is connected to
> -
> -Example:
> -
> -cbus0 {
> -	compatible = "i2c-cbus-gpio";
> -	...
> -	retu: retu@1 {
> -		compatible = "nokia,retu";
> -		interrupt-parent = <&gpio4>;
> -		interrupts = <12 IRQ_TYPE_EDGE_RISING>;
> -		reg = <0x1>;
> -	};
> -};
> -- 
> 2.53.0
> 
