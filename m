Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798728830;
	b=2ESts1QP4UVN0k7BC/gR1d0t+tp0sw2huh3MO2NhgafyEfFpQbItmhWmD+HpOyS8f+HC
	 NnJXDRPuJ9efRaa5mEIOUvMhOdPYbl2RZQN8NqbyizYeqNWqhRvqt4CLAgt+3OsSzwsUy
	 OKymfIyNHbrLhImK63yuD3TAYuiCjaXuIFCqaVKePG1U7SZGAPypKH4s9Lnh28czggf9L
	 fJt+kreo5kJfXD7K38nwrGPCLZTnG3weAc9XZFeTIhUUzxmz/e/I1OFgHaW3wcDuy5s1o
	 P94VVN0rPiUqCX+P3A9N1oyMscCairqrQLAhlOAvIaGIWT7PBJQis4F20DvIb1B6BDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798728830;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ZmSsNuKgD1jygeVD8HzWyyFBuenoBWIyEqg8cuXr+7M=;
	b=N3ztdBOdga8FEjWetOUw6zPSmADZl9CT4GG/gzqRNNYtmGTpNQeCGkjYJBNaW8cLnQMP
	 wvt2NETN9EbMGiQn2as8dfjbrQsfRlk9xofGYn8SEnF6uoapcTjWziyNG5+lSje/aMMqv
	 SZmRSCsDQsiBCsz02BiVaB4gz01aMDn2GxFtbjPuSKv/3Bk2uKRVNePgnVtsGMAL/auzI
	 g3mavpFx47aWfXAuTVy6yHuJxQxjGXaTh35PJCYm8VVtU4HnAtiJAQEN+4l6Xg2mbylwZ
	 URCWn1HH4ZLdJ7BVv7JRQbVfBSrU+LjdaSSBwlq6FutuPi3xoDPKn/lev6ORTOvF2bw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cPjnGKXC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80246606A31F
	for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 14:53:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cPjnGKXC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 314B01F000DA;
	Thu, 31 Dec 2026 14:53:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798728830;
	bh=ZmSsNuKgD1jygeVD8HzWyyFBuenoBWIyEqg8cuXr+7M=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cPjnGKXClsWAgtAhYj1WUgTACzEbBsJeGVPE3RMiw87dLtVFufZI7aLzTFe7OVqJk
	 SYkv4w7zq4VMNM/k8eRqFGMjf6zr95aTCDGRau/NuKeszjlwB1Vn7EgShaL4UQB2tL
	 ESizKtHpWY1sRZT8H9ZBNraX7Tfs5DSAFOeqvCAfrTpprm3L6V55twg24IFaEPonk5
	 AJsb+k1SRvai/bcq6B0d9EGd1G+9z8ciSmvipmzBaE9HE8mowTZoPgdagzYkXZKHyK
	 pPNNeQYEQnd/V5BMNGAO9f2SXf+NxVp34yDdvNkI47Pde91W+bqqyE2UiTp9dgbz6i
	 inYDKMVO2oIRQ==
Message-ID: <sashiko-outbox-294024@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 1/9] dt-bindings: iio: dac: adi,ad5758: add the
 supplies
Reply-To: sashiko-reviews@lists.linux.dev
To: "Bruce Tsao" <bruce.tsao@analog.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261231-ad5413-upstream-v3-1-cdb880ce3280@analog.com>
References: <20261231-ad5413-upstream-v3-0-cdb880ce3280@analog.com>
 <20261231-ad5413-upstream-v3-1-cdb880ce3280@analog.com>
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
Date: Thu, 31 Dec 2026 14:53:49 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] dt-bindings: iio: dac: adi,ad5758: vlogic-supply should not
  be required
--

commit a4ad0a7f216ebb512407c95b2bb1584f1db8e84b
Author: Bruce Tsao <bruce.tsao@analog.com>

dt-bindings: iio: dac: adi,ad5758: add the supplies

This commit adds the avdd1, avdd2, avss, and vlogic supply properties to
the AD5758 devicetree binding, requiring avdd1-supply, avdd2-supply, and
vlogic-supply unconditionally and avss-supply for voltage mode or bipolar
current ranges.

> diff --git a/Documentation/devicetree/bindings/iio/dac/adi,ad5758.yaml b/=
Documentation/devicetree/bindings/iio/dac/adi,ad5758.yaml
> index a0f2649129e0f..a9b040ac3dee1 100644
> --- a/Documentation/devicetree/bindings/iio/dac/adi,ad5758.yaml
> +++ b/Documentation/devicetree/bindings/iio/dac/adi,ad5758.yaml
> @@ -18,6 +18,20 @@ properties:

[ ... ]

> +  vlogic-supply:
> +    description: Digital supply on the VLOGIC pin.

[ ... ]

> @@ -97,6 +111,9 @@ required:
>    - reg
>    - spi-cpha
>    - adi,dc-dc-mode
> +  - avdd1-supply
> +  - avdd2-supply
> +  - vlogic-supply

[Severity: Medium]
Should vlogic-supply be optional rather than required?

The commit message notes that VLOGIC may be driven by the chip's own
VLDO output.  When a board connects VLOGIC to VLDO, there is no external
regulator to describe in devicetree, so requiring vlogic-supply causes
dtbs_check to reject valid boards.

Removing vlogic-supply from required and noting in its description that
omitting it means VLOGIC is driven by the internal VLDO output would
match that hardware configuration.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231-ad5413-ups=
tream-v3-0-cdb880ce3280@analog.com?part=3D1
