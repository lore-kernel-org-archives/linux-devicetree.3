Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436718;
	b=bNb6u3yeSJqssgQtro67DZK7S9cHcQP1kHRVX+/dHQcAcu78ZWJAuKAn3zhWJLy9ZnWW
	 ET8Ofn5i5Q3Hz/v+XPKgWwvJR4eG67IpD57oTLMPcibIsgDMcPmWsHAH6zXBNqvkxdLQK
	 011hzYmUsRaCxjof3GNI5B39kpOv4W8SoY7uqmX3F/jfJHhJy0VwcpRED0zLyAHk5bAuA
	 2I4n1iiHiTgH7/NmvB5z4nxKoD3MD1at6/EJrNDn30y5Eo6Y2JSkr+oSpPi6EY2By9kDr
	 PlB6PGRezNPnrwBXKcYsYxYgur7Kd/mpGkXTIptaYTc9wvLBabwDs8SNgqUX1FAag7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436718;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=0F1dgmxkHEd0qfEPz7hm6bACQpcqDsZiyb9n3bvZw+0=;
	b=iMHmKFByMVvYECoZANU6/+gSatD/KHg6e9alE5nFmA767gA6taheVvXgdw7kTNhd46lC
	 D0BW9JvZhlRvlCI91eKw8cbxs743BdUT2HjSLTQu4iVZ+kgAGfj6TYwJJJGu5S/AzZoX0
	 uGK4ho6HS6dNAIuxBzbvjRlMJ/xKq0jvFZt3wYjj2CmVTbG5ntGkiDIbAP9IslSvFSGdM
	 u/jcN+W1S0asLcZT+U4YB9TncIefdCplKdNHWS6rriFpGDYdRrJZPdPZn1reyBc8rorgX
	 opgrBy6Q5rd6H95pYJ0pu8U3SeltJcF8ZXEwn1SQpa2jKdddGQ9nIUe16X6qADto4vw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kKODT1Ph;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31968606A320
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 15:58:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kKODT1Ph
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B7DA91F01566;
	Wed, 16 Dec 2026 15:58:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797436718;
	bh=0F1dgmxkHEd0qfEPz7hm6bACQpcqDsZiyb9n3bvZw+0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=kKODT1PhEulIAUO/WXT5KOqA2NaeN3vEuZ7NugOJxZ+nV3cNksNHiQazryP8Rax71
	 hEph4YJTgNdjNA72NduK0NCoLzKzXJ5FCR0aXym/RmmxgWzR0Klcaq+lmIPS85ecrF
	 3sdOWkmBGfxtg9nZy5UnJLKrMl0Fakg/Ia/6w+1SUB3xVZFINUfVaq/J+GdC/bphc/
	 ebPSfS2W3tFDvtkjWGsLlhraaBluGdpic0aPsLFEQcjPgwB04J+ZPEbOb15I2sc12a
	 n+ons+JmfgHQOAS0kzL4xiDqSxfK+GG966tThYAs7VTVPi+DN5jtP3L2YgeWqaULdQ
	 0jfvORBjdIrtw==
Message-ID: <sashiko-outbox-273385@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v11 06/13] drm/tegra: dc: Add elements required by Tegra
 MIPI DBI
Reply-To: sashiko-reviews@lists.linux.dev
To: "Svyatoslav Ryhel" <clamor95@gmail.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261216154956.405944-7-clamor95@gmail.com>
References: <20261216154956.405944-1-clamor95@gmail.com>
 <20261216154956.405944-7-clamor95@gmail.com>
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
Date: Wed, 16 Dec 2026 15:58:37 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/tegra: dc.h comment misstates DC_COM_PIN_OUTPUT_SELECT
  function count
--

commit 4997a7c77483fc14cb9356626b6871f1af031442
Author: Svyatoslav Ryhel <clamor95@gmail.com>

drm/tegra: dc: Add elements required by Tegra MIPI DBI

This commit adds Tegra display controller register and bitfield
definitions in preparation for 8-bit CPU interface (MIPI DBI) support,
along with formatting cleanups in dc.h.

> diff --git a/drivers/gpu/drm/tegra/dc.h b/drivers/gpu/drm/tegra/dc.h
> index 0cb0515968b35..f6afa48e31b0b 100644
> --- a/drivers/gpu/drm/tegra/dc.h
> +++ b/drivers/gpu/drm/tegra/dc.h
> @@ -272,14 +272,82 @@ int tegra_dc_rgb_exit(struct tegra_dc *dc);

[ ... ]

> +/*
> + * DC_COM_PIN_OUTPUT_SELECT(x) is a set of 7 registers that allow select=
ing
> + * one of 7 functions for each pin using 3 bits. Clearing all bits sets
> + * the pin to its primary function, while setting them to 1 configures it
> + * as a GPIO output. Other functions are unique to each pin. For details,
> + * check "23.7.17 DC_COM_PIN_OUTPUT_SELECT0_0" in the Tegra30 TRM.
> + */
> +#define DC_COM_PIN_OUTPUT_SELECT(x)		(0x314 + (x))
> +#define PIN_OUTPUT_SELECT_MASK(x)		(0x7 << (x))
> +#define PIN_OUTPUT_SELECT_PRIM(x)		(0 << (x))
> +#define PIN_OUTPUT_SELECT_OUT(x)		(1 << (x))
> +#define PIN_OUTPUT_SELECT_F2(x)			(2 << (x))
> +#define PIN_OUTPUT_SELECT_F3(x)			(3 << (x))
> +#define PIN_OUTPUT_SELECT_F4(x)			(4 << (x))
> +#define PIN_OUTPUT_SELECT_F5(x)			(5 << (x))
> +#define PIN_OUTPUT_SELECT_F6(x)			(6 << (x))
> +#define PIN_OUTPUT_SELECT_F7(x)			(7 << (x))

[Severity: Low]
Should this comment say "one of 8 functions" rather than "one of 7
functions"?  The 3-bit field encodes 8 values (0 through 7), matching
PIN_OUTPUT_SELECT_PRIM through PIN_OUTPUT_SELECT_F7 below.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216154956.4059=
44-1-clamor95@gmail.com?part=3D6
