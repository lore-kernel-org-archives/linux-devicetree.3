Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797189809;
	b=amZJXejZpIcWCrHm6rvPJzGFSGMTYi0D5j8Zs51BjrOPgTI+rO6drY8XcMDgSaTH1xYE
	 IkbgGhxgNqG6IzQxFqZlyQ0bGei8AW+D7kFo8naCPMRylM0/+PAOJvX2nOZdIHcppqY8X
	 9jSLhaqSCNwwSIL+tD+gZ6MBmHIs/hhllYwdLQ0ucHmB+y1/QOakL5iJttSvIe/wmtu99
	 gPGWcA3bSiPdXK8KxQFILKyDOrXAHjNWvPBlDptQ0Yu949oRfB31wx/l4DxmMN1MLmzlS
	 iYrBaa1JJBrePsU3Z17OSsyRt/DxiF+G5tEHqFUPg09hKPT/g88pRTLiycOD9ZmVchw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797189809;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=sESdSpLovT162w+LRUIIPhn2PsCnbOxYF35puJQv45g=;
	b=YSEv3wSSGUGhK8bAZBBeyxPyv58LrleoTsyvm0ja01+hKcfl490cI4LfS1U9/wV6rV+A
	 7mxGlYed4RrWa4nbsEKDzOljgiHjiGO12wajppKE1O3fuhc2hoYUlvbVrR00nizPN7hlH
	 ygP/Ehf9FYR4PDwwZU6uXym6T3DorxGlkw61PVdCCW3llw5ROi1lJ2qne1wU6z5Y2Z4A8
	 hajj4aaiLyFY/gnOBjr532lYjEKrXLxRUCJ/dj3vVEowCAUUqb7gAuj8MuVTAEFh4m8FR
	 ISFAVjd3Y93H4I0y7bw4v6rSLPzIchsgyKTMppERVW2TBj0uxB/qb6ZBmRdtMovRPmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cAmWNKWE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 887B9606A31D
	for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 19:23:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cAmWNKWE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 07BA01F01562;
	Sun, 13 Dec 2026 19:23:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797189809;
	bh=sESdSpLovT162w+LRUIIPhn2PsCnbOxYF35puJQv45g=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cAmWNKWEo3KPtZ10qjhK/6RPNqar0kMw3H+5gp08PAhjiOb4yP27Aaq8K44DXKIiR
	 Nr2rV3lZoaAO1DLwdtGfkFzQO9fiVFfeqpPTxL7pMjc7uKXCxHXwNuMG98zS9YUtmf
	 Mev8HzMzMSoetePJ/LdqUumuko7wCbsI8tmhaiL0rXGPC4Xv0AwJuL4NYslZLUxJIQ
	 mJSfCGqDPi4uhi0nALGnoil5FU30pSWVs/M+JZADkgv6Wp2ngwh1MwJo6Nh4g+GCr8
	 KEc9ZwZwsr0R/3fP0/kNxqnEZAqh+ZIL3WS/K5OB5/kuY3OejtlrhSc1ym75QEyU8z
	 ivc2yUdxrw0Sg==
Message-ID: <sashiko-outbox-267182@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 6/9] dt-bindings: arm: omap: fix CompuLab SBC-T3517
 compatible
Reply-To: sashiko-reviews@lists.linux.dev
To: "Bhargav Joshi" <j.bhargav.u@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261214-ti-omap-dts-fix-v3-6-9d26a909f619@gmail.com>
References: <20261214-ti-omap-dts-fix-v3-0-9d26a909f619@gmail.com>
 <20261214-ti-omap-dts-fix-v3-6-9d26a909f619@gmail.com>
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
Date: Sun, 13 Dec 2026 19:23:28 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: arm: omap: missing Fixes trailer for SBC-T3517
  schema fix
--

commit 19c3825e8ec00f5156ca0a14bee5fdd45d8bbc42
Author: Bhargav Joshi <j.bhargav.u@gmail.com>

> dt-bindings: arm: omap: fix CompuLab SBC-T3517 compatible
>
> omap.yaml lists "compulab,omap3-sbc-t3517" as a plain AM35 board, but
> omap3-sbc-t3517.dts uses "compulab,omap3-sbc-t3517",
> "compulab,omap3-cm-t3517", "ti,am3517", "ti,omap3", so dtbs_check
> fails on it.
>
> Drop it from the AM35 list and give it its own entry with the CM-T3517
> fallback, like the existing SBC-T335 entry.
>
> Signed-off-by: Bhargav Joshi <j.bhargav.u@gmail.com>

[Severity: Low]
This fixes the compulab,omap3-sbc-t3517 schema entry introduced by the
initial omap.yaml conversion.  Should this include:

  Fixes: c5a5583ecfa0 ("dt-bindings: omap: Partially convert omap.txt to ya=
ml")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-ti-omap-dt=
s-fix-v3-0-9d26a909f619@gmail.com?part=3D6
