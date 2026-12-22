Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797929913;
	b=2u9lPK8j+k0wCVFZVMsPAc2YSCeYqZQ+FIVhu6Ban6xNpGP3r5I1vml4lYz/xTaljwq3
	 zFxOeX0iJBUFL2uhdGmGt3HVpGyAgK28/mWeMuFBBwAhTvdWKqFRX4GKdLGtRq6aXus/f
	 wUMh4YP2iuNn3kAbe8c+JUQJc6Y6sJkuw3TiIm9WdTFAOK8zL8899T+49s9vhb1UXPdQo
	 TvvE7fcIf4+SwVhCyshMKO1GGWWm7PCV1sMLnACw7lRHCTz2wjcNdtSui+c6e74tLZV3J
	 x7Aq4S8aQ+srjTqfvgM+dytpIpppoRa0WzMvCjBO9W5oLwz6nWlemI3WItxan3Wu0xQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797929913;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=IvR1Qp4MvLZhUGqXIHb1BfISqrmtYBl9tTJeUqCDaUg=;
	b=49RJihTYewcWubJ+DZ5B0Ys2IffvcKqi1AClQgxfJcXJTb+AQJvloHaOb0iAB/9oY8ev
	 assG3bS5Y1cTe6tW6Tb+oCXEYPpAmicrQWnTM2ruw+vLUYeFPoX4ugcsyu/TZP2lkaWUW
	 xPIpIjdoKvWcsjY6L4bm1UKXQZGPhfnFOotE79apDGqNVa6VvWwwXHV8kk/Smh3/mL/2j
	 622HLflM01f4Qe0e5T8QxY/D2+tZdz34ufl1HqlywzCz4CzufTG/PHvtp1Pr8RuafOHbe
	 upcCkvGG3bTqQW4lkZstTn3JLcdwThraFrBPcNseUR39Y7Nlg3o/OfSPOJd8yr4wpHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JQd2CwmG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED437606A31A;
	Tue, 22 Dec 2026 08:58:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JQd2CwmG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 27AB91F000DE;
	Tue, 22 Dec 2026 08:58:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797929912;
	bh=IvR1Qp4MvLZhUGqXIHb1BfISqrmtYBl9tTJeUqCDaUg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JQd2CwmGLb/GwB5+MiuGCZTQVWMAWWefllwX8iNeoFG+iPmSxSERNs/OBRYWOJLSx
	 GBWLXHUUl4xUT14YeMm0Ob5RfRtNmkmd50KIL3xzVHRu6lemZHFVOpAZdLase6eVm2
	 yIJLoJItjakA4ieAOUxmSjnzQ31tne+5GC4Y6oN/j2BbuqmAgHbrIzcqCLOsjnRSQG
	 4tgUo1DdyWdMT+giUFiKMZqSPexO8jQDHDznV2RGF9yDHjCTQR8seDDE2vt4c9G4sP
	 3LpDpnEUrz1ypHmMA+XLD3YaPIR1WQyLtvcSjSkOvRWAt2cJUQew4w+GGPo6yh1k2I
	 K44inAHo0kGMw==
Message-ID: <sashiko-outbox-284034@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/3] phy: qcom: qmp-pcie-multiphy: Add vdda-qref supply
 on Nord
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hariharan Sreedhar" <hariharan.sreedhar@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261222-nord-pcie-vdda-qref-v1-2-3c60d7d560c5@oss.qualcomm.com>
References: <20261222-nord-pcie-vdda-qref-v1-0-3c60d7d560c5@oss.qualcomm.com>
 <20261222-nord-pcie-vdda-qref-v1-2-3c60d7d560c5@oss.qualcomm.com>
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
Date: Tue, 22 Dec 2026 08:58:31 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] phy: qcom: qmp-pcie-multiphy: missing Fixes trailer for Nord
  vdda-qref bug fix
--

commit d78dbf31c7fa84bb36958dfe69eae6b319d4fbd8
Author: Hariharan Sreedhar <hariharan.sreedhar@oss.qualcomm.com>

> phy: qcom: qmp-pcie-multiphy: Add vdda-qref supply on Nord
>
> The reference clock of every Nord PCIe port is routed through the shared
> QREF (refgen) block. This block must be powered for the refclk to reach
> a port, even if only one port, such as PCIe0, is in use.
>
> Add vdda-qref to the regulator list of every Nord port configuration so
> that the supply is voted for whichever port is brought up and the refclk
> is generated for all of them.
>
> Signed-off-by: Hariharan Sreedhar <hariharan.sreedhar@oss.qualcomm.com>

[Severity: Low]
This fixes a bug in the Nord Gen5x16 PCIe multi-PHY support where
vdda-qref was omitted from the per-port regulator lists.  Should this
include:

  Fixes: e397c8507e36 ("phy: qcom: qmp-pcie: Add Nord Gen5x16 PCIe multi-PH=
Y support")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-nord-pcie-=
vdda-qref-v1-0-3c60d7d560c5@oss.qualcomm.com?part=3D2
