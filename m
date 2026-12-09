Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796816251;
	b=e6xg6haHPWnWD/882MmATmDkD0toUWzY9LK4NetNYXAU/zYFjGlgDRT+UeN5+o2ylKVr
	 1JNUqjwDhB4kgiUpS9YaqMHXss4kDGN2avHIe6fLY68Um9SaAaRdTfOKICnPN8I4TgClf
	 onvUPT4cTcPV3WkQfpWQseWI4ykZNOJuEEagM1+OU5nwO2ZjA3d9nqYzM4zTdOr0pdrBg
	 hy4aE7meMBDOd/CartyLSVgNvq69gymqc034usjX0LyvmqF3jYDmpFP3HkOfdJFK+hKSF
	 e7OGUvQQDW341rr1LuYzdvezk2/FGmeEyOJ8fMpVJ671/1MdtvgQKy8tvV7bVeyyhzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796816251;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=0/NLnk33dqf7Vimjozhnjwf/1FyK4BMlGIlY/u/mSCk=;
	b=drRFc5JHwgjB9gFYTFh8NzEXYdA5iblvOzf1fe4t5mTbBum1LeTEa5AqglZ1XSLpUBJR
	 AHbWG5vkJKqpRUsOBVl+wM1jUl6o1ii3rrRflQdb6kuuFM37qmswS5JfDHLix+sa7zMoa
	 2vS1e3lR+siM6iHrhr9MchZoKyJBGn4iRuf6HJD/zoleLzPuAJ3t27dRMWTFdFTpXVRbc
	 DL/fvki7A8i3v2S/Ypzjg4oIiU0ItMc7XxAVl7hAUg0npmTWqdbJDoNHchNJPaNCenmEt
	 hH2W1cgILz020uUgTh7q5FIiVMLQeDmyu1W0Z1DRT4TEnHj0eiM0CQCaHPXIJjXH/bw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="MismKO/C";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9BC1606A33A
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 11:37:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MismKO/C
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 422581F00A10;
	Wed,  9 Dec 2026 11:37:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796816251;
	bh=0/NLnk33dqf7Vimjozhnjwf/1FyK4BMlGIlY/u/mSCk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=MismKO/Cq0HFkqil9p9+QhT4TshKw+SzFz00yPzmDULX5PcJ2AxSdGM9sEJOHsd7Q
	 GjRfrd/vJFBEHBYgMZ27KVkSeo9iUNroZ7/duOjvThlEUPr9NLPH0ewPHDas3UPm+U
	 co2oKh4CkNqAWMtP9Qt/CVggD5Ap2duSD2NQ3XqSGb91EzE09Ij273VfUsk3u8Ae7H
	 EBZ7n126lCNZz2P3qEdrItkFhXfpVJO79Cut3j0drMFHSnZOa9wdaaf9fdyOU3D7Jf
	 ctJW4mKKzbO79c/FZ6hRLLIBkasbY1naxB71HUifJCXK6nOoExjKiIAOO6b2ZXfgS5
	 fQnefAvh8xTZA==
Message-ID: <sashiko-outbox-258601@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 5/5] arm64: dts: qcom: lemans: Add qref and refgen
 supply for PCIe PHYs
Reply-To: sashiko-reviews@lists.linux.dev
To: "Qiang Yu" <qiang.yu@oss.qualcomm.com>
Cc: linux-phy@lists.infradead.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261209-8300_8775_refgen_1208-v3-5-5ec36ece6dc6@oss.qualcomm.com>
References: <20261209-8300_8775_refgen_1208-v3-0-5ec36ece6dc6@oss.qualcomm.com>
 <20261209-8300_8775_refgen_1208-v3-5-5ec36ece6dc6@oss.qualcomm.com>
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
Date: Wed, 09 Dec 2026 11:37:30 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] arm64: dts: qcom: wrong Fixes trailer for
  lemans-ride-common.dtsi
--

commit e00514e1bd5a9df0c6300fb2d134bbe8ef6c43a0
Author: Ziyue Zhang <ziyue.zhang@oss.qualcomm.com>

> arm64: dts: qcom: lemans: Add qref and refgen supply for PCIe PHYs
>
> The QMP PCIe PHYs on Lemans require dedicated qref and refgen voltage
> supplies for stable operation. Without these supplies, the system may
> occasionally crash.
>
> Add vdda-qref-supply and vdda-refgen*-supply in the board files
> (Lemans-EVK, Lemans-RIDE and Vicharak Axon Pro).
>
> Fixes: a975def376c2 ("arm64: dts: qcom: lemans: Add Vicharak Axon Pro")
> Fixes: 94d7d37f6ac3 ("arm64: dts: qcom: lemans-evk: Enable PCIe support")
> Fixes: 76326da895b8 ("arm64: dts: qcom: lemans: Refactor ride/ride-r3 boa=
rds based on daughter cards")
> Signed-off-by: Ziyue Zhang <ziyue.zhang@oss.qualcomm.com>
> Signed-off-by: Qiang Yu <qiang.yu@oss.qualcomm.com>

[Severity: Low]
Should the third Fixes tag point to bf3ee3db23ed ("arm64: dts: qcom:
sa8775p-ride: enable pcie nodes") instead of 76326da895b8 ("arm64: dts:
qcom: lemans: Refactor ride/ride-r3 boards based on daughter cards")?

The cited commit only renamed sa8775p-ride.dtsi to lemans-ride-common.dtsi
without touching pcie0_phy or pcie1_phy, while the earlier commit enabled
them without these supplies.  Citing the rename prevents stable backport
tooling from matching this fix to older kernels such as 6.6.y and 6.12.y.

  Fixes: bf3ee3db23ed ("arm64: dts: qcom: sa8775p-ride: enable pcie nodes")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209-8300_8775_=
refgen_1208-v3-0-5ec36ece6dc6@oss.qualcomm.com?part=3D5
