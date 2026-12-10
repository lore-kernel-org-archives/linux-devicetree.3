Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915886;
	b=YHJ0v6KF0dMM7goLssbnrTGFxOtkMnjczcs7JnqqRfEfeCN5j60nNodt2CXdCwoJ0jiF
	 WA88JSZEe5zqhgdHF2RyNq1K+mJDQBJ1qyK6+n8dHAIFXz/ZFHLFSPz5DqQkXDP5oMo7r
	 dCnZdzJ0JtGbDWKc2MXCNpV/1hg9JhCxjEHcERD0dhvNIqRKf2lu1BFTGOYKEpe9zwfLS
	 zTeFtA8WxP0IQ4pw75Efamyo26lkLCCUZW0jQsgZjdk2BHCmJ+l1wHkwd5p+H+jiLdzDV
	 Tp0H3MuY06XDJ2HTD9mJ65Jv0NKZzfv3HWPhH32OZV9xvGaxn8KxE5NWT+TSpqObxfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915886;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=pkyLpyQgKNshZDnMlXLgIxjfxjuNNEL9uJeKCNMdIw0=;
	b=xRTGM9yEt6dYxNZUH3nRV7IB4NaVnVLTmUmbiT0LoSjKVKua43RdM44hS39b+h76TB1/
	 XlKzWfcVFKiUbExTZ1mLgmQaOdcglQXCFjG25AF+ErtXqYmBmfqF96IoI5ijNZCqm1Lr2
	 wiNZFufgVirW6mAHEP9IPF7WTtd5HhIzwlzoPy6OQd01hVlyFJ9RIGJl2vjltjHkFWmjs
	 UIg2dyBptajOW/q4PJXOKYFbc/4PVWXTMfrHZkgp9SwFe+cQ5ANXMJ65oE6Wz8S3pQ9qu
	 k0eTitp3k5VdP/fk6awyN/htue+2CUDvaTQh9mJLEGIEtIpORsafIOFORIEK+LEK60A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YehFUmRF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65835606A329
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 15:18:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YehFUmRF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E83DC1F00936;
	Thu, 10 Dec 2026 15:18:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796915886;
	bh=pkyLpyQgKNshZDnMlXLgIxjfxjuNNEL9uJeKCNMdIw0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YehFUmRFPu2cepyqN7gIqRHHbB5c6K+hxgGmoEfVBaUFE96ZRKl4a17GoQNV2MxLh
	 3OenAlNM4dJsaljB3fl5Ti2PYJz4Vr3h6/N230X3L3k5TN34yaoFZh+bbcZPuLJt9v
	 /HTSELpHckUCQYnPRUjr5Dhi4C//xfQtK6e7AYA84GI0dXJtGPZ62EquPsnPE5HtpK
	 bGX/fweA6TNA8zC5C9ale5/a+rZ2A4KYW8zmOOLu6dyFV+1UFKw01esXwWmEqs/fTF
	 J7K58i51/000+kS6yMZ5FNBxaM0bS6sV6Jzx72fn6BCKi/BrwInz2LGIRopkOTm7Um
	 9ULhvT12elKCQ==
Message-ID: <sashiko-outbox-261422@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] dt-bindings: nvmem: rockchip,otp: Add RV1106
Reply-To: sashiko-reviews@lists.linux.dev
To: "Weihong Guan" <weihong.guan@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261210151123.1486581-1-weihong.guan@gmail.com>
References: <20261210151123.1486581-1-weihong.guan@gmail.com>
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
Date: Thu, 10 Dec 2026 15:18:05 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: nvmem: rockchip,otp: remove non-standard
  Assisted-by trailer
--

commit 391ccb04915cd8bf05420130803a1b35815e3995
Author: Weihong Guan <weihong.guan@gmail.com>

> dt-bindings: nvmem: rockchip,otp: Add RV1106
>
> The RV1106 OTP controller works like the RK3528's: 0x80 bytes, read as
> 16-bit words. Its CRU has the same OTP clocks: user, SBPI and APB clocks
> for the non-secure and the secure controller, an arbiter, a mask and a
> PMC clock. Like the RK3528, it needs only the non-secure controller's
> user, APB and SBPI clocks, each with its soft reset in the CRU.
> Rockchip's own RV1106 device tree also lists the arbiter, mask and PMC
> clocks; the OTP reads correctly with them gated. The RV1103 has the same
> block.
>
> Add the compatible with rockchip,rk3528-otp as its fallback, which
> brings the RK3528's clocks and resets.
>
> Assisted-by: Claude:claude-opus-5.5
> Signed-off-by: Weihong Guan <weihong.guan@gmail.com>

[Severity: Low]
As reported by Krzysztof Kozlowski on v1 [1], should the Assisted-by
trailer be dropped?

Commit 1e035297ffda ("docs: remove Assisted-by references") removed it
from the signature tags and documentation, so scripts/checkpatch.pl
rejects it as a non-standard signature with an unrecognized email address.
Tool usage can be noted in the cover letter or after the --- separator.

[1] https://lore.kernel.org/r/20261210-melodic-versed-centipede-fbdceb@quoll

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210151123.1486=
581-1-weihong.guan@gmail.com?part=3D1
