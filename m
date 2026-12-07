Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796633073;
	b=kiWZhIC8ZikDcvb3wNAcFsphrW7MxmILSd1vAraH1W1G9K15iQv8OOp9FrKurzoJCgtT
	 svhs2A0lEUw/5K9fZVzEVM+jZuNom6gSUkBy8wPhgdzpU7HpsysGdmMHzv4U+ziU3DIA9
	 2eu/Zlq87Lzy65AmzKYOk4HMNhEQtwHLIoc/8q8sZia9B6zjya1YZ9xwzKP3rzzDqScJQ
	 J6E5m1sVSDsmavYkDN7u0IBv+qtL85AUnUBYtKl7Nj66BZrXU+r/2GCwcGPy0FOk+pu10
	 GtMmXbgHfqOAXybf8bC3BPh8mO6Fh/IGp8qY8qSwxWEYSEhhhgDMhC6GeoclFNagpSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796633073;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=lsb6Png8cT+/arOG3ZhZQRzp97fcCIUfgdxQL71s5Ak=;
	b=D3aILs74IQYxrgGADveBDhkAen2PHmnZ1ghfd5Y/E3hCThrwPkqrvCeGGXhwntboH0W9
	 lBEzVK00eikaedhhArItkyu61M9ODzSrbYIXGv/Evdw70VLZawj+ndoAyWHREOcN8IJR2
	 zVMB59ZV9zCiQrmXxWAtZRTg/Ul6c2f+VO3JoWeKpjquBlQDiEpSf//mkGw9Ntaq/eg+Y
	 BFaS0u2pyL9DTJQoglVU5hNoI80mw/8xuZQr+DKYpYgu4wnFWUF/sGcQqrCHqOfCvK9W5
	 sNPyExdd+mPlqGsdAtUXnrG5V5yYljqqvgOTq+KQfUWw+hzzT7v3Y+T1nwg0RTF5FVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YxHz9tA8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60C96606A31F
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 08:44:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YxHz9tA8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 15FEB1F00936;
	Mon,  7 Dec 2026 08:44:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796633073;
	bh=lsb6Png8cT+/arOG3ZhZQRzp97fcCIUfgdxQL71s5Ak=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YxHz9tA8QO5z+RVKqe8vJa7e1wfs0eXKHI7bfBk/357Z3jgOJ8a21JHhxwkr6v46K
	 0FAbIJ8BpN5c76eRjjkjxtdzIlik9jB8wIDrLlYaBDdZTcKNs/quzvF1ctzFfOSDdV
	 DKAwWJ/OSrjxTXMtyGxDzAtYI0Xkxi11ZZCk+BukyCWje/CDuPipxE9fl8A3GWQ4r4
	 TXpbtw+W5gEAPUh21je6jXa2//2hF5p/XX42YM+PEVf1E72YjD6cASxNKnRAmNAYHr
	 8205Jb4XGE7d+9tzZPQrtSk7Rwh0IC8+UR9f8sh/Y5SEg8XVZ43t7tM8r9PQbATkyn
	 78OVj8DdmvUUA==
Message-ID: <sashiko-outbox-253612@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 01/22] ARM: dts: samsung: exynos3250: use
 operating-points-v2
Reply-To: sashiko-reviews@lists.linux.dev
To: "Henrik Grimler" <henrik.grimler@axis.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261207-exynos-arm-cleanup2-v1-1-d703c6e16ec3@grimler.se>
References: <20261207-exynos-arm-cleanup2-v1-0-d703c6e16ec3@grimler.se>
 <20261207-exynos-arm-cleanup2-v1-1-d703c6e16ec3@grimler.se>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 08:44:32 +0000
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
- [High] ARM: dts: samsung: missing opp-shared in exynos3250
  cpu_opp_table
--

commit a0564bac1ebce470cbb1123c914c24df5efff06c
Author: Henrik Grimler <henrik.grimler@axis.com>

ARM: dts: samsung: exynos3250: use operating-points-v2

This commit converts the Exynos3250 CPU nodes from the deprecated
operating-points property to an operating-points-v2 table.

> diff --git a/arch/arm/boot/dts/samsung/exynos3250.dtsi b/arch/arm/boot/dt=
s/samsung/exynos3250.dtsi
> index b6c3826a94244..cc7acb6797362 100644
> --- a/arch/arm/boot/dts/samsung/exynos3250.dtsi
> +++ b/arch/arm/boot/dts/samsung/exynos3250.dtsi

[ ... ]

> @@ -302,6 +280,60 @@ opp-200000000 {
>  		};
>  	};
> =20
> +	cpu_opp_table: opp-table-1 {
> +		compatible =3D "operating-points-v2";

[Severity: High]
Should cpu_opp_table include the opp-shared property?

With v1 operating-points, dev_pm_opp_of_get_sharing_cpus() returned -ENOENT
and dt_cpufreq_early_init() fell back to one shared policy for cpu0 and cpu=
1.
Without opp-shared, it returns 0 with a single CPU in the mask, so cpufreq-=
dt
creates separate policies and OPP tables even though both share CLK_ARM_CLK.

Exynos3250 board devicetrees attach buck2_reg only via cpu0-supply on cpu0,
so find_supply_name() returns NULL for cpu1.  Scaling up cpu1 then raises
CLK_ARM_CLK without raising buck2_reg, and the two policies can also drop
frequency or voltage while the other core is busy, risking instability.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-exynos-arm=
-cleanup2-v1-0-d703c6e16ec3@grimler.se?part=3D1
