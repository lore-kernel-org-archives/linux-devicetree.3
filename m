Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798472659;
	b=S5NLTM+pWqI3vlaYYuysst9mZFFze7I88DO4HIjeUD0ks0soTeMIGxEWY+O++We0Sbpt
	 TROT7mjoRn0F13+t+qUN3d1pdAwzUfsEn6Y0chDrmhKaG4jvcg0NUgGL6xbcnuOblJT3P
	 zggf0B4yRUbBbOA0VSlWa+wk5bREbX+VW2lAqdUebJPS2hoy0FdqTe9jPe/cnugo32bFi
	 6RBOZOySbInLu+3Cim1Mlk/7JobNvGXwIy8L9ylTPLLjf3V8Xusu56fmxghEvcZNKGDVq
	 Obh/VpLgEhFlgu2IQtPasYpBKc9+uqvPwsQTEozD2yCs1euU6Em9zH01Fh/WgSciPug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798472659;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=7njMiCU6EXEWwvFBhO7C+JUvP20SrL8DVyLEOzuQaxA=;
	b=0Z+kZtxuDYnFOflQolOnzDn3aSSCLYpRLMd7PHgQq2OmgMJxgwxslGVJjsrD8j+lH3ji
	 nf1Ao/oKOtKTf6plaJzZ03sDhRKtMVWr3dfNyVVI7yw8hNg9eCNIDl1hKFS/bmzULo2qG
	 jT6ye72HBGtOVUyh6zm9oNd2r/CrtYi0OG7yQxPRvtU/DyFD9NK3U9rRWD1DUawTQCloR
	 Ez5tLmTEO++L0wvA29Z121Zo2aEwFI63V49O+H7k9QXQ7Y00UAT1XhjbvpGTqnv48OyJM
	 EUpWr4i6fdBUqSdkRKe5ajbitkwkacU3BRgmKK4vSVAwODEZtPE1BeLmUxYGgQjK7lQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nyUNqUDk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24546606A31F;
	Mon, 28 Dec 2026 15:44:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nyUNqUDk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 73DE11F000D9;
	Mon, 28 Dec 2026 15:44:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798472658;
	bh=7njMiCU6EXEWwvFBhO7C+JUvP20SrL8DVyLEOzuQaxA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nyUNqUDkif852XKisbuyPFhtuRX+i+QOJozJ+Z/adftZyL8aRuzzFjN4Jc2SPc6xH
	 eAM2//vZU1ofZVrNlzripY7P7LhHbSV1DeFs95ZcHiZiyHk3wUVbbwxkKQ5VwaqoqW
	 +jGY0OggmwOjTm9QCagshhYigECM5IO0cCKKpyOJhPS0Vyh3k5tHM7AObzDy0LcaPj
	 ynhCK53SKIoqIgrqWymj5FiEGMI1Y9JNv3pfq5NNmOpejbrP5gjcH3CKOCQTv5csev
	 3kg/gUJ2sd/vGARk+zzLrVQUvMj1/ZYaidlZ2EeXdt6VKOoaaoGr9fEy8fRPwxOJFo
	 zK1BohrLQsidw==
Message-ID: <sashiko-outbox-290586@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] arm64: dts: qcom: msm8953: Consolidate SDC pinctrl
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?QmFybmFiw6FzIEN6w6ltw6Fu?= <barnabas.czeman@mainlining.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261228-msm8953-pinctrls-v1-1-295eed64394a@mainlining.org>
References: <20261228-msm8953-pinctrls-v1-1-295eed64394a@mainlining.org>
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
Date: Mon, 28 Dec 2026 15:44:18 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] arm64: dts: qcom: commit message contradicts msm8953 SDC pinctrl
  diff
--

commit 505c57093286a26171d4189c0d8dac62bad36ef6
Author: Barnab=C3=A1s Cz=C3=A9m=C3=A1n <barnabas.czeman@mainlining.org>

arm64: dts: qcom: msm8953: Consolidate SDC pinctrl

This commit consolidates the split SDC1 and SDC2 pinctrl states in
msm8953.dtsi into sdc1_default, sdc1_sleep, sdc2_default, and sdc2_sleep,
and updates the board device trees to reference them.

> Use this as a chance to define default pinctrl in the msm8953.dtsi and on=
ly
> let boards that add additional definitions (such as cd-gpios) override it.

[Severity: Low]
Does this paragraph accurately describe what the patch changes?

Both sdhc_1 and sdhc_2 in msm8953.dtsi already define pinctrl-names,
pinctrl-0, and pinctrl-1; this patch only updates their phandles.  None of
the modified board files drop their pinctrl overrides either, including
msm8953-flipkart-rimob.dts where pinctrl-1 and pinctrl-names match the dtsi.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228-msm8953-pi=
nctrls-v1-1-295eed64394a@mainlining.org?part=3D1
