Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912387;
	b=4COPIbBXzaHg0KHZuf+3kx4ndp2TFMSysq1IUhtppp5qR9DCtyGCVmU0URo1q8Rq3+Ye
	 RHVw5Iz6okscjYY8Ruf1+19WgFyVKi9zrX+OAUNkAx84/Ze4OCFzh3KYgHbYI1wtHDyhU
	 b1JXmp/4pmgdnXU1NU9NTQ2M/J6ZcRLHDSldcuYKkCnwMTeL8fxg2MQOENXiIpIXfvkyB
	 G3rA1OooBHLHXY/oKaTO+GZf/5yliz1Qvjjc/IrBYq3VhOTwQn+XeK2dWgaiGIQk8Myx0
	 +PiUmvI+CQvE6Dtv3LWtL1EyZr5NssI9rcHIPdwfFBIZpJEDiorW68aw4w53zhW6KRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912387;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ert5VEVi/RuDWT0+DA+bm7GGl7xn3XOrkl1H0gAERmM=;
	b=uXBLDG2pz56OIhUnt5hp4qoZUMb5dPHfCWpyNT3tPJnOyRrlxtxssSGlzmDvhZ193t40
	 pWxwrdf2pL/TbXrm8P8x2316D964+OTxj9RoJewwboENuIgvY4RrIPHY1v2PJaZZgrVMx
	 au5c0laWdrMSmGYxBx0AG7IpDIKIP3WhN6cuXdSA3U2id+FQHF1cxypUhKklqxon25ViH
	 5VQdAgIVf6Fc1d+mV8ADFbFLcdlvMGGz0Vtqwn/zczwUD9BSurywMA8ZqtE8KByZdwPJD
	 DOWN/pwN8cs4myHBIMdc+6AHZ89D19Io88AZL194fu9af2FIVE5lh2pDzrDcAsw/yJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fX9Arqjd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65A05606A31A
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 14:19:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fX9Arqjd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0D0911F0092B;
	Thu, 10 Dec 2026 14:19:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796912387;
	bh=ert5VEVi/RuDWT0+DA+bm7GGl7xn3XOrkl1H0gAERmM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fX9Arqjd9fx2tRiEbDAiHbGfmB+4rahN/wdcml+5rdr12yEUto+WOwDhPvEIcYVgj
	 zkdpJrpmuul7chdduohWDBQp1OcXVfaJugqWdh/N3iVuvk0Wi+eLc3QLnUV3dHNgGb
	 QHcE6ddAkgo/+BuozNxd7RYXfhKKopZ7ogcYNx09moxiPu0kK7TEiSnwzxhy/MCvkM
	 A67DAo0T4/IpGkUA5XiNz3OCRgYSaX9hU3tVs/tIQxBU/vDnfmGdfWYlobDzBWFPFA
	 Lvv1IqKnp8KxR4NxHzCgR6FyTlO2pUg4fD9TjHjpIjx8WDOwAfeaJO6LI7dhxvUFqL
	 GL+9JHkMaXZ0A==
Message-ID: <sashiko-outbox-261257@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5] spi: dt-bindings: cdns,qspi-nor: Update
 minItems/maxItems of resets for Cadence OSPI controller
Reply-To: sashiko-reviews@lists.linux.dev
To: "Amit Kumar Mahapatra" <amit.kumar-mahapatra@amd.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261210140802.2406921-1-amit.kumar-mahapatra@amd.com>
References: <20261210140802.2406921-1-amit.kumar-mahapatra@amd.com>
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
Date: Thu, 10 Dec 2026 14:19:46 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: spi: missing Fixes trailer for commit 13f1033e0758
--

commit b04cb1864ab9fc215064f710fdbeaac97e261bfe
Author: Amit Kumar Mahapatra <amit.kumar-mahapatra@amd.com>

> spi: dt-bindings: cdns,qspi-nor: Update minItems/maxItems of resets for C=
adence OSPI controller
>
> The Cadence Octal SPI (OSPI) controller on AMD Versal SoCs has a single
> reset, but the binding requires at least two "resets" and "reset-names"
> entries for every compatible, so a Versal DT that describes its reset
> fails dtbs_check.
>
> Lower the top-level minItems of "resets" and "reset-names" to 1 so that
> the top level covers all variants, then constrain each variant in its own
> if:then: block, listing the compatibles explicitly instead of using an
> else branch: Versal takes at most one reset, named "qspi", and all other
> controllers keep their existing limits.
>
> Acked-by: Mark Brown <broonie@kernel.org>
> Signed-off-by: Amit Kumar Mahapatra <amit.kumar-mahapatra@amd.com>

[Severity: Low]
This fixes the dtbs_check regression introduced when the top-level resets
and reset-names minItems were raised to 2.  Should this include:

  Fixes: 13f1033e0758 ("dt-bindings: qspi: cdns,qspi-nor: constrain minItem=
s/maxItems of resets")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210140802.2406=
921-1-amit.kumar-mahapatra@amd.com?part=3D1
