Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796890399;
	b=5K0RIa9esoBQU7eTGg5OwamYWdrSZSpbybSdot4LYkr3i4hIR9CkKt7bpX575n7LVIGV
	 34Uwo2hvfL67f2qSPFjeq4vMLBTRhAREBHKhmaM7KIcM/2tk4Dh7asFaiaHEsVmqOdAla
	 Z6eilgKZjYMA6pg50YJ0pKHZVAsiaOzEKuBNtREb10KjI09SXWiVbO0pQAv3kzhZNaxdr
	 aF5ptCkxsrjngsC7TIo5jac2gw0VOy81WxrHkjSWOeRnoBfakhtxwJe+ZJqwjcFw5/WGu
	 0n/Rcw/imAy+fvFaQO/JxmXbAWJ6yHul1ulMy7m8tU+wLXM5r3QANWNpm3Pd4VexbxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796890399;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=nbzrFzeq6U8IW+gTVNkhqdhWKU9O6nXfKGdDc/CgtTM=;
	b=h+8yrPq45qu6Ptl6Hpobv00nTwe0VJGdhtm+CQaYZwnTvlnPgizYE23OnG/LZKBqHhOf
	 3b26B/13HEkSjyFZn4Ppi9ycDtqLzFGPrnZK3/nMW63DXI7O2Q5be6yA0Gc05YcgiiuMA
	 cHjqmN1SsnfK93Qe1bJXD1k9/MSjnUa+Qg+kUWqqK5l5X5ky/46SSDTwEvhX52BDPgdoC
	 qrYIVRnpyS2G9+zk2bC6Zxt/rvcE7XMYK1H0U85KKNkB10KmLO2/ZAkwcKgp+2maNd1eo
	 IA+JY9PKov09ErqvCP/SlmwGRBhFaZCOzgEQj4bYWrn4e8oOQvkXDEzSoAXzIRh5lOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KmKGjrxk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95527606A31A
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 08:13:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KmKGjrxk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 37EED1F00936;
	Thu, 10 Dec 2026 08:13:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796890399;
	bh=nbzrFzeq6U8IW+gTVNkhqdhWKU9O6nXfKGdDc/CgtTM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=KmKGjrxkdCjyScKkC+lm7eIrufaVGPPXZZRZNFkN7/5BMs4i+GUBaCHjC3JkKP4SY
	 7yvh7v+TmFmsYtmfcIxwxdgs688R8COvEVDYEnnmobf39a9rDqJAG++AelqsUR9Jw9
	 Vpj4O4KR8Nqijam0v0vQCbv3h/s64qZgI3Glal5WTdnEP+BKA+FqdUgk8f5Wd+fuF8
	 nkDIFvJEAe+ltimcrVYXwVSPRrFA7IXsaLhScHlIcVsdTKroADEtJT/xdOWROW3n9E
	 e9ah3OYZskmrXBS/7kwfjduW7luBCcTha9HUJv9kQdOa5IMtxCrrZoCFECDuWZogKN
	 Cpo3UXsr1JsFA==
Message-ID: <sashiko-outbox-260500@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] dt-bindings: i2c: i2c-cbus-gpio: Convert to DT schema
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ankit Khushwaha" <ankitkhushwaha.linux@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261210080256.479846-1-ankitkhushwaha.linux@gmail.com>
References: <20261210080256.479846-1-ankitkhushwaha.linux@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 08:13:18 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] dt-bindings: i2c-cbus-gpio: use items list for fixed 3-entry
  gpios property
- [Low] dt-bindings: i2c-cbus-gpio: fix example gpios brackets,
  whitespace, and flags
--

commit 2f037e4ce17216dc1a913a6c4bcc8e8e531c2a21
Author: Ankit Khushwaha <ankitkhushwaha.linux@gmail.com>

dt-bindings: i2c: i2c-cbus-gpio: Convert to DT schema

This commit converts the Nokia CBUS GPIO controller devicetree binding from
legacy text format to DT schema YAML.

> diff --git a/Documentation/devicetree/bindings/i2c/i2c-cbus-gpio.yaml b/D=
ocumentation/devicetree/bindings/i2c/i2c-cbus-gpio.yaml
> new file mode 100644
> index 0000000000000..b73acebe517df
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/i2c/i2c-cbus-gpio.yaml

[ ... ]

> +  gpios:
> +    minItems: 3
> +    maxItems: 3
> +    description: GPIOs for CLK, DAT and SEL signals, in that order.

[Severity: Low]
Should gpios use an items list with a description for each entry instead
of minItems/maxItems and a single free-form description?

Because cbus_i2c_probe() expects three positional entries (clock, data,
and select), DT binding convention is to document each entry under items,
which also implies the three-entry count without explicit minItems and
maxItems.

[ ... ]

> +examples:
> +  - |
> +    i2c {
> +        compatible =3D "i2c-cbus-gpio";
> +        gpios =3D <&gpio 66 0 /* clk */
> +                 &gpio 65 0 /* dat */
> +                 &gpio 64 0 /* sel */>;

[Severity: Low]
Does this gpios example fail dt-check-style in strict mode?

Stripping the /* sel */ comment leaves a trailing space before '>',
triggering the "extra whitespace inside <...>" check in
scripts/dtc/dt-check-style.

Per dts-coding-style.rst, each multi-cell entry should be wrapped in its
own <> separated by commas with comments outside the brackets.  Per
writing-schema.rst, the raw 0 flags should also use standard defines
such as GPIO_ACTIVE_HIGH from dt-bindings/gpio/gpio.h.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210080256.4798=
46-1-ankitkhushwaha.linux@gmail.com?part=3D1
