Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797171308;
	b=guIOYOUFWn0wuxcFbfKwC6ltlM7oMxC19wvpXC8qFwdGo1ZcUCT2RJk6/Z1N1xArt8tl
	 bFHxBfcoMuxOZvOPkXXj1eY6IbD8cexVFogCxRxeoUOQQxt+lSOSyoJLmiJ9/ABpf9/jl
	 qP6z6flTp+E/3Drt2A8Ra6TgAmkExPU5Y/xIjw3kq37sli3yc7lBbwYA8TKN92e2aE+m4
	 tFCmNm+p6QidSMsnC534FYf5dFsV6dlIbS9cxSWyH3lJZwiEuoRngsarvS341COAzgWFH
	 2FZ4NHDjPeIFrRGoAK3uyKu4geNGxbci3lHimTMTB2mqAJWvb99RzBENndX4Hshi+kQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797171308;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=okjYgFMwNza5t4+0RBHSCsveOYynOwy13mmxm0ymgPg=;
	b=1PvBNJ6SrWWA8/qBe+Jx9LTOSdlom0D9RTuY/0OlYv7VDC2Qhuezpl56crcHoUVKh+jU
	 ZRCnXZG7zPqhClFoiLEcg7ZVhqpinwVSUgY6nBau3zNL3fB4hew0Rx2QpvaYwsF12TcQf
	 HIcre90P3IJIioW6CwKWwMZFVyaIB6MZJOihQDuDLIMDuTY1icGLDB94oEtn0i/ueQtRx
	 I/gX8TiUrzQeSXRa1UXNWewB4+IQz61kJANwaynMvpMGWy6cl3pF42rHrJurhFVQEU0ZI
	 YGe0sf7s6VeC+NkDYk46Wa7ZFg5YfWfmYacdhWA63x7Dh6M0s/t1Eh8ikT1sAi2Kv7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="GpN/L4oZ";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1912606A31D
	for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 14:15:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GpN/L4oZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 12DBC1F00936;
	Sun, 13 Dec 2026 14:15:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797171308;
	bh=okjYgFMwNza5t4+0RBHSCsveOYynOwy13mmxm0ymgPg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GpN/L4oZFAGN+gSAOXGLvYvFiTT0G64wrhEYMxOyWZkFI7nc0BJh81cQVClVKymW5
	 x1TpdULNo2lkZlBxTmufBKwT3ILbIBOsEHDkuUQcvo9rwTct+6FIQq4JOUxgQR7JVZ
	 pB4+dD0RWZKCmAoqJo90SXgJKiXSAgzHtkAYWIitQbQj82WZxtswOLisisJ4qrx0SH
	 KRBdnC8pfzTiBPES+Dng3FIh8FtW/1dp4GxZNbxRrun1vmwW/wuK/WT8OQdAa4ip6k
	 /Ak1oOslU5C1C6TwTuNJgYGODqAZVqkOcJmjxlUx7BG6Dz3LNGLGUcBValL+M5rJs/
	 pOMvuQXQDn9Bw==
Message-ID: <sashiko-outbox-266853@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] arm64: dts: qcom: sm8550: fix the swr2 port
 configuration
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yong Zhang" <zy349931@163.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261213140700.11366-1-zy349931@163.com>
References: <20261213140700.11366-1-zy349931@163.com>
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
Date: Sun, 13 Dec 2026 14:15:07 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] arm64: dts: qcom: sm8550: swr2 dout-ports shift breaks board
  capture DAIs
- [Low] arm64: dts: qcom: sm8550: missing Fixes trailer for swr2 port
  configuration
--

commit 488db12597a9e048cfbfcdb25258bbf8008490ce
Author: Yong Zhang <zy349931@163.com>

> arm64: dts: qcom: sm8550: fix the swr2 port configuration
>
> The TX SoundWire controller at 6d30000 reports one output port, but the
> DT says zero.  The driver then logs a dout-ports mismatch and configures
> the ports from a table that is off by one.  Set the output port count to
> one and prepend the matching entry to each port property, following the
> sm8650 fix (commit c0bec4b58b8e
> ("arm64: dts: qcom: sm8650: fix soundwire ports properties")).
>
> Tested on the Xiaomi Pad 6S Pro (sm8550): the mismatch message is gone
> and playback and capture still work.
>
> This change was developed with AI assistance: the analysis, initial patch
> text and the device testing were done with an AI coding assistant, and the
> submitter reviewed the result and takes responsibility for it.
>
> Signed-off-by: Yong Zhang <zy349931@163.com>

[Severity: Low]
This fixes the swr2 port configuration introduced when the node was added.
Should this include:

  Fixes: 61b006389bb7 ("arm64: dts: qcom: sm8550: add Soundwire controllers=
")

> diff --git a/arch/arm64/boot/dts/qcom/sm8550.dtsi b/arch/arm64/boot/dts/q=
com/sm8550.dtsi
> index 03f6d40edea71..8d3a10de2e57c 100644
> --- a/arch/arm64/boot/dts/qcom/sm8550.dtsi
> +++ b/arch/arm64/boot/dts/qcom/sm8550.dtsi
> @@ -3450,16 +3450,17 @@ swr2: soundwire@6d30000 {
>  			pinctrl-names =3D "default";
> =20
>  			qcom,din-ports =3D <4>;
> -			qcom,dout-ports =3D <0>;
> -			qcom,ports-sinterval-low =3D	/bits/ 8 <0x01 0x01 0x03 0x03>;
> -			qcom,ports-offset1 =3D		/bits/ 8 <0x00 0x00 0x01 0x01>;
> -			qcom,ports-offset2 =3D		/bits/ 8 <0x00 0x00 0x00 0x00>;
> -			qcom,ports-hstart =3D		/bits/ 8 <0xff 0xff 0xff 0xff>;
> -			qcom,ports-hstop =3D		/bits/ 8 <0xff 0xff 0xff 0xff>;
> -			qcom,ports-word-length =3D	/bits/ 8 <0xff 0xff 0xff 0xff>;
> -			qcom,ports-block-pack-mode =3D	/bits/ 8 <0xff 0xff 0xff 0xff>;
> -			qcom,ports-block-group-count =3D	/bits/ 8 <0xff 0xff 0xff 0xff>;
> -			qcom,ports-lane-control =3D	/bits/ 8 <0x01 0x02 0x00 0x00>;
> +			qcom,dout-ports =3D <1>;

[Severity: High]
Does changing qcom,dout-ports from 0 to 1 break WCD938x audio capture on
existing SM8550 and QCS8550 boards?

qcom_swrm_register_dais() assigns DAIs 0..num_dout_ports-1 to playback
only and the remaining DAIs to capture.  With qcom,dout-ports =3D <1>,
<&swr2 0> becomes playback-only (capture.channels_min =3D=3D 0) and the four
capture DAIs shift to <&swr2 1>..<&swr2 4>.

Four in-tree board devicetrees still bind <&swr2 0> in
wcd-capture-dai-link: sm8550-hdk.dts, sm8550-mtp.dts, sm8550-qrd.dts, and
qcs8550-ayntec-common.dtsi.

During capture on those boards, snd_soc_dai_stream_valid() rejects
<&swr2 0>, skipping qcom_swrm_startup() and qcom_swrm_hw_params() so no
SoundWire master ports are allocated.  Meanwhile, qcom_snd_sdw_startup()
still sets ctrl->sruntime[0], which qcom_swrm_shutdown() never clears.

Those board files need to be updated from <&swr2 0> to <&swr2 1> alongside
this change, as in 74de2ecf1c41 ("arm64: dts: qcom: x1e80100-crd: fix DAI
used for headset recording").

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213140700.1136=
6-1-zy349931@163.com?part=3D1
