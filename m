Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796773868;
	b=DjqvM5O8AtUfq6Rg2ENsHOFEdzzCtX1fzmUA6/WSSkrWHKYb38E54xIix2B5m2CE3Qek
	 FPZuuVgqeBP8nbcOMBs4lGSsxce6BMU+tsUp+kgVG5TCdu6ohXDaWxrLxVFQ7mACM5+1K
	 lNU2SF3yy3VI8JSB9cb7DO23PgBKWn/bEIXqaXn51kQxRqfKbJZnzrlgAV5QIXiT8DAJh
	 GihJ5tkIt4qNicvzrq2cxK2KHTohbnYyO32ow0JSi/fDjt97Yza1H+vPutWwXZ08jA5aA
	 Yv7llLr3tgeDEVTOxDyODjt2g/1Hbr/5E5IE6whNPzIErvKUarF4lnvtKWjSQ9MDvhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796773868;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=GJBuAUtIopGJHecjZ1nEktf1/WqKnqpk3GFuYOe00Qw=;
	b=nOvsl04FjEFJHpdde4+s+cByibPX6M832umVaz4hHam5GOSGnLlwkC/a026LKkAWCy1b
	 HXW9f8XiIB5n2oMNECs7zLCqhyOPhIUwM2/cT+lGXPP18IQysuj/VDeSDvZFPU79blvPf
	 sjtZGdsK6CiE4mN1KCU45qNSdkVhh7zAwGv1sPgrADkyPC4eHM0RsBp/b6esZuqrvnqk7
	 rxXtgMacm1gJJX8XYPsnve/RfAGT9tgxOD13xKiOu15ffs6luWzWRl782YQig1Poyb44m
	 cTNPg2mc9/HO8mAee+YTO2uTr1j0xlAOfOBADOzPpY3JkjVcWrz8DZqzsMoM2F/wIFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cNnpQlr+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E48F0606A31D
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 23:51:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cNnpQlr+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 514171F0092B;
	Tue,  8 Dec 2026 23:51:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796773867;
	bh=GJBuAUtIopGJHecjZ1nEktf1/WqKnqpk3GFuYOe00Qw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cNnpQlr+cuEjZ7WsKJl5tM3EtkkPNqx+pQOFqSbnvUOO7wo1cdOK3JQxKQsDm4fGf
	 87bc6mTzAKac9/uwBBIcID/MWU5IkgZmb7XKHSM6nBiBk+z5bAoJ0RiFEgRvKIPV8h
	 qKZJUVXD+xr7Clw3vuh0xLMEcsS5LKLpDRzm79+BSNpMzj70+VM8fl1lfrBqXE7pOV
	 8SY41k2VL/n7ZZT2FRQjLDDQVOkxeIrAqtfmeCEmIEXb/E1ZK0jAOXmirfpynyUfg6
	 Yf8x/zU3a6bhA05ue4k0GaQGrxxehxjzkvG81OaQU0weKs3BIagg9YTCNGC15nY2xb
	 djJ6sHnCg7X8A==
Message-ID: <sashiko-outbox-257691@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] arm64: dts: microchip: sparx5: Disable switch nodes by
 default
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?Um9iIEhlcnJpbmcgKEFybSk=?= <robh@kernel.org>
Cc: devicetree@vger.kernel.org, conor+dt@kernel.org
In-Reply-To: <20261208234541.2804592-1-robh@kernel.org>
References: <20261208234541.2804592-1-robh@kernel.org>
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
Date: Tue, 08 Dec 2026 23:51:06 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] arm64: dts: microchip: missing Fixes trailer for commit
  d0f482bb06f9
--

commit 6d8fa969c6dd6f74255bb09b893d0d89cfbd6584
Author: Rob Herring (Arm) <robh@kernel.org>

> arm64: dts: microchip: sparx5: Disable switch nodes by default
>
> The SoC switch node is incomplete as it is missing an "ethernet-ports" ch=
ild
> node which is required. The node is added by the board level .dtsi files.
> Fix the issue by disabling the node by default as disabled nodes don't ha=
ve
> to be complete.
>
> Signed-off-by: Rob Herring (Arm) <robh@kernel.org>

[Severity: Low]
This fixes the incomplete SoC switch node introduced enabled by default
(which lacks ethernet-ports on boards like sparx5_pcb125.dts).  Should
this include:

  Fixes: d0f482bb06f9 ("arm64: dts: sparx5: Add the Sparx5 switch node")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208234541.2804=
592-1-robh@kernel.org?part=3D1
