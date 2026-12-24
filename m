Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798083138;
	b=YgeBFbmgpvOPJswQQTZIQWTr3w5EMsJNK6+zZXkYWELYp4ME1KJXLEBGM9nNkN5c9OIC
	 1wdZVzurP7PPdM2ezUxwGAk5B+m6yi16zVPanN6fiVZoNhJMKKxcjnu2CiINscvEshl3t
	 j9bQePpaWxTOphX4NsguAKd8DOsJIqwW947ex2haPkVUZDZo31TxnHsGo5672MPmvKS44
	 Bt3jDnIr0xKZPTXccJQAzSbl73M7K9fHYC67oXEjQj95Z95jSvmN+dxbw0iYsGSr54j7l
	 Hc2m21YPgFWmIOUz+DkuQ0kBYxdPy0Z7Or58gFarkLN38YVC9VK3YhNDHhL3JM8wI0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798083138;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=2t+/rl1oyvESbguL6Cc1dXRwt98TVmfB5HGLmg+HI/A=;
	b=ev12o+g6nuOsRD3dGOlM+uYiHKeKsQhCg1DL3qBC+/MeGL/eI7AvXNhOq2OJJB0pRGxq
	 629C0FdwhM/V+X/9T0gdMHZr1tot6rv96T04am/5yj1RTO0LWyD8YFRSNqQ37XGo3Ou/m
	 a7EQiHqZ19WZdI8e+0AJunTjJ0RpFHAs7ot+4o7P/8/bf9B44prbmZOrjPe7MO7NbsH1g
	 Zlell+auhLdH2EHPe/+AwpM7Xj88FylI6ZIypE5NPhyMSi8OGgD5naWiQJiwP/5ePE0IX
	 dC7k9BAgAuaqfabM6I7gK+IDevDdI1KpfTPE6K5fT/i2hshbUPVD/7+cBocTaay+Mpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P+VeOxKI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C44A606A31A;
	Thu, 24 Dec 2026 03:32:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P+VeOxKI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C61A81F000D9;
	Thu, 24 Dec 2026 03:32:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798083138;
	bh=2t+/rl1oyvESbguL6Cc1dXRwt98TVmfB5HGLmg+HI/A=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=P+VeOxKIo2aBYHUmRyjCMWLOTNtpO9RV0BRJB/KSb37RUPvj3N1XDZtlQM9NHihM7
	 c3/HytvVKbCSoqCtoteshjV5vAxgAMZLnUyZ3kgBtlo5IQ9ac6AOgQAZtQrx+kIC46
	 DUbOhgVpA1Yt+VU6MW29lKO4yIZtY3PU9xhaTURGxzXrFJ7Vm18c5PKP7m5DYUposO
	 +xIRNl45SrYtzri3UCQ94469kxq9lq17n7cJd21tDXE4edfMPVxdob85yTEWlb8YWR
	 Z0OZuYk53BUSu29bE+0A81WKoljcaibW/UK+qt9QUuFuPKcgaZ0wjeVHHrN4asZg5T
	 lVfW1fThjmclA==
Message-ID: <sashiko-outbox-286809@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] arm64: dts: qcom: sdm845-oneplus-fajita: Route the
 microphones to MCLK
Reply-To: sashiko-reviews@lists.linux.dev
To: "Erik Peterson" <emcp@enser.io>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261224-b4-fajita-codec-mclk-v2-1-ea85fb076a64@enser.io>
References: <20261224-b4-fajita-codec-mclk-v2-1-ea85fb076a64@enser.io>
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
Date: Thu, 24 Dec 2026 03:32:17 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] arm64: dts: qcom: redundant AMIC1..5 MCLK routes contradict
  wcd934x driver
--

commit edc440d0091a7ca1e3cefaf001038c3ccb87f65b
Author: Erik Peterson <emcp@enser.io>

arm64: dts: qcom: sdm845-oneplus-fajita: Route the microphones to MCLK

This commit adds DAPM audio-routing entries connecting AMIC1 through AMIC5
to MCLK in the OnePlus 6T devicetree so capture-only streams power the
codec clock.

> diff --git a/arch/arm64/boot/dts/qcom/sdm845-oneplus-fajita.dts b/arch/ar=
m64/boot/dts/qcom/sdm845-oneplus-fajita.dts
> index e9d1a1c6ac596..7c5a1575e2788 100644
> --- a/arch/arm64/boot/dts/qcom/sdm845-oneplus-fajita.dts
> +++ b/arch/arm64/boot/dts/qcom/sdm845-oneplus-fajita.dts
> @@ -50,10 +50,15 @@ &bq27441_fg {
>  &sound {
>  	model =3D "OnePlus 6T";
>  	audio-routing =3D "RX_BIAS", "MCLK",
> +			"AMIC1", "MCLK",
>  			"AMIC1", "MIC BIAS3",
> +			"AMIC2", "MCLK",
>  			"AMIC2", "MIC BIAS2",
> +			"AMIC3", "MCLK",
>  			"AMIC3", "MIC BIAS4",
> +			"AMIC4", "MCLK",
>  			"AMIC4", "MIC BIAS1",
> +			"AMIC5", "MCLK",
>  			"AMIC5", "MIC BIAS3";
>  };

[Severity: Medium]
Are these board-level AMIC1..5 to MCLK routes still needed on the current
tree?

Commit 9c57b993ba3e ("ASoC: codecs: wcd934x: capture needs the codec
sysclk") already wired ADC1..4 and DMIC0..5 directly to MCLK in
wcd934x_audio_map[], and every AMIC1..5 input feeds into ADC1..4.

In addition, commit 34430741db6b ("ASoC: codecs: wcd934x: keep MCLK
enabled so init writes reach the codec") enables MCLK unconditionally in
wcd934x_comp_probe().

Because MCLK is a codec-internal clock rather than an external signal
wired to the analog microphone pins, these routes duplicate codec-internal
DAPM routing and contradict the current wcd934x driver.

The Fixes: tag also points to the board DTS commit b7b734286856 ("arm64:
dts: qcom: sdm845-oneplus-*: add audio devices") for a defect that was
already fixed in the codec driver.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224-b4-fajita-=
codec-mclk-v2-1-ea85fb076a64@enser.io?part=3D1
