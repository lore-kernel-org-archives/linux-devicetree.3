Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797162158;
	b=0rKXIPHrbxLa/ScOpl7NGzrRtO0IiGBL+jnBJV0bP/Am2nsEmFT72jj8Fe6BMcT3XPXs
	 wdaQn0oUJi0rhqwSp6M+PC8k41I3rR5LWhYtU7O4ooge9wFqVuqHAJ0bODp+4FkyimDYG
	 pjTECkreQ5kfYaru35XL8BOfJnu9guV6oRfBJWBfFmtuuiTCrIJjfVi7dZ3krPfyivLIq
	 FVwWdozE3pdXk0rXd9+OVMLl65t2DTwnx5wwYo4tkOoxWauB8QxOvsNU5muC2OVZxPlfs
	 5ogrqINCajZjKuLXGsGgOyYZXXEX61s5wY0fxSP6IhRRBDSbIqwnOE823l5ohWmZ+2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797162158;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=drJwIt9Fp3eTPVv8xieZgiC6usrUu/7/qpSJ3+sE+LE=;
	b=FZT09OwQQkRr9tImEV1elZqJ2/AVhCEv0rsEyu1rgERp7gN2O0ARTcskX+/7egj6jaba
	 2aMy5J7hxW9p0fkX5W/y6yJEsL+KXnTE+9tGxj6TyXBM5H4ujkqmXsitkEMP0gi7Hw04X
	 ovY/NESrZq4geENUpTRj9aTs5KuZqkYixO+6dic1ebvg57I8fIlLs+cVr+zZnzhNftXhY
	 20Pjb9VfioQD+SkvFOkWD1eSdzAaAK0hpJrkSSparTfAQYVrAKIDyCtxcBPueCq3hrp6u
	 eN84NCmam8tJ7Pw3hL5bXOc/izpmy77fWwAapb3UnQsMhbQHGaBuW37KEaVGu7rYeVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GV996La0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A239606A31D
	for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 11:42:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GV996La0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AF9E91F00936;
	Sun, 13 Dec 2026 11:42:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797162157;
	bh=drJwIt9Fp3eTPVv8xieZgiC6usrUu/7/qpSJ3+sE+LE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GV996La06q8oVuYOAFebTzH9FCFcNn1SFNyNFWngg5Dt/x2LfF76rUJJeTtmSdh66
	 QUJw/bGPM47hqsIV6Wt3E+wKk+Og4rEaO/5G4QIGjwXIcLhEEXIBGTOqV75kiFyqN8
	 s4SwC11nW5DQRFuU+HQhgmrAyLruD72z2l28ZjCAV5eE7oO+ZvJC3TSGijC0VrEWoS
	 6nPW4OBODpsmnOk9jBcd+dFcJlOceS8/QiYW1IvC9NeDy3p4LSNUMxtkq2ja0UjEX1
	 h3WzQoBbBjB2IeiDYUE4MfI5XJTEN2wwakXSZ54vBnEml4g1qWhmMw8MBSIvfKLwQV
	 QvaMN66lAsSoQ==
Message-ID: <sashiko-outbox-266731@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 13/25] bcma: host_soc: Add BCM47622 WLAN bus
Reply-To: sashiko-reviews@lists.linux.dev
To: "Wadim Mueller" <wafgo01@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261213113411.2139181-14-wafgo01@gmail.com>
References: <20261213113411.2139181-1-wafgo01@gmail.com>
 <20261213113411.2139181-14-wafgo01@gmail.com>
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
Date: Sun, 13 Dec 2026 11:42:37 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] bcma: unused bcma_host_soc_bcm47622_wlan when CONFIG_OF is
  disabled
--

commit cbc0a28524b02c33e497ec390bcedc07ca4d9993
Author: Wadim Mueller <wafgo01@gmail.com>

bcma: host_soc: Add BCM47622 WLAN bus

This commit adds the brcm,bcm47622-wlan-axi compatible entry to
bcma_host_soc_of_match with embedded_wlan set.

> diff --git a/drivers/bcma/host_soc.c b/drivers/bcma/host_soc.c
> index d42777b7df8f6..069e5417e10ca 100644
> --- a/drivers/bcma/host_soc.c
> +++ b/drivers/bcma/host_soc.c
> @@ -170,6 +170,10 @@ struct bcma_host_soc_data {
>  	bool embedded_wlan;
>  };
> =20
> +static const struct bcma_host_soc_data bcma_host_soc_bcm47622_wlan =3D {
> +	.embedded_wlan =3D true,
> +};
> +
>  int __init bcma_host_soc_register(struct bcma_soc *soc)
>  {
>  	struct bcma_bus *bus =3D &soc->bus;

[Severity: Low]
Will bcma_host_soc_bcm47622_wlan trigger a -Wunused-const-variable warning
when CONFIG_OF is disabled?

Its only user is bcma_host_soc_of_match under #ifdef CONFIG_OF, while
CONFIG_BCMA_HOST_SOC does not depend on CONFIG_OF.  Building with
CONFIG_BCMA_HOST_SOC=3Dy, CONFIG_OF=3Dn and W=3D1 will warn (and fail with
CONFIG_WERROR=3Dy).

Moving bcma_host_soc_bcm47622_wlan and struct bcma_host_soc_data inside
#ifdef CONFIG_OF avoids this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213113411.2139=
181-1-wafgo01@gmail.com?part=3D13
