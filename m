Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797045890;
	b=5TqzN+DtkwWdSjHTJdSbxgHetYSpgWT/Gvm6P5aEyiR3gcuzDLL8+U+ETGh0zTXT+Ek3
	 Z4jfOqlYJYDa2UH+nZJiF8PB+yuUedve7+Y7LJXI0B4JDU1Q3rokTNLsCwB93aS/QTtJt
	 s+1mZpWmLZ2mmXI32xB6GsVnjnqRZZJN/rbj4Lyq5EbG5Y2oAv11Okp0dHhWy2/+L5cZp
	 WNJUsdLjvkgz9j21V/XJdjDy+T9sSXf+2deCMiKnw2vDASdDEYKzji03NcTwC0pd8WSiH
	 Jcblk4VPraIt2l9UXFbGidRBRasMnmQUhVsAyoBbTiqqpI3IY8K/xdKkkLebZOxDo1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797045890;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Uole020scPS9ZVGzmybtPOIo3hqLIKtv2ZmfTxNKvT0=;
	b=Fjmz81p64QsG1kYN+Plo40RYFY753l+nYwBuuTI8bcO+IOvD7M/5rDAYo9926Qjp0KXO
	 xbZ795yZuoQwiJm4HoMmSYtuN1vRZLTJilMuPIdph4Cxv9F8uMU9sIWzho6OTtec3x4Vp
	 6NaRenBDClhEw9DO645ohOaiYG67RqWc28/+/Y6FkX4R7lW/ZlQlah98vZJGdylptpsfc
	 R3uC19HRNApr3ClqK9uwZ4WzB2vEl1ymRPhU1COPSx9jZV41ywozTSlgZJjzWo3QLxRmK
	 bWoiPotLJgsLGu96TeA9oaUU3bV24OlGPoLpvAxODB98H9xjI2VHFJpz2v996WEJEoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M6dKaB0y;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD992606A325
	for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 03:24:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M6dKaB0y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1B3441F01562;
	Sat, 12 Dec 2026 03:24:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797045890;
	bh=Uole020scPS9ZVGzmybtPOIo3hqLIKtv2ZmfTxNKvT0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=M6dKaB0y5QR4xEdnzak1wx2l2kKQIvfTOP+/T28ZjT80AqQFfgrnavRP/X8QDhzdo
	 qEogSICnLOtniPuSfqqvIq231sHDP/JgVMaPWW0Yg5acK8tOa6T/pp8fJKGtJacKCe
	 DjkQlT1BSoZR+ECe4feKsILFIgn5NI2euUsqDFrSzq7bTnQBRb4WZcMdlpJG6ftu1v
	 2s58Lr+26rhmuBIqedeJK9ZUnvt1VBmtsGYPtaLlpjwGK2joc3WNLgfmPl5tp7Shs6
	 56WckQUHVuZV5+yU74i5C9j7/e4KHI7R7rXamtfsl6FTm8nBDhiG4qjtnb/t/If73c
	 g2A4ZJMuwB7yw==
Message-ID: <sashiko-outbox-264932@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v14 4/5] dt-bindings: cache: Add Tenstorrent Ascalon
 Shared Cache
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?RHJldyBGdXN0aW5pIChUZW5zdG9ycmVudCk=?= <fustini@kernel.org>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261211-dfustini-atl-sc-cbqri-dt-v14-4-bd3fd85c9eff@kernel.org>
References: <20261211-dfustini-atl-sc-cbqri-dt-v14-0-bd3fd85c9eff@kernel.org>
 <20261211-dfustini-atl-sc-cbqri-dt-v14-4-bd3fd85c9eff@kernel.org>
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
Date: Sat, 12 Dec 2026 03:24:49 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: cache: omit cache-size from required in
  ascalon-shared-cache
--

commit 504be365ea1d34205d628db7b37a1cd3dc25bcc7
Author: Drew Fustini (Tenstorrent) <fustini@kernel.org>

dt-bindings: cache: Add Tenstorrent Ascalon Shared Cache

This commit adds the Devicetree binding for the Tenstorrent Ascalon Shared
Cache and a shared schema for common RISC-V CBQRI controller properties,
and registers both files in MAINTAINERS.

> diff --git a/Documentation/devicetree/bindings/cache/tenstorrent,ascalon-=
shared-cache.yaml b/Documentation/devicetree/bindings/cache/tenstorrent,asc=
alon-shared-cache.yaml
> new file mode 100644
> index 0000000000000..98243ef091eec
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/cache/tenstorrent,ascalon-shared-=
cache.yaml
> @@ -0,0 +1,76 @@

[ ... ]

> +required:
> +  - compatible
> +  - reg
> +  - cache-level
> +  - cache-unified
> +  - riscv,cbqri-rcid

[Severity: Low]
Should cache-size (and possibly cache-sets and cache-block-size) be listed
under required?

/schemas/cache-controller.yaml# does not require cache-size, and
populate_cache_leaves() in arch/riscv/kernel/cacheinfo.c only calls
ci_leaf_init() when cache-size is present.  Without it, a schema-valid
node leaves the L2 cacheinfo leaf uninitialized at level 0.

As a result, get_cpu_cacheinfo_level() returns NULL for level 2, so
cbqri_attach_cpu_to_all_ctrls() skips attaching CPUs to the L2 CBQRI
resctrl domain.  cache_associativity() in drivers/base/cacheinfo.c also
needs cache-sets and cache-block-size alongside cache-size.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-dfustini-a=
tl-sc-cbqri-dt-v14-0-bd3fd85c9eff@kernel.org?part=3D4
