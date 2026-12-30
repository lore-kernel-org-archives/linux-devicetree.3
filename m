Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798660785;
	b=fYJRKUAivRfBXwxPLqj+//316ZvUfGEEE3y+jGkN5GR/HOqwdJ7QYeFUuwKX6yVctCvx
	 Zbaa6xvTAohCEKtfgpH/hfjg6oPhNp5IbvXpgk9+n4gCx2/VmEFN4whAa/yVq5L+6B7y4
	 z0PXytQIhB51pNZ+K5mLDm4jVrjzFOODiJK/2/NCx593T2C6vkFGl43AkEQKtEA+rEU0r
	 wj4WbwnQZbgKf3iRO1ir04Z64PHqfy6arb9el4NBJqXMfNaYWIJO+QTSDd2w+O2lRioN9
	 hE4D93h8A1/dZvUmeD9hHrq8QaAX1N6emGkVqRSSKgGaiN9SjUF/yvx2vml6mmliS/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798660785;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=NQLHvKrii0rkVptjiTkUusDV1LYu//WBvIqU+9CGJlQ=;
	b=4w4gjhfvK/gLEFddu2SfbgBqRHj0Nzi+yNBydmmsQ+TC2Syw596zy8VWxZ85yNTX7tXS
	 9Sdt0iXdDOq9WwytNlyrkGm0/3SxSTvFkjYXQol3wEMhpi/W2O1W3SfrU3xUOQ47p57t9
	 h6SWPJmaESuo8CAbzz1V7hzdGqW1F+wgx68B+UDtrQcZOIpPudMq602N74QavHULCy1mU
	 b+Bl7/kgi5fwCqB3YrrDLURFqvuQOJmOrGrAVTtqUII7zeD4YnZ4HI2ozpsu77i307nFd
	 ikhBC8ZYgSUd8lW9JycWvDSuQRDm26wtGuGnbQeVH10HbbhwBZRqlMWalxnhkBA8SEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="VY37/RPV";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8ECBE606A684;
	Wed, 30 Dec 2026 19:59:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VY37/RPV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 306341F000DE;
	Wed, 30 Dec 2026 19:59:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798660785;
	bh=NQLHvKrii0rkVptjiTkUusDV1LYu//WBvIqU+9CGJlQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=VY37/RPVIIiGwnQvtPk5nujmOCmLxXrw5FsIpmuR2oMg7nCw/St/ueg/su96vy/iN
	 GhNcKl+BGhI/NRLfNQp9XE+9i//yQrDP9mMK9XPhMthjVOrjARKGXjpDlTFSbIOmnM
	 0uis5OfjmSMLFNCMqoM02CMO4OihljzjS5I1+uYmIROx1DqXGxbJ8DsOmW5zRG3zh2
	 9xmr30E8/h8JtpqN5A3n8aRoy19wZkoy20pw8ISOcWw33XsdAKIUPqqJJOrAGfQ6M7
	 bi3WHXWDctuEZykH5MmTlX83v+F7Jxe5RB96PDixoIaxQQFUv8zJJ6IPc4CcKm/jwC
	 xjnjTqyV49xlw==
Message-ID: <sashiko-outbox-293262@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 4/4] arm64: dts: qcom: msm8996-oneplus3t: Add the
 S6E3FA3 panel variant
Reply-To: sashiko-reviews@lists.linux.dev
To: "Vladlen Grachev" <webholt@gmail.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261230-op3t-panel-v1-4-86800fa5ea80@gmail.com>
References: <20261230-op3t-panel-v1-0-86800fa5ea80@gmail.com>
 <20261230-op3t-panel-v1-4-86800fa5ea80@gmail.com>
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
Date: Wed, 30 Dec 2026 19:59:44 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] arm64: dts: qcom: removing msm8996-oneplus3t.dtb breaks
  compatibility
--

commit b628abfbb2506e8bb650e2a4d9f095e884317881
Author: Vladlen Grachev <webholt@gmail.com>

arm64: dts: qcom: msm8996-oneplus3t: Add the S6E3FA3 panel variant

This commit splits msm8996-oneplus3t.dts into a shared
msm8996-oneplus3t.dtsi and separate S6E3FA3 and S6E3FA5 panel dts files,
updating the qcom Makefile to build the two new dtbs.

> diff --git a/arch/arm64/boot/dts/qcom/Makefile b/arch/arm64/boot/dts/qcom=
/Makefile
> index 61659615615ea..b725041ac1d3d 100644
> --- a/arch/arm64/boot/dts/qcom/Makefile
> +++ b/arch/arm64/boot/dts/qcom/Makefile
> @@ -189,7 +189,8 @@ dtb-$(CONFIG_ARCH_QCOM)	+=3D msm8994-sony-xperia-kita=
kami-sumire.dtb
>  dtb-$(CONFIG_ARCH_QCOM)	+=3D msm8994-sony-xperia-kitakami-suzuran.dtb
>  dtb-$(CONFIG_ARCH_QCOM)	+=3D msm8996-mtp.dtb
>  dtb-$(CONFIG_ARCH_QCOM)	+=3D msm8996-oneplus3.dtb
> -dtb-$(CONFIG_ARCH_QCOM)	+=3D msm8996-oneplus3t.dtb
> +dtb-$(CONFIG_ARCH_QCOM)	+=3D msm8996-oneplus3t-s6e3fa3.dtb
> +dtb-$(CONFIG_ARCH_QCOM)	+=3D msm8996-oneplus3t-s6e3fa5.dtb
>  dtb-$(CONFIG_ARCH_QCOM)	+=3D msm8996-sony-xperia-tone-dora.dtb
>  dtb-$(CONFIG_ARCH_QCOM)	+=3D msm8996-sony-xperia-tone-kagura.dtb
>  dtb-$(CONFIG_ARCH_QCOM)	+=3D msm8996-sony-xperia-tone-keyaki.dtb

[Severity: Medium]
Does removing msm8996-oneplus3t.dtb break backwards compatibility for
existing bootloaders and distro kernel packages?

qcom/msm8996-oneplus3t.dtb has been shipped since commit 5a134c940cd3
("arm64: dts: qcom: msm8996: add support for oneplus3(t)"), so dropping it
from make dtbs and make dtbs_install breaks upgrades for setups expecting
that filename.

Keeping msm8996-oneplus3t.dts for the S6E3FA5 panel and adding only
msm8996-oneplus3t-s6e3fa3.dts would preserve the existing dtb name.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230-op3t-panel=
-v1-0-86800fa5ea80@gmail.com?part=3D4
