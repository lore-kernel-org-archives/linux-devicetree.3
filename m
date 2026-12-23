Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798034493;
	b=rhHr7wMrzT84/WN2Nad0WFpTaMWnqHTuGJks7WEAOdF2TllFdpWGbpQemmeoPt00Iar2
	 5LQSNPvP6NSv18sbV0/Kb79HB92Leq4AOP+40+MYG5ZRJygzFJMXmklWPcoiAgCWX2kXy
	 FFoYMZLgSm9x2zelZ015E3rbfVlt4DFtSd8HOcCnLWQ/jmGKG9Ytn0EVgneyNefaUnJaR
	 qrd56O79fLvLKneZfFLpuEuv09dcgNiEDWbYFfAWW3gTVLCWmH0qMwWQl0Sya9qfDwlkb
	 KPfXy6/mQAKWt5ymeWudVOr96UDNg3l7Vs3YEBzUv7Ure3ERGNGKhSx41YLw3PLak0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798034493;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=8p3PHETR84udJsJE/UTiqCjBoCo4wXyYkilW8j6ZQwk=;
	b=iEAwIkcXornD1Yc1Tkjy7ZYFczfdIKUCw1PNJ2QDRShXg3EQz9XEnqK2APO1JiYgubcx
	 6aXuVP5KAKhZhK/2T5LEnwfyuzKMUJqfasBz0zpwVHCO13WxKHioqh1zs6vg7KpViFWVW
	 S6VGIuxjjULr/sFuZR6O3lrNhQNaHdp7BpmkJOnRfmTRhWSW/IMa8ZRQYQhXdwOnCx409
	 t7ZO9eUnqsuk8BQQlcN5KzgUzDt/koam9uYbYre33CkdhE4zz+f2VEzNtWYyAZvtmRsW+
	 2wqVReVmXiSvN0mMaYUc7x5DFouVur2xYo/zyOE1AsSajzXQq3oD1Fx4jTgOGeRnh/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UcWvmpeK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B086606A31A
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 14:01:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UcWvmpeK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B1DF31F000D9;
	Wed, 23 Dec 2026 14:01:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798034492;
	bh=8p3PHETR84udJsJE/UTiqCjBoCo4wXyYkilW8j6ZQwk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=UcWvmpeK/H9pCAL0s8Qy/0S5scwyAEyOotWAVd9CILmK2pav4VX70ldp4IuCf3AC2
	 +KMhMGh5dVrKTYvzqACPKs+uoAeYLhPAnw8QyinqWcC7oHTi1H/16fxY7FZNNuTN6R
	 pbWrPcrujyVRxmWvMxaXmlq/UTxbugReclVEcIWO/Om3Ob4x8XsNbbAJ0vBa7TguLO
	 Fg8YZIjdT8zNYNdiHgTtFn8PFWi7Yp6YHe9Hsl6ZyQKI8QcONgImvUmRfY3lMQages
	 nkcorhArUiloq3YYGa0bCDUF1MhDhMrX3+hdKfASOhOUM7qU3dBZfvjih+BBTdrcFr
	 oYXZF9Z4gmHog==
Message-ID: <sashiko-outbox-286267@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] MIPS: Octeon: dts: Size the GPIO reg to cover
 GPIO_XBIT_CFG
Reply-To: sashiko-reviews@lists.linux.dev
To: "Imre Kaloz" <kaloz@kernel.org>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261223135223.2390-1-kaloz@kernel.org>
References: <20261223135223.2390-1-kaloz@kernel.org>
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
Date: Wed, 23 Dec 2026 14:01:32 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] MIPS: Octeon: dts: Fixes trailer cites GPIO driver instead of
  DTS commit
--

commit 6e8720e1b15ab7ca99f3d1123a7582d12487212b
Author: Imre Kaloz <kaloz@kernel.org>

> MIPS: Octeon: dts: Size the GPIO reg to cover GPIO_XBIT_CFG
>
> The GPIO driver reaches GPIO_XBIT_CFGX for lines 16 and up, at offsets
> 0x100 and above from the node base, past the 0x100-byte reg window.
> Extend it to 0x140, which covers lines 16 to 23.
>
> Fixes: aca58a662067 ("gpio MIPS/OCTEON: Add a driver for OCTEON's on-chip=
 GPIO pins.")
> Signed-off-by: Imre Kaloz <kaloz@kernel.org>

[Severity: Low]
Should the Fixes tag point to 736b1c9c957e ("MIPS: Octeon: Add device tree
source files.") instead?

Commit aca58a662067 ("gpio MIPS/OCTEON: Add a driver for OCTEON's on-chip
GPIO pins.") only added the driver and already matched the hardware
register layout.  The undersized 0x100-byte reg window in both Octeon
devicetree files was introduced earlier:

  Fixes: 736b1c9c957e ("MIPS: Octeon: Add device tree source files.")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223135223.2390=
-1-kaloz@kernel.org?part=3D1
