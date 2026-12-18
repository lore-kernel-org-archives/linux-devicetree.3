Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797585828;
	b=NHdUZ3UFyklXXgnJttkW5VrC469UaSJ3ymvNBT3RU2HJXkjJ5u+EY3+HGXhSs8ocSEtf
	 1mb0kp/SktAvcyaKZh/CisT8ZIrwsVE13fe5vXqZVdu8i6cBV2pMDvd1O7Lf303k0MrFT
	 3NwA/mFoC8d9Ti6SAFbKVmk+TSLuLpPAj6ODkWlT9dvIv3CrHjPKxSGMpyIUp9MheNKX0
	 sVGqUgonVy8kqfYHTp+xmB+Ouavdi9Lugr22+pgc6ZgwWdoMqBUsATOXP3aeMqRzd608O
	 68MCJC7WVJHv1Ew6R9hfdjU4wPr0niJmBXfqWBI9HreQ4Az89NiqU1TMZxlS5+zBVbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797585828;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Dp0h0C9IjzgFjZEpsExDqgaiSxrmZTrpHy8S1MwwPu8=;
	b=AC0awWKa50io1dbYZ8kahk6H6ayCO8pMD5qVH2aDdCO/x4n35uFigd+3cT40Aoq+MZwP
	 vQxfKA7TzJB4FxBd73D8oXcIGVcoCf4XCu+/er2CNLqApVdMrRQMZD56PVYCjDL0smbRr
	 /LtkwKlymBjx5X+5DeMlyNr1rrSokiZ7GT2OpZaeDxw84XQRTIscwNp1XMfelxYiFXXM9
	 iSttvzeK2ADuTFKc2tsCiElw4pYzodZU7qB3NvoNI1Y4D+SGcFj86uF2YDpAnKNUcqMlE
	 bfHsh+dnhISdQmmOQToWKKf+oH7eWcDqlk0G1K8do41xx5kx0YZYcInrLcn37OGGIcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TnbQs6j5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0235A606A32D
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 09:23:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TnbQs6j5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AABF01F000D9;
	Fri, 18 Dec 2026 09:23:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797585827;
	bh=Dp0h0C9IjzgFjZEpsExDqgaiSxrmZTrpHy8S1MwwPu8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=TnbQs6j5MyTIJhTgcitm+gS6wE6hCFqAe8qErPFxDsj9GXFRIvkRDtkmKwzEFbdsP
	 z74lfteqGTV6EwdVTdjSAFmFeeWU8ZgFfU+JLHklgUXVHlYLk5npux5jqcY5+DSKu5
	 VRq7d8ty8YVK+NM4dHwCCm5XTKbNnooO4Txc5aXWmPcsHRSETdQ2sZmZTb0VC4Sa+H
	 V63GWAa+f2O1p1dt+FxPBHdXtUDJoxxXRm4kce9dM/zeYrV2Y6iZtHvg610OyIS5jl
	 hou3iD3QG7IvJitr7HnRn1Dr5JqimE145KimVvHR8DIWMmiyDxsHYTVGa7spuKrjgL
	 OswmtNZGiGDAw==
Message-ID: <sashiko-outbox-277160@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 2/7] pmdomain: rockchip: Use an unsigned clock-ungate
 mask
Reply-To: sashiko-reviews@lists.linux.dev
To: "Cunhao Lu" <1579567540@qq.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261218-add-board-ok3572-c-pmdomain-v7-2-716d4a7448d3@qq.com>
References: <20261218-add-board-ok3572-c-pmdomain-v7-0-716d4a7448d3@qq.com>
 <20261218-add-board-ok3572-c-pmdomain-v7-2-716d4a7448d3@qq.com>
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
Date: Fri, 18 Dec 2026 09:23:47 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] pmdomain: rockchip: missing Fixes trailer for signed
  clock-ungate shift fix
--

commit b7487000aea1f4acb302d472b0468654ab156f5d
Author: Cunhao Lu <1579567540@qq.com>

> pmdomain: rockchip: Use an unsigned clock-ungate mask
>
> The PHP domain on RK3576 uses bit 15 of the clock-ungate register.
> Its high-word write enable occupies bit 31. Store the mask as u32 so
> the left shift that constructs the register value is unsigned.
>
> Signed-off-by: Cunhao Lu <1579567540@qq.com>

[Severity: Low]
This fixes signed shift undefined behavior in rockchip_pmu_ungate_clk()
when shifting BIT(15) into bit 31 for the RK3576 PHP domain.  Should the
commit message include:

  Fixes: 8b579881de29 ("pmdomain: rockchip: Add gating support")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-add-board-=
ok3572-c-pmdomain-v7-0-716d4a7448d3@qq.com?part=3D2
