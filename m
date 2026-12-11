Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797013565;
	b=2pnvv7FBdF78iSfcz08lbklPdLt32zKGJodZJJgzdSuxczdRycAQPHrYx5yvb3SjprtW
	 z8BwVccN2FjUk+IM6jU80rVlISylEh92dSkFy7y9Arqim+g+b2ZgCVbaP9f4ZmUxFHIxJ
	 h1ImRSTDJQkMxZJh53msgU8ZQ5GyGFfSik/K18DlsujIhbOgcxIji351Ry1f2zsoJOyfC
	 vRRT9pAnoKK1mmFtoGsXT+23dywowxlhWjeI/vpQ6YA4hgeKBrWHKNs2BovMFZtGbpJ2k
	 NEjeZur8EikndEGujFaKyYjnPn5vTu3c7vYai8iwg/8/zsc+2s3iWZdwp39yvwF8smA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797013565;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=nKy7vbnR72xRdrDzFylZxJmDPd6tmKW+QnFP4lG04tk=;
	b=f9Xu6xd4/aWtJ5Jb8VcJBRmztZw7fk85AdAtc6CR2JJVpkmJJzG7S6qiz0t+ftIwukfC
	 WHyxgVsgbNEsFSEdOnNAcj5EMa7bWaDqh8qp7/kJIWM4cxtWnmIUFR2kzQc2uLV4Su5NL
	 lwvkF9aA96wWtL7ZoxZaJu+ymBHRtOGCZ0nY1MHedRBW4YyzFdMvgyZ6M8QwbH5W5hFWd
	 SBEAaVmTXN/XxkEp/gzvgm7qdLbtu8JF21DodfPKm5xqeJLup2AB+ZWWaSN6HXBT+tuwm
	 Eeqt/jLaiqAADkn6nmmHRKJaADSnEdJomBW7euZbtU1ZD3FQ7FlYp1gKaZpohiLdlaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CdWeoBHx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4A1B606A31D
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 18:26:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CdWeoBHx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4EA231F01562;
	Fri, 11 Dec 2026 18:26:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797013564;
	bh=nKy7vbnR72xRdrDzFylZxJmDPd6tmKW+QnFP4lG04tk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CdWeoBHxK3JdyexSXZEOdCngMg+1A4B3cBFPgnF6hcODSOI3XiOqlmMY8Qmgjy7sb
	 9+ZhYRDktTcQCv0HyGMzJWiJ2c0iSyxnn2rpwB/9pZUPrxglkBuEhbP7dOt634y/Mw
	 MF58Q4kCajNYjty4GU3Nha01NJNcDZezpwfDXeW0NzVPfIE0AqfBKx8ugRmOOPtQEy
	 74HE5lvfiEAdYfNd71cy+QRYyM/6jKmXmyLQRpvZ4ZdJZMsa1Ith7Dq0bYh2go9Ypb
	 jOl9YfQKhVvpHZkpFjYtEqsKnKimH5spMuNLJVgkjScSJkDfI0C4nJeuHqfmODtdx3
	 jzBD72o5/PdYg==
Message-ID: <sashiko-outbox-264285@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] arm64: dts: broadcom: bcm2712: rpi-5: Add bluetooth
 alias and local-bd-address
Reply-To: sashiko-reviews@lists.linux.dev
To: "Will Martindale" <wmartindale@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261211-rpi5-wifi-bt-address-v1-2-63c92e781bb8@gmail.com>
References: <20261211-rpi5-wifi-bt-address-v1-0-63c92e781bb8@gmail.com>
 <20261211-rpi5-wifi-bt-address-v1-2-63c92e781bb8@gmail.com>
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
Date: Fri, 11 Dec 2026 18:26:03 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] arm64: dts: broadcom: custom unnumbered bluetooth alias violates
  DTS policy
--

commit a1e9a9ef159bb4dea68fe607fa39204e916e743d
Author: Will Martindale <wmartindale@gmail.com>

arm64: dts: broadcom: bcm2712: rpi-5: Add bluetooth alias and local-bd-addr=
ess

This commit adds a bluetooth alias and an all-zero local-bd-address
property to the Raspberry Pi 5 device tree so the bootloader can populate
the board's Bluetooth address.

Link: https://lore.kernel.org/all/20240731062814.215833-8-iivanov@suse.de/ =
[1]

> diff --git a/arch/arm64/boot/dts/broadcom/bcm2712-rpi-5-b-base.dtsi b/arc=
h/arm64/boot/dts/broadcom/bcm2712-rpi-5-b-base.dtsi
> index 14cbdaa89fcd7..462dc0b124659 100644
> --- a/arch/arm64/boot/dts/broadcom/bcm2712-rpi-5-b-base.dtsi
> +++ b/arch/arm64/boot/dts/broadcom/bcm2712-rpi-5-b-base.dtsi
> @@ -11,6 +11,7 @@ / {
>  	model =3D "Raspberry Pi 5";
> =20
>  	aliases {
> +		bluetooth =3D &bluetooth;
>  		serial10 =3D &uart10;
>  		wifi0 =3D &wifi;
>  	};

[Severity: Low]
Does adding an unnumbered bluetooth alias conflict with Devicetree alias
policy?

Documentation/devicetree/bindings/writing-bindings.rst disallows custom
aliases outside subsystem-generic ones used by subsystem-level code, and
nothing under drivers/ or net/ looks up a bluetooth alias via
of_alias_get_id().

The other boards under arch/ that expose a Bluetooth alias for bootloader
fixups use the numbered form bluetooth0, making this the only unnumbered
bluetooth alias in arch/.

Since the Raspberry Pi bootloader requires the unnumbered name, this needs
Devicetree maintainer acknowledgment as a bootloader ABI exception and
confirmation that dtbs_check passes cleanly.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-rpi5-wifi-=
bt-address-v1-0-63c92e781bb8@gmail.com?part=3D2
