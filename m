Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796267759;
	b=C05l16akYtsmNTKntEkmsG9N8KQqKP956YV07UQjBktovSzIHrl+BAO709E32jebcglq
	 BcuXpqZPJSIPD/VXoeEEm3NJWBZ+JspKW+MIIxlhhCglDpdBYOUQ2FPCjxkI24+v7dEVS
	 azP74q2q1MQK/6hkpB1nmQ9FI3oBliheQ6NVuNC0Te3xsLTgPOrUvu9OCVEZ14D2nJEMn
	 hSn1UM019fqO4/sm6di4yD3WbKnPCHKm5BB1G/yEHegvcK2fBv885hNFyK5NqHrWLLh2U
	 87UCZZ2p3pSu9bF8uzFwM9yCWEV6uRrPeAReGFJJ0bFbTbvB1jymGavFFVBeFnO9f3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796267759;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=sO2GCzqUBmy86wvA1yCymkw+pk9PYzDwQaM1QShPkE0=;
	b=S7drBLIbY5E2MM5hr1lKz7DgMYw+cAlDj59driUiEN4eP9W3nL3YI1AQus3re77VPyZG
	 o4VekVkyhdel8YkRfp+o+UWetHuoxxDqXEopCJvRUh+ZByrr+OfeYkTvcxqyS8Kg6JThx
	 /BtIQ7O0LDD0Mu7+CVev13W/011GfKsm44h/hdTMkIYhebKht64zbvkefyWXNC51UsG8Q
	 APkjmrqJBtWAFvKRaK573q1F/XrhecVZk3A+L8GGCz/E6uCjIm+zkI00s6piUs0c6IRkg
	 n73CP0Lsi5zKGm8RcO6AwZX6vr7361/NYVvysIB6OrJ0+He7ebJBxb6WYtFtqO1Op/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m3fkIg6c;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0C67606A69A
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 03:15:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m3fkIg6c
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4243E1F00898;
	Thu,  3 Dec 2026 03:15:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796267759;
	bh=sO2GCzqUBmy86wvA1yCymkw+pk9PYzDwQaM1QShPkE0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=m3fkIg6cIXKzhsApKnkXgKffxoEjg1RSWrgntnNxjOlobRzFtKWlHbO3FxbKNzvYY
	 LUNjZKNhKXJXz2fDpK83OFiYirA+1AOSf4Cle2bEjOMidMl8ntRMm0ek1SKYJZsYP9
	 cQDYDo8+yDS/QoOULyKma59GQZVf81JYC3Xcdg1kV057jwAbh5g0x5sLV4d6MCg2tq
	 jTQZrrPkDMltemyzwIskV3Viaa4ynlg2yahsya7a9AtEIdPblXZZsvNySO+IfPHwnI
	 BLKaBLfD4YeFYAzruoEEvzS0srsJfo+9nXOkmst96RGFPbOUQO7gBGtaoqdM7KV8jw
	 q8U60iBIhE4fg==
Message-ID: <sashiko-outbox-247047@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 01/10] dt-bindings: i3c: Document generic bus timing
 properties
Reply-To: sashiko-reviews@lists.linux.dev
To: "Billy Tsai" <billy_tsai@aspeedtech.com>
Cc: linux-i3c@lists.infradead.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, Frank.Li@kernel.org, "Alexandre
 Belloni" <alexandre.belloni@bootlin.com>
In-Reply-To: <20261203-b4-i3c-hci-ast2700-v3-1-e8b9553560ed@aspeedtech.com>
References: <20261203-b4-i3c-hci-ast2700-v3-0-e8b9553560ed@aspeedtech.com>
 <20261203-b4-i3c-hci-ast2700-v3-1-e8b9553560ed@aspeedtech.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Thu, 03 Dec 2026 03:15:57 +0000
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: i3c: dependencies block contradicts independent
  period overrides
--

commit 0de1fa9b7455dc9ae0ce32d8589b24ab043c0559
Author: Billy Tsai <billy_tsai@aspeedtech.com>

dt-bindings: i3c: Document generic bus timing properties

This commit documents optional Device Tree properties in i3c.yaml to
override push-pull and open-drain SCL periods, push-pull SDA hold time,
tCAS/tCBP periods, and clock-stalling SCL low periods.

> diff --git a/Documentation/devicetree/bindings/i3c/i3c.yaml b/Documentati=
on/devicetree/bindings/i3c/i3c.yaml
> index 5603f2e7807db..7bbc6a66cf88f 100644
> --- a/Documentation/devicetree/bindings/i3c/i3c.yaml
> +++ b/Documentation/devicetree/bindings/i3c/i3c.yaml
> @@ -57,6 +57,85 @@ properties:
> =20
>        May not be supported by all controllers.
> =20
> +  i3c-pp-scl-high-period-ns:
> +    minimum: 24
> +    description: |
> +      Push-pull SCL high period override, in nanoseconds (tHIGH, MIPI
> +      I3C Basic Specification v1.1.1 Table 87). When undefined, the
> +      value is derived from i3c-scl-hz.
> +
> +      May not be supported by all controllers.
> +
> +  i3c-pp-scl-low-period-ns:
> +    minimum: 24
> +    description: |
> +      Push-pull SCL low period override, in nanoseconds (tLOW, MIPI I3C
> +      Basic Specification v1.1.1 Table 87). When undefined, the value is
> +      derived from i3c-scl-hz.
> +
> +      May not be supported by all controllers.
> +
> +  i3c-od-scl-high-period-ns:
> +    description: |
> +      Open-drain SCL high period override, in nanoseconds (tHIGH, MIPI
> +      I3C Basic Specification v1.1.1 Table 86). Open-drain timing is not
> +      a function of i3c-scl-hz; when undefined, the controller uses its
> +      own default.
> +
> +      May not be supported by all controllers.
> +
> +  i3c-od-scl-low-period-ns:
> +    minimum: 200
> +    description: |
> +      Open-drain SCL low period override, in nanoseconds (tLOW_OD, MIPI
> +      I3C Basic Specification v1.1.1 Table 86). Open-drain timing is not
> +      a function of i3c-scl-hz; when undefined, the controller uses its
> +      own default.
> +
> +      May not be supported by all controllers.

[ ... ]

> @@ -67,6 +146,16 @@ required:
>    - "#address-cells"
>    - "#size-cells"
> =20
> +dependencies:
> +  i3c-pp-scl-high-period-ns:
> +    - i3c-pp-scl-low-period-ns
> +  i3c-pp-scl-low-period-ns:
> +    - i3c-pp-scl-high-period-ns
> +  i3c-od-scl-high-period-ns:
> +    - i3c-od-scl-low-period-ns
> +  i3c-od-scl-low-period-ns:
> +    - i3c-od-scl-high-period-ns
> +

[Severity: Low]
As reported by Frank Li on v2 [1], does this dependencies block contradict
the property descriptions and commit message?

The descriptions for i3c-pp-scl-high-period-ns, i3c-pp-scl-low-period-ns,
i3c-od-scl-high-period-ns, and i3c-od-scl-low-period-ns each define an
individual default when undefined, and the commit message states that each
property can be overridden independently.  However, the mutual
dependencies require high and low periods to always be specified in pairs,
causing dtbs_check failures if a board overrides only one side of a pair.

Also, the commit message states that open-drain SCL periods are normally
derived from i3c-scl-hz, whereas the i3c-od-scl-high-period-ns and
i3c-od-scl-low-period-ns descriptions state that open-drain timing is not
a function of i3c-scl-hz.

[1] https://lore.kernel.org/r/avSczhZGS9cCcNSu@lizhi-Precision-Tower-5810

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261203-b4-i3c-hci=
-ast2700-v3-0-e8b9553560ed@aspeedtech.com?part=3D1
