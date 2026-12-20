Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797764735;
	b=Qq07GKOAmGHeapEM5Zxz7QEuTI8A5KeRSJevgpfWtIB7Oz4hIBtllCpmjdxKLLhPmFI1
	 Ze9AU4vqJkKcjj/Yv7DD5u9Bld9C9FDy3jYRwBL3vpnRhJyTqoE/GtnYcne+eAOxd9b8w
	 hpQTdz2pxLhLyYS/LGXqkhekA3lAeXHpzlYq7jp6scB37uWk2sJirzF8IFb+8cqFKRZfz
	 6iVOn7zl/0KdXhmxAvL6rAfBOe+Nz03HDcEqBz6dHDuyIgUV+5Ij9XHTQv2gyLCgqh7sc
	 9jIrn4cvrwUPD3jV7B/kPT+Xrrbi5Ih9k6T/Cf61aTSjZM8lJuGEqNHIYaCeUvfjocw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797764735;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=tDlozkE9c+St7xyDAalqilbgd4p88M6qQ+3Tov2KG7E=;
	b=qT50cqZ999LXhtu4588vZxpE19nzPJECQOva+JseWs1WWMnx9GghI9HVTa+US1fj1B7k
	 hHHFRciMqTqWMfzyLqYhHoHKXdOURc0uJchdoSik5OtXm+KVylnj/YI9PEDk3qtLia0x1
	 O3D3TYHv/mMYJ18DVztQdhhbJ8r3UIFRXvFfb47hgT8r5jbXpmbuZY+fjcf7Ytq2s0zZ+
	 M/g/5+wP8m2nfEbQB2COxA+moZX6tJyy+6P6a6C2AeUWPsB1Np5CHC533sK4g7sZUzAlw
	 kHpaDY7lLTiDqU0N2HILCDkkHZbBZM384Bpiy12BYssO0X1OKRbTFPLqqsXqo61JPjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RdLeF9G9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2F61606A31A
	for <devicetree@vger.kernel.org>; Sun, 20 Dec 2026 11:05:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RdLeF9G9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 65ECB1F000D9;
	Sun, 20 Dec 2026 11:05:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797764734;
	bh=tDlozkE9c+St7xyDAalqilbgd4p88M6qQ+3Tov2KG7E=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=RdLeF9G97WZeouZU024/tak+ppO5M7c52n3kzaKBiCkMGRkiDPzsL9Qvh/63vwKx3
	 KAAmIKtftfofMxq0jLxxBBtNg+T5q7TRDqFUMVIG1U9CtBoVQlA+k4MM07MX6y+Aek
	 fgku5NAnVzl4g5BJ7MXvMcys2+5Jbv9azciktX/HNpggvjW+pnL+4sLQ2GzkEM69nD
	 JQC5SOBTPEp2cMOuC2tc2QIdYeDUJxtSHsYa4qNKi0dqDRsu8NDPWPgzg8LTpmhjca
	 I9ZoX/I7OvWCllDlKjBMww3CYIzs9UsfuWiuTRJcKUhDEXt0+X4O2BKWAjLOCaZOLk
	 NXvapzf7RRcqw==
Message-ID: <sashiko-outbox-280280@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] arm64: dts: qcom: sm7225: Add Samsung Galaxy Tab S7
 FE LTE
Reply-To: sashiko-reviews@lists.linux.dev
To: "Vishal Balasubramanian" <vishal.bala.nps@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261220-master-v3-1-e9d21a37afc0@gmail.com>
References: <20261220-master-v3-1-e9d21a37afc0@gmail.com>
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
Date: Sun, 20 Dec 2026 11:05:33 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] arm64: dts: qcom: sm7225: missing display clocks in
  simple-framebuffer
--

commit 772934ecedfa35f0258261ed38f9602c4e7a27b9
Author: Vishal Balasubramanian <vishal.bala.nps@gmail.com>

arm64: dts: qcom: sm7225: Add Samsung Galaxy Tab S7 FE LTE

This commit adds the initial devicetree for the Samsung Galaxy Tab S7 FE
LTE (SM-T735) based on the Qualcomm SM7225 SoC, enabling simple-framebuffer,
buttons, UFS, microSD, USB, Wi-Fi, Bluetooth, and remoteprocs.

> diff --git a/arch/arm64/boot/dts/qcom/sm7225-samsung-gts7xllite.dts b/arc=
h/arm64/boot/dts/qcom/sm7225-samsung-gts7xllite.dts
> new file mode 100644
> index 0000000000000..ce5851a0b3491
> --- /dev/null
> +++ b/arch/arm64/boot/dts/qcom/sm7225-samsung-gts7xllite.dts

[ ... ]

> +	chosen {
> +		framebuffer0: framebuffer {
> +			compatible =3D "simple-framebuffer";
> +			memory-region =3D <&cont_splash_memory>;
> +			width =3D <1600>;
> +			height =3D <2560>;
> +			stride =3D <(1600 * 4)>;
> +			format =3D "a8r8g8b8";
> +		};
> +	};

[Severity: Medium]
Should framebuffer0 list the GCC display clocks (such as
<&gcc GCC_DISP_AXI_CLK> and <&gcc GCC_DISP_GPLL0_CLK>) in a clocks
property?

With dispcc disabled later in this file and mdss disabled in sm6350.dtsi,
no enabled node claims gcc_disp_axi_clk or gcc_disp_gpll0_clk.  Neither
clock has CLK_IS_CRITICAL or CLK_IGNORE_UNUSED in
drivers/clk/qcom/gcc-sm6350.c.

Without a clocks property on framebuffer0, clk_disable_unused() gates
these clocks off during late boot while the display is scanning out
cont_splash_memory, blanking or freezing the framebuffer unless
clk_ignore_unused is passed on the kernel command line.

For comparison, sm6350-sony-xperia-lena-pdx213.dts lists
<&gcc GCC_DISP_AXI_CLK> in its simple-framebuffer node.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220-master-v3-=
1-e9d21a37afc0@gmail.com?part=3D1
