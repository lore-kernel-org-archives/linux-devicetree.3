Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796371303;
	b=P+/PD5Vl2u/gQ6w2Nb6jjgSCt4Qd+oWJofD3kmGwSewK+f9xrOpLp9miUOMhrREnTlV5
	 d6+hsiSZ+utuX58tCKbSnCO9yJ/AnwCoYZZvcaym5O3o8km7PGYoAI5xBZrVjf+Fb3zUJ
	 WA0gG4jsjDUr5KRUnYNxvhKOxR5qRKBYNDaxs5y+JxJQuhidkTY80j8BFTVbXo9R3R37R
	 b9JKrbSsXIMauj0JXaznmel+810SfPT5ZOVBUs/ngRMskP3+eMoBC40DpLRWF/iPKFKwt
	 XKOG3VCp0oJz2hdftxgGnrX/209T41Ub3uGKQ878f7IvpOq7LXgdlWdX1yVftFwdnZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796371303;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=hn5+TleH0RRCzaFnnwPd6o3ZRI2xC3s5qyqluflR1RE=;
	b=ULHU2u5ieZo3L/XNuUapVSovhh/hxy6vgok2J584lYDLPGsSfVp06mS4nAA7PgJwL82D
	 fyossGA80KLAMVQUqPYpGO5Vvdeu9RI7B17fKII+zRsMMnrLHymquZ7JWphGtySKZPZS7
	 Lwya9ydQRz0R4fLPdrEs83i2gFBuoOrkbZbvIOqaRO/CC2Ptgr/uzWUWFYI87qU+YT51/
	 Oo3aGjmiODYnw1GVR70/aQjOD7dV24L5SUmqoqLKqfgJk8SNdsX/MWxJ2WGFWJSyqn7Tq
	 9RxXXg5sLkXYsIiNsnauv+lcaKKIX/nzHNRTyufzxKsJLpruM8tcLgvV7N16SCqLf8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VpZKfRUB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 654FD606A322
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 08:01:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VpZKfRUB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B2D5F1F000CE;
	Fri,  4 Dec 2026 08:01:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796371303;
	bh=hn5+TleH0RRCzaFnnwPd6o3ZRI2xC3s5qyqluflR1RE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=VpZKfRUBME8nIM3Jq6kTBBGmw7aVHxAhLSULuOc7R2/NXT3Ji7ubdjvJpYZ6HDtaL
	 9p+JC+OI2nWH87H5+z34dN0slp7EY32wmz3EV++TjuNYfEpXoZuY7durD8qPd/oCG6
	 yHsQriCRZyXfJLs9HVsLnpN2P+mCotM1eKOD+29f0fk8WOss0lygsmiE9iHcMDRuAc
	 0HFZr2RyaLPVSi6yjOJpLDyR06jPMCwR9CK+DRPK2nd3LshHJ7mOUqN8cWU7frn/cA
	 3bII/3jLxT/thej1Yf5jlP1hEldvQFk6uAmAXwX077P11p2mbjzXnB2PeLeL4JcNdx
	 2z20eC56CKodw==
Message-ID: <sashiko-outbox-249357@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 01/10] dt-bindings: interconnect: add the Qualcomm
 SM8250 Titan camera NoC
Reply-To: sashiko-reviews@lists.linux.dev
To: "Atanas Filipov" <atanas.filipov@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261204075339.4077387-2-atanas.filipov@oss.qualcomm.com>
References: <20261204075339.4077387-1-atanas.filipov@oss.qualcomm.com>
 <20261204075339.4077387-2-atanas.filipov@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 08:01:42 +0000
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
- [Low] dt-bindings: interconnect: interrupts listed before clocks in
  sm8250-cam-icc
--

commit 7f59b5f783d83d9932de850dba22bf27dbe747ce
Author: Atanas Filipov <atanas.filipov@oss.qualcomm.com>

dt-bindings: interconnect: add the Qualcomm SM8250 Titan camera NoC

This commit adds the Device Tree binding schema and interconnect ID header
for the Qualcomm SM8250 Titan camera NoC.

> diff --git a/Documentation/devicetree/bindings/interconnect/qcom,sm8250-c=
am-icc.yaml b/Documentation/devicetree/bindings/interconnect/qcom,sm8250-ca=
m-icc.yaml
> new file mode 100644
> index 0000000000000..7b35a0640c7f8
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/interconnect/qcom,sm8250-cam-icc.=
yaml
> @@ -0,0 +1,149 @@

[ ... ]

> +properties:
> +  compatible:
> +    enum:
> +      - qcom,sm8250-cam-icc
> +
> +  reg:
> +    maxItems: 1
> +
> +  interrupts:
> +    maxItems: 1
> +
> +  clocks:

[Severity: Low]
Should interrupts be placed after clocks and clock-names (and before
power-domains) here, as well as in the required list and the example
node?  DT binding schemas follow the canonical property order of
compatible, reg, clocks, clock-names, interrupts, and power-domains.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204075339.4077=
387-1-atanas.filipov@oss.qualcomm.com?part=3D1
