Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796633212;
	b=J47zWmlQSiBCxiJ2b91vKu/9MWq2RhixlAp8tHp9sEmCqcYkVmdFFU4ZjdmPUl3rwWFl
	 tm3QaHPm7muZfRgPiFtZROuwMb2kmeoWOedJ976Qs11WEIOgeT2CAMhCoMzmF/w3+B9wW
	 HXdwEOg+af3g35zakxclIZT7SW53A/q2SjrYRyqoY9y3PxcGYKuz0UnV+2m9HzLtledXI
	 359bd46+6RqihneNgKGTh+AmnWx8a/vYJd2G898WOiqVCHH8dRp2XtaA8dPabiL92HhlB
	 8iYFoHpSy87A2jNFvo+f2j11G7MSgGH/rum6cBhc7GZKk0dp7YHELGPpseGctN4oe1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796633212;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=30RI+JAOGx09pjdvpAAxHM0c1+0RraUTTMR6BXUtLvo=;
	b=DaA0ZbSrQSRk40s6BL4HBrNMf+/fAdanjkURdCtzA0XIDKPM5w8wmuw2tpjgSN3z5Qpk
	 Cqg9e5FG6y6NUaA3JSfOsyU3tDY3QDzIegQ5nKzlon6Gr71ZjZ1F+bpskAcMl6vtLwI6c
	 FkSTHnxXiytaZOIDaVFTczCC4EEh1naLedSSZ5t7dps4IWuucUZf5xNnT/cGRwne63Kbp
	 hQvnlcr3jfTkAWfTIqZldDlBu4a58ycf2jE12GMCURd04LVEohvTvdDW5i0YyAu3V8Kc0
	 ho0BSss2Mjk+Lapb5YnQ3Qln5KMO1ADcNEm4ztq78ynAzDcjkcq55GHI6OvYjycRWyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=axYYu0c7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDE22606A31D
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 08:46:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=axYYu0c7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4058E1F00936;
	Mon,  7 Dec 2026 08:46:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796633212;
	bh=30RI+JAOGx09pjdvpAAxHM0c1+0RraUTTMR6BXUtLvo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=axYYu0c7Q+eb/dzuHVn7ytHECg2Pt0cfnWYJe27yLkjJ3YFogjaPQdiVoYZ259O+O
	 xybP9u4nUoJ0NqnqRuMPB7D4XbWu7H1EHwPQDxF/IQZK4sS5DmEyNeFQtDZ1vXxk3S
	 Ot8ecQZETAFoEpxKI33Kltp3ZE2WYPXGeOEl6AiylubOpKALZJ7ElNev8XR24ze4ht
	 N9ZLwwkSVLRFxPWI8q2iAb65gwVqNdF6X2mWVMA+GCVTAVpHZY81f1kU+6YrVF1dNH
	 Isu1TmhllejIIxP1aP2hk4WOdvHplj2PT66i7pnw6EtthDfqm6V8kFEYr1uy4QvaU7
	 gDmxfydcVfE+Q==
Message-ID: <sashiko-outbox-253619@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 11/22] ARM: dts: samsung: exynos3250-rinato: sort all
 nodes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Henrik Grimler" <henrik.grimler@axis.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261207-exynos-arm-cleanup2-v1-11-d703c6e16ec3@grimler.se>
References: <20261207-exynos-arm-cleanup2-v1-0-d703c6e16ec3@grimler.se>
 <20261207-exynos-arm-cleanup2-v1-11-d703c6e16ec3@grimler.se>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 08:46:51 +0000
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ARM: dts: exynos3250-rinato: top-level label nodes remain
  unsorted
--

commit 842411360a7a34e2dbda93cd69ef24b759c0d2c6
Author: Henrik Grimler <henrik.grimler@axis.com>

> ARM: dts: samsung: exynos3250-rinato: sort all nodes
>
> Nodes should be sorted by reg address, or alphabetically by name in
> the absence of a reg. Move around rinato's nodes to achieve it.
> Fixes warnings from dt-check-style in strict mode like:
>
>   samsung/exynos3250-rinato.dts:83: [child-name-order] child node 'CHARGE=
R' out of name order
>   samsung/exynos3250-rinato.dts:103: [child-name-order] child node 'charg=
er' out of name order
>
> Signed-off-by: Henrik Grimler <henrik.grimler@axis.com>

[Severity: Low]
Should the top-level &label nodes in exynos3250-rinato.dts also be sorted, =
or
should the commit subject and message be narrowed to child nodes?

This patch sorts child nodes under root, max77836, and the PMIC regulators,
but the top-level &label extensions follow neither alphabetical nor
exynos3250.dtsi order.  For example, &bus_* nodes are unsorted, &dsi_0 and
&fimd appear after &hsotg, &rtc follows &tmu, and &pinctrl_0 follows &xusbx=
ti.

Documentation/devicetree/bindings/dts-coding-style.rst specifies that board
DTS &label extensions should be ordered alpha-numerically or in DTSI order.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-exynos-arm=
-cleanup2-v1-0-d703c6e16ec3@grimler.se?part=3D11
