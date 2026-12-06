Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796567965;
	b=FnZ9s4pumAu21LzI3iajaZ2pTod0DoQBa/WFsz/Ij9RQGvrWoSUVjrIXsDAn21kH58Nu
	 oteeYv+ff+6W3AzbxK3lWKiRmYpXN1uh454xyYpu3WAwp9Swjgt5bzz1pRYWZ8YLFCySW
	 5P1IdqhA3OZdMgsUN9NrbU4N1kwpFAprhzlKeGQOVunh2dpTgi5XBHPl624BQhxyTmebu
	 PMmuaWEH5e3sBFzdO9vEFMe/QuYwIqMk/6gkTpQXz7U+9GC/mJxN6M/gFnW+6a71IZ6ZB
	 /oKQ5tnxcxK7iZDybVd1JFUuHW1tbHep+L5r8EEYu+LEn7YnpX78axdSUSuLE/EInSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796567965;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=0z+BzbZvAUn31o+layB7PN1kj37fGt8EHjUI/APgri0=;
	b=pqTeTswhyzOSL1WwwJ90qcxwkU5bBVOoO6eky2OCeUytnK4Snjgat1cmumFc9DpvdIux
	 Ia4Hr6sZA7495yD4Aq6p5/ISIT590zBJPHb6UFclIkNS/O0cDYwDGbw4oGGXKaaNT+jOk
	 URs1kDAoyE0gjW9uG0szZNRbdMZoGZDKujTauTx/81ZQfjAXXMJmc6wKfcF1ABtJEe8LL
	 DERlGq7svRTWm2V/vGW9U0kNEY9EMAGvMtwUiZJB2zGPKQG4FMI9e2FYoHKt41aaYpObm
	 OhO6kLcx3Wio/dBkdoPRamKzbbE++NTaPSPpFUdm8oh1IdJfS92EtUedgEt7txSBFbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BLYYr3hw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 234E2606A31F
	for <devicetree@vger.kernel.org>; Sun,  6 Dec 2026 14:39:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BLYYr3hw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 881901F0092B;
	Sun,  6 Dec 2026 14:39:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796567964;
	bh=0z+BzbZvAUn31o+layB7PN1kj37fGt8EHjUI/APgri0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BLYYr3hwFeVxP3IyBiOxc+28kSDtoihK4qepINX8fDjvJKzeoF5NOCoKSPXU091TB
	 bSt6osAUj4m+KaTvgTeL1ixYK7licPUW8SOPnp0U82sUH6DzhZIwAvAULLG76+ujHe
	 B9S4UbZHvlZvPHHQ/daBTGV3wayKFyJ/KrlTvq1EoY+tT3N6gteN2wdAWmFXU/jUc+
	 WKVNIYzuCg4JUPe8thmDG3I1kBaDe8OA9VE643+7//n5q6zkMvz6Y38OYj9LCAPhUi
	 GgNxXOkMzBpeTo2ftaqpxjoTaECAYVe8zjRcpL0Q8iYoXZQftuTsS/SfrI9D3FyY+K
	 oNVd4/6W0UZqw==
Message-ID: <sashiko-outbox-252485@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] arm64: dts: qcom: Add X1P64100 dtsi with fused-off
 cores removed
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dale Whinham" <daleyo@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261206-sp11-x1p-10core-v2-1-31a62d0eb508@gmail.com>
References: <20261206-sp11-x1p-10core-v2-1-31a62d0eb508@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 14:39:24 +0000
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
- [Low] arm64: dts: qcom: missing Fixes trailer for
  x1p64100-microsoft-denali.dts
--

commit df4315be6bac20706f4e4d59eee1b5cf98151ea2
Author: Dale Whinham <daleyo@gmail.com>

> arm64: dts: qcom: Add X1P64100 dtsi with fused-off cores removed
>
> X1P64100 is a 10-core binning of hamoa: the last core of clusters 1 and
> 2 (MPIDR 0x10300 and 0x20300) is fused off. The Surface Pro 11 LCD MADT
> marks these two GICC entries as disabled, and booting them via PSCI
> fails:
>
>   psci: failed to boot CPU7 (-22)
>   psci: failed to boot CPU11 (-22)
>
> They also show up in the cpufreq policies' related_cpus.
>
> Add an x1p64100.dtsi on top of hamoa.dtsi that drops cpu7, cpu11, their
> idle power domains and their cpu-map entries, and use it for the
> Surface Pro 11 LCD. Label the two cpu-map entries in hamoa.dtsi so they
> can be deleted by reference.
>
> Signed-off-by: Dale Whinham <daleyo@gmail.com>

[Severity: Low]
This fixes the PSCI boot failure and invalid cpufreq related_cpus on the
X1P64100 Surface Pro 11 LCD, where x1p64100-microsoft-denali.dts directly
included hamoa.dtsi.  Should this include:

  Fixes: 0d72ccaa1e84 ("arm64: dts: qcom: Add support for X1-based Surface =
Pro 11")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206-sp11-x1p-1=
0core-v2-1-31a62d0eb508@gmail.com?part=3D1
