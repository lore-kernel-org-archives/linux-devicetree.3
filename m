Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796633099;
	b=GC98sQjazL7za+qTyOlhiqRIEMna06bXWI4wwoGgscE0T45yF+1b6bJLAuZ0tZVx2LL9
	 kkOzN5/zCzSatKT5bZT2aNubshCFUds1AQlRtDIW5h3RWCgc+RFo5DpY0i1v/n01CBlL2
	 WEF/CWMy8gEdeJT4Sv90l3FlzsULyzNToqD1M1LehFCiWzIw0i+MaPGWB2NlP0HJYZ4TB
	 gcVUYD3z7Dkuq0e4oZNMymG2yPdFca14NIPQtDBd9a2PlXsM6flGC7ljgro4sW0GUGJk6
	 KZ1hCnJCIapQ6n2upd2NgYWHqU+3I8TP7qMvKQI+vxOLrhRiK2yJW30eKsvO5OxObxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796633099;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=p4BiQZKyzWpyni03+qjIiLuz85w7GnpsAazwfm6K1UM=;
	b=yh47I6NJcKOiXNZuTF5+r+AMKnuIX9AeUcK89WnuzFrSHYbym3Voyya1Rz6VhneeRcXe
	 TS46OmEmUPK4Ljzw6NUHO06I0I3/ccoBD6S6RWLq1/iUNRMCWIW/DG7nGA+1uvIRRx1ut
	 zCanYHkFTnHBL4QDebRbo2arfivHkZ/9ufEJ1wNAnBL1Ab6Ref+NSZlD2bepjVKecYN6i
	 /VjpiC/cIklNntOPytziE7XUYOKWqxgz+pZciTQKZY4+VA6VLoKIDvu/B7OGueTFP9/de
	 E1rvtBJ/Zh8UlBXsbCKGzXbC3w5+63bR6vSUD4KGqqR5ytIpIpV/FpgoJxKbVGIow6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="VHb2bIs/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A7D8606A31D
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 08:44:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VHb2bIs/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B38011F0093B;
	Mon,  7 Dec 2026 08:44:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796633098;
	bh=p4BiQZKyzWpyni03+qjIiLuz85w7GnpsAazwfm6K1UM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=VHb2bIs/k9B2RZLEq4DtK49X9ZIf/FWIP8aXMnl0YD4OeRVijGQavTgkL/63A8Bm3
	 UkqKddLrpAu1pdeY4/flfKtBFHF8LVHkz9RkzmRkwH05JMey2Q0wlB+fGLnfUGQfK3
	 +rVzUfcCgfeVQTTL94Xg7IG8JizT+s/71L7hARxx6lxlhA6TmprrNy3zhmlzulygT9
	 iSFbiCjXOEDbb8q+20WVccTelL1Qerv3+bwUS+cAw8H4QgfqjALNcArjbfUE1cnB2w
	 q9XFIPcLRQ1rQN3MbY5S4mAa9IIeoXiSXw+IVkFG2kPi6Rw6UFeD6wJCWHEwBOFC0U
	 zXWNhaJEUFPtg==
Message-ID: <sashiko-outbox-253613@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 04/22] ARM: dts: samsung: exynos3250: sort all
 properties
Reply-To: sashiko-reviews@lists.linux.dev
To: "Henrik Grimler" <henrik.grimler@axis.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261207-exynos-arm-cleanup2-v1-4-d703c6e16ec3@grimler.se>
References: <20261207-exynos-arm-cleanup2-v1-0-d703c6e16ec3@grimler.se>
 <20261207-exynos-arm-cleanup2-v1-4-d703c6e16ec3@grimler.se>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 08:44:58 +0000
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
- [Low] ARM: dts: commit message falsely claims standard properties are
  sorted
--

commit 7e7862f075e7bb2702180b4aa91d451a54065b2f
Author: Henrik Grimler <henrik.grimler@axis.com>

> ARM: dts: samsung: exynos3250: sort all properties
>
> compatible and reg should be places first, the vendor prefixed
> properties be placed last before status, and the other properties be
> sorted alphabetically. Fix it up, to make the nodes easier to follow,
> and to fix warnings from dt-check-style in strict mode like:
>
>   samsung/exynos3250.dtsi:382: [property-order] property 'ranges' out of =
canonical order (should sort before '#size-cells')
>   samsung/exynos3250.dtsi:411: [property-order] property 'clock-names' mu=
st be placed after 'clocks'
>
> Signed-off-by: Henrik Grimler <henrik.grimler@axis.com>

[Severity: Low]
Does the commit message accurately describe what this patch changes?

The subject says "sort all properties" and the body claims the remaining
properties are sorted alphabetically, but nodes like dsi_0 and spi_0 still
leave standard properties (interrupts, power-domains, phys, clocks,
#address-cells, dmas, pinctrl-0, fifo-depth) unsorted.

The diff only applies canonical group ordering (compatible, reg, and ranges
first; samsung,* properties last before status) and paired *-names ordering
for dt-check-style.  Either the commit message should reflect that, or the
remaining properties should be sorted alphabetically.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-exynos-arm=
-cleanup2-v1-0-d703c6e16ec3@grimler.se?part=3D4
