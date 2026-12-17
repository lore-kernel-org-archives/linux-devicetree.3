Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797499598;
	b=aBp75xrYObPagI4Gi7oOQznfFkbUza3T0GqVnLzSlT8bBBmFq6V5kNYuWDPh6zw0jzFg
	 YIZsT+wW+K5mWNNSwA6jMZC4pHQqEklIbmrzJlXhS1TJ+WES555ehOMJSAXiYWN0O/h53
	 rLyzSY65+R2I8crBCi1NfKIQKOo/ZzF85yQa8OTcxlu5Tf0fZ1FIGIGcPAW9y187zgNKt
	 BXs6d28KQvOOab+o+X1S7pO7wx3CFH5S/1l9eqyFY0MnrbAGGa9XVak/huNkHrFdh9DID
	 BAUQmsBkaQ6uAJQ/5ZXby90skPZmsj7rnq9htud2LhCxPYPZ5yk6ZQqaK7f6NGF7AdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797499598;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ULoRx2Ijf02Z4IPQKiuZfTxu2WrI0UonSPR/AF25rvY=;
	b=qhdvWJ6cEJXcYjsabM4feinF9XAGFbIr5jEAueAw8oQzOYqI84cXQutlsvpmoRMMikbN
	 U5P9gnS/bT5pUCr/GT7Bs9CHZYC5oq3u/M842dKaHdSmuhcnXLGiTt0TUD+fSldBCV0O6
	 BHgxby+rbUCWtbqf+eP3K5xElPgi8YWDIKkKIE283nJOpVNDZRWbx31+y8RNsMiyv2dpN
	 WUrEaR+MNuSFqgoQ+k5JDs/ouN8mNu2iaj4D+Sf2eSA4FxQtW4Ek6kS5vbnoFyoVwZkRu
	 PNVu5EHEDqc2m4ACg7Sth/h2mzpp1iyIkzEivsHBM1fpAyWrF7mqbEFUVz8VWgxSKlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OW1Y7Ax5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB155606A329
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 09:26:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OW1Y7Ax5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2A7DD1F00936;
	Thu, 17 Dec 2026 09:26:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797499598;
	bh=ULoRx2Ijf02Z4IPQKiuZfTxu2WrI0UonSPR/AF25rvY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=OW1Y7Ax5jBzBZoBQxM9TqCcSe0kKLz7+lfOsB0LMlhgt31C906qNO6AmCbquAbDvo
	 ZbNsFqYcLAjNoF7sEQedOFyNZnQPy2P8m8yCBS/tD7C0b2gu0QljE7K7LoLZ44PG3G
	 pE8DmQljRb+PY3U/RIoFEQ8UPcExc08u7yk0pwybZRWGsywdzNqpfETYMl7NsyeLp8
	 JSnQ8z4qOgsVjNOzdugLUeCIWHy0yZxvCNcjg2hcx7kFWzBUNoij0l0iCRUQl3laBv
	 awCMSBdUl50CGX2dE5JWc2QQ5Zzc8u7NllNPTFH/24glEBd+CeF3CDeNbbGt7YoR8B
	 laWNmojwmI99w==
Message-ID: <sashiko-outbox-274884@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/3] dt-bindings: timer: arm,arch_timer: Allow ARMv7
 timer without interrupt
Reply-To: sashiko-reviews@lists.linux.dev
To: "Stephan Gerhold" <stephan.gerhold@linaro.org>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261217-arm-arch-timer-mmio-early-v2-2-2e3365a99012@linaro.org>
References: <20261217-arm-arch-timer-mmio-early-v2-0-2e3365a99012@linaro.org>
 <20261217-arm-arch-timer-mmio-early-v2-2-2e3365a99012@linaro.org>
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
Date: Thu, 17 Dec 2026 09:26:37 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] dt-bindings: timer: generic arm,armv7-timer allows missing
  interrupts
- [Low] dt-bindings: timer: interrupt-less branch omits interrupt-names:
  false
--

commit 7c0c52f65871d380e893ca37c4e491dbed520e50
Author: Stephan Gerhold <stephan.gerhold@linaro.org>

dt-bindings: timer: arm,arch_timer: Allow ARMv7 timer without interrupt

This commit adds a oneOf branch to the ARM architected timer binding schema
so that nodes with the standalone arm,armv7-timer compatible are allowed to
omit both interrupts and interrupts-extended.

Link: https://lore.kernel.org/r/akKN8EKAOT7GTzdV@linaro.org/

> diff --git a/Documentation/devicetree/bindings/timer/arm,arch_timer.yaml =
b/Documentation/devicetree/bindings/timer/arm,arch_timer.yaml
> index c65e48a155ab6..34364b78fa184 100644
> --- a/Documentation/devicetree/bindings/timer/arm,arch_timer.yaml
> +++ b/Documentation/devicetree/bindings/timer/arm,arch_timer.yaml
> @@ -108,6 +108,15 @@ oneOf:
>    - required:
>        - interrupts-extended
>
> +  # Some ARMv7 SoCs (e.g. Qualcomm MDM9607) have a functional architecte=
d timer,
> +  # but there is no visible interrupt in the GIC. The timer can be only =
used as
> +  # a counter, so the SoC must have another working timer to function pr=
operly.
> +  - properties:
> +      compatible:
> +        const: arm,armv7-timer
> +      interrupts: false
> +      interrupts-extended: false

[Severity: Medium]
Should the interrupt-less exception be gated on an SoC-specific compatible
rather than the generic arm,armv7-timer?

Allowing missing interrupts on standalone arm,armv7-timer weakens dtbs_check
for 76 in-tree ARMv7 DTS files using that compatible, letting omitted
interrupts pass silently.  It also conflicts with the binding's top-level
description, which states the per-core timer delivers per-CPU interrupts.

Existing kernels and other OSes matching arm,armv7-timer fail
arch_timer_of_init() with -EINVAL without an interrupt, while older kernels
still enable vDSO clock symbols in cntvct_functional().

Scoping this mode to an SoC-specific compatible such as
qcom,mdm9607-armv7-timer (without an arm,armv7-timer fallback) would keep
strict validation and backwards compatibility intact.

[Severity: Low]
Should this branch also set interrupt-names: false?

interrupt-names is declared in the top-level properties without a dependency
on interrupts or interrupts-extended, so an interrupt-less node with an
orphaned interrupt-names property would still pass schema validation.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-arm-arch-t=
imer-mmio-early-v2-0-2e3365a99012@linaro.org?part=3D2
