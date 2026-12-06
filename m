Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796577817;
	b=zpRN6jnVvS5fM8LTTjX6zA+B/QLZI9ANIfgKiT8Vo4Dy6ao9Cn4l9pFQtypkqHkJ7Mgb
	 yXHCz96YtKP83lJ3vGzmAx/D2kDIH6UIitD/nZHpCvMzC/wy0fMZqAHvPzFEZgWdiP0bt
	 jTdDln3BnuHep0fABN9nEmiF0Uaq9AFnaHeMV56e2a2HEl0s4uXEUloNmyQk+cxHsBUBx
	 tb6J03G2Cp9rQhkOqDPrRZ5oGB9l2UkHczbVpySlT1piptls9H4kcTF+/2rn4BQRZZhJC
	 +Cf+IFvGMy5xm2kNKjNKAKXioYzhGojwjSdAQV/8HduLuwoNm4Yx5u/SslCtyQGmPHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796577817;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=R188SmE0g5clIDzPj5dr+rwncF/P4fms2If+brtNYug=;
	b=TIgfuyoxN3U2Tf8NoErZSJBNnsY7oef0xrK3Wnvw7Knx1BgJW7ZSWuEs/UIgF09vUiei
	 pAV0WoUo4aCyW5gijspGI+9Qrb7M7/5k80b1b/RC/TIMQiuCCfNFzLCboAxWUgM6VKOL4
	 NBkG77Fjrol117/YeQ/AXqpBRnNIoticV76sgy20rFO5jeP9E5R3+l0HUicBuA4hE+xxR
	 fjpyXPXlZDT9iULXxUfDOuFVkXNy/qb5I0IJsrqf1pgMZkQdqWcFrRwUce35wwZCHoWLY
	 9KvHhotiyMqTeV89ROqi5WHJBy12IA3ZvZxnNvLuyIo59v7/sb1IPdb9MXboe5REi0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MQd1JYbT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CA68606A324
	for <devicetree@vger.kernel.org>; Sun,  6 Dec 2026 17:23:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MQd1JYbT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CE8751F00A07;
	Sun,  6 Dec 2026 17:23:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796577817;
	bh=R188SmE0g5clIDzPj5dr+rwncF/P4fms2If+brtNYug=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=MQd1JYbT/X+1sox37MzE1yIbqju3BhRYBmU75eK2+239WS8Mk8BUEQZbq+IMT8nGI
	 Ex8XgQdJqXnzRklTbrKHS4vTTlFaEb0kj8YsDSzD10hF+ryOm2N6Ju2yeFI/DkTelp
	 dhm8NKEwdTgr30gVmBI41IlRLgnHUWLS7Se0DcDby5Hba2m6bhSnvezagW6iIeCRnN
	 Z/qfQswhco6i3sNPKSqMLTmQkAWCWtDekkZ2wJ6VOaXEG4ervqEcBpXaiX5/RxRjWd
	 Ds18OelZpvDz8lp8c4YKK3w1hHB9RNb9CcseiYW3/ROuLq+cDTX+Z4nuIg3G3whuis
	 KYdwp2f957qyA==
Message-ID: <sashiko-outbox-252638@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next 07/13] net: ethernet: mtk_eth_soc: use
 BIT_ULL() for the required clocks
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ho Jie Feng" <hjf3108@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261205172152.3142989-8-hjf3108@gmail.com>
References: <20261205172152.3142989-1-hjf3108@gmail.com>
 <20261205172152.3142989-8-hjf3108@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 17:23:36 +0000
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
- [Low] net: mtk_eth_soc: missing Fixes trailer for BIT_ULL() fix in
  mtk_probe()
--

commit 670206a7959eb1165779abf7207d635c1f6a1f54
Author: Ho Jie Feng <hjf3108@gmail.com>

> net: ethernet: mtk_eth_soc: use BIT_ULL() for the required clocks
>
> Prepare for RT3883, which requires the fe clock.
>
> required_clks is a u64, but mtk_probe() tests it with BIT().
> With fe (11) required, along with top_netsys_warp_sel (43),
> the probe fails.
>
> Use BIT_ULL().
>
> Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>

[Severity: Low]
This fixes a 32-bit shift-out-of-bounds bug in mtk_probe() left behind
when required_clks was widened to u64.  Since it can be backported
standalone, should this include:

  Fixes: c75e416ccfd2 ("net: ethernet: mtk_eth_soc: convert clock bitmap to=
 u64")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261205172152.3142=
989-1-hjf3108@gmail.com?part=3D7
