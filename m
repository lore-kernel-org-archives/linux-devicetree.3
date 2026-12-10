Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796897762;
	b=Ezy4ujV60RT9zAZo3P68ma4KIAMjlgwNImHEvwN2dgKFqDNLbNujPive4QhhWmpZS+0Q
	 ema5is+Ua2Ym5GEVkmulCW6XwqK4B4X7MBzsJ//ZeaTq9tEPibm228soetBcaKTmTswj0
	 MBoIBkCyemUQsINxol/6EcIdFdF5ELw0luPyGqblGZm5bc6WqidMOWs9ilcZk1gskorWd
	 SuiuU44LXihlIFHyfbgiPhYCHMf+S1CYsljKiltc1SVLt6R+WKlvoJBVWcDjk5Ez6nHUU
	 mJ+7HEssspQDN4wN4Z2Me9ApMXeAH0wFTs/7I9eOs0rl0Qz9k8R7OP2RqExQMig2hyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796897762;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=lZV+zs+WaUBJ6RrvHMb4h30RysODZgtUv0ZQCmCjgTU=;
	b=XKiUMviUrHfHSsx5CG1Ktzn6263x+7X700fmAWdsyKXuJgnWVDGxLXCHRLOYv3sD/xJW
	 8CQ4JFrDi5AFaP+p4XB37oT45cIrcatij7I0720fPqUTpg5zC71h1Q2bUgK8FmDvdyYBo
	 WBcv/17MpKs0QScMq5bKdajulpCC0OUAbza4i0U4JSA0U3Ux8Zk7NDSPPLNINe7Gm6Vx5
	 jbAcXRpDCq1iRyYMylSs0s2gDlydHoUo+ma55y6IapmbhuDpgtJbYQpOiTXRN2GbLedBe
	 /a8io+SsuhBBh7c+mRMh1CrOM5lOl3meK/1kW8pFnztDeKXqbUnWIR6wAJAIP14ac7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=clRbWX35;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 666B8606A680
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 10:16:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=clRbWX35
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F3C091F00936;
	Thu, 10 Dec 2026 10:16:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796897762;
	bh=lZV+zs+WaUBJ6RrvHMb4h30RysODZgtUv0ZQCmCjgTU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=clRbWX352HwVNSF5cSuoYhGoChGtlYbU3wtCsMNwfVLN/cscyzXJj0guQQQS7T1B2
	 CQBT0bnUFVRbvg+csbY7EF5Q01nBrCyI68S066LvyucA1XwL74oUbGJFo+qlsnVro6
	 /19valMNEROQ1bzFOvYt+A5nQEWyoX3at+FcWBxalCym9fU7bWqkWIuonQ7zGlG5Cd
	 XEjjQHl2gOjp16ic8YeM0fQymvF4qBgJY7L8aVS4aaQnSC3/t864VL+y7C8qibaQBn
	 JsQt6kVOsoHrDp4/DnoBhUpgvcS8mGiSvUJIkKL8JvXhr5Z2Xz347PIiXlkvPH0cCy
	 WaoOIK8QUq0mA==
Message-ID: <sashiko-outbox-260763@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 09/16] cache: andes_llcache: write the full physical
 address for CCTL
Reply-To: sashiko-reviews@lists.linux.dev
To: "Randolph Lin" <randolph@andestech.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, wsa+renesas@sang-engineering.com
In-Reply-To: <20261210100008.3628967-10-randolph@andestech.com>
References: <20261210100008.3628967-1-randolph@andestech.com>
 <20261210100008.3628967-10-randolph@andestech.com>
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
Date: Thu, 10 Dec 2026 10:16:01 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] cache: andes_llcache: missing Fixes trailer for 64-bit CCTL
  address fix
--

commit 54f4bf3ceb9c7fec4878761ed606e7076d920e1f
Author: Mina Hui-Min Chou <minachou@andestech.com>

> cache: andes_llcache: write the full physical address for CCTL
>
> The CCTL access line registers are 64 bits wide and hold the physical
> address for PA-type CCTL operations, but the driver writes them with
> writel(). On RV64, a physical address above 4 GiB loses its upper 32
> bits, and the LLC operates on the wrong line.
>
> Write the register with writeq(), using the lo-hi helper on RV32, so
> that the whole physical address is always written.
>
> RZ/Five has its DRAM below 4 GiB, so it is not affected. QiLai has its
> DRAM at 16 GiB and needs this change before it can use the driver.
>
> Signed-off-by: Mina Hui-Min Chou <minachou@andestech.com>
> Signed-off-by: Randolph Lin <randolph@andestech.com>

[Severity: Low]
This fixes a bug where writel() truncated physical addresses above 4 GiB for
the 64-bit CCTL access line register.  Should this include:

  Fixes: d34599bcd2e4 ("cache: Add L2 cache management for Andes AX45MP RIS=
C-V core")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210100008.3628=
967-1-randolph@andestech.com?part=3D9
