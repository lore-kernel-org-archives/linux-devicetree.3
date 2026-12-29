Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798573776;
	b=F1MHdUF2Fi7NLr6/LD2U5S4GvilJXlxIXPfhjoRNOwU1QCDIfbrJCGdgrj9NG9MmOHKI
	 6NzLARvJReYYFemIE1rUmCDuuxg8jgUgc5tnIi1dOCrK+4VzyOcceLac0ZxEXTQMP5CQm
	 68dt2rOl0AREMgjPaXt9bBUl2Ec0nH/GCeGXkdrU5vIL3ZbxgEtJdHDdyHZLLcSDW0VpZ
	 7Xd07HN2Oqcx0ZbXyfZdikd3O4DYWfUmWPSjy1hE8QOtp8vRL+F89JhBcLsaeyMknJj+v
	 nK/J+9fTa45ZpKOJsPLZyINiFtBtU+zqkBwYsKWMW+fKEnsnN5+Oc1YPZyr/Jb8XbBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798573776;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Laa1nK/IR1I22kdUyPIAyBL1KW915SKeWMrYQBwenbs=;
	b=rCbOZ30iYI3IFsS22EofP0kRyYOMfolmCUbbSY7/0Qv/BlteqoQGznPZQMUve47aQeSZ
	 AvXM7Aw9oTmS4UrBHVtyXyaNrO60iynEZ7NCEiBnItHCy0PLgSoFsosyjppURvN8dN3oG
	 Bm9hhGrwxz4KEHMmiEeQYsXVAqamFeBKeq5QEaiMjHZFVPXFNEaZ8yqgKURO3DIC8TGqa
	 sKmnQkQT2IFbii0vgFd4qeRRIGLR274+oF0WMKtBGcBsmZuH7VvO0hw912JYBM3vULLW9
	 2k468+J0YnwzmWylIlTZBFoAeYwxOlW7WLV1awcnoH0zR4dtcUI/115xCNuT5v8OcmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NJu9shLN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2DE6606A693
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 19:49:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NJu9shLN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 62A401F000D9;
	Tue, 29 Dec 2026 19:49:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798573775;
	bh=Laa1nK/IR1I22kdUyPIAyBL1KW915SKeWMrYQBwenbs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NJu9shLNPS7zGLpCT0i38dvSdsg1fU3X9V6g57jvVGeppimCPazQjLYXb15IAa4Xn
	 OWAzHf1MPB/XbNkBS2lsUzr6xWlsHuNjx/K1HD2QPHkaev9O1jHqFdgX9CGUR7jyQi
	 1GKMJUC6lqk2IWmUEJr9HlYc/yYZSVIu4DjvtuO/RiBLW6rAlHxshXKLtc0PuI+Rg5
	 /mEFa+wi/6FaeqtBC3g760LFkS5kIngfQh/Bh5dUx1qPwiWq5KLjWYOF4ENRAQNu7v
	 l7BAiRI+Bq8HzQTZb3iazDG57EF41QHZy6bq59E3Z7RG++5Kqr3cdnkuWREh2J8+wk
	 eA7GrZYm5Lgmw==
Message-ID: <sashiko-outbox-292028@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] arm64: dts: amlogic: khadas-vim3: mark the Ethernet PHY
 as a wakeup source
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jose Nieto" <jnieto.alaber@gmail.com>
Cc: linux-amlogic@lists.infradead.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org
In-Reply-To: <20261229194249.270488-1-jnieto.alaber@gmail.com>
References: <20261229194249.270488-1-jnieto.alaber@gmail.com>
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
Date: Tue, 29 Dec 2026 19:49:34 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] arm64: dts: amlogic: commit message falsely cites Odroid-N2/HC4
  PHY wakeup
--

commit 2fe3d7028d888bd68c1692e4d99ef313c06ab5ae
Author: Jose Nieto <jnieto.alaber@gmail.com>

arm64: dts: amlogic: khadas-vim3: mark the Ethernet PHY as a wakeup source

This commit adds the wakeup-source property to the external Ethernet PHY
node in meson-khadas-vim3.dtsi so the Khadas VIM3 can wake from
suspend-to-idle on a Wake-on-LAN magic packet.

> The Khadas VIM3 uses a Realtek RTL8211F Ethernet PHY whose interrupt is
> routed to GPIOZ_14.  Mark the PHY as a wakeup source so it can wake the
> system from suspend-to-idle on a Wake-on-LAN magic packet, matching other
> Amlogic boards (e.g. Odroid-N2, Odroid-HC4).

[Severity: Low]
Is the comparison to Odroid-N2 and Odroid-HC4 accurate?

Neither external_phy in meson-g12b-odroid-n2.dtsi nor external_phy in
meson-sm1-odroid.dtsi (included by meson-sm1-odroid-hc4.dts) sets
wakeup-source.  Across the existing Amlogic DTS files, wakeup-source is
only set on rtc@51 nodes.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229194249.2704=
88-1-jnieto.alaber@gmail.com?part=3D1
