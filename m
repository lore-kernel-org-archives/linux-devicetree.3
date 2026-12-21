Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.121
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797854699;
	b=RYK1/Pyi6ECZE8n5aAddyYrpMRuMbWeiX+lVaa8WvHgXuD5r3BkQFMVW3ZH1lVYyyMce
	 Ml/wRBWdYe6T1FqA+neV46GrYxNp+DqFfbEvP5Si/JZ7WmfPummRtqAzzYDwqwlp4O1eN
	 t1aMpb/s61eAh0SK80toTDpOQfoUdUS35QPr0lbrl06OP8wy0S/v/zXK7bk1J3VNBBH64
	 NInQP3IKHVuNcU5Lq7R2ldGzsvFka1PxcDsIQSbP7u3CQRpllL/x4GSNG2HDPHlhQbPtL
	 fDxe5rOSeAG9OeoaRQR5k/UWnIzJ/+IMjgSbrpDaPguCi2Q8UQRKX/xfpMLCCgH2SwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797854699;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=Nl9Q+sJx6OUUaIyl3nAqhkGt3MiwigG9t74utKMLE7w=;
	b=d5gCCsdHwO0sjtcYjzMwOMCW3BqmqxAgZbjwbvDtnbsUuHlHmmYXvvI1grXCwdgRcdkL
	 nT7/DuSNv9QCyUjH4lA9MgNQw5LZMVx3P4p0bQ2AhB+59Rz7y20PRbU3aN0OWU2Jkj+fr
	 ou2N5fqX2grSYmMf2G0JoxSX+WoCboWByCGphzjeKT1KIMtf27Anizqp1cycUss6Xn5E9
	 lYjhp5P0+QbrWoz8yCTMg+CZfIXnRSPhijsA9Il+0q+jwX7GwBcBYvsquZfLEGHN3/mXB
	 EU6aonTSG2C++p604Y8gKi64U3XWDzHEWG/sbp2qkEGLe7+tJ8eYBAhEEbcdYjLLauQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=protonmail.com;
	spf=pass smtp.mailfrom=protonmail.com;
	dkim=pass header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=e7JVYjy7;
	arc=none smtp.remote-ip=109.224.244.121
Received: from mail-244121.protonmail.ch (mail-244121.protonmail.ch [109.224.244.121])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EE6B606A31A
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 12:04:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4EE6B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=protonmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=protonmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=e7JVYjy7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1797854696; x=1798113896;
	bh=Nl9Q+sJx6OUUaIyl3nAqhkGt3MiwigG9t74utKMLE7w=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=e7JVYjy7O1Ha2UyYULgK4ivfFWmABQ7//uM0DXm2n06KlR1/0Mw/Xj6NbWvRQz49D
	 fINIIJ+HQ4gy2dOrdQcFEWKFuesBUQD9yilz4KE5rAttlQT7fRapBcDF5vKbX+WFiD
	 92uuhp98hbufUnFAdKEZwV3t7Iv/qrmUzVDNJxt59BBu+uX9z7N1MI+1/n91kqplFe
	 KE4fSPB0ji/NQ1Ct42zce4aaE18QAf44SF5qY5Yvc25oHPDCTpGhKDUK81vwk67ZYL
	 MMNmIu3B7Y2+7xdJ2QkzU9WbAMt9wvpwyWD9KfOLtP88Ar9/UHHo1MOJzW6lPiiZcG
	 DgkKVLhszBvPA==
Date: Mon, 21 Dec 2026 12:04:50 +0000
To: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
From: Roman Vivchar <rva333@protonmail.com>
Cc: Chaotian Jing <chaotian.jing@mediatek.com>, Ulf Hansson <ulfh@kernel.org>, Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Matthias Brugger <matthias.bgg@gmail.com>, Wenbin Mei <wenbin.mei@mediatek.com>, linux-mmc@vger.kernel.org, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org
Subject: Re: [PATCH] dt-bindings: mmc: mtk-sd: add mt6572
Message-ID: <z8H_7NNeeshPlh2dI_gORI8dGCSOq3YlBWwlNF7VGMEfz1OWFFzUAP95USwKzye8xPK53kA1k8Z59cLuqEfgOP58v9s4m4jKshEc-reDUcY=@protonmail.com>
In-Reply-To: <54d000a0-8d5b-4b79-8c67-3310b59767bc@collabora.com>
References: <20261215-6572-mmc-v1-1-70bebd084917@protonmail.com> <54d000a0-8d5b-4b79-8c67-3310b59767bc@collabora.com>
Feedback-ID: 173184497:user:proton
X-Pm-Message-ID: a47b904548bb960568f96b733499e833eb8ee88c
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Hi Angelo,

On Monday, December 21st, 2026 at 1:57 PM, AngeloGioacchino Del Regno <ange=
logioacchino.delregno@collabora.com> wrote:

> On 12/15/26 20:54, Roman Vivchar via B4 Relay wrote:
> > From: Roman Vivchar <rva333@protonmail.com>
> >
> > Add compatible string for the mt6572 MMC that is compatible with the
> > mt8135 IP, but doesn't have a source_cg clock input.
>=20
> I bet (and I'm 95% sure) that it does have one and that you did not find =
it yet :-)

I'm pretty sure it's correct and this SoC has no source_cg. Unlike
newer SoCs, topckgen muxes are pure muxes without gate. I have checked
a lot of downstream code, but I wasn't able to find any topckgen mux
with gate bit.

> Please add it along with the other ones that have it as optional - you ca=
n thank
> me later for that :-P

Do you mean add other SoCs in the same series instead of per-SoC patch?

Best regards,
Roman
