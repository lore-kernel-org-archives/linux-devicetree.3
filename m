Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797848730;
	b=4WibnnRXGiGSpmTCCE0IK3O50LgSRszsCWO50jM6gGuIKKC5SbzOohuZquCV/e+Fysc1
	 QGfm225TRyGLh1GGYkPxovZjaEprBbZTxAQnX/LAu0GCpfprAK5VYd5xlRZn6jIktuI5c
	 tDFVx5O38ADiMlk1jutecx8kDtAgomF9umSVSY/akArBye5ZWR8fYE+oNxugcnxjwP+7G
	 A1ZOSFaE5hdxOZjaeWjclBAy0RAmS71751/P60xTSGQIXLpOaJYHH/6+BlHqOIbajEQiB
	 rwCwvE5I/0cIT1OMW4BtN4Was/U0Mjq4XPutOgAokKSaNomX81LH4L6J1XJh+Nfeyeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797848730;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=dKYmfHKom3dIGa26MWTiVMNOG5661VIL0bkI9GI6kQw=;
	b=4mFgBGPuDF4HaiPPdvNK7jBaCbUiBO3wcNGJbDomp7T65HIr+r7COwjCX/SmQ2+U2n8m
	 VC+EuP/FaLeQcMhBTI6/OfP/NG665gJYQWzPORVZ4G+Zt0bVGPCBS7Ibvn3NG2g6XFkgD
	 gAabfS/EwnhJJhSPO2NRkPklmeQbeqdwxv0UF9pDLoVC4DICjaIipwGG6rVvtld0aI23z
	 eEyGX0vXA9jyryceg8hlPuSebJmdOat8DdC5vTQmkEpA+MWaNWXHxAJOy0647uRxGv6Do
	 xwcyqmYyaTrwTEcEAT33QlSdJTzm6jFS3n4ZWJhn84huFubEAZZWFNXc613QrFuR8CQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mdKYuF1B;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73898606A31A
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 10:25:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mdKYuF1B
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BE6EC1F000D9;
	Mon, 21 Dec 2026 10:25:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797848730;
	bh=dKYmfHKom3dIGa26MWTiVMNOG5661VIL0bkI9GI6kQw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=mdKYuF1BH2MNuiPgFqTi490EQwmtTJR1Q/zQ5ZpNid/E5EcE3Aa6EzE/OdPb9rcKt
	 ZhACnovMJTsPvhK9DZrDCXduumC3cS7QIrzCg7Q1HcWciuwRpTYCSHf5SYjdwcErRb
	 ZxjDGd7nvOkfW+GviVANqygPx5TyDvjEjhnBfXs5sFdY58LTl5XxBdzjY6jcc7kd2d
	 lrOlDqHtTKmY2FXtRjygzkfAdwHB2Qd2hcBT7bRwAvxwCgC5yjT2RuO9U9MHWMidGO
	 n6DK8pTGW/QLDOP2QEis8C1Ibuh+U5+7tFrXvKA/HsZiuZdp5mCBn+ubAxVv9hTWMM
	 Acso8T/zxQnQQ==
Date: Mon, 21 Dec 2026 11:25:27 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Herman Semenoff <germanaizek0@gmail.com>
Cc: Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org
Subject: Re: [PATCH] dt-bindings: mtd: add MediaTek MT7620 NAND controller
Message-ID: <20261221-accelerated-origami-slug-a05b08@quoll>
References: <CAMnMt5ZJLXV9SeE2v-SAreA2CFcKizh6RJ6_Km_jrW4YsJvNkw@mail.gmail.com>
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
Content-Disposition: inline
In-Reply-To: <CAMnMt5ZJLXV9SeE2v-SAreA2CFcKizh6RJ6_Km_jrW4YsJvNkw@mail.gmail.com>

On Tue, Dec 08, 2026 at 07:43:51AM +0300, Herman Semenoff wrote:
> From: Herman Semenoff <GermanAizek@yandex.ru>
> Subject: [PATCH] dt-bindings: mtd: add MediaTek MT7620 NAND controller
> 
> Add Devicetree schema binding for the MediaTek MT7620 SoC NAND Flash
> Controller (NFC)
> 
> Signed-off-by: Herman Semenoff <GermanAizek@yandex.ru>
> ---

Everything is corrupted here. Please use b4 to send your contributions.

I also see no user of this.

Best regards,
Krzysztof

