Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.27.42.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796949064;
	b=UQzHQdYbW/R1T3azPwjIOzRn8USMTuz0pJpnpcyg6yYMLHBRJ84IHtom0iJpXYv4EnEh
	 rLHQXCSzc0X+oZHsBTFTfvBpBOT22QNZfjAsojITJgQhmxgGYfYg4hoCtTFvY0KB8CL2u
	 jtLWOqjIKsqdlxfQNFESgb3vF4P2HOQw/kuBFPWPoH9mL49EOU6uLrVdSILCYUECJVvZj
	 b/zRLG1HPcdK66Ip9xVBhniH+8JokdFwJdyyLRLC28FDwWxtzM6dZoe4bgBemjnDds4JI
	 U1Ls6auqt8J3Wfl5tQm2r711R8Vrai/RzpBOrXF+YbrTcY4MdETKZ0h9w/+7jr1pDcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796949064;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=Nta+Tppd3cN7SnC07qYZpK3CBUNn/cZhy99STPN06x0=;
	b=bfg1rZhRhwlkYfUyYgsQcZVHkYG3XTArbHNawn17FlYe591/yiGRcaS1u+YA9CsVN86K
	 DWJ9dDxfKKhQW2vc1gx7Ne544s4gOSN4MpMHxyCmqGt3kI+BsaeD2KtJsirgAxIJT/iZh
	 QXD8uOo0IeFjSzUEFPiKYQk1TB0+kToDktxeY9OnyVpMdq/+pKNvPMs9eoCSG4vH05sBl
	 dBIsKtI4t4mDj99pbrd5WMWUdNfh8c6FNNucNUMJ92yYajaOsq2E6AuPHX+NXnXTsV/qw
	 p85J0QGKakjhDbgHY/3+cTUr/rHamXMs1UFOPFkyugEBe4lkBjfdF/7bqBwG1esiyvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=free.fr;
	spf=pass smtp.mailfrom=free.fr;
	dkim=pass header.d=free.fr header.i=@free.fr header.a=rsa-sha256 header.s=smtp-20201208 header.b=FtU3P5N5;
	arc=none smtp.remote-ip=212.27.42.6
Received: from smtp6-g21.free.fr (smtp6-g21.free.fr [212.27.42.6])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 544E5606A325
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 00:31:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 544E5606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=free.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=free.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=free.fr header.i=@free.fr header.a=rsa-sha256 header.s=smtp-20201208 header.b=FtU3P5N5
Received: from L30177.local (unknown [IPv6:2a01:e0a:ac2:22b0:f051:2d02:32e9:bf9a])
	(Authenticated sender: vjardin@free.fr)
	by smtp6-g21.free.fr (Postfix) with ESMTPSA id 432D3780331;
	Fri, 11 Dec 2026 01:30:57 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=free.fr;
	s=smtp-20201208; t=1796949062;
	bh=dCjxUJG2gw1jQ3PDoDr166V3WJFCkFlpPvQYvJqf4uk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=FtU3P5N5hj4dXtMQGDN2zXuUGku3a7seSUu+NzELddllKOg6vFAjH4nhbYWm/jOrF
	 abeHG9Qqsa1H2eNkCiJd+WBWZA5Kfv7W9tOYdCdGtWvNSEOXO2Pls84xbwZa/dC+oQ
	 sRR3afoDWkmNjzo08aDqt1ybJfsxqmgezWllnAlU7edvVYF4Sv1IrsByg5Mn+vL/qo
	 cGsWqDBdVHRQHuFunOtmRqHYiPV6i2RzkN9D+G265CNE5d+zRO6YK/WBYCLoG48744
	 Ueiy7h/HfhLHAa8+24C5f70mnFJTCCB4tJ5McFIVKD5Y3kGTVYn+RLA1Wr8yiZPSJJ
	 WZmM9+3Sobr7g==
Date: Fri, 11 Dec 2026 01:30:55 +0100
From: Vincent Jardin <vjardin@free.fr>
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, imx@lists.linux.dev, robh@kernel.org,
	conor+dt@kernel.org, Frank.Li@kernel.org
Subject: Re: [PATCH v9 1/2] arm64: dts: lx2160a: describe the pad muxes as
 the DCFG RCW override
Message-ID: <axtEP_Dnt5cvdJ6G@L30177.local>
References: <20261211-for-upstream-lx2160a-rcw-pinmux-v1-v9-0-9a25ae5b2aa0@free.fr>
 <20261211-for-upstream-lx2160a-rcw-pinmux-v1-v9-1-9a25ae5b2aa0@free.fr>
 <sashiko-outbox-262227@kernel.org>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-262227@kernel.org>

Hi M. Bot,

On Fri, Dec 11, 2026 at 12:01:28AM +0000, sashiko-bot@kernel.org wrote:
> [Severity: High]
> Does removing the pinctrl-single node here permanently defer probing of
> consumers such as i2c0..i2c7, fspi, and esdhc0?
>
> There is no driver matching "fsl,lx2160a-rcw-pinmux" in the tree, and
> drivers/soc/fsl/guts.c has no LX2160A soc_data or RCW override helper.

The driver, its fsl-guts part and both bindings are applied to the
pinctrl tree for v7.5. This patch shall go through the i.MX tree, so
they'll meet/integrate in linux-next later:
  https://lore.kernel.org/all/CAD++jL=UmhmFCZye9B8a8mqZ5UfnaERPPBo+XE8qEz7_MWKC2g@mail.gmail.com/
The driver is built in with ARCH_LAYERSCAPE, same than the arm64 defconfig.

[...]

> [Severity: Medium]
> Will this break make dtbs_check for LX2160A and LX2162A device trees?

With those two bindings, dtbs_check gives no warning on the
LX2160A and LX2162A device trees.

Thank you,
  Vincent


