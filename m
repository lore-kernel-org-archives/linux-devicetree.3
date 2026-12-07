Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796632970;
	b=XTKj7ItuG3o281z3yhw7UiD3J+au9+jVUiDhtlI2h1Y6HHzddY5d0HcOL2UuCAsvm7CF
	 zN9b8AZRj0KVF9JGL2C/v0KSbc1/tkSQtMaKogeX6/O+DKcLt1L8E0tAlPGy8E7tA3mnF
	 wi+3KF38mi3Tvj2bB9IAKUiQ5KEDqtKh5a1Kd8SZXXyOaOwuL/IpXcfXpINJdWYCf4C19
	 VcVmoR8w4UGVeHbhWOz5cTxaIH6+gMlaC/caNPvh0ldlXO4bHd18lfPkZnX+aR3eo+e1X
	 aD19fALO91Gbbmb9dIJeO6QzBPAJwMmVOQ/gx9RaEmHAbrkcOb3RFwDoKXj79tviC+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796632970;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=Epj3m0UFsbcX5FnYL7uKxNt28vlglfsqqDYFia7E6Jw=;
	b=RoHMBUuaLmCDw7xTZV4MDfmS25G0EKPuCO/8G3YAnInGPVWXt5zjwEAWnk07Ln7adBOd
	 vmvHuTApBap3yMXcOcajj1LjL8pJQkYmpsoFyoMncpCLNqJ+LevscL2VNAGak2ymvrH7U
	 rll3QTlW2pmXiJVCQ1tU1f5SVtEbSSMYIw+HB1pOQPox7VtexdeR4tTxwYjZ+uoy7B9y1
	 LLhp6OnWwvQ2zekFZ6MRd78FXPGwJ4g09mfHAm/ZZLNFoB6ENZ8ea0/uWwAzqGe4moTku
	 dTAPrtFzgzUsikDmPhEvueFllF0Ve46wbT94GqBeBEkd+ISmn0oIg3p0GDbDaO71HtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="KE5/UYJ4";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 619BC606A31D
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 08:42:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KE5/UYJ4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C177D1F00A07;
	Mon,  7 Dec 2026 08:42:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796632969;
	bh=Epj3m0UFsbcX5FnYL7uKxNt28vlglfsqqDYFia7E6Jw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=KE5/UYJ4XSMLg1ktWRaBU2DTDycJsaz+N5erfvs5jeLNt47vbuqYcacVyR8hUce7m
	 LFtSl5fSNnctTVYjKeadmSwF+SgIz5EvPMRgcK+Jd1yXZ6kPl3hjwnxFDBIcYsPman
	 xTsoNAd2Zb7sfzGP8hAhjXRt+Kg1VJ7OPmZsdhTRZaeh5kfjQEFAzNr5hx2x/zdd14
	 EOvrhKsU6UB/ji+d4kP7PPXd0K75WkJDj9JwFTd2CBZg3yxYyXrNFm1FB6Md6x0i1P
	 LYyWB0KJNuSiX30IRIMToHuattTtlfUIX9dw/ecaZmxf2jLx4ZTAR58h/7kzicdIp6
	 Ib1fI+JHiw+bw==
Message-ID: <sashiko-outbox-253607@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 15/22] ARM: dts: samsung: exynos3250-artik5: sort all
 nodes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Henrik Grimler" <henrik.grimler@axis.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261207-exynos-arm-cleanup2-v1-15-d703c6e16ec3@grimler.se>
References: <20261207-exynos-arm-cleanup2-v1-0-d703c6e16ec3@grimler.se>
 <20261207-exynos-arm-cleanup2-v1-15-d703c6e16ec3@grimler.se>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 08:42:49 +0000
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
- [Low] ARM: dts: samsung: commit message refers to rinato instead of
  artik5
--

commit 28e6e676f212558f151003961a2f1fb7acaf6e8d
Author: Henrik Grimler <henrik.grimler@axis.com>

ARM: dts: samsung: exynos3250-artik5: sort all nodes

This commit sorts nodes in arch/arm/boot/dts/samsung/exynos3250-artik5.dtsi
by reg address or alphabetically by name.

> Nodes should be sorted by reg address, or alphabetically by name in
> the absence of a reg. Move around rinato's nodes to achieve it.

[Severity: Low]
Should "rinato's" here be "artik5's" instead?  This commit only modifies
arch/arm/boot/dts/samsung/exynos3250-artik5.dtsi.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-exynos-arm=
-cleanup2-v1-0-d703c6e16ec3@grimler.se?part=3D15
