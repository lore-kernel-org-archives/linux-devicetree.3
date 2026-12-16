Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797437226;
	b=BIRt7oYub0hkoZocLBadZXbA9NksUD1dBMOMUrjklkCXu/swDsU3HP4qA7DVq7A4AHbm
	 smYu7hw20sVhO6ZYWI9FiOYg8/5RS4v+e6UsOCzMyHod+M41YZa2KsYyMN+HGYIOkd7YZ
	 FrRjoJAtwUhvGelBdYmnN4hX4RpNqCTeKg31tDvYHzItYxq/WsZytPGO2+zog7RKCN3r/
	 JiVRcLYqcrjkOBZQvQ8/RqpamxdIpzq0bJ5dPmY510kjr5T4y2wbdItAH6tBFk7VzUWYY
	 g9IcvriUw/8iqSiqYtfjl7QIHhqJ71x1DpqBvWKSCi4phCWLMWVz6U2PU0EoE7vZTEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797437226;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=n27R95x5fdpWvhF++OGmvHSjwZdk99ptm3EwJI00awo=;
	b=RQubv7eRsHr5RvjMuTVwLN7S9PZaJK5N+Rdct4xc2AvI52Yd6VsZfxnBKvN/AVuT6GH4
	 6de4Zy9mooFrMOb0tqByvuzFQTszNfJ4OOxEUwScE35oYtI8RF7+dXUWMYPTEv1oMf0WS
	 qiDDhDMfyVbAZwsSvoqk4Hkm8GjdNQLhFvI76D2rglZaFmhKw5xluUWPNK8neXifQ60I6
	 kpKkZ4KUuOxgFS/jMLLOxeyr/i8YKpTCIgt2uC4+M/bVc1j5jitQ07um1NUSXBmXvGmdF
	 QJg3IRiKIh5rkt0BK70wnda4N/Eh43oDUgBIWGsi292ueKO6prvg0y6lQOUTdAa8myg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g6p1NPOC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CD14606A6BB
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 16:07:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g6p1NPOC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A690A1F01574;
	Wed, 16 Dec 2026 16:07:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797437225;
	bh=n27R95x5fdpWvhF++OGmvHSjwZdk99ptm3EwJI00awo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=g6p1NPOCzf0PoOFO91Lvps5Ar5pMU/JH5Rlvd10vMymjR6fR0FiiKWwiGJ7v/fmpu
	 ylwAYa7Kj7ZuA1uAqxVMAfVF+5RKeJepg9My1857v/g9onZUDotaym9fhDt4l9grx4
	 NIao9K2A6tExwrJie4FU4wbmwKUuXLs3504HG3H/DqDt+yGwb/4eULjLfcjxBIj0qN
	 1GWt6F7paw6nlCwRGsSlLowv/PtBE1jlIGP+s8GL6uciL90okaBoVk6D+2CAwzgKgw
	 XB1U7YLYtTNLx/kBsHprbAIv06NfYu6CuRWGFhbK6mV0qbPsBr8toIZ7RVuSOFbTcc
	 umSAyp7G791Wg==
Message-ID: <sashiko-outbox-273414@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v11 12/13] dt-bindings: display: tegra: Document 8-bit
 CPU parallel interface
Reply-To: sashiko-reviews@lists.linux.dev
To: "Svyatoslav Ryhel" <clamor95@gmail.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261216154956.405944-13-clamor95@gmail.com>
References: <20261216154956.405944-1-clamor95@gmail.com>
 <20261216154956.405944-13-clamor95@gmail.com>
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
Date: Wed, 16 Dec 2026 16:07:05 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] dt-bindings: display: tegra: standalone dbi example is never
  validated
- [Low] dt-bindings: display: tegra: unused bridge_input label in dbi
  example
--

commit 4f9d4883e8f45957a561a5260adc5c2c622d4500
Author: Svyatoslav Ryhel <clamor95@gmail.com>

dt-bindings: display: tegra: Document 8-bit CPU parallel interface

This commit adds a DT binding schema for the Tegra20/30 display controller
MIPI DBI Type B interface and references it as a child node in the Tegra
display controller binding.

> diff --git a/Documentation/devicetree/bindings/display/tegra/nvidia,tegra=
20-dbi.yaml b/Documentation/devicetree/bindings/display/tegra/nvidia,tegra2=
0-dbi.yaml
> new file mode 100644
> index 0000000000000..fff34e58756f2
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/display/tegra/nvidia,tegra20-dbi.=
yaml
> @@ -0,0 +1,97 @@

[ ... ]

> +examples:
> +  - |
> +    #include <dt-bindings/gpio/gpio.h>
> +
> +    dbi {
> +        nvidia,interface =3D <0>;

[Severity: Low]
Is this standalone dbi example ever validated by dt_binding_check?

Because nvidia,tegra20-dbi.yaml has no compatible, $nodename, or select
property, dtschema defaults to select: false and only applies it via $ref.
The only $ref is in nvidia,tegra20-dc.yaml, whose example omits dbi, so
neither schema validates this bare dbi node and errors can go unnoticed.

Moving this dbi node into the example in nvidia,tegra20-dc.yaml would
ensure dt_binding_check exercises the schema.

[ ... ]

> +            port@0 {
> +                reg =3D <0>;
> +
> +                bridge_input: endpoint {
> +                    remote-endpoint =3D <&dpi_output>;
> +                };
> +            };

[Severity: Low]
Can the unused bridge_input label be dropped here?  It is never referenced
in this example, which violates the guidance in writing-schema.rst and
fails scripts/dtc/dt-check-style in strict mode.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216154956.4059=
44-1-clamor95@gmail.com?part=3D12
