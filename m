Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796897821;
	b=WWFBpbQgxsuHIA+Kp9CqTnJzgYxCmdlsbyQaLAlm+igBNaCnCYR4OQ/ZfpknATj9UyLd
	 GVA3rjjn26+phq/nELP3VesCHNg4D8UlU40Fo/Jvj7dh3KWpx+aVd6gt6ON90EpceE3Vg
	 +0UFQ9jCg+2jZeHCi0LlX4hslm3zg8baE0ALsO2EZMzDBy1vBNUt81LApFDHufJIolypz
	 UapPatOcsyrQ0StKdX13UtfuqQLHEnzMzyLQH5k5DtPTmAEthObWpkdWtEKk4OpmI4XOL
	 PbnDGOy5j5OZYTk/qZeVMqB9vbCpMv6rANFRnZyPEYBPxUQ94vtAxD2ieNrjOyWhCMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796897821;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=X+rNq1PAn3gYEnpAEkkVGrKhwMkYsfp9B1ap9+ulw9o=;
	b=B17GZa3pOUnGwszGt1G4c7y2g1HLslQpgEMr8QgeIo3aPOBmH10qQkatrsLtJD7dv8Yz
	 LLmjgJAE6nJNGxvVEo9XWAYHavxgYisaGNPv22FbNvNT0tvnMKWxSbgoW66zUBA2yvKbz
	 4R155dl6o23ZRDACTnoBrUm+1xGPCYx+wTdHxZxSMl70L8r8K82rqzAVIRrMZe5kQNxyF
	 sUg/RN655tQuJZmU+tuK+0Z4Bbb/orA2l1b9+6OHdHKH95upEMqm9f9ieJhML2G2U6x8q
	 sZ6V5sJyPR9qJbowdwAdz82bRl43MCbAs12EW8Q+7EcoDcieSkPqiYuFU/YYEcVORcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nLnuZzyh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5647F606A68E
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 10:17:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nLnuZzyh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E048A1F0092B;
	Thu, 10 Dec 2026 10:17:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796897821;
	bh=X+rNq1PAn3gYEnpAEkkVGrKhwMkYsfp9B1ap9+ulw9o=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nLnuZzyhYh47/3CAMQ94O6NM9jmPmt/6elfjOFCEbpKZK+Q15mV9tBHo4ZIENgPg7
	 b9i3RNqqRXBZv2OXh1wx4w/13l33R9GcRptVxV77p0iw5WtXVgpysQktT746c/r+kR
	 Yo5cUsg+tAFyYiP83XxpwzhNwaJlDqPzsi4XtZlFrg1Wg+gPgElrS+rJfqwtC7mSBo
	 kxuR9bLaroM2Lo/fM3cEwheKMSjWVfaAeCK6v8TRTpYOOkZhPm21oTK0hj0DdExCoN
	 W66O2eUsyCBR9KiUd6pdYG89jqw1eF+1ObP6lj2VW2VDnWdObr0I9NDCqYQqd9adWf
	 Ag+2ureeCR/Og==
Message-ID: <sashiko-outbox-260770@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 15/16] riscv: errata: andes: probe errata through an
 errata list
Reply-To: sashiko-reviews@lists.linux.dev
To: "Randolph Lin" <randolph@andestech.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, wsa+renesas@sang-engineering.com
In-Reply-To: <20261210100008.3628967-16-randolph@andestech.com>
References: <20261210100008.3628967-1-randolph@andestech.com>
 <20261210100008.3628967-16-randolph@andestech.com>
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
Date: Thu, 10 Dec 2026 10:16:58 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] riscv: errata: andes: unused name field and non-const
  errata_list table
--

commit ecf3ea5fc25a7685fd6097fd1ff52a729160aa01
Author: Mina Hui-Min Chou <minachou@andestech.com>

riscv: errata: andes: probe errata through an errata list

This commit introduces an errata list and alternative patching loop for
Andes errata, and renames ERRATA_ANDES_NO_IOCP to ERRATA_ANDES_CACHE.

> diff --git a/arch/riscv/errata/andes/errata.c b/arch/riscv/errata/andes/e=
rrata.c
> index 9840a0de9a33a..777e8c111c6eb 100644
> --- a/arch/riscv/errata/andes/errata.c
> +++ b/arch/riscv/errata/andes/errata.c
> @@ -40,23 +40,28 @@ static long ax45mp_iocp_sw_workaround(void)
>  	return ret.error ? 0 : ret.value;
>  }
> =20
> -static void errata_probe_iocp(unsigned int stage, unsigned long arch_id,=
 unsigned long impid)
> +struct errata_info_t {
> +	char name[32];
> +	bool (*check_func)(unsigned long arch_id, unsigned long impid);
> +};

[ ... ]

> +static struct errata_info_t errata_list[ERRATA_ANDES_NUMBER] =3D {
> +	{
> +		.name =3D "cache",
> +		.check_func =3D errata_cache_check_func
> +	},
> +};
> +
> +static u32 __init_or_module andes_errata_probe(unsigned long archid,
> +					       unsigned long impid)
> +{
> +	u32 cpu_req_errata =3D 0;
> +	int idx;
> +
> +	for (idx =3D 0; idx < ERRATA_ANDES_NUMBER; idx++)
> +		if (errata_list[idx].check_func(archid, impid))
> +			cpu_req_errata |=3D (1U << idx);
> +
> +	return cpu_req_errata;
>  }

[Severity: Low]
Should errata_list be declared const, and can the unused name field in
struct errata_info_t be dropped?

errata_list is never modified after initialization, so omitting const
leaves its check_func pointers in writable .data instead of .rodata,
where they stay callable on every module load via
apply_module_alternatives() -> andes_errata_patch_func().

andes_errata_probe() is the only user of errata_list and never reads
name, making the 32-byte field unused static data.  Making errata_list
static const and dropping name (or using a static const array of check
functions) moves the pointers to .rodata and removes the dead data.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210100008.3628=
967-1-randolph@andestech.com?part=3D15
