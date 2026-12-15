Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797363344;
	b=oMD3lMtgL/R8SsOUdIwg2jOb9ViDNhlH//icfQsrjlkvrxkrPotKZUz2+S04GlhS83oL
	 OPXDoC9UjBq/DisbTQOQncel0/MFfacmxGn+HGs8wGwp3rT61b6AhogRrzV1t0nGoVUWO
	 E5fdtagDudw+XvFh4FTUSe40DPenJnyPejXUa1gR8ylB+7ECntz1RxFUkvjxxdasQtwwo
	 GJtJHto0S0Xsf1IKBJ0Zd88d8xuy2de3qTGZtDo/tUmI+x4cgbD03fmOlPaQRXROP+mc4
	 nqaXcF4vZZPD8HjAva2oDPQSF1UrCvKBl+IVSAgbF9ROOltEibRnqZpl9IHJK//6n3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797363344;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=lQCO/P9JeAxCaLDpQHX7iUVh2MGsxoxoSEGen3espPI=;
	b=33IBvOTQipZu0H5nW/YjIaCeXfenJhcMpJ9UtHp7NImCgROeZUIm/9WnamEThhXvFJ76
	 gvqvy5rxd4hq0MDhWgngzitea6hEYo3sc9xHqBMHMn++D2jf7ai7Lt8MAXYfq4/6nOkF+
	 xuMJ6W/AZwMzGLyF6p33PDD4ukc/9WRWjRyW63gpGtbwjChsgdJadsxPmPCPbX8xz3Vpz
	 DIeN//9+rXiq4oICVUJjnAz/rE6GKxuvE+ToNx8MUhEb+xfWUF20DIikTwMBlvJ/eoukC
	 la/l8YkCEHn7WDnvEpvDsHpgAQebb3bwUjq4RAKtUrOoc0+KGvuXpmtzev/7TAvuIZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aVU4fH5E;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B84EF606A31D
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 19:35:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aVU4fH5E
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 179761F00936;
	Tue, 15 Dec 2026 19:35:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797363344;
	bh=lQCO/P9JeAxCaLDpQHX7iUVh2MGsxoxoSEGen3espPI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=aVU4fH5ERU1cWoE2ahK3WKa614Pb/lQJLa5XHg7yXtf30H/PFDVZnAnzbsq7L2UwZ
	 RqRTNhCpjjdJKu735QLoGv3+Cyt16IM021EdKxnJXEINqHPv7p5kfMM6IC7pdyYUX9
	 ZxQGhR5Rg0+w462BmE1yuEN9bz18zO74fV/EQH0C59jKPpj5KVyef1ptZi4KSsw8xZ
	 a81jLBxxp2GIVevlaOfEn88ra2wUUc5nqrtKFPw+eBSlI+SsQ00UQrQCiwEgKHIbZz
	 DpXWQfFObTAxM4IfPs3mDByPnNEL3Mf2993BISuieQ61lhCGAOBd4M7KDlIyoX5T8z
	 EhfQETWmO6Kig==
Date: Tue, 15 Dec 2026 19:35:40 +0000
From: Conor Dooley <conor@kernel.org>
To: shravan kumar <shravan.chippa@microchip.com>
Cc: conor.dooley@microchip.com, valentina.fernandezalanis@microchip.com,
	daire.mcnamara@microchip.com, robh@kernel.org, krzk+dt@kernel.org,
	pjw@kernel.org, aou@eecs.berkeley.edu, alex@ghiti.fr,
	praveen.kumar@microchip.com, linux-riscv@lists.infradead.org,
	devicetree@vger.kernel.org
Subject: Re: [PATCH 1/2] dt-bindings: riscv: microchip: document Motor
 Control Kit
Message-ID: <20261215-sulphate-imply-72d1ac95e179@spud>
References: <20261215103242.1039298-1-shravan.chippa@microchip.com>
 <20261215103242.1039298-2-shravan.chippa@microchip.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="Ex+VC/wR1bPAg/bh"
Content-Disposition: inline
In-Reply-To: <20261215103242.1039298-2-shravan.chippa@microchip.com>

--Ex+VC/wR1bPAg/bh
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Acked-by: Conor Dooley <conor.dooley@microchip.com>
pw-bot: not-applicable

--Ex+VC/wR1bPAg/bh
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCayGWjAAKCRB4tDGHoIJi
0pD/AQDuGya0XWGZbFl8Y60SRBLwMfLu0sq8QwV8tBc0/1xH4QEAtZsEix5NzkDB
6voFuXDtPTkkQer5+P5xc+ic8n1iOQE=
=dxGk
-----END PGP SIGNATURE-----

--Ex+VC/wR1bPAg/bh--
