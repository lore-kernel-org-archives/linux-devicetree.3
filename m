Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796720089;
	b=OwQb2L6KI/KFlcJOs1listyNdwxmiuQWnNA63xwKzpe1wk2JiZzKnTiQTXElThVb2BCb
	 /WW1UtExPEpRrg5JFn8/Land4NAfBTEEDL9adH4V890tJdSPjezICeqh79TOccPEccCba
	 p/dWuufE1dT4coJ6G4WaSOLrucOgJfsvfOnsmU01Y9L/K1YvGi0rYswj+cirnZzgqL07/
	 C01G0Jq6I6gim1Y10ZUgW+czQgYynYcrV4vx7Psbyisp0iFpwGKZ0Av5FLslZLdFMjCW6
	 9g3AgPQnB0aIMYC85pEfT+IvxMlMxVbeHNiwco8syc+D/mAQeA8DVTNwM7EL6whapWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796720089;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=mlYzlPeaPU9OnNbjXpU/3QM+vIKM6Q1ome4m0+r+2mI=;
	b=YnuXRNuD5+QvSiOCS3JslfJt8H7v18wyX8axx+UM8dp+iEGphmMMQpdD+grPXpPjFTAn
	 xRkdv0e9bzbCbhGNDAjIj2W5CgTHMgcB3JAsBwntWhfnbnkpZXs4ZvqD8XVkgC35ilXf7
	 5RCIj/aRD71+5o22vV+cM3cMzj4sfagS4Kxw2SEmq0c5xaFPLnZwSzzxMPiS+CX8g5JpM
	 OLjJkAjkatRKok8123GKofh9ir1lg8w6aLvmOm08FD4Dk9VDs+rFl3Hnbr0AwKOEo9HxH
	 0GDVifXJNto4Aja3YHGATD6eJrd2x5sWShuxiupiDJxfR4yNwFDsc/E/H+phGaGof+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="lk/M9AcX";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3525606A32D
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 08:54:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lk/M9AcX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8878D1F0092B;
	Tue,  8 Dec 2026 08:54:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796720088;
	bh=mlYzlPeaPU9OnNbjXpU/3QM+vIKM6Q1ome4m0+r+2mI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lk/M9AcXp3HZIJWq48TOqx/Y9r9ywVCK985A5m/HFZUkC+TqS95LKNEUFY8ophCwl
	 KZQIl5AJ4UFweuxpHUZcHmED1JIMraMxoKLCRlcoK8DLwp0Uw4WFVHeCc9b375Ifdl
	 TfAuY94DQd8vwSLuAChH9UTJduw55IHZ/VQhG6yYijXwOyyPvx5WonWzf+CfQkNLY1
	 e/vs5GbkfCE/Sr/GNq4eP5UuVelgWfQMxIMYU9JlhSW+rm7ijg15PSGwoc4ynfJNmS
	 oUDzvz2gVRMPAFHWOGusTk8jtjCWgS3JujgImE8KgeJPYOT+42lecVUhl73PuUnJdG
	 pRw0Pj0qnixMg==
Message-ID: <sashiko-outbox-256025@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 4/4] ARM: dts: omap: am335x-mba335x: Add LVDS display
 overlay
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alexander Stein" <alexander.stein@ew.tq-group.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261208084351.1402365-5-alexander.stein@ew.tq-group.com>
References: <20261208084351.1402365-1-alexander.stein@ew.tq-group.com>
 <20261208084351.1402365-5-alexander.stein@ew.tq-group.com>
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
Date: Tue, 08 Dec 2026 08:54:48 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] ARM: dts: omap: undocumented and unused ti,pr-count-*
  properties on emif
- [Low] ARM: dts: omap: mismatched vcc5v5 label on 5.0V regulator-vcc5v0
  node
--

commit 3d1d8be40b8b570d5d3c43cf93db7b29ec497d37
Author: Alexander Stein <alexander.stein@ew.tq-group.com>

ARM: dts: omap: am335x-mba335x: Add LVDS display overlay

This commit adds a Devicetree overlay for the Tianma TM070JVHG33 LVDS
display on the MBa335x carrier board, along with a 5.0V fixed regulator in
the base board DTS and the corresponding Makefile target.

> diff --git a/arch/arm/boot/dts/ti/omap/am335x-mba335x-lvds-tm070jvhg33.dt=
so b/arch/arm/boot/dts/ti/omap/am335x-mba335x-lvds-tm070jvhg33.dtso
> new file mode 100644
> index 0000000000000..0ec4e303ec80c
> --- /dev/null
> +++ b/arch/arm/boot/dts/ti/omap/am335x-mba335x-lvds-tm070jvhg33.dtso

[ ... ]

> +/*
> + * See also:
> + * https://git.u-boot-project.org//u-boot/u-boot/-/commit/8c17cbdf8a8023=
abdd0009af4dc9dbc0541b4a0f
> + */
> +&emif {
> +	ti,pr-count-cos1 =3D <0x3d>;
> +	ti,pr-count-cos2 =3D <0x3d>;
> +	ti,pr-count-old =3D <0x3d>;
> +};

[Severity: Medium]
Are ti,pr-count-cos1, ti,pr-count-cos2, and ti,pr-count-old defined in any
Devicetree binding?

They are absent from
Documentation/devicetree/bindings/memory-controllers/ti/emif.txt, and
drivers/memory/ti-emif-pm.c never reads them.  Linux silently ignores them,
and they will fail schema validation once the binding is converted to YAML.

[ ... ]

> diff --git a/arch/arm/boot/dts/ti/omap/am335x-mba335x.dts b/arch/arm/boot=
/dts/ti/omap/am335x-mba335x.dts
> index c2bf44e4c4a79..768ae9214d491 100644
> --- a/arch/arm/boot/dts/ti/omap/am335x-mba335x.dts
> +++ b/arch/arm/boot/dts/ti/omap/am335x-mba335x.dts
> @@ -79,6 +79,14 @@ vcc3v3: regulator-vcc3v3 {
>  		regulator-always-on;
>  	};
> =20
> +	vcc5v5: regulator-vcc5v0 {
> +		compatible =3D "regulator-fixed";
> +		regulator-name =3D "VCC5V0";
> +		regulator-min-microvolt =3D <5000000>;
> +		regulator-max-microvolt =3D <5000000>;
> +		regulator-always-on;
> +	};
> +
>  	sound {
>  		compatible =3D "simple-audio-card";
>  		simple-audio-card,name =3D "tqm-tlv320aic32";

[Severity: Low]
Should this label be vcc5v0 to match regulator-vcc5v0, VCC5V0, and the
5.0V constraints (along with the power-supply reference in the overlay)?

Because am335x-mba335x.dtb is now compiled with -@ for overlays, vcc5v5 is
exported in /__symbols__ and becomes part of the overlay symbol ABI, where
renaming it later would break external overlays.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208084351.1402=
365-1-alexander.stein@ew.tq-group.com?part=3D4
