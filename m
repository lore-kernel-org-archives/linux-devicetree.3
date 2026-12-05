Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796497567;
	b=DjDqEbPRuhtGQ1VQLf0JYIYxwVMWK2Cpti4DRJA5ZMI6BNCmHQ7YxZO3UdRPoTUW9T/i
	 UdNwUY3GPQYfYv7yxzkfz8L+ewQAm3hID3DQPsw5PH/g9s/JgH6UbNj4kV3dtGWIp1P1O
	 ntDfOpB4/idiSmqNniOG6XtV6JQtX/6fWGu/l3gADPEXFTLYij3y6anTVd18cNfs2FBqX
	 bSZkQBvNyl3UYfzdrbRx01rzMwBsw+iGrCaVy5W2DV1HlmRrEsl6tfi7Hn+1Nn/8b4IpR
	 p95J9HXhhKk05ngvhaRt9ap0TXD38chVUtsvEuJOVeUbfYNiiQoAwxMv+ge9dHiB1TQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796497567;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=xfrGkmPKUtfY2/l1ufmtwf8ah12HLSGPpSskwA2vqwc=;
	b=Kfz6ipV7IHixMcXO6hZ9kNnUxYQaE7mDrIBFlv6oWnVfTG5E2U7g44w9Ec3KxU3J9tsW
	 Q9L1Kv/okTE4S6ZdDjyLM3YxQ8CO5TBxvy84dxQ3/6/07FH9D9HK5XMmva+Y3Ydo7cELh
	 yLVSzKBCzeT+II1BPcqBREAEu95WsFnF4WycZQQAPUSA6x+8ExcLamv7FbXfJCxlmeVhW
	 Jm/HMKgcGL50AVQ90MEJQvmwlGqbmK/6ENSIjn9Z+xWqLjIL1RxAnkCybagt++tiPo7Cb
	 HNLAlF6L7iZA7DPHGOHEYjZS0fAQcbjD565Ad7YNXtmCjTn1AK2AqCWHKTd+z7OPyxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g5LKj6LU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2900E606A31F
	for <devicetree@vger.kernel.org>; Sat,  5 Dec 2026 19:06:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g5LKj6LU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 85BDB1F0092B;
	Sat,  5 Dec 2026 19:06:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796497566;
	bh=xfrGkmPKUtfY2/l1ufmtwf8ah12HLSGPpSskwA2vqwc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=g5LKj6LUmZshXtC8/86Ycleo5UeO8LivbA+cigN9G9b9wsUosNWNL4ZPdUxkmdoIX
	 FHbkkB8CpziP1C0UneyHOkYG6hOEMutgSZLIYbrQuizL5QYdw6PZrNVIsyyteHt9iz
	 +ayIf94rTn6f1bD17SuP/xiXjeN72CRQZd2ZSy0O/rwTcd9u6RE4BnGbsNZHFuIQTP
	 sxU74CmI+reh7DA8LMqtJ0odxdQctB5tXwptVSsYZyA6jfv4i+a0pstMLHlLSwCjKM
	 OD6tD5gg4AiSrQ1UVFG3ag+FqryfhyZYWQIcDjZyVmj67DBr7/sgioHNv5lEmUwEXx
	 MrBxUIh24Mnzw==
Message-ID: <sashiko-outbox-251847@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] arm64: dts: qcom: glymur-hp-omnibook-ultra-kg0xxx: Use
 glymur-cob.dtsi
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jason Pettit" <jason.pettit@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261205-hp-omnibook-cob-v1-1-c0322be03d0c@oss.qualcomm.com>
References: <20261205-hp-omnibook-cob-v1-1-c0322be03d0c@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sat, 05 Dec 2026 19:06:06 +0000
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
- [Low] arm64: dts: qcom: unused qcom,rpmh-regulator.h include in
  OmniBook Ultra DTS
--

commit 44a78adf50f5964d04d12267d6297e93380cd3ca
Author: Jason Pettit <jason.pettit@oss.qualcomm.com>

arm64: dts: qcom: glymur-hp-omnibook-ultra-kg0xxx: Use glymur-cob.dtsi

This commit switches the HP OmniBook Ultra 14-kg0xxx DTS to include
glymur-cob.dtsi instead of glymur.dtsi and the individual PMIC dtsi files,
dropping the board-local &apps_rsc regulators and shared PHY, repeater, and
TCSR supply definitions.

> diff --git a/arch/arm64/boot/dts/qcom/glymur-hp-omnibook-ultra-kg0xxx.dts=
 b/arch/arm64/boot/dts/qcom/glymur-hp-omnibook-ultra-kg0xxx.dts
> index 1c5b6859079ab..c4a60e3804536 100644
> --- a/arch/arm64/boot/dts/qcom/glymur-hp-omnibook-ultra-kg0xxx.dts
> +++ b/arch/arm64/boot/dts/qcom/glymur-hp-omnibook-ultra-kg0xxx.dts
> @@ -4,14 +4,7 @@
>   */
>  /dts-v1/;
> =20
> -#include "glymur.dtsi"
> -
> -#include "pmcx0102.dtsi"
> -#include "pmh0101.dtsi"
> -#include "pmh0110-glymur.dtsi"
> -#include "pmh0104-glymur.dtsi"
> -#include "pmk8850.dtsi"
> -#include "smb2370.dtsi"
> +#include "glymur-cob.dtsi"
> =20
>  #include <dt-bindings/gpio/gpio.h>
>  #include <dt-bindings/input/gpio-keys.h>

[Severity: Low]
Can the #include <dt-bindings/regulator/qcom,rpmh-regulator.h> just below
this hunk be removed as well?  After dropping &apps_rsc,
RPMH_REGULATOR_MODE_HPM and the other macros from that header are no
longer used in this file.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261205-hp-omniboo=
k-cob-v1-1-c0322be03d0c@oss.qualcomm.com?part=3D1
