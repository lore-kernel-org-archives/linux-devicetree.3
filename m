Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797523846;
	b=BCE/Xrl1CkovnDh6SdjUJpe7lM8UPdTl7qnlQmpIgc9mwzN9/FnM9M0B/9ESgV6ootKO
	 0+OG8V/fPq1klf3ZGeAtpiwlX1VNbUAcTaG1PsxB+xVES5JWD87ilCb3zBBwXe+AuBP0G
	 8SAoF2t1JJWpyJmA+mOw+w85V6FsWnLscBPFwh8PU381Z1OqXM01XtiO6bQ73DXE0fjAH
	 Le/roDZyvL2/LhOlWywYbNPbK+TGUPQsrTOhot6pWYPIwer7qm0c0Fe6HdenMoeM07Zip
	 8DJOzwH1zas5zr6mOfUEkS83DZ7wFKhOchhUSlSGSa/eAFrK4Csem/yslD5VCAOfjjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797523846;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Zjgdnf3CObiyriPG/4vpv8q2tHQh2hVzlBzG56yoLX4=;
	b=kFI01trnwCJukclyjdYt964lVWeTGAPBpSh/JamtDvdABjitwqSr1laZ5xUtRAM2Icso
	 cTnrTZpscSUYJJBF91B/FIqbtHni4BMFrYXnZnzuhe7FHZy0lyZYN6GiTmptdkXHOSoIR
	 OKwnP8bT0TaK3vcoznBavlZdZWnDYTsjQe1uGOkBg/sLwg43j+N99zp5yZqhihu3m5Ow9
	 r80wbbXA17QZgDfyS+CtAgGLZRyEOfteoZL2Au3SPYWvP9CsvXEMWCvFNsEAFBxZRFUhx
	 QEqQd67JH8K3EGP9/cWWvFGtHrf6mH1/VNM4+nWxrhgVW2uwP1wgdTJhmydQCrW6XdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SP6BBBJf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CCA2606A32C
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 16:10:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SP6BBBJf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4A6AD1F0182C;
	Thu, 17 Dec 2026 16:02:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797523378;
	bh=Zjgdnf3CObiyriPG/4vpv8q2tHQh2hVzlBzG56yoLX4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=SP6BBBJf/ZmhxlXAk7I/htVIP3XQxXds2mYTl0wV1TVGGB8t98lOoNK1vlC1TYAM4
	 msdeyk5SfbYtkBz/uqurX6gl45iDr3IrCxTBLgxtFwYGJqWPUepqlKsUorKtYm0A9z
	 32w25CppJkv/Jev5m4QIWNfwfS/9yWcUIUZk053ruj+YzUfR3hkuADq/0WWBAeDi8b
	 2/8PGqnElVkag6+qNbye6IiTmVTO9AeaJiA/CNTtNvu+s4aRC6NW1iUKMEreLvDy6a
	 qsmdgFwI1vZRT1oPnvFmEgWKykgXAkA8D3oJx2sp1HUWuCe9zd0FciDOSzrlV5QFZe
	 neY+/+aWM480g==
Message-ID: <sashiko-outbox-275611@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 1/2] dt-bindings: mmc: marvell,dove-sdhci: make
 clocks required
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ziheng Wei" <zihengw03@163.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261217155652.552816-1-zihengw03@163.com>
References: <20261216-division-muck-85748442da43@spud>
 <20261217155652.552816-1-zihengw03@163.com>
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
Date: Thu, 17 Dec 2026 16:02:57 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: mmc: marvell,dove-sdhci lists interrupts before
  clocks
--

commit 45bb0d8fe205bc96aaf1a57218f95a8e3ef74767
Author: Ziheng Wei <zihengw03@163.com>

dt-bindings: mmc: marvell,dove-sdhci: make clocks required

This commit marks the clocks property as required in the Marvell Dove
SDHCI controller Device Tree binding schema.

> diff --git a/Documentation/devicetree/bindings/mmc/marvell,dove-sdhci.yam=
l b/Documentation/devicetree/bindings/mmc/marvell,dove-sdhci.yaml
> index 7c9c652ad59cd..8c070e5ecf55b 100644
> --- a/Documentation/devicetree/bindings/mmc/marvell,dove-sdhci.yaml
> +++ b/Documentation/devicetree/bindings/mmc/marvell,dove-sdhci.yaml
> @@ -31,6 +31,7 @@ required:
>    - compatible
>    - reg
>    - interrupts
> +  - clocks

[Severity: Low]
Should clocks be listed before interrupts in the required list?

DT binding schemas follow a canonical property order (compatible, reg,
clocks, interrupts), so clocks should go between reg and interrupts.  The
existing properties and examples blocks in this file also list interrupts
before clocks and could be reordered for consistency.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217155652.5528=
16-1-zihengw03@163.com?part=3D1
