Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797403236;
	b=V4LJoNKxQ59B7kjGMwPBOTHJe6HhY7y7ace4YquZ3J/5/XDU18ehGxB7PfQqZAKjYdTQ
	 ZDue2FXH2tRPJNIH/QVYVCfaPCuGS3kMagdd2CzeMluXLc97+dWzUOpENtRf4bR185cQI
	 TH2OOgwxX9UPz1f4NXjy3MATR1mev2ZG1pNbLI0R6X9NO0jmr49UmyMoMHmAZF63vekhK
	 XS6dt63aDOjGFsE7MfoTc9Uaw/GiVyTkbi/wrTNGTM0AK5+WMFMsQ6TGGVXUNGVtgk9PH
	 pUjrjrthpU3Ue6/Y3635jCRQDm7sGBvo75QR2nfeaRvUb7ewBorDNapN1B9KUq+k7kw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797403236;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=k8woXGb9hGpXHn0hBn3QO5fGRUQ16SLRwIJcUkz5wi0=;
	b=LZmkvOs7KL/Z2zaS6UivQESAWVnHuqyFCTSHgtxaGaSdSxb3WnWUd+2hiscCvKVUn7sC
	 BUjWu/MSszrucqfZykD8r+op2LkOOkLU3W8aWZXSDI3XMDOWsq0YJzdTtZYm232Do0URa
	 PyOkpGzxKsnk0pVougmr5zbJRa1vqw/M0ozb8JgEey2WMd276od6ExIaCkhBh1/Fa9eLi
	 oM1k8l6nDIdQq4k4D6RPC1ypwwzgKU+qoIb1Gg8qcoK3BKvcrWxTic4DEsh/LXXN58LzN
	 7fRh8VYpdMASQls7xaE/mgV3wDBjHJPQPxiTbL0Z+nU3E8JZsoW4USw4NYMT1+h5jZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oFd2DuiK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 389E8606A31D
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 06:40:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oFd2DuiK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CC1B91F00936;
	Wed, 16 Dec 2026 06:40:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797403236;
	bh=k8woXGb9hGpXHn0hBn3QO5fGRUQ16SLRwIJcUkz5wi0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=oFd2DuiKYD7RBSwmlOwi9z3ZHmu1srYapXUtX0GPmSueSBKeQU/7C6y7Fm70E97pd
	 80hoP9kK75fP1nBup76GymIijkkoXnAKnSPUoyIbYLgntpKzJvR2GLxh7IZlPS+WRP
	 lm0n8AdqpGIQA6r76+/7eUAokSdRR7FPdiodFIJr5/ogD7nfutMutHuEqxlyzAVNbp
	 whZOwtXtKbATt57W3VB82ujxxMhaTsjHuRybxEmfkDBiHiyIAetD+eX5JAADjmrR1v
	 Dtu4G6Ayp5H1O6RwOFWmMc0EXmBc1dE23zuYEawTRJktyysiIUfPXn/4WcuQjFY+bf
	 Yk8GMzUGG5rtw==
Message-ID: <sashiko-outbox-272326@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v19 3/6] net: dsa: motorcomm: use GENMASK_U32()
 for mbus phy_mask
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kyle Switch" <kyle.switch@motor-comm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261215064004.2133749-4-kyle.switch@motor-comm.com>
References: <20261215064004.2133749-1-kyle.switch@motor-comm.com>
 <20261215064004.2133749-4-kyle.switch@motor-comm.com>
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
Date: Wed, 16 Dec 2026 06:40:35 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] net: dsa: motorcomm: inaccurate build-time check claim in commit
  message
--

commit 8b17415f8be22f13406e6d02b55f7d821457c2df
Author: Kyle Switch <kyle.switch@motor-comm.com>

net: dsa: motorcomm: use GENMASK_U32() for mbus phy_mask

This commit replaces (u32)~GENMASK(max_ports - 1, 0) with
~GENMASK_U32(max_ports - 1, 0) when initializing mbus->phy_mask in
yt921x_mbus_int_init().

> Use GENMASK_U32() instead, which yields a u32 and makes the intended
> 32-bit width explicit. The cast can then be dropped. GENMASK_U32()
> also lets the compiler reject out-of-range masks at build time.

[Severity: Low]
Can GENMASK_U32() actually reject out-of-range masks at build time here?

In yt921x_mbus_int_init(), max_ports comes at runtime from
priv->series->max_ports, which is set from the hardware chip ID in
yt92xx_register_switch().  Because max_ports - 1 is not a compile-time
constant, GENMASK_U32() cannot enforce its build-time checks here.

Out-of-range values are only caught by the runtime check right above it.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215064004.2133=
749-1-kyle.switch@motor-comm.com?part=3D3
