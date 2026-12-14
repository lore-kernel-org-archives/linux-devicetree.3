Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797260995;
	b=mkIo1HaQnStJ7kuTg4cZOfFD1ixOsRLBRaHMuhJs9JeerhYrLv+cJiw0PKaJoSa2Hm1Z
	 HfZzxR/N78RLADgLrv2GAf21e6/YsimDK42fZ412fo9ErKgH4x5+8kVMzVzP4nR5PzS1y
	 ubc7Q/vHLCZfi9oUwO8JsnPVSTDeNOfnZsFm89QqJxFlADKR1z20PycGTVwmZRHlK4j65
	 VbYLtbVvUWaVcqqnc7gYKxacHL4/qtE74mW8yCJy8VDmAMC+6/EJVH7zVZM3m2dHIU7a+
	 4Wpo1BZWgY1eI4eotnvYtjS8wtqJHDCMxupofh42MQ640FkmtJehms49j6a+557QM3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797260995;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=FlzZamRJWafHPMfi8RhHeiU997WynD+jh09DVAe/RaE=;
	b=STcSw70eZF6xoYiOcXvERzgNQZWGWegguQ+nor1/iXA072AChBTk79lhe5mGwU+qJS62
	 kqtGjdCO34dQPWQL7hrsSTxV7PU8LYbGqLiCDq5xnMnf0xuzSxoOxJ7JlR/9haKUj2LMc
	 ltfocubZGjhK4DKPkG1DeTAWI+ZzTMH70W6+VaWOiIvIWpfcNbW+srndrhInnfCLxMiTE
	 ugQO1HOS5ebYO3s0Z8S0rvf6kOREwzxwuepfeKaK7Qb5TMlAn7FjOjzIqGtBg4dC4kDC6
	 d6bdc3DLdxtepbhF812hnUjRhk9o5zAenrUMO+jN/Qy7+gq6TcIaZt8RsX9V44UkCnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l9ogJUhG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7FE7606A32E
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 15:09:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l9ogJUhG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2571F1F01568;
	Mon, 14 Dec 2026 15:09:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797260995;
	bh=FlzZamRJWafHPMfi8RhHeiU997WynD+jh09DVAe/RaE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=l9ogJUhG456baF5tNVl881+gZdAF3f4BTQ+v9DcE1t6/zDzEvm1dHzbM2eKgFGEpw
	 Bh4Fl29W0zC69KhwGX93lmDM5WchJBNuzE0CcfrdU4pUriQemT+PBjYJ7D9dMssD1E
	 VGKkJEn6sUMxZ19BF+vAsSbdL5THh98IhKhpNDu3RVMc0pXr2a5g8Co2+cv/Y3cUb8
	 iVJkEoToQyJkY4j5CZyD6/KroGgWuliQMPGFtXQhkM8s46MruotO7emeJOA7/PSFoz
	 0Ob/h1huqyUjEWIKT1w0PmZesWnznHUCejq6btOKyoPTJsbTo+cTHs2taEcG3TRM4y
	 UB2lUcVeFncow==
Message-ID: <sashiko-outbox-268817@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 1/6] dt-bindings: arm: Add MPAM MSC binding
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yin Li" <yin.li@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261214-mpam-resctrl-dt-knp-support-v6-1-d66399ede171@oss.qualcomm.com>
References: <20261214-mpam-resctrl-dt-knp-support-v6-0-d66399ede171@oss.qualcomm.com>
 <20261214-mpam-resctrl-dt-knp-support-v6-1-d66399ede171@oss.qualcomm.com>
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
Date: Mon, 14 Dec 2026 15:09:54 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] dt-bindings: arm: topology in compatible and missing ABI docs
  in arm,mpam-msc
- [Low] dt-bindings: arm: redundant word binding in commit subject
--

commit 5d633070c44bcb588fa32286e5c27b157bdefb63
Author: Rob Herring <robh@kernel.org>

dt-bindings: arm: Add MPAM MSC binding

This commit adds a Devicetree binding schema for Arm Memory System Resource
Partitioning and Monitoring (MPAM) Memory System Components (MSCs), defining
compatible strings, register space, and the arm,not-ready-us property.

> dt-bindings: arm: Add MPAM MSC binding

[Severity: Low]
The "dt-bindings:" prefix already states that this patch adds a binding, so
the trailing "binding" in the subject is redundant per
Documentation/devicetree/bindings/submitting-patches.rst.  This could be
shortened to "dt-bindings: arm: Add MPAM MSC".

> diff --git a/Documentation/devicetree/bindings/arm/arm,mpam-msc.yaml b/Do=
cumentation/devicetree/bindings/arm/arm,mpam-msc.yaml
> new file mode 100644
> index 0000000000000..c703cb87c3f40
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/arm/arm,mpam-msc.yaml
> @@ -0,0 +1,66 @@

[ ... ]

> +properties:
> +  compatible:
> +    oneOf:
> +      - const: arm,mpam-msc                   # Further details are disc=
overable
> +      - items:
> +          - const: arm,mpam-memory-controller-msc
> +          - const: arm,mpam-msc

[ ... ]

> +    msc@40000000 {
> +        compatible =3D "arm,mpam-memory-controller-msc", "arm,mpam-msc";
> +        reg =3D <0x40000000 0x1000>;
> +        arm,not-ready-us =3D <10>;
> +    };

[Severity: Medium]
Should arm,mpam-memory-controller-msc encode the controlled component's role
in the compatible string?

All MPAM MSCs share the same architected MMIO programming model and one MSC
can host multiple Resource Instance Selectors (RIS).  Encoding the component
class in compatible conflates topology with hardware compatibility and does
not scale to multi-RIS MSCs or other standalone classes without new strings.

For a top-level node like msc@40000000 with no parent controller, MPAM ID
registers do not encode component class or topology, so software matching
only the arm,mpam-msc fallback cannot identify or operate its controls.
This conflicts with Documentation/devicetree/bindings/writing-bindings.rst.

The schema also leaves the compatible forms and parent-node placement rules
undocumented: the requirement that standalone arm,mpam-msc nodes sit under a
parent controller to imply component class and CPU affinity appears only in
the commit message and an example comment.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-mpam-resct=
rl-dt-knp-support-v6-0-d66399ede171@oss.qualcomm.com?part=3D1
