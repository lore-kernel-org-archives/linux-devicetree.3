Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796897875;
	b=va6blR8dEbC4y7jc+q1lTuaHOP0+ebPzUyR1Gdor04Fzx+R/pJDEfWHWP3y9w0TjiA6/
	 66y9Mwyvufl3RatvhvWZ9WDVx55a93+uWoLTTejtggkXZh8V2nKhVkd53Wa/jP4nwJrjj
	 u5Uly5uQ67S1t+QLgo76Q2wPn9Vvyh0ZRGK00m9UkKhcG/tjZPbv/fjUgytm7ACkI9q2J
	 3zbXUwB5oDvUFmniE2sNgWUkuRVuO+gPaD0ya6655x8CJsLda7U5SDHSYEHV6LC6bjWVh
	 kRwdSIoBIRx2bcQPb4huDWg3y2qrsXKCe17OhE2nddY03o99Yi1ZUSfuabMBBwKO3Fw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796897875;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=cs87LY0aQShxcj0zkf7F3TRSM5hU+y48GP2+PCg5FxY=;
	b=PWmafE39hfIq8Ny+UOSkSuX0rhhbLV/yxV1CxHAVKIFBG4Vv78sFcLdFOs9DtBOzMOvI
	 qHOaVHYdg1VMU/k9NyZDb3ZVgvHh3ZSODDw9FTOBtRKbqg0BCoogttx12jbzKRI4CaaGr
	 phzz1bsDBW97ThvD2WXMXfMcUYms2Ds4FkolDAWOg5ilyECUn/KJz0iHlB1OCFVlaylxX
	 6Qk5+/1ikUBbWVUAUZyeJoP6Y+ZFv1T76zGlDckenYHIbFfvRgh3er7hcpeTMBP4tyCjI
	 nxvftCRixF3vV4ez9/vg9Ez1EXuaT0Nou0lC81roLAHGmmLa55rtrcR1iWORAzCvMNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iPBgxHs+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2F51606A680
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 10:17:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iPBgxHs+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3DA9E1F00936;
	Thu, 10 Dec 2026 10:17:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796897874;
	bh=cs87LY0aQShxcj0zkf7F3TRSM5hU+y48GP2+PCg5FxY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=iPBgxHs+BYWKhNuPamWfAWgtThC2PlSQus9iCFhHaW7YSVNHq0ChxMkCTMtTMuMCc
	 DvL8jNvsQzDG+0r7j2TtxizWClhMQa86nSaoF5hog/KYH867KOjnB/HjDVNdG+7ziI
	 zF47gWJIg+3RHcOfiynNURWwMc1bRI7ZqGP9p5uSOCaXOUhSyY/P4075Gc4JRXot/s
	 oTlDAScrxqx0GcemMS3sX6IwckYg2WRmSu/FA6TzAHNjnT7sDk1PXI8cr6QKfmfCaZ
	 wx6t0jXGLvl4A0XoXgWLKLi/U9ipbesspwrxUYxH1Ls4g3IqWARYuW8i4yWxbmhGW6
	 kQs+qXcoRKAJQ==
Message-ID: <sashiko-outbox-260773@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 10/16] cache: andes_llcache: register cache ops only
 when the errata needs them
Reply-To: sashiko-reviews@lists.linux.dev
To: "Randolph Lin" <randolph@andestech.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, wsa+renesas@sang-engineering.com
In-Reply-To: <20261210100008.3628967-11-randolph@andestech.com>
References: <20261210100008.3628967-1-randolph@andestech.com>
 <20261210100008.3628967-11-randolph@andestech.com>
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
Date: Thu, 10 Dec 2026 10:17:53 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] cache: andes_llcache: missing Fixes trailer for Zicbom CMO
  override bug fix
--

commit aa489c9858b3b39993c7664f5d675dc8609c20de
Author: Mina Hui-Min Chou <minachou@andestech.com>

> cache: andes_llcache: register cache ops only when the errata needs them
>
> The driver registers its CCTL-based cache ops whenever
> riscv_cbom_block_size is non-zero. On Andes cores with Zicbom, it holds
> the Zicbom block size, so the CCTL ops would override the standard
> Zicbom CMO.
>
> The Andes errata sets riscv_cbom_block_size to 1, which is not a real
> block size, when the core needs CCTL-based cache maintenance. Name this
> value ANDES_CBOM_CCTL_MARKER in a new linux/soc/andes/cache.h, with
> andes_set_cctl_cmo_needed() for the errata to set it and
> andes_cctl_cmo_needed() for the driver to check it, and only register
> the cache ops when andes_cctl_cmo_needed() is true.
>
> Do this check before looking up the LLC node, so the driver does
> nothing on platforms that do not need it.
>
> When the errata needs the CCTL ops but the devicetree has no available
> LLC node, the driver cannot register them, and non-coherent DMA runs
> without cache maintenance. The errata has already called
> riscv_noncoherent_supported() by then, so arch_setup_dma_ops() does not
> warn about it either. Warn in the driver instead.
>
> Signed-off-by: Mina Hui-Min Chou <minachou@andestech.com>
> [randolph@andestech.com: name the marker, warn on a missing LLC node]
> Co-developed-by: Randolph Lin <randolph@andestech.com>
> Signed-off-by: Randolph Lin <randolph@andestech.com>

[Severity: Low]
This fixes a bug where the Andes cache driver overrides standard Zicbom
CMO whenever riscv_cbom_block_size is non-zero.  Should this include:

  Fixes: d34599bcd2e4 ("cache: Add L2 cache management for Andes AX45MP RIS=
C-V core")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210100008.3628=
967-1-randolph@andestech.com?part=3D10
