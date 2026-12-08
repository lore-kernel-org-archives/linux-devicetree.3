Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796727493;
	b=gvwBrH4AbueHFwyqRX9MQ1/przw3+mmVydQk8AzDCJj+nWKiRrVDuEuXPqo196+jY2ih
	 MKLQXvIsbysBcifPK/77aKWlBSa6QPZ6FZKzB1GkVGdzLZ5zmLNDEPAv44nTAnPOAmUSd
	 xjEWGYp+6wg4OmpnIuUtTLTBv6CPDHzSt9CdDlqixavagXOTyBSbLmk7TPsBgBYRCe4aO
	 AO4jwOQ3GzlgnV9J/FA9sS7rASYtgiNjz447oHX6DBs79agaIMTsg2a1+jj5DRVGv+8a4
	 LFO5eCwiTRkfb5PjEx4riG1pD9icTMJLCAIeX4PmhcVrYzcAT7QOdaClJRqIWdzyEvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796727493;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=urUeMH68xZQ9BYA4G7PfEK3LCm6BjuG6Ju9flScoKwc=;
	b=GufFzkthdEObv+Q/QrLGs7Z79fEeEaJAruwYd5gleZvOBaMNcR2Ujtbf2wAzTTf4u3hi
	 cX8P8DAxGC85lr3aIcBN7jLYz8r982/V9U69XMsrazhf75lkuieK1rnvTFpvpSrYRqqgm
	 5BZQRoysfgb3GhTYg9IO7aNz9gg59sudt6Jr2h+z2VI+mzPYQa2TZ3l3VDlLksZwdFoYk
	 QGZpq8U1L2yGlZ5G8TDcdV8NwfkO7RfYaDA3tdK8kUi8I8BXRI6ei/h71s9nkmdiHZ9eS
	 i+AUf0gdkIDijThAw87GNy5T2ZDdhSTazFLh6w6aJjLiFHHfgeYeHVZs5qYe6W/dpRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="ZTvdPy/p";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40A6D606A31D
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 10:58:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZTvdPy/p
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CEDF81F0092B;
	Tue,  8 Dec 2026 10:58:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796727493;
	bh=urUeMH68xZQ9BYA4G7PfEK3LCm6BjuG6Ju9flScoKwc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZTvdPy/pEK5AXfbmKa2FGhe4pUJwxMENtuqNFMShb4L15C2Lnl1inYZ8kBhqrTAKU
	 hlrR/IahMEDj4Em6Q+2zBKngo7EWUviB/1SPRgVZ10tX+2+XZsIGerf7Ip+3SvW4kX
	 BO8TgWRywX4AfMOMCzzETiWpARnF/FRDBre8ugju0zohFqToMcd79NTMsyGtZkTEOH
	 y27wFq45+D/MEAavsn98gwxQrqSfufRUSaBnQpR5JUZoMoxYTR6rdEANc3FwGFqJGb
	 vGV66sbJYSqqT6ItEg+IzDiqbSm+a1x6olIUD4vgbvmFTrq4+f0zIuyZopSmZVG5Yh
	 wxcWtTOcIqlOA==
Message-ID: <sashiko-outbox-256241@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 2/7] pmdomain: rockchip: Use an unsigned clock-ungate
 mask
Reply-To: sashiko-reviews@lists.linux.dev
To: "Cunhao Lu" <1579567540@qq.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261208-add-board-ok3572-c-pmdomain-v6-2-600a5260268d@qq.com>
References: <20261208-add-board-ok3572-c-pmdomain-v6-0-600a5260268d@qq.com>
 <20261208-add-board-ok3572-c-pmdomain-v6-2-600a5260268d@qq.com>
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
Date: Tue, 08 Dec 2026 10:58:12 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] pmdomain: rockchip: missing Fixes trailer for signed
  clock-ungate shift fix
--

commit e51eb6a64edb5b19c398c95234d0299e16d27735
Author: Cunhao Lu <1579567540@qq.com>

> pmdomain: rockchip: Use an unsigned clock-ungate mask
>
> The PHP domain on RK3576 uses bit 15 of the clock-ungate register.
> Its high-word write enable occupies bit 31. Store the mask as u32 so
> the left shift that constructs the register value is unsigned.
>
> Signed-off-by: Cunhao Lu <1579567540@qq.com>

[Severity: Low]
This fixes signed 32-bit left-shift undefined behavior in
rockchip_pmu_ungate_clk() introduced with clock-ungate support.  Should
this include:

  Fixes: 8b579881de29 ("pmdomain: rockchip: Add gating support")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-add-board-=
ok3572-c-pmdomain-v6-0-600a5260268d@qq.com?part=3D2
