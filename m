Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797162079;
	b=5W5ZVnG/hk6uPNuVAHO6+uz+dE3m2+gHTv9iGP5NP068KeDnqWj5K2ZuV26f7NG1kKGz
	 jsCBkT//tCBCK5J7rENfRUS2rMGibr2M6macutF7oCT++cCiU1ydpmO7Ge1rFvxUYoyhl
	 8kotseKpYCPQ4miNxbz3+PaANJkH5tqE0r3yG2lly5i1YBNZunOjl3Xc2L2o+WlvaGZNN
	 HPD8vync1TpVDHcFUsLOj+gGD5jC5vMouGbvRFP65QATx0LcrOMFQklF0t7FFi96PADV/
	 XnZC0SaHAKwp9TK5ohnoNX/wfMZkrz9DDoS+m4uJgaWqQVf680ef+g3koCpTG9qBVgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797162079;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=bqgIWEkoDuEpDxEXJeYyDlySkzC681A5C/2rTWmmxYA=;
	b=Y/Qd87I82coYSKSmVpf6rArdQ8wmJ62X1UUyngWdZunDvU+A0FbWN772LQdTMu5xCbGG
	 kdFYaNdg993RKeT5IalAtQZzNhDTNsw1UjrD6uwezq84ct4e4a4z0TViHMPYDWeK5nP15
	 DTmvidim+okBlvRcD0cgCeA1lF74rCxRHZ6XTOA84z4sLtehXuf9xBbsouSKvV52N1Azp
	 JDCY/1qlyDKjWRyhGMhbzNJshf35qfomvbNvXrMkOMWaGp5ei11PI5YTUAlZGioxYZUod
	 CuHygnGnD8KK9pqFbrX6uHtxxQ9vD4fd7zgzvgcpuL2C7n7FD//v0KR8Opka/LFd8+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J4mcQMp9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B070606A31D
	for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 11:41:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J4mcQMp9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 449961F00936;
	Sun, 13 Dec 2026 11:41:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797162079;
	bh=bqgIWEkoDuEpDxEXJeYyDlySkzC681A5C/2rTWmmxYA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=J4mcQMp9TbsLqobETKpQhvkBDcYwN6JeozVRFfCUT70zuRQYSm25dVnSw8VMdejJU
	 tdjYXxVgbQ9JdnweRDiK2z5G+QN1qba/DbZW9oyZGHRSg40pEXwtaAUmRROWbk/gMS
	 gr2zvkNYGgl2XUFoLgs+2OctyMUWzTekfOx9wGFawtnuo2poLSA/aHy5eBcK/cgzFa
	 ASNNWOCPnimKJw6/392DGpYNMdBjf3f4AUR8IbHMI6LythMQKEGKfu+1cj+ecoshpo
	 GsIA+5a64zKxAgRRRnmv4a3ynM86YqrB+ViQ7ScLSMQQgbz1dqqLv16GXs7+0OOkqX
	 +cZoJm2J0IJyg==
Message-ID: <sashiko-outbox-266727@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 04/25] dt-bindings: bus: Convert brcm,bus-axi to DT
 schema
Reply-To: sashiko-reviews@lists.linux.dev
To: "Wadim Mueller" <wafgo01@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261213113411.2139181-5-wafgo01@gmail.com>
References: <20261213113411.2139181-1-wafgo01@gmail.com>
 <20261213113411.2139181-5-wafgo01@gmail.com>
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
Date: Sun, 13 Dec 2026 11:41:18 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: bus: brcm,bus-axi example gic node omits required
  reg property
--

commit fbb32a2f5d972b4cc0c39c30f4a40b49337a34c9
Author: Wadim Mueller <wafgo01@gmail.com>

dt-bindings: bus: Convert brcm,bus-axi to DT schema

This commit converts the Broadcom AXI (bcma) bus binding to DT schema YAML,
fixes the example interrupt-map syntax, adds a GIC node to the example, and
updates MAINTAINERS.

> diff --git a/Documentation/devicetree/bindings/bus/brcm,bus-axi.yaml b/Do=
cumentation/devicetree/bindings/bus/brcm,bus-axi.yaml
> new file mode 100644
> index 0000000000000..14a59b4828b6c
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/bus/brcm,bus-axi.yaml
> @@ -0,0 +1,102 @@

[ ... ]

> +examples:
> +  - |
> +    #include <dt-bindings/interrupt-controller/arm-gic.h>
> +    #include <dt-bindings/interrupt-controller/irq.h>
> +
> +    gic: interrupt-controller {
> +        compatible =3D "arm,cortex-a9-gic";
> +        #interrupt-cells =3D <3>;
> +        #address-cells =3D <0>;
> +        interrupt-controller;
> +    };

[Severity: Low]
Does this gic node fail a full make dt_binding_check?

Setting compatible =3D "arm,cortex-a9-gic" without a reg property matches
Documentation/devicetree/bindings/interrupt-controller/arm,gic.yaml, which
requires reg.  Running make dt_binding_check with DT_SCHEMA_FILES hides
this, but a full make dt_binding_check fails on brcm,bus-axi.example.dtb.

Dropping the compatible property from the placeholder gic node (as in
Documentation/devicetree/bindings/pci/brcm,iproc-pcie.yaml) avoids matching
arm,gic.yaml while still allowing interrupt-map resolution.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213113411.2139=
181-1-wafgo01@gmail.com?part=3D4
