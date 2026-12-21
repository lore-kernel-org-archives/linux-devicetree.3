Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797883989;
	b=cdvbpc3s/tgWZpmgyruvZuQ4ahjUJDBXwEnZQECihAkMmmI6mg9xuhWx1CvpWBNkK0Xc
	 DOo6h5miiXpWin1hvlsIuE/1ZY9NJOFOTiMc39bY0yuNhJPcRflPTvqxdNDoHkjUn14T6
	 u/Dv520OD82TSSdSLpf5Ly7UgvY0E3LPAW5XdDfSJuaaY6ltsqc6dTc5AU5dVnljuxrBv
	 DioZe5Wvx+9xkk8vl9E3afmml44CcqmqFxkmCLiuVUcySAf07suJSCc74dAtMFGH6sHgT
	 pupQ+Lz+xBu6GYps/39BTVr9rqWlQog/iTjUfjJY5m+ZWECkjGX/6P1bZt7JTcerDRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797883989;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=yK8KJcLpSHvMdk0e6BTQraXMDyeI9cfa/gXRkJzvfCU=;
	b=P+1VqGOJqOF0CcFkg22CwbUdAckSSRm+WAqFFVFBoJBzoVENOJb9t4R++jchpPl0ZeAw
	 +14j0zbHKb556L3ETh+iT7N3kmHlcxrNIru5lUfrdZyHfXI/yZkc0Flqa6orX87D60xc5
	 lJhglK22uwcen+bjihhR3WFlXRLz1yE+eWmdSwMM5vc23QcCsbx5hxkbc1MkovSVVRx53
	 eYIbVTWxj+mylaF07JfK7hAgW0kOxHNguq72KugGmCHdNqTstZ5XsH2RI4n7qXJ8zwDFD
	 mZzN3YWElcFIPGILwh+S+RJx7guAMKw7WFqEW6y/8S9/IbOqN9UsMCu4FUX/SwyPRJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xwh15c2P;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83485606A330
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 20:13:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xwh15c2P
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E8AFD1F000D9;
	Mon, 21 Dec 2026 20:13:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797883989;
	bh=yK8KJcLpSHvMdk0e6BTQraXMDyeI9cfa/gXRkJzvfCU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Xwh15c2Pltp6t8aRM9wwRRk/OzFqnw+yE80ux+zztjLeaAU/oSGKVfiLaoPc2nLbb
	 yJFlaBADlgqR3DuQCPcFNief0D2pZkJ7dSYwfPvL/srGD1IHx2NP3/RD0QlLcqc/ER
	 T80WHUPwrYqZdabgktwj/7bT/bYX0MlT++LaZXvk9y2kixcv1QS6Of433coZSNH0VN
	 Yf/G2QQnmoC6V1jAxTw9PpCbRhwFbHQhPO9HKuaRROeYrCakI4UyqUPu1Yp0ItTwNC
	 SXNruoLCVRBDWgM+zzzi62HcaIMIaLhJvh04d9MDAy6+4ETPJckJDv2a+LCbjOZqCN
	 rDq7iZbrH1+4A==
Message-ID: <sashiko-outbox-283206@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 3/4] arm64: dts: mstar: add the M7642 SoC
Reply-To: sashiko-reviews@lists.linux.dev
To: "Emfox Zhou" <emfox@debian.org>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261221175942.4-4-emfox@debian.org>
References: <20261221175942.4-1-emfox@debian.org>
 <20261221175942.4-4-emfox@debian.org>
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
Date: Mon, 21 Dec 2026 20:13:08 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] arm64: dts: mstar: MSC313E_WATCHDOG Kconfig excludes
  ARCH_MSTAR
--

commit 9a7a6da7b9b8d5a47de3d60e11170b377fda3402
Author: Emfox Zhou <emfox@debian.org>

arm64: dts: mstar: add the M7642 SoC

This commit adds initial arm64 platform support and a base device tree
include for the MStar M7642 (MediaTek MT9652) TV SoC, including CPUs,
GIC-400, architected timer, 12 MHz crystal, watchdog, and UART0.

> diff --git a/arch/arm64/boot/dts/mstar/m7642.dtsi b/arch/arm64/boot/dts/m=
star/m7642.dtsi
> new file mode 100644
> index 0000000000000..7e9c623d32730
> --- /dev/null
> +++ b/arch/arm64/boot/dts/mstar/m7642.dtsi

[ ... ]

> +	watchdog: watchdog@1f006000 {
> +		compatible =3D "mstar,msc313e-wdt";
> +		reg =3D <0x0 0x1f006000 0x0 0x40>;
> +		clocks =3D <&xtal>;
> +	};

[Severity: Medium]
Can CONFIG_MSC313E_WATCHDOG be enabled on arm64 builds for ARCH_MSTAR witho=
ut
COMPILE_TEST?

In drivers/watchdog/Kconfig, MSC313E_WATCHDOG currently depends on
ARCH_MSTARV7 || COMPILE_TEST, and ARCH_MSTARV7 is only defined for 32-bit A=
RM.
On a standard arm64 kernel with ARCH_MSTAR enabled and COMPILE_TEST disable=
d,
the watchdog driver cannot be selected, leaving this device node unbound.

Should drivers/watchdog/Kconfig be updated to depend on
ARCH_MSTAR || ARCH_MSTARV7 || COMPILE_TEST?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221175942.4-1-=
emfox@debian.org?part=3D3
