Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796898281;
	b=azSoVbq6N3baRcQNBIBYAt2QYu9q22aWyAvLZKeQWUi1i1sf6CYUiFd4s6R54KAp1jgA
	 Vr95lKSVdfR1xQjLWWITeUsdPX1NhTn8UhxONK6UxXUmI5uCXRzjRMbKnXacD9B4tJefk
	 yjLkkGzUtdsP9eATlp71DOHgi1XWdJd6w0w2RLIMbCTYBVjnJw5pOezWLDlQyCCmMqyTJ
	 nkO4pqO0BU5nPDnpc0vAkumtqUHbPrzc6hj7qo2WV9IVo4TTXR7vqgMRY0J+nbXpfEjAV
	 Wcv1QOWa2xiVfvp4hWHVfdl2VIJnvQlM9r5hCjlBhe6LFDulJpzESzkuCIIjHAX7e3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796898281;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=N/TBgvcUL5Rd8O7JAAErgnjjGKFM8yxclfrrEUWEP+I=;
	b=NSEY2SUcv8+HCK8qodFjvgvCVVOzbK77vU3ljmKPucFjjtFaD4aLtz4I0ExCVKvoZ2qd
	 ZL5JFY+KFojlkGLNo09wDpH6I6MVXAn/E2Sd1Cd/PHqI6qHERlApUU8/XzJ41fs7t9nsE
	 qhflO2Y1USQRTa5RCxem4058OFnAuJ2UJVfjxsBSUpfj7SFcQGFLkm12yGWjWF01mc9Cs
	 J483PtyKD/7qMyHv+6cNC8wSutkNmMcANvdW36/N5ttye5sM/775qkFhTKdETPb80SXad
	 cRZJ6VPEFwlU6+9VD5kJvMjYyZPrWafpSWDfiwmXt5szvPrrbSYeqMkypBpU7S3Jzng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g79twE7V;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D4DD606A323
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 10:24:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g79twE7V
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C618E1F0092B;
	Thu, 10 Dec 2026 10:24:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796898281;
	bh=N/TBgvcUL5Rd8O7JAAErgnjjGKFM8yxclfrrEUWEP+I=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=g79twE7VymmUmkzqCUINsaPp++/gXvAGYH2TyuKaHSvXGFMtGYco1U10f5NmE/WS2
	 i5vIVCFtY3qX27M1xxW4ENRAssmVnZlO8WwG+AE8gkdAl9CrRSCa8Dvb07e1gZmYqB
	 nLQtLerh5hHqV8xMUE00NEnrjFCmbMcTsoE7kPhNVk/7KJQ3bTVRjgs6PVFXFsQeDX
	 1oflsQ5dxyFX+WYBDP2unvER8n4oBL56GkCW065QYbTT6pMKgGWCYEW636GuVqap/+
	 ZF6r+eJDTpVHzJl3vAVlr0eVMtoy6bi9TX977RNS0mGKW5EMIo7tGsc04wvookbFs2
	 H9VfaslUtPVow==
Message-ID: <sashiko-outbox-260801@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 13/16] riscv: errata: andes: allow ERRATA_ANDES_CMO
 on all Andes SoCs
Reply-To: sashiko-reviews@lists.linux.dev
To: "Randolph Lin" <randolph@andestech.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, wsa+renesas@sang-engineering.com
In-Reply-To: <20261210100008.3628967-14-randolph@andestech.com>
References: <20261210100008.3628967-1-randolph@andestech.com>
 <20261210100008.3628967-14-randolph@andestech.com>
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
Date: Thu, 10 Dec 2026 10:24:40 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] riscv: ERRATA_ANDES_CMO lacks coherent DMA pool or Svpbmt
  enforcement
--

commit b5c6dd8d0b69b85da543cf721c18e16a518bb082
Author: Mina Hui-Min Chou <minachou@andestech.com>

riscv: errata: andes: allow ERRATA_ANDES_CMO on all Andes SoCs

This commit drops the ARCH_R9A07G043 dependency from ERRATA_ANDES_CMO and
moves the ANDES_LLCACHE and CACHEMAINT_FOR_DMA selects from ARCH_R9A07G043
into ERRATA_ANDES_CMO.

> diff --git a/arch/riscv/Kconfig.errata b/arch/riscv/Kconfig.errata
> index 4f77b3c6d7fd9..3c43e065aa016 100644
> --- a/arch/riscv/Kconfig.errata
> +++ b/arch/riscv/Kconfig.errata
> @@ -12,7 +12,9 @@ config ERRATA_ANDES
> =20
>  config ERRATA_ANDES_CMO
>  	bool "Apply Andes cache management errata"
> -	depends on ERRATA_ANDES && ARCH_R9A07G043
> +	depends on ERRATA_ANDES
> +	select ANDES_LLCACHE
> +	select CACHEMAINT_FOR_DMA
>  	select RISCV_DMA_NONCOHERENT
>  	default y
>  	help

[Severity: High]
Can dropping the ARCH_R9A07G043 dependency here break coherent DMA on
Andes cores without Svpbmt?

Previously, ARCH_R9A07G043 enforced NONPORTABLE, !DMA_DIRECT_REMAP, and
selected DMA_GLOBAL_POOL.  With default y and ARCH_ANDES enabled in
defconfig, ERRATA_ANDES_CMO is now enabled alongside DMA_DIRECT_REMAP=3Dy
and DMA_GLOBAL_POOL=3Dn.

On Andes cores without Svpbmt (such as AX45MP or A27L2),
errata_probe_iocp() calls riscv_noncoherent_supported(), silencing the
WARN_TAINT in arch_setup_dma_ops().  dma_direct_alloc() then remaps with
_PAGE_NOCACHE =3D=3D 0, returning cacheable RAM and corrupting coherent DMA.

In a custom config for a non-RZ/Five Andes SoC without RISCV_ISA_ZICBOM
or ERRATA_THEAD_CMO, neither DMA_DIRECT_REMAP nor DMA_GLOBAL_POOL is
selected (and DMA_GLOBAL_POOL has no prompt), so dma_direct_alloc() fails
all global coherent DMA allocations with NULL.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210100008.3628=
967-1-randolph@andestech.com?part=3D13
