Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797245024;
	b=uzmfVlnm8CObxIBf4gu9YZua6TPIEIRKPtPN2iRMANxVOX4FDwQN5eskDMl7yFNGdKDA
	 I9xMHUyV8D5L8LYy1hKGWEGByo27D3C1FfwqBYgP8GCuKNIObX2i+bm5VNbOe9Egvp+50
	 Rr6AvdvWrU8VRgcKpvUTU+tCQkHPpnY64lNpUoa60L8VDQtzwFuGoTPo5xJZln/wb8ms0
	 oEayexqf7aQD89RiS6AoyfCe93Q9Ee4l9GoKXrUPu9T6hk40HpYI4hOJBNy43JxXHljke
	 oD3jXg+eC1ejx+r0gFlL3mBAKbrroh8McgtTNkBEv/2Rr0Ry6LDsLRzGbmyyvEKyy7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797245024;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=jd4ygdr5Y+onZI4tK56/pB5FSJ37tBMRFX+g1M2QD9U=;
	b=VOiCzJ8ysqMk10ZPraW7n5FXVV/vIvriQqHw9Pg5y4B+C86sh3NaVJx6nEHaDTVMZukc
	 vKX7F23aEkYdyf0s1PEs09eR+sxunimeZV1ycLUXJTfI00muFn+li2/jwKWOD3lOvMrJA
	 Ze2Eh4mHkkSzCnB7W2YsEYwbIg2ziKMaZHA+4hMdgLu+6AULG1K3uwHwhTFkXe6yONnP7
	 bfNcpCsTFzY6YRT9yOjZQijSYaSsQRXjidDvfTN898+Y+7tHFe5kxYlrpdUWnjYxf7gq5
	 m6CM1JIqDBZB+jhT0bBPOGGSOYJ2QRaEHRpYvxgtzOiWC1OQRL1FPG7MITBYJee8Iog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O08ZklO7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46C30606A329
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 10:43:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O08ZklO7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B34471F00936;
	Mon, 14 Dec 2026 10:43:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797245023;
	bh=jd4ygdr5Y+onZI4tK56/pB5FSJ37tBMRFX+g1M2QD9U=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=O08ZklO7BK2hCxpJTjdescFAXPcIYiugyxYsyZ1/2LX5M+wn+MK/Baf912valtlLP
	 2ll38YuBs2I8wsPbnAdVm2Vqfm6mtdrFOmRkX3mWQPaUAVsbm0934UO7inyN8hBoQ0
	 CNv5kWN7xUdXTo+lAMIoxeXEFF/6ixsHoKU925GenqX8CWWggWogyj8MMfNtIWPMf5
	 TXaqeeS/GHruRzV2cP4NEZRtiiv1vC5+ITj0bCIioxzAGPc5zElRtx/jeXA+w5MEXM
	 LhGw3lvdMQ210T+rNndAdLTjmRfAmOs1xDNsMhH+i2kLLppMhL4PJp2bh/xqf1OxRa
	 7Sebz4mvi3aMQ==
Message-ID: <sashiko-outbox-268322@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/5] i2c: rtl9300: initialize hardware before
 registering adapters
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jonas Jelonek" <jonas@jonasjelonek.de>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261214103439.870334-2-jonas@jonasjelonek.de>
References: <20261214103439.870334-1-jonas@jonasjelonek.de>
 <20261214103439.870334-2-jonas@jonasjelonek.de>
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
Date: Mon, 14 Dec 2026 10:43:43 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] i2c: rtl9300: missing Fixes trailer for rtl9300_i2c_probe() init
  order fix
--

commit cbf6e99b4043bb17ec8da285bf0f755a33e1eb7d
Author: Jonas Jelonek <jonas@jonasjelonek.de>

> i2c: rtl9300: initialize hardware before registering adapters
>
> Adapter registration can probe clients and initiate transfers before it
> returns. Calling misc_init() afterwards leaves those transfers running
> before the read-format or clock-extension setting has been initialized.
>
> Initialize the hardware after enabling the clock but before registering
> any adapters. This also reports initialization errors before adapters
> become available to clients.
>
> Signed-off-by: Jonas Jelonek <jonas@jonasjelonek.de>

[Severity: Low]
This fixes an initialization ordering bug introduced when read-mode
configuration was moved after adapter registration in rtl9300_i2c_probe().
Should this include:

  Fixes: d5b4fd6ed8ea ("i2c: rtl9300: do not set read mode on every transfe=
r")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214103439.8703=
34-1-jonas@jonasjelonek.de?part=3D1
