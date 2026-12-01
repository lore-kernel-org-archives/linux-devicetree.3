Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796125534;
	b=O9Q/SKQ81A4KY4QyHVahc/c+R5ErjsP0qceE7NU3JtFKvSCp2HBHuX/pumnHJ7gQa6Jp
	 TS/0KYe16Mwxyg/NN3Ns+2AozDkTqzYBX/2BJCN8+KR2fhoQQtIphyEHWXkJjG+VM0jj6
	 pgs+6UDTriBlzhx0xFBu7gP5657vVhUy202tqmfk4QNk1gKYCsNwf22++NE3OZf7hnsKE
	 jbm7sUhHuVfWv4BpTigz4IYuxL90dKbCj8uNjGN4UScqscz4Txq47txgUECpHZxgHah/A
	 jXclnGSWKYxbEtCaRpS1jy15bVfSkiN6gezC4V8IU2dMSAAxa9oygWKA2d852O+h8/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796125534;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=ioK3xnqK1HI8IIt0uL78+33IsdcYmT2UD23RoTobgrs=;
	b=vb62/+8f6jEWZ/gNGCXSgM00MHBC41kwGkfDoJRu8O3cjDmFaQW/VNWYy5yh73bVnwtf
	 oHIvBAkWOKTEnP6TZV31fA60xZQe1vZ8kDs2q04YLXYcPHVKq1z39HG4ibHAJX8xewF0s
	 70mWkK7iZ1ZkarPDO4ntsRS63KuqfwQbdA2nAhBnhtmhLC0kyrZ5sj1AwrdBqk7h6vhaX
	 2C5qkvoJ9+AzBEG+KZw6RWTn9L6sxIbu6U5BB8N7SD29g40OnxqHLQbhYOg+JLMD6pUK+
	 8GLoi4RWg6AP62OrVTtNHEbkYGJ+zwfhGmI+kTVKDFR203bvQL84/AWj+Qy4sp4QBkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="c/rBu0Yj";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AAC1606A31A
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 11:45:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c/rBu0Yj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8E6BA1F000C1;
	Tue,  1 Dec 2026 11:45:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796125533;
	bh=ioK3xnqK1HI8IIt0uL78+33IsdcYmT2UD23RoTobgrs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=c/rBu0Yjl8XQq2yNWS+vreBd7AtwQBY+TGKSs663mcEKhDaN01NpI7Wnkg+7UmVQd
	 Ic/tQwI2dhwLinel1Jl8X0anZG0J99KrqO2Zu1wdF83SHp+Uj+Y3RQsdDWkAfwHySW
	 55gAlwz8iwEAhsnQwA712pb0+y13g5+ROKM9N4H+Oal0T/vj3JwrfRnCfeesx7q9DE
	 L7hVAj03PGRfJXL1ZHoXm8KthtR9EM6X+46CpdiR0b8bHk4y4mZkcrMHsQ4aUc9/Du
	 QcY1WBcFG84FPrjem+P2zt9MBZIG2GsYYPRCFHJW0fPhZATJdA/Ua6E+ZxHPuLZlaV
	 Bv7w3nwDtrIMg==
Message-ID: <sashiko-outbox-243215@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/4] arm64: dts: qcom: x1-hp-omnibook-x14: Power the
 DMICs from MIC BIAS1
Reply-To: sashiko-reviews@lists.linux.dev
To: "Birk Skyum" <birk.skyum@pm.me>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261201-qcom-x1-laptop-audio-v1-1-d0b2b8b3a38d@pm.me>
References: <20261201-qcom-x1-laptop-audio-v1-0-d0b2b8b3a38d@pm.me>
 <20261201-qcom-x1-laptop-audio-v1-1-d0b2b8b3a38d@pm.me>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Tue, 01 Dec 2026 11:45:33 +0000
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
- [Low] arm64: dts: qcom: missing Fixes trailer for HP OmniBook X 14
  DMIC bias fix
--

commit cdef4331734332de799929adc1c094d998a9f783
Author: Birk Skyum <birk.skyum@pm.me>

> arm64: dts: qcom: x1-hp-omnibook-x14: Power the DMICs from MIC BIAS1
>
> The OmniBook X 14's two internal microphones are on VA DMIC0 and
> DMIC1 and are powered by the WCD938x's MIC BIAS1, but the tree routes
> DMIC0/1 to MIC BIAS3, as the CRD's does. DAPM then turns on the wrong
> bias when the microphones are captured, so they stay unpowered and
> record digital silence.
>
> Route VA DMIC0 and DMIC1 to MIC BIAS1 and VA MIC BIAS1. With this, the
> microphones record speech through the laptop's UCM profile with no
> workaround, and MIC BIAS3 stays off.
>
> Signed-off-by: Birk Skyum <birk.skyum@pm.me>

[Severity: Low]
This fixes the internal microphone bias routing introduced in commit
6f18b8d4142c ("arm64: dts: qcom: x1e80100-hp-x14: dt for HP Omnibook X
Laptop 14") and moved to the shared dtsi in commit 72b50c2fd887 ("arm64:
dts: qcom: x1-hp-x14: Unify HP Omnibook X14 device tree structure").
Should it include a Fixes tag for one of those commits?

  Fixes: 6f18b8d4142c ("arm64: dts: qcom: x1e80100-hp-x14: dt for HP Omnibo=
ok X Laptop 14")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261201-qcom-x1-la=
ptop-audio-v1-0-d0b2b8b3a38d@pm.me?part=3D1
