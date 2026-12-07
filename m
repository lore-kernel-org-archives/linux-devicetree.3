Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796637655;
	b=b8LTwJ5ySUUBZth+He9JKTPi7wXG3KKUZwtFCDU02Kn5VwAFZhaW1iyP/RfktrUEtkbs
	 d6z+EZARJQjYEzXs3v6IBSlVA0/R77CGXDsImD+Y/1F6e5GeZsjbXcFUAlyZYHLyt6sx6
	 sndN3CaDk8k05ohAR3+04PGPFwosoeZ60kqg4jlpslmuALD8IvnRaf1hr2ivnczVaXqsn
	 FniWNzhqRnsK7+k5iVnllloEI89bo2YRamzbbRCwnvCa9rBD0d6B5+9qz6uKWmj66FMS4
	 0GlbaqVYqnUIaHnTaycAvIIU2a3tSceA9uzJgSR0ywYZkeHlGq6tnoj6nRimQfYEvMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796637655;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=QCE27JP77H6UVz6w399seKhDJfzH14GHeZaeilQN7t0=;
	b=LaCzC5uAaNkq0NZCW3ywY+UyISHFTNf01E0LYYEKNf6Zw1T5yzFGKJVPnB03Gk9mgTO9
	 oCu81Pi62Ab1FV5A8rQXev0sO6OeHWlre/eskNXwDeVtyT2Qcs0lgjLhI094MUJw9V7+B
	 +yQTGgmfCMxxyRb4K8WIR4rWgWI4+h5y0lBUBXN84NrO2t/RsLGWCunv0JW9iweg7gfr6
	 2RAOGiyvOESI0/3qZlyyagezXjNGcE07p9QfxoqWY68dzPEquSnUu69J5jm6OF8AbVStz
	 +A2xua+Rppg0ZK//m60UGDMApzhubh9Za9AkSnRiS8IxWSrJQENbzMEeRFvTThQkEeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QtlquNdo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA799606A31F
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 10:00:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QtlquNdo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4433D1F00936;
	Mon,  7 Dec 2026 10:00:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796637655;
	bh=QCE27JP77H6UVz6w399seKhDJfzH14GHeZaeilQN7t0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QtlquNdoFFPWRtkAtAWxZzDEwo6GKPcNgJpe/dYzLlLA62a7dDaDkOtSUl0EN3WTQ
	 lUrJ4mF/gvR8qjYLGcDwMc+0r04xblgxCRENzVWpDQxCENmleKIDQoQQARpMbSMH7a
	 rTblRfpAVsPRzxPIa0xhICEOXZWdXx8TuLeA7OmHHQw3bAQnchr9epTmEdgIx1g4Gg
	 R2UCkwnEmza9vnzZ1lQCRpI7L59nDGcrDVNoyVOUtTqnhciH00/0h/0/AkVqiQf8fa
	 24IlmpggfAKLkRndqUEHAmiyYzKJF8Qc8ecSlGoDUQPmCN4eTyISjER7VASG/+skqo
	 hcZVEnS95cIiQ==
Message-ID: <sashiko-outbox-253750@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RESEND v4 1/2] dt-bindings: media: meson6-ir: Add
 Amlogic A9 IR compatible
Reply-To: sashiko-reviews@lists.linux.dev
To: "Xianwei Zhao" <xianwei.zhao@amlogic.com>
Cc: devicetree@vger.kernel.org, linux-amlogic@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org, media-ci@linuxtv.org
In-Reply-To: <20261207-a9-ir-v4-1-59697b0e7109@amlogic.com>
References: <20261207-a9-ir-v4-0-59697b0e7109@amlogic.com>
 <20261207-a9-ir-v4-1-59697b0e7109@amlogic.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 10:00:54 +0000
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] dt-bindings: media: meson6-ir: missing power-domains for
  amlogic,a9-ir
- [Medium] dt-bindings: media: meson6-ir: missing clocks property for
  amlogic,a9-ir
--

commit 66cfd7b2f89e04c365e883818e34e5596e001c69
Author: Xianwei Zhao <xianwei.zhao@amlogic.com>

dt-bindings: media: meson6-ir: Add Amlogic A9 IR compatible

This commit adds the amlogic,a9-ir compatible string with
amlogic,meson-s4-ir as a fallback to the Meson IR DT binding.

> diff --git a/Documentation/devicetree/bindings/media/amlogic,meson6-ir.ya=
ml b/Documentation/devicetree/bindings/media/amlogic,meson6-ir.yaml
> index 0f95fe8dd9ac7..db9387e43eff1 100644
> --- a/Documentation/devicetree/bindings/media/amlogic,meson6-ir.yaml
> +++ b/Documentation/devicetree/bindings/media/amlogic,meson6-ir.yaml
> @@ -23,6 +23,10 @@ properties:
>        - items:
>            - const: amlogic,meson-gx-ir
>            - const: amlogic,meson-gxbb-ir
> +      - items:
> +          - enum:
> +              - amlogic,a9-ir
> +          - const: amlogic,meson-s4-ir

[Severity: Medium]
Should this binding also declare power-domains for amlogic,a9-ir?

This schema sets unevaluatedProperties: false, which rejects power-domains
in A9 DT nodes.  In drivers/pmdomain/amlogic/meson-secure-pwrc.c,
a9_pwrc_domains[] registers SEC_PD(A9_AO_IR, 0) without
GENPD_FLAG_ALWAYS_ON (exposed as PWRC_A9_AO_IR_ID).

Once amlogic,a9-pwrc is instantiated in the A9 devicetree,
genpd_power_off_unused() will power off A9_AO_IR unless the IR node claims
it, leaving meson-ir accessing a powered-off block.  Declaring power-domains
(maxItems: 1, after interrupts) lets A9 nodes attach PWRC_A9_AO_IR_ID now.

[Severity: Medium]
Does amlogic,a9-ir also need a clocks property in this schema?

Because unevaluatedProperties: false rejects clocks, A9 DT nodes cannot
reference CLKID_AO_SYS_IR_CTRL.  Unlike s4_ir_ctrl in s4-peripherals.c
(which sets CLK_IGNORE_UNUSED), drivers/clk/meson/a9-aoclk.c registers
a9_ao_sys_ir_ctrl with flags 0 via A9_AO_PCLK(ir_ctrl, 20, 0).

Once amlogic,a9-aoclkc is instantiated in the A9 devicetree,
clk_disable_unused() will gate off the IR bus clock because meson-ir never
requests it, causing MMIO accesses to an unclocked peripheral.  Declaring
clocks (maxItems: 1, between reg and interrupts) lets A9 nodes describe it.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-a9-ir-v4-0=
-59697b0e7109@amlogic.com?part=3D1
