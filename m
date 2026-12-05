Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796485757;
	b=IbpE7sRpvS+TBwDdrbwJ5CUh4xFUD1cD8Qk7kVZaL11IWxPRSMfUkqPP611o52Inz1XO
	 5+Oqg8yRI9qXpsLUIDtFEl5g5PDhdYMBwNDPXyjAvKhnH6N2RIbnNSfs8WV5/j9VpWbYB
	 vVMFVTJ8zxYwMS0gOjjRVPnxOx+yNUTIGNkM4/eNB5N5ao/N/We3cg+9MuC55YpOGCjOC
	 W2GK9dAzBVwF96Jtffds7OjpOc5Y6eEE35582rcpy5eZszm9scv2EQ/VHm/B+7wXJOW6N
	 TOPaNr68CDY1RWTICMevQHl47v5urWc/MgZQn2JSlgEhZLI35ToTDI0dkeE2iP4MgDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796485757;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=ehVWo3xefLfRMs6Cw/r3SNdfnfB4OHQQublnNpM/sMU=;
	b=g+koTYF/9NTIloFDg6OTBwjbRee1aho9+Ji9CEiVBgEhWt7f5rO3XgnPfPgnfgJUX/wM
	 tQTcaF79agOGqbVFOqGe7WpK+s4U2j5bY/fcrTfL3Z5f5NtL1MsJ4jQbtrEc2AEZdTmFs
	 8Jc4EkV+23mO2gmM9i9ewf9WTkU9JVHBCOVY2FzxQRWg7Z+jo/d2Xwxx8c8OKsuDXWb4N
	 qrV1Lm0fm/avTqEv3uZwgpSWY5QL3w1sAgHEixXtgVTMKyHou9gaLCnMvEY9WB3PWcB7C
	 +H8QQWY58tTyOp5N68jd3R7SzoIVKqQM+LCHWpzAAeRz8xvfhAiKSBf6EJ0sY5hoo3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QusMkdxB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE063606A322
	for <devicetree@vger.kernel.org>; Sat,  5 Dec 2026 15:49:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QusMkdxB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 296BF1F0092B;
	Sat,  5 Dec 2026 15:49:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796485757;
	bh=ehVWo3xefLfRMs6Cw/r3SNdfnfB4OHQQublnNpM/sMU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QusMkdxBnfQ1/eSzVc2z0DQS3DjyD+ODJWEkppmv17qztuQouFNmSEz/HgxZM5vPA
	 Yu1UvosLuCXTX0+ZzhZegmgFefn/EFqt5P9gKkdcMhLVMMiw/5Ks14BNldR+ixF3uf
	 SSouFh8ib6gnl5UQgaGATZ8V5yP62js7685LH0N2wBqrbqKmK3qRNLWWRWduKd2xab
	 YfH/qOMV3SjNgdAKLDrMn/LxJbErx2VvVObMzHVXvMBWrwCbHMWow56Kpgn4fAXFXv
	 mopDQnB7YF8rSPt5XHQNWvt/c801pCI+fVXf0Ljhjulcg2Z8u3p2i3QOmiEXxI18fu
	 VbtbnEqXkh0kQ==
Message-ID: <sashiko-outbox-251712@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v5 2/2] net: stmmac: Add glue layer for
 Synaptics SL2610 SoC
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jisheng Zhang" <jszhang@kernel.org>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261204152836.31432-3-jszhang@kernel.org>
References: <20261204152836.31432-1-jszhang@kernel.org>
 <20261204152836.31432-3-jszhang@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sat, 05 Dec 2026 15:49:16 +0000
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] net: stmmac: dwmac-syna: legacy MDIO fallback bypasses shared
  MDIO guard
--

commit 0674470f740697cd1b761fe5d4f86ac719e8f2f7
Author: Jisheng Zhang <jszhang@kernel.org>

net: stmmac: Add glue layer for Synaptics SL2610 SoC

This commit adds the dwmac-syna platform glue driver for the Synaptics
SL2610 SoC, configuring PHY interface selection and shared external MDIO
master routing via syscon.

> diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-syna.c b/drivers/n=
et/ethernet/stmicro/stmmac/dwmac-syna.c
> new file mode 100644
> index 0000000000000..b2cb47c0d39e4
> --- /dev/null
> +++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-syna.c

[ ... ]

> +static int syna_dwmac_claim_mdio(struct syna_dwmac *dwmac)
> +{
> +	if (!dwmac->plat->mdio_node ||
> +	    !of_device_is_available(dwmac->plat->mdio_node))
> +		return 0;
> +
> +	if (test_and_set_bit(0, &syna_mdio_claimed))
> +		return dev_err_probe(dwmac->dev, -EINVAL,
> +				     "Shared MDIO bus already claimed\n");
> +
> +	return devm_add_action_or_reset(dwmac->dev, syna_dwmac_release_mdio, NU=
LL);
> +}

[Severity: Medium]
Can stmmac's legacy MDIO fallback bypass syna_mdio_claimed and the
SYNA_MDIO_MASTER_SEL programming in syna_dwmac_init()?

When a DT node omits mdio, phy-handle, and fixed-link,
stmmac_mdio_setup() allocates plat->mdio_bus_data while leaving
plat->mdio_node as NULL.  Both syna_dwmac_claim_mdio() and
syna_dwmac_init() return early on a NULL plat->mdio_node.

stmmac_mdio_register() still registers and scans an MDIO bus whenever
plat->mdio_bus_data is non-NULL, since of_mdiobus_register() falls back to
__mdiobus_register() for a NULL node.  If MAC0 takes this path, MAC1 can
later probe with an mdio node and switch SYNA_MDIO_MASTER_SEL away.

Checking plat->mdio_bus_data in both helpers, or clearing it when no
available plat->mdio_node exists, would keep the guard aligned with
stmmac_mdio_register().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204152836.3143=
2-1-jszhang@kernel.org?part=3D2
