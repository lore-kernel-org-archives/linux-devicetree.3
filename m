Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797600105;
	b=caKBxV27NvbSIv4BBDObRTmtSBCEaiyaW/fvBL5OmtxX+RJiFFh6MmKIMZM2ch7Hi57Z
	 X3XohDCVRmRc0IZ0nt26ShvVLmZMXhL3szPv3+BjhvBqukaB2aggYNIYXUbjqqXvhj2vw
	 2OVLrS/f0+EMkSHdrBu7rLCGRtwV1yNepmzw8CLrtB/5ru1E1YGiv7c65r4M3nwg7Ds+t
	 160gK1JoR4zxlBgAjTZu74FSHxeKXJtPJQGCAJkS6mti/TKfNKmqnVyUViYR1MjmuTN9V
	 eZAI36jwxh2X5SiaKg3hyO05Kv2zjelIIC6iGzF/H6Wb2E9iy+W+tZ+92Y2V3yGQAkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797600105;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=9htM1K72JMa690gDaooMN3hjaAQ6Rva/2tHEAsdSer8=;
	b=ioyGfoiU+mNzfFOVSb1k11QQIrzog8hCIr1QsAINUE3xZAVUznq60Pr29f7/DJQnqTVg
	 z0qP6MjhVBUs00D+u/+AjYCfeHkf4fVGTqvqp3vmBiOJiH+8FSg09LUxw3cdCA/jgmMkU
	 pbYriilKbB9SYSOp8soDSbOCDHPSUwnYxMatZz5lngIjB4MsTB2ZaeFjkaVC4B2yGPDC/
	 rDGpBbMd1deHHa98z6HYAVPBp/zJ3045X2FNIJ0TPlJEfmjETv0ViHGP9cuVtn3B+3N3Q
	 47/6wNzh3qkKxfM3d+Dj4i/ni3it/X+sl++Lq+iMCtLswZIo6nyHGVmKcMp7zwMd5yg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Tn0+x2Kx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AD5F606A333
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 13:21:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Tn0+x2Kx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1E6931F000DD;
	Fri, 18 Dec 2026 13:21:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797600105;
	bh=9htM1K72JMa690gDaooMN3hjaAQ6Rva/2tHEAsdSer8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Tn0+x2Kx/sAhAHnPLEoG1nJQkI1b73CINFxrG59YD4+fE38RVqXI82PVNRw8F6WEZ
	 7HlONaGn81YzeyVJ+lJ/4jxDQDPz8bRm/q7Zl+Tl06A7yDPU/iLNgg3/bXduX4kiKN
	 exVzO4S2AvryBpUgVuxj6CMnM2knKu5mSEfzNLH5qeg2prl2oQWpxkCMggTKnUBV4u
	 ameZ/CtpLYemVfmAj+GQsAEDnXStdFC41MFiBQ0bhnIooNSa1NxdW7J7TJyMl1eKKX
	 5AJdOkegxGFmszS6Umx/Y7y3B8VVuXX6AQt8tyCvdLT+FQL5Xv1rL+0MJOYYyIrIpL
	 XicDPZb0UExSw==
Message-ID: <sashiko-outbox-277763@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/2] arm64: dts: qcom: eliza: Add LPASS RX and TX
 macro with SoundWire support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mohammad Rafi Shaik" <mohammad.rafi.shaik@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261218-eliza-mtp-audio-v2-1-d2783c6eb803@oss.qualcomm.com>
References: <20261218-eliza-mtp-audio-v2-0-d2783c6eb803@oss.qualcomm.com>
 <20261218-eliza-mtp-audio-v2-1-d2783c6eb803@oss.qualcomm.com>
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
Date: Fri, 18 Dec 2026 13:21:44 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] arm64: dts: qcom: deprecated qcom,din/dout-ports on eliza swr1
  and swr2
- [Low] arm64: dts: qcom: commit message omits swr0 change and misstates
  LPI node
--

commit f4c7c48c4a952ac9e8681baf3a1a1dae8db2381e
Author: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>

> arm64: dts: qcom: eliza: Add LPASS RX and TX macro with SoundWire support
>
> Add SoC-level LPASS RX and TX macro with SoundWire controller and LPASS
> LPI pin controller nodes. The hardware is similar to the SM8750 platform.
>
> The SoundWire controller is kept disabled so board DTS files can
> selectively enable and configure it.
>
> Signed-off-by: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>

[Severity: Low]
Does the commit message accurately describe the diff?

The diff adds pinctrl-0 and pinctrl-names to the existing swr0 node, which
is not mentioned in the subject or body and duplicates the same properties
already set in arch/arm64/boot/dts/qcom/eliza-evk.dtsi.

The message also says it adds LPASS LPI pin controller nodes, but
lpass_tlmm was already added in b9f1f97846bc ("arm64: dts: qcom: eliza: Add
LPASS macro and SoundWire support"); this commit only adds the
tx_swr_active and rx_swr_active pin state subnodes.

> diff --git a/arch/arm64/boot/dts/qcom/eliza.dtsi b/arch/arm64/boot/dts/qc=
om/eliza.dtsi
> index 9d0eacadee3fe..2b3b4dc6135cf 100644
> --- a/arch/arm64/boot/dts/qcom/eliza.dtsi
> +++ b/arch/arm64/boot/dts/qcom/eliza.dtsi

[ ... ]

> +		swr1: soundwire@6ad0000 {

[ ... ]

> +			qcom,din-ports =3D <1>;
> +			qcom,dout-ports =3D <11>;

[ ... ]

> +		swr2: soundwire@7630000 {

[ ... ]

> +			qcom,din-ports =3D <4>;
> +			qcom,dout-ports =3D <0>;

[Severity: Low]
Should qcom,din-ports and qcom,dout-ports be omitted from swr1 and swr2?

Both properties are deprecated in
Documentation/devicetree/bindings/soundwire/qcom,soundwire.yaml.
qcom_swrm_get_port_config() reads the port counts from SWRM_COMP_PARAMS
and overrides them (logging dev_err() on mismatch) if they are present.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-eliza-mtp-=
audio-v2-0-d2783c6eb803@oss.qualcomm.com?part=3D1
