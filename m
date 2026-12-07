Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796633042;
	b=VobJiwuDbRGOSoGc1PtglRXOfkZBXpPv5LhiJeZ5aWlPt0t4andrZq0zzSU6t38Krq3+
	 Jt1ULP8GQbb1nG+sP46aUpdxxoItZdDjuCb1WvKpZqPfHaPm4Rmn3oCu+KFlx/DfEWW0l
	 kWJgGy+daM001auIPio7HSYcPQ7mZW9ttLpwZLvE4NCpbUXs69HxJaqXz8Qt6KThGuA+I
	 xlftJPpfpNJkpmBqIBWvV8Lv2L9G+E1Y98QqLEtbM5yTaw7NxUJb6cH4v4R2r4LgIU6Q+
	 BDDHwXMhR5VSbyAWOt9HkZmdKDgn3fLK4z7OC40WzSmaLIxKvUJbQXKJxHBGPeZrgig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796633042;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=Oooq1v1KGjLkqmpt4yzlIAbG9gYQLVFHVigvlGHTyhs=;
	b=ee+Mpak6RXjbvdOK5mJ9Bj1C8YwmUp8UhkgJKXil+GJ4P0dngiMetMs5cEQ65vONWkIB
	 233V1JCj1lohFt7Eyy+20+7/VgObh9j2EQ97AB5RDhRf2HEqLh7dVDS3AkeJlJk4UdyDY
	 e38B7yrjVdDgqX2uYduiqD2Dgo5Z+wjEdqZP0/0xgO3wGzto0ZbakEUmo6j0anZnAHa5C
	 pOpE1zhesSaE1mpea7QLrN+v/J+PvLItUZwHB/UwnAqLAlJiZmcg48zqO6qzsSqHnnmeS
	 WltG1vBRSMxuATAidWm8kgExIHo2yUA6b982gJwQgeeBBKAaerl7jedc0lj7anMRGNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hmYh16g7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D230606A31D
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 08:44:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hmYh16g7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6D8591F00936;
	Mon,  7 Dec 2026 08:44:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796633041;
	bh=Oooq1v1KGjLkqmpt4yzlIAbG9gYQLVFHVigvlGHTyhs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hmYh16g7AVyRw/SyZwJMn8jqudDE5ABEdH92cS7QaxkyPj2uV+l6WTpy9AxQ1ycTT
	 vwvL8elLOEd/9JH1xqBtJjrHvixAjPWmhRUj1EwqoH0Vd3tm+WCvUZHMZ8A9XHOA+/
	 bUzhH6a900RIi5K4vXw3Uvq2lfDyiKjmfgvh1OR6C5p46++E9Yut75++Ev/gLnf/kE
	 UNylOoLveJGyjwS0WpMaPRnA7sz9CAdMWGaSg9JdloRuuF+ltWdRNUCC+QixFavHOn
	 gw6s6FsGcr2gfeaM1vo3YUqzUHKuTcnBmcvhmpG2i5AWh4ozZ/yvNtmpRaEBo/iSDc
	 576oBqwNQmA1w==
Message-ID: <sashiko-outbox-253611@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 13/22] ARM: dts: samsung: exynos3250-artik5: sort all
 properties
Reply-To: sashiko-reviews@lists.linux.dev
To: "Henrik Grimler" <henrik.grimler@axis.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261207-exynos-arm-cleanup2-v1-13-d703c6e16ec3@grimler.se>
References: <20261207-exynos-arm-cleanup2-v1-0-d703c6e16ec3@grimler.se>
 <20261207-exynos-arm-cleanup2-v1-13-d703c6e16ec3@grimler.se>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 08:44:01 +0000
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
- [Low] ARM: dts: exynos3250-artik5 commit claims alphabetical sort not
  performed
--

commit 54a47d33d84205bc39526efba7c1ce85a9ce2d21
Author: Henrik Grimler <henrik.grimler@axis.com>

> ARM: dts: samsung: exynos3250-artik5: sort all properties
>
> compatible and reg should be places first, the vendor prefixed
> properties be placed last before status, and the other properties be
> sorted alphabetically. Fix it up, to make the nodes easier to follow,
> and to fix warnings from dt-check-style in strict mode like:
>
>   samsung/exynos3250-artik5.dtsi:89: [property-order] property 'pinctrl-n=
ames' must be placed after 'pinctrl-0'
>   samsung/exynos3250-artik5.dtsi:91: [property-order] property 'reg' out =
of canonical order (should sort before 'pinctrl-0')
>
> Signed-off-by: Henrik Grimler <henrik.grimler@axis.com>

[Severity: Low]
Does the commit message match what the diff actually changes?

The subject and body claim that all properties are sorted alphabetically,
but the patch only fixes canonical property group ordering and
pinctrl-0/pinctrl-names pairing for dt-check-style.

In &mshc_0 and &mshc_1, bus-width is still placed after pinctrl-names and
samsung,dw-mshc-sdr-timing remains before samsung,dw-mshc-ddr-timing.  The
bluetooth node under &serial_0 leaves its other properties unsorted, as do
untouched nodes like &adc and &i2c_0.

Should the properties be sorted alphabetically as stated, or should the
commit message be narrowed to describe only the canonical group and
pinctrl ordering fixes?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-exynos-arm=
-cleanup2-v1-0-d703c6e16ec3@grimler.se?part=3D13
