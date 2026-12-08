Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796739785;
	b=OYKfisybqYB2gxnFgrEStGLK4q12iLRq3CHjc0WEcvo2CMBDTHM5TbSdPsmZcGAc+yr/
	 dDY7Q65GqS0/z4hlvxXf1z5X0BJXE6GUhHwRB5LnCGuzaEniuXVu64FJYnmLl5yZ0ZafX
	 /FrMLQ7JLNG6dRIRrJdWOxQ1Byq5eF+/hyqrsu1cErFKE1vk3Kwro4gU+PaAN4BTD2aDS
	 NrxhhguWiNnYRTAm7xCY+Mg/i+/8CI3+bBY30TUPlwG+oR8NjyLmIfAPt7uU1+2dwm1oP
	 yrv+lmKkjD6Lo2V/9RqcHg6umWXQZR1jlz96fI6UDFHIRKCrBBGUUiEu2YOsL/2wi1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796739785;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ukyqZzchRflmUzMSlYs6wLY/xPF0Jx9kZT7pmqd/MK8=;
	b=rw17iAj8pGHnZ26E9iax9lbnqkyQ4ihNFFAd9afSJBKjWRct02CP4a1cRsLCR0aJx+1t
	 HQNalDaviaowTf0yfSQp4jxvKLmPOXmo88nJrhRQdQqpJZ9U4ylq+dlS9qUA3TuvjqDww
	 Zfn63fjA9Qdzx9sFAM9AY/0GqiazBhwlvCJhIiTmiTGVwo4t69DO1Js4MuFI/2ftapq3r
	 E8GnjEbFvo9denMlqW09EH0VP1F6uqBNoWFMCk5Pvoj7AHfsYC1KxCMDpLKW6iiRJZ/lM
	 U92OJaBZL/zizpRHocTKkLJ4wh4UISYzMc2tRxoGFIv4O6kMlwEhc0o8EBepy928Szg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bP+3+okr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 474D5606A31D
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 14:23:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bP+3+okr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A93FB1F00936;
	Tue,  8 Dec 2026 14:23:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796739784;
	bh=ukyqZzchRflmUzMSlYs6wLY/xPF0Jx9kZT7pmqd/MK8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bP+3+okrnJNidJkV9zJGTRfbYm98jwQ3VrFgRshQiuQ55qzo4scPN54+ftgW6QO3H
	 RhRKrLDVYJW9NDPSUcoZYNkbwRjrVpPHP2B0b9p/N9pGTHXGAfaYu7WV3n2EcCptti
	 6iag8B6QMgvw9CuROM7AuA9elyfH1O7GQ0z0ltCt8GRGtWQgVudUfsG0q7x8P98uUW
	 ZjatFFPnb+SqgaDr7eVmNHHeZPeDbZ+CWpo9UzDr5Q4CVWcVV5d3bUJ9MdxUMh462/
	 YiOfUFM8nOWAkneLEGM0N/5+yKhiTJfHaglQHXuxEEvjTWhUicZqFhsMxhJDDEzPja
	 okEsPSd+3L2jQ==
Message-ID: <sashiko-outbox-256742@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 07/10] arm64: dts: st: add TAMP backup register in
 stm32mp231.dtsi
Reply-To: sashiko-reviews@lists.linux.dev
To: "Patrice Chotard" <patrice.chotard@foss.st.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261208-upstream_nvram_reworked-v7-7-d525bdd0b66b@foss.st.com>
References: <20261208-upstream_nvram_reworked-v7-0-d525bdd0b66b@foss.st.com>
 <20261208-upstream_nvram_reworked-v7-7-d525bdd0b66b@foss.st.com>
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
Date: Tue, 08 Dec 2026 14:23:04 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] arm64: dts: st: non-generic node name tamp@46010000 in
  stm32mp231.dtsi
--

commit efd18bffd3db4cfcc94edb807629cc0711961812
Author: Patrice Chotard <patrice.chotard@foss.st.com>

arm64: dts: st: add TAMP backup register in stm32mp231.dtsi

This commit adds the TAMP syscon node and its NVRAM backup register cells
to stm32mp231.dtsi.

> diff --git a/arch/arm64/boot/dts/st/stm32mp231.dtsi b/arch/arm64/boot/dts=
/st/stm32mp231.dtsi
> index fefbf6f4f1537..a1392aa9cab6c 100644
> --- a/arch/arm64/boot/dts/st/stm32mp231.dtsi
> +++ b/arch/arm64/boot/dts/st/stm32mp231.dtsi
> @@ -1265,6 +1265,37 @@ rtc: rtc@46000000 {
>  			status =3D "disabled";
>  		};
> =20
> +		tamp: tamp@46010000 {
> +			compatible =3D "st,stm32-tamp", "syscon", "simple-mfd";

[Severity: Low]
Should this node use the generic syscon@46010000 name instead of
tamp@46010000?

Devicetree conventions prefer generic node names, matching the sibling
syscfg: syscon@44230000 node in this file and the example in
Documentation/devicetree/bindings/arm/stm32/st,stm32-syscon.yaml.
Renaming it to tamp: syscon@46010000 keeps the tamp phandle label while
following the convention.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-upstream_n=
vram_reworked-v7-0-d525bdd0b66b@foss.st.com?part=3D7
