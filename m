Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797162505;
	b=rkdspLTe144NDs8WZm+C7ePjse0FoIdN/KoshX43/lY0VdbxbO+JZkJqmwUEyaODhJ9J
	 /zKUqj4UPSkxLlvnHJySReNJC6fufsRWTMqweMyw0yK73z71R1XeRmc+k5RlxJZZ5Yw7q
	 X+W8P4yF/5qmNUwHSV0zPXD3nnOVaEthdcfd2NGf8s8wfcK/C9xcPQVOmZM06tgRD+QSx
	 09FijR5GIj+U9+w0WmRAbIHla2DveqiANGlutADvDvWfs3Qdwg+GlGTkR0D91dtEWvGKx
	 Y7CKaDOHt0MGAAUkWSqDbpycdCyMDz1q5lJWa8EX7Z/cN44PLq3duWhykLOq2Vlrtmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797162505;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=pLCIvIBxVzRDNsMrpTkXniK1PMK3dpplHOZO14nKwM4=;
	b=OKy+I8S02ps1e5DE8N3eXdsLoXXznobLMt1YaoRVIMJk3iDl4008jTIldUmtPYEOCC2P
	 CuxV457hY7fz6ravSH8ZitHjels89qNTacOSsc2h9Fxd7e1kYOEVwpGOl3CMAORZLMEU7
	 s1oAxnkbU9kszxgb8Ixsayuy+6WGOgcCs5XPCLC7i8DQTxFDd8uZ/lYd86B3U0WQpi7nC
	 fM0wrCJSLaNuP+4VJqmZOtXJWbtGkm6RRBaHiN86fq4k2FapCzlnaeh/rosP/Qx/GmqNB
	 1vg/w3w9OrYgeJiw8pMcHWiIEnGax19ypPBw9amvjHvRCtcgs9YR95pr/LvbzkIsglA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GHfvjm7h;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0782606A31D
	for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 11:48:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GHfvjm7h
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1D8AC1F00936;
	Sun, 13 Dec 2026 11:48:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797162505;
	bh=pLCIvIBxVzRDNsMrpTkXniK1PMK3dpplHOZO14nKwM4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GHfvjm7hNJsr4reDjSL4IjGzXv2FNqP7A/il2k/wu7sc5dCwe1nf+Fifn7qApym1k
	 BEsAwD+wMUJ7ohYQmuTO4+/eSdVpMoVlARtGVHNbZJJbProuxVXOuSuEnuJXPOZ2XE
	 1J0GQ2Ay8byE5PNRldkwzrQ7yMRI+77DF3vwKf9fTrU+vERk9/t137ceM4BrTKffSo
	 6wsgfFxMylj/5S7ZHA5J+94DJq9iP28EtmC7wKNSt4sJr6t8xX7dEVHxZU82JRMBBD
	 z2dLDvETvvS2pTmlIjpwAsdzCvE4BuLcM68alFVZQTodMrdbbtKw0b9vGFEMYMSkRl
	 Cq9PQr8yaVWwQ==
Message-ID: <sashiko-outbox-266742@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 07/25] bcma: Translate core addresses through the
 bus ranges
Reply-To: sashiko-reviews@lists.linux.dev
To: "Wadim Mueller" <wafgo01@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261213113411.2139181-8-wafgo01@gmail.com>
References: <20261213113411.2139181-1-wafgo01@gmail.com>
 <20261213113411.2139181-8-wafgo01@gmail.com>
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
Date: Sun, 13 Dec 2026 11:48:24 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] bcma: bcma_scan_xlate_core() drops core on out-of-window
  addr_s[]
- [Medium] bcma: bcma_of_irq_parse() passes CPU address to
  of_irq_parse_raw()
- [Low] bcma: 64-bit overflow in bcma_host_soc_parse_ranges() cpu_addr
  check
- [Low] bcma: bcma_bus_scan() translates zero BCMA_CC_EROM when
  range_bus is 0
- [Low] bcma: bcma_scan_xlate() ignores BCMA_CORE_SIZE mapping length
--

commit 04e5de683cac94fdf9ade75bf355d0794a874ae0
Author: Wadim Mueller <wafgo01@gmail.com>

bcma: Translate core addresses through the bus ranges

This commit parses the first Device Tree ranges entry for embedded WLAN
SoC buses and translates EROM, core, and wrapper addresses from bus
address space to CPU address space before mapping them.

> diff --git a/drivers/bcma/host_soc.c b/drivers/bcma/host_soc.c
> index b40618a4fb434..d42777b7df8f6 100644
> --- a/drivers/bcma/host_soc.c
> +++ b/drivers/bcma/host_soc.c
> @@ -205,6 +205,33 @@ int __init bcma_host_soc_init(struct bcma_soc *soc)
>  }
> =20
>  #ifdef CONFIG_OF
> +static int bcma_host_soc_parse_ranges(struct bcma_bus *bus,
> +				      struct device_node *np)
> +{
> +	struct of_range_parser parser;
> +	struct of_range range;
> +	int err;
> +
> +	err =3D of_range_parser_init(&parser, np);
> +	if (err)
> +		return err;
> +
> +	/* Only the first entry maps the bus window */
> +	if (!of_pci_range_parser_one(&parser, &range))
> +		return -EINVAL;
> +
> +	if (range.cpu_addr =3D=3D OF_BAD_ADDR || !range.cpu_addr ||
> +	    range.bus_addr > U32_MAX || !range.size ||
> +	    range.size > U32_MAX || range.cpu_addr + range.size - 1 > U32_MAX)
> +		return -EINVAL;
> +
> +	bus->range_bus =3D range.bus_addr;
> +	bus->range_cpu =3D range.cpu_addr;
> +	bus->range_size =3D range.size;

[Severity: Low]
Can range.cpu_addr + range.size - 1 overflow 64-bit arithmetic here?

Both fields are u64, and range.cpu_addr > U32_MAX is not checked.  With a
64-bit cpu_addr near U64_MAX (for example 0xfffffffffffff000 and size
0x2000), the sum wraps modulo 2^64 to a value within U32_MAX, silently
truncating bus->range_cpu and causing 32-bit wraparound in
bcma_scan_xlate().  Checking range.cpu_addr > U32_MAX before the addition
avoids the overflow.

[ ... ]

> diff --git a/drivers/bcma/scan.c b/drivers/bcma/scan.c
> index 84742408a59ca..a351c808f4d0a 100644
> --- a/drivers/bcma/scan.c
> +++ b/drivers/bcma/scan.c
> @@ -153,6 +153,45 @@ static void bcma_scan_switch_core(struct bcma_bus *b=
us, u32 addr)
>  				       addr);
>  }
> =20
> +/* Returns the CPU address, or 0 if addr is outside the bus window */
> +static u32 bcma_scan_xlate(struct bcma_bus *bus, u32 addr)
> +{
> +	if (!bus->range_size)
> +		return addr;
> +	if (addr < bus->range_bus || addr - bus->range_bus >=3D bus->range_size)
> +		return 0;
> +	return addr - bus->range_bus + bus->range_cpu;
> +}

[Severity: Low]
Should bcma_scan_xlate() verify that a full BCMA_CORE_SIZE window fits
within bus->range_size?

This check only ensures the starting byte lies in the window, while
bcma_bus_scan() and bcma_get_next_core() immediately ioremap()
BCMA_CORE_SIZE bytes from the translated address.  If range_size is smaller
than BCMA_CORE_SIZE or an unaligned BCMA_CC_EROM value lands near the end
of the window, ioremap() maps past the configured bus window.

> +
> +static int bcma_scan_xlate_core(struct bcma_bus *bus, struct bcma_device=
 *core)
> +{
> +	int i;
> +
> +	core->addr =3D bcma_scan_xlate(bus, core->addr);
> +	if (!core->addr)
> +		goto out;

[Severity: Medium]
Does overwriting core->addr with the CPU address break
bcma_of_irq_parse()?

bcma_of_irq_parse() passes cpu_to_be32(core->addr) to of_irq_parse_raw(),
which expects the child-bus unit address matching interrupt-map and child
reg properties rather than the parent CPU address.  Unless
interrupt-map-mask masks out the bits where range_bus and range_cpu differ,
IRQ resolution silently fails and leaves core->irq at 0.
Reverse-translating core->addr back to bus space in bcma_of_irq_parse()
when bus->range_size is non-zero would keep the DT contract intact.

> +
> +	for (i =3D 0; i < ARRAY_SIZE(core->addr_s); i++) {
> +		if (!core->addr_s[i])
> +			continue;
> +		core->addr_s[i] =3D bcma_scan_xlate(bus, core->addr_s[i]);
> +		if (!core->addr_s[i])
> +			goto out;
> +	}

[Severity: Medium]
Should an out-of-window core->addr_s[] entry discard the entire core?

Returning -ENXIO here causes bcma_bus_scan() to free and skip a core even
when its primary register space (core->addr) and wrapper (core->wrap) are
inside the window.  bcma_get_next_core() never maps core->addr_s[], and
Broadcom AXI cores commonly place secondary slave apertures such as flash
or SRAM outside the primary register window.  Clearing out-of-window
core->addr_s[i] entries to 0 instead of jumping to out would avoid dropping
valid cores.

[ ... ]

> @@ -466,6 +510,9 @@ int bcma_bus_scan(struct bcma_bus *bus)
> =20
>  	erombase =3D bcma_scan_read32(bus, BCMA_CC_EROM);
>  	if (bus->hosttype =3D=3D BCMA_HOSTTYPE_SOC) {
> +		erombase =3D bcma_scan_xlate(bus, erombase);
> +		if (!erombase)
> +			return -EINVAL;
>  		eromptr =3D ioremap(erombase, BCMA_CORE_SIZE);

[Severity: Low]
What happens here if BCMA_CC_EROM reads 0 on a bus whose ranges entry starts
at bus address 0?

bcma_host_soc_parse_ranges() allows range.bus_addr =3D=3D 0, so
bcma_scan_xlate(bus, 0) translates 0 to the non-zero bus->range_cpu and
bypasses the if (!erombase) check.  bcma_bus_scan() would then map
bus->range_cpu and try to parse it as an EROM table instead of returning
-EINVAL.  Checking if (!erombase) before calling bcma_scan_xlate() avoids
this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213113411.2139=
181-1-wafgo01@gmail.com?part=3D7
