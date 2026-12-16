Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797411263;
	b=w12saIh111CTZRFG55NWI91E/WmRx71dh1xZlKbeeC7r4TyWIolNgizexH8WSAD1Bsf6
	 5ZzYQtxPGzsI3qLBp8/ULnZi4XAWc7G+BJgFa4lJ71dWFQY+UxsZZz3HkhSr+5CwuBGjm
	 DsW2c6rYQCccRebQC9fP9gAe04fyuOYOy00CuD0I1t0gFDtxkviPl33ixnb3Y9xQLnvsl
	 fIQVXeXva06M/jCVkiH9XnGka9A7Bah0tFxESMx7vtcKtG0es1vqYcYJT0Oz9JrkJACkB
	 otIsFc7CiMWDu4BkzMeYu348BMghbkWit2uqISY4cG4UEtcYxwsHHgsjYg3OOcgfuPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797411263;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=7XP+NHDHhiuD+0w+P/iiz63FQ3bJ7IeD7HOE3K0G8NQ=;
	b=urjb65wx1oVxyG8LDaYtfPLS5yhOPUfx+7KlKPWC4kO12EParvhCTn5qEvJZCaKMgGW3
	 wkdiytsBKJUQt4TD0CzHuFwsGd2zrugtSv346vPZq7dLso+262nbJsKuBSeld2By4XXQa
	 b+fh7BlMwaN8JkfkcEAeZ4lDkl9gXcenbycXjjDYUa2IPT3NIA1+HmC+KRzMHW23ROH07
	 sEvqzIxAOzXyofoeNTbGyNc4ELYXdvqgRQJ0AKZ+SYELyC9V6GzE0ix+EvdT4D08YtWWU
	 RSRiOxSipvrsJmNuYIHuyddMtYmZjWAEVXIzrW4va2d7CWEiOfT3o9EgVpGKAaG82Xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kg1i5QPs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32159606A31F
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 08:54:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kg1i5QPs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 931231F00936;
	Wed, 16 Dec 2026 08:54:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797411262;
	bh=7XP+NHDHhiuD+0w+P/iiz63FQ3bJ7IeD7HOE3K0G8NQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=kg1i5QPsytCyI4+VGCGUgBsxlyO3a1JqlLhB6/SopSCs07MRjNEsDpIX4pZVKlrSh
	 Zfs2kO4NTFqGvk7Yd7yJ2Du3QDaRrZTyCJr64BXt0OqpSzwWZTJTTcBMMKnWWnrtnf
	 9kCRbCoYcjQRI4OFLCxYNUl11PH5VsB9exvQPhNg+Y8ZypakVBPeOLvWUjPNVYo7dr
	 YY70aBBWL7ALfBmdHvi0cphp23t0U9wd22pZVkmh8HRqUvbWA/bYuWSB/a1KWJe+9f
	 0ZJn3pjGPi+aKE4BTh8KRGgqcbB4tQ+A1qOfSRYCsyO9NhFGXrcIDO0oXmOg1Zl1Kl
	 xDyBpJgUCzyPg==
Message-ID: <sashiko-outbox-272576@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 1/2] dt-bindings: mmc: marvell,dove-sdhci: make
 clocks required
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ziheng Wei" <zihengw03@163.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261216084636.416904-1-zihengw03@163.com>
References: <20261216084636.416904-1-zihengw03@163.com>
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
Date: Wed, 16 Dec 2026 08:54:22 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: mmc: marvell,dove-sdhci lists interrupts before
  clocks
--

commit d51709334e65a1a2f654f7f4d23224e4ca5a7323
Author: Ziheng Wei <zihengw03@163.com>

dt-bindings: mmc: marvell,dove-sdhci: make clocks required

This commit adds clocks to the required properties list in the Marvell Dove
SDHCI DT binding schema.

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

DT bindings follow the canonical property order (compatible, reg, clocks,
interrupts).  The properties block and the example node in this file also
list interrupts before clocks and could be reordered consistently.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216084636.4169=
04-1-zihengw03@163.com?part=3D1
