Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797942928;
	b=MGEG2xnaHwMXm3Ol/HkFWpJpxo7uRgjhhzjvtr9GNbcsuxzGY+G2Q4jtCA+UzwAmvFZM
	 wqEewyDdp7Ek1qhxehMx911PqTKLiL/cCmQHhWZw7EwInyxAhfM0n9xw9zNtLu4ogexOx
	 Ntipl29F9LxVk4oO91pNhGa+AZZL4NcmHtskUIjMYG3YNcW3tr2dW4j28XQN0AAUTnX1c
	 kck1TkcG0T49TKLFK6VMqgU/rMJfajMoyuysK43c012iVQ/Abjp/wFZC1oCdrQ7qKuS+R
	 fDc+DsiY6WQTMlk3Vy0+6ATzLLpLYZrVZ2y19QCafV5XvVxUYb9TsiN/OuEJTxk+QGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797942928;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=SIGJacatnMM4dZ2veOth/bOWk+9lTTkq8J7SvkaWpdA=;
	b=3RYiBZ2NPPfFpqQS7p0kfN1pShuMNY5dVn/94yN04mOd2x0/oa4nTO3BcRUB8G2Kk8k2
	 zR8djWRXZ0TmtX7XFeNvVtUKT1iFoUOcSj1QPuGrMCyJfpE6dsfa3OwUcUefYT7ENpBf9
	 JG3deyvzOLQizJGvZBKFF4qIkaxrZ/D97cVrGpl20gLzqIKTUd4RlT5zYmL4103Msh5gf
	 spd3oTJo9Qhvjp5dIa/nPJhPbx6a01ywiGfigdSLEqvldkaX5aQnY1lm/xUPsCtG9uWHI
	 vCoabTR2waE/+9oGge9w3nnTSlwEzhq/hBArKoWgp/gc21MQc/TDzA/vEXIKqhZ0COg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nOE4iugM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AF63606A333
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 12:35:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nOE4iugM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 731FF1F000D9;
	Tue, 22 Dec 2026 12:35:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797942927;
	bh=SIGJacatnMM4dZ2veOth/bOWk+9lTTkq8J7SvkaWpdA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nOE4iugMmmgOO6s7VKzZ1WPsNc4UBezOUHS86jln0ZDh9dbrY46iCi2syZm9y/y76
	 6cRPWnuHKYuuYNJm7lPb9kbP0WMAHHDQUlzTHhANpbuAlrfPSN6S+TxpyEba5/fOHM
	 uOCh8XvxIsOPJdE4940nxn8uOgVigugEywbGk5MG8BIRrxHFU7ADzil5RfKtsmRP7j
	 cgEB4rKdIlHqWbIvNRv1uo175RM2AnSaaeBohGxgG296tZAUmZdlWg2yhpQZvHQ+VD
	 hOPa2kMTZvFtOAkrLFc45skdEBAdPt3TLSOzi9ULg9aHW6VchpSW38TPDtcHMuKNzD
	 T6njF8/NeHyhA==
Message-ID: <sashiko-outbox-284268@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 1/2] dt-bindings: edac: Add RISC-V RERI error bank
Reply-To: sashiko-reviews@lists.linux.dev
To: lianfeng.ouyang <lianfeng.ouyang@starfivetech.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261222122507.3572-2-lianfeng.ouyang@starfivetech.com>
References: <20261222122507.3572-1-lianfeng.ouyang@starfivetech.com>
 <20261222122507.3572-2-lianfeng.ouyang@starfivetech.com>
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
Date: Tue, 22 Dec 2026 12:35:27 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] dt-bindings: edac: conditional interrupts rejects
  interrupts-extended
--

commit 29f26ac7f0ee92b7b250a419038c36c8f0f588b3
Author: Lianfeng Ouyang <lianfeng.ouyang@starfivetech.com>

dt-bindings: edac: Add RISC-V RERI error bank

This commit adds a devicetree binding schema for RISC-V RAS Error-record
Register Interface (RERI) error banks, with StarFive JHB100 as the first
implementation.

> diff --git a/Documentation/devicetree/bindings/edac/riscv,reri.yaml b/Doc=
umentation/devicetree/bindings/edac/riscv,reri.yaml
> new file mode 100644
> index 0000000000000..3cace74a04a34
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/edac/riscv,reri.yaml
> @@ -0,0 +1,97 @@

[ ... ]

> +allOf:
> +  - if:
> +      properties:
> +        compatible:
> +          contains:
> +            const: starfive,jhb100-reri
> +    then:
> +      required:
> +        - clocks
> +        - resets
> +        - interrupts
> +        - interrupt-names

[Severity: Medium]
Does requiring interrupts directly inside this conditional then block reject
nodes that use interrupts-extended?

dtschema only rewrites a required interrupts entry to also accept
interrupts-extended when the same schema dictionary defines interrupts under
properties, which this then block does not.

As a result, the binding's own edac@130e0000 example using
interrupts-extended fails dt_binding_check with "'interrupts' is a required
property", and dtbs_check rejects JHB100 nodes wiring the two RAS signals to
separate interrupt controllers.

Removing interrupts from required here and adding a oneOf under then
requiring either interrupts or interrupts-extended would allow both forms.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222122507.3572=
-1-lianfeng.ouyang@starfivetech.com?part=3D1
