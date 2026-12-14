Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797243117;
	b=FIIBHJzurKLvEqPu7MA6k7P6fH/vLm043uwFGyLqsRwQAPQV+LXiH8aQY/qX4u7YmweR
	 /vyJft9Jvnm1aih3fQyHMBIC1zHYcyoU3jjnhyH80ukvXbogG//01AEao9fPB0XMJY9wp
	 CEQ6/4i0+D/XQ5ddIWMIiO/Jyppo6ZOHuRxe6Lvb2RLKBCaGWZHhAy+4CbzL4bX4II6o3
	 +kQZtSvZjKOHNo8ThNbhKKcYf/MkAU/x8LYttcyE0iSY1CmychFI5Tsi9OXEhK2NXXuuq
	 YJrpzU5SU28vNXGYdWUUSFEIz0XWx1R0l8hDVXGsOUiG/5B2D38+1F3WwUCRvtZbuzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797243117;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=qHVXEzUZtrAqXzj1U8oDxZOOeeaxcr/anowVkv/ouf8=;
	b=Cq0jxmahT7kvq7hYBNopbdwcBlKbpHe+ZJeNKwI8UfXiMpDUQMYy2fJMe41GYbz65TIY
	 KapV1x6S8wQk0R482Lq57Sq5dFMEBF8wuKmiUlfIifem2HlG4XKPf/DPAI7kVAXiMsLzm
	 +s04KarLhrGEbq3y1suqewQh6rcAJcZVQG3X7Gf7cOKmB50oeSET6/gd+tj0HK+2hUCEF
	 GCQJQZLugGrIyqtTpHZTW+0eORtbd1NpzNOWv6fAeb0rADXozE2j7Lunt1xDSxI7KfGjg
	 znuaBcsEaSkHhix++oi5qn9l/cg2BBD0nkW75N9OORwDFPCaCf+HuXPg9cE8ZXLeOUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cl06WM8O;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A82B606A33C
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 10:11:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cl06WM8O
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 51F481F01564;
	Mon, 14 Dec 2026 10:11:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797243117;
	bh=qHVXEzUZtrAqXzj1U8oDxZOOeeaxcr/anowVkv/ouf8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cl06WM8OUA+AccGT35gUuqaO3LeYzUVpdDuvc53R8/JBb0F5Ev0g+3IxTyBr1XOeS
	 zOWQ/l07gzF7p5bOPyjWv5ujBDmjfgxd+ewfbIrnuZFZCZRZrXxapNERgpxrUAN0dh
	 9OSdg83R4BbFvUeKgx/RqRTyh/10wzWLJrB51waHXHjGTC2PtttWqSrJJBlirqBtiF
	 jRNtXVbKtBR4FrvU4w5QGxqru+ugMjw0DbsI7fvxZWfYiblx5JQDJ78OhMhShCuUKL
	 pkdJJVSbYKUnskksDTBUATSUqs8VlO1MeARQRQdBEjo2d5Lfj62VN+cY4L25omF7Bg
	 aXK0VUS7QZleg==
Message-ID: <sashiko-outbox-268272@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RESEND v3 2/6] arm64: dts: qcom: sm8250-hdk: Add
 LT9611UXC HDMI bridge
Reply-To: sashiko-reviews@lists.linux.dev
To: "ShiTou Hong" <redstone.dcity@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261214100225.2115624-3-dc_redstone@outlook.com>
References: <20261214100225.2115624-1-dc_redstone@outlook.com>
 <20261214100225.2115624-3-dc_redstone@outlook.com>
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
Date: Mon, 14 Dec 2026 10:11:56 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] arm64: dts: qcom: Author and Signed-off-by email address
  mismatch
- [Low] arm64: dts: qcom: deprecated non-generic fixed regulator node
  name
--

commit f111e682a247cda7e878b78e5362e2127016bd4b
Author: ShiTou Hong <redstone.dcity@gmail.com>

> arm64: dts: qcom: sm8250-hdk: Add LT9611UXC HDMI bridge
>
> The sm8250-hdk has a video bridge chip LT9611UXC
> converting MIPI DSI to HDMI, which hasn't been added
> in the dts, so we have no HDMI signal.
>
> Add the 1V2 supply node for the chip and the HDMI connector node.
> Enable the i2c port of the chip, the display controller and DSI port.
> Add the pinctrl of LT9611UXC's RST and IRQ pins.
>
> Co-developed-by: KancyJoe <kancy2333@outlook.com>
> Signed-off-by: KancyJoe <kancy2333@outlook.com>
> Signed-off-by: ShiTou Hong <dc_redstone@outlook.com>

[Severity: High]
The Author email address (redstone.dcity@gmail.com) does not match the
Signed-off-by address (dc_redstone@outlook.com).  Should both use the
same address to satisfy checkpatch and patch submission requirements?

> diff --git a/arch/arm64/boot/dts/qcom/sm8250-hdk.dts b/arch/arm64/boot/dt=
s/qcom/sm8250-hdk.dts
> index ad60be5d51e35..9dd380fbebb6e 100644
> --- a/arch/arm64/boot/dts/qcom/sm8250-hdk.dts
> +++ b/arch/arm64/boot/dts/qcom/sm8250-hdk.dts
> @@ -24,6 +24,29 @@ chosen {

[ ... ]

> +	lt9611_1v2: lt9611-vdd12-regulator {
> +		compatible =3D "regulator-fixed";
> +		regulator-name =3D "LT9611_1V2";
> +
> +		regulator-always-on;
> +		regulator-boot-on;
> +
> +		vin-supply =3D <&vph_pwr>;
> +		regulator-min-microvolt =3D <1200000>;
> +		regulator-max-microvolt =3D <1200000>;
> +	};

[Severity: Low]
Should this fixed regulator node use a generic regulator- prefix (for
example regulator-lt9611-1v2)?  The fixed-regulator.yaml binding prefers
names matching ^regulator(-[0-9]+v[0-9]+|-[0-9a-z-]+)?$ and deprecates
other node names.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214100225.2115=
624-1-dc_redstone@outlook.com?part=3D2
