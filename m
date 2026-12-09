Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796831145;
	b=p6aYZGqfS3mBweC2P4t4T/O+YQIO+5ppXNNrXIsHsxEhklW27lkCeh8OKACUpG5lEvLc
	 Bhr78efwO5RDmSI+c/WaiKXQBSlnmYSFS2EzlH1NMPREAcE9xx1rBnDvcwmXZBdLCCb+z
	 Rl6FAyepb5PAeAauU0nuXe90TdvbU2/S2jyau8n7Vyc/O7K514c6Yfd982Auz4tDDEfx/
	 YxMYRjDvFOc9Z0o/EamBCi+cxyl5hWwH6j8rvTRDyrtCHePL5Org8Nbb029T1oOMipmHS
	 lcypjvVdjRj+HPqQy58BSqyzJqXXzKNbJznM/8klIq0xbuKWhdbatuIW9rbJdxxIFkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796831145;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=WHAoiBirSkyG86Yz83jQPyuzx9+fYbgppLHB+LnRfgk=;
	b=stFGwQ9Z5JQXnvZAoPP5+6nr3hs4PgNCoTsJBdVWyWcxh8AXFeh1hB33ghuB3euQRVIv
	 ogd6n3mfqTsbGhKQd5Zg5l9+qPnj/r0K2cdY0KLOFKz3DEPt9nNf3pmoVOy7lBl1leaks
	 /1y0pHZ0zprELpuUDM/Dhox/Wj4jxlrIOd6oj5gV2DMQnQJ2GoZo2TvDDr2OnpNgIGkOd
	 4FVN/UJvfgKGXmgKzzNMam/WSIDi/6iykn5GuuwD84vzJOXCR8wXycBdIawJWJFB6ZgMr
	 b8ywuxCRzVPt9K/Rrx26hh/jpNlG3KVUvADcYmU5qqBNupElMsUDR6BPc9YA9q+MJ2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fP0Qi9Yp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8956E606A33E
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 15:45:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fP0Qi9Yp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EE2671F00A17;
	Wed,  9 Dec 2026 15:45:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796831145;
	bh=WHAoiBirSkyG86Yz83jQPyuzx9+fYbgppLHB+LnRfgk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fP0Qi9YpQXaKqcNukhf9pAwv3i8FndhnblxsP1fsfJX5HAe0Oi4CiRelFn30W1G++
	 i3sUw2F2DrjGbHeCONyNPLKatWw7ZD5Z1wr0nE4usSM22KiDO9LRONS93TMlI5fTlx
	 aF1q8hhwf+dWT1gUb84yjQXynGmhpoxvycYLWaMFGujc1lNTSFV9UHkn4VnJ1Aq5zi
	 +oEYGtwSaJyG7dsbyHAF24FuK1Zi0o+R+y9G0DPeg2tv09WFT/ZgwRpZn6mweQzEBC
	 Gm0KY/VHEpUy6gycHstauHUO9wZn+5ZCWcwoROQteh8zkhJsIo3IoqxadHweBYO+zD
	 7LixI9NpOnP5w==
Message-ID: <sashiko-outbox-259090@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] reset: simple: add Metanoia MT2824 support
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?QmVub8OudCBNb25pbg==?= <benoit.monin@bootlin.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261209-mt2824-reset-v1-2-7cf101ce9e1b@bootlin.com>
References: <20261209-mt2824-reset-v1-0-7cf101ce9e1b@bootlin.com>
 <20261209-mt2824-reset-v1-2-7cf101ce9e1b@bootlin.com>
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
Date: Wed, 09 Dec 2026 15:45:44 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] reset: RESET_SIMPLE default references undefined Kconfig symbol
  ARCH_METANOIA
--

commit a6694a891be5cb3b230f9673570bf9db23a6d5f8
Author: Beno=C3=AEt Monin <benoit.monin@bootlin.com>

reset: simple: add Metanoia MT2824 support

This commit adds support for the Metanoia MT2824 reset controller to the
reset-simple driver and adds ARCH_METANOIA to the default list for
RESET_SIMPLE.

> diff --git a/drivers/reset/Kconfig b/drivers/reset/Kconfig
> index eda9c698a95f3..b42768d7b88ae 100644
> --- a/drivers/reset/Kconfig
> +++ b/drivers/reset/Kconfig
> @@ -297,7 +297,7 @@ config RESET_SCMI
> =20
>  config RESET_SIMPLE
>  	bool "Simple Reset Controller Driver" if COMPILE_TEST || EXPERT
> -	default ARCH_ASPEED || ARCH_BCMBCA || ARCH_BITMAIN || ARCH_REALTEK || A=
RCH_SOPHGO || ARCH_STM32 || (ARCH_INTEL_SOCFPGA && ARM64) || ARCH_SUNXI || =
ARC
> +	default ARCH_ASPEED || ARCH_BCMBCA || ARCH_BITMAIN || ARCH_METANOIA || =
ARCH_REALTEK || ARCH_SOPHGO || ARCH_STM32 || (ARCH_INTEL_SOCFPGA && ARM64) =
|| ARCH_SUNXI || ARC

[Severity: Low]
Is ARCH_METANOIA defined anywhere in the tree?  Because no Kconfig file
defines it yet, this default clause has no effect and causes make
kconfig-sym-check to fail on the undefined symbol.  Should adding
ARCH_METANOIA here wait until the symbol is introduced?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209-mt2824-res=
et-v1-0-7cf101ce9e1b@bootlin.com?part=3D2
