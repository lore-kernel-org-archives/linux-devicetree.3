Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797859841;
	b=PLxGGT4HVBcYLnGR0hRhFVDiRfiQKmTb+SzIBZskaGEiOChK5482295TzwLcOVNoSoGi
	 6Sx1baT/zYAi7ZKnslz8Xcs+nKmmPVs/t6OuuBHq5G7OGUTRPydqssg6l6DfW6kWIX1Sk
	 ySd2asdakRUgJ508/p5istv9sSJBkbb8Ty6nsgA7+09GC2kdGRs4BWFL4KCyA1tVrlIks
	 2XMXLjY/w4Fkw1X3LvV34Lfu1Y0zpkYbjiVVoeBgQW3ngbd47tbwGqVrHpMFCLcqGootw
	 kGNwrr9SX34L0uh4zZJx4vBQXzKEtkba11nhBF2f6n/CD7Dwch1Qb40+qLZmB9BVhxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797859841;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Jd5WRzWRdkmBKlDGLl0ZPBfvKBrLJmfclQUlK1N/8eQ=;
	b=AWn6R3q9t9Tmqy5qlTlQ54/zlyx4G+c2DL2pObqkMIHJzwmh4GVRWFwwghU97SM9m0ZC
	 Wku528gmkaE/oOYMZ4CbSb8aQiIsxJCywfmI6pn0UHQ+lHsV6CuzKGg8HTF5G4LYUYKMe
	 anxUinFlVkBX8XY/Y6OMrFvhS/dUd7Nw19sx3pjA6VYiTHFQn5Z5esSdR7cDsqwkxyhEH
	 lt8QMxtdbD7g9nRFShkmZ+LgwJvHlkzQ3OuAOOG6d5kNmfw16x0e8+G44C26NWv9xjM9w
	 aNIelBbliF/JUP2fvc8AvSLkzH+xLpoklX4sXuJKFtto0RYusBo5riRj1Gtm6zp4zgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EouRthwv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8B3C606A68A
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 13:30:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EouRthwv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2B17D1F000E4;
	Mon, 21 Dec 2026 13:30:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797859841;
	bh=Jd5WRzWRdkmBKlDGLl0ZPBfvKBrLJmfclQUlK1N/8eQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=EouRthwv0l7AqLlpoC5Vth7ER+o4cn64i9iVl5NVjYH8+Nnrj/LoD1I7uxKrXajUR
	 ZNGLMV8No1Rnex05yn2KimzfTd9dyb9D5M49sgvoOc7jwrSw9PEj0HMg1k/VKW5FwS
	 FTdZrC9JXePt5GsNW829s2n6rdRs+bqqw2EqcRmkft0FARiv0T+RStWpmsUucie0QU
	 pnaut+d/QKGFafnl55aIIyndrxJ1QPR8E1vU0UFl1PFS1x8GLwB5ETr2n/RfCBNv6Z
	 7oEg3QT5MfhVDmOcMIureNDqgTML/q8pmyciyImcNDvkq50lx9OfeGQm0HCsYQG7Pg
	 rl0GzTRM/V1yw==
Message-ID: <sashiko-outbox-281691@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 1/3] dt-bindings: i3c: Add support for Qualcomm I3C
 controller
Reply-To: sashiko-reviews@lists.linux.dev
To: "Viken Dadhaniya" <viken.dadhaniya@oss.qualcomm.com>
Cc: linux-i3c@lists.infradead.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, Frank.Li@kernel.org, "Alexandre
 Belloni" <alexandre.belloni@bootlin.com>
In-Reply-To: <20261221-i3c-qcom-geni-sdr-mode-support-v8-1-592e26a7bb26@oss.qualcomm.com>
References: <20261221-i3c-qcom-geni-sdr-mode-support-v8-0-592e26a7bb26@oss.qualcomm.com>
 <20261221-i3c-qcom-geni-sdr-mode-support-v8-1-592e26a7bb26@oss.qualcomm.com>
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
Date: Mon, 21 Dec 2026 13:30:40 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] dt-bindings: i3c: clocks and interconnects omit dedicated
  IBI_C resources
- [Low] dt-bindings: i3c: schema requires interrupts-extended instead of
  interrupts
--

commit b55a09d919ae511fe46d700b8ec9688d7b4f4e83
Author: Mukesh Kumar Savaliya <mukesh.savaliya@oss.qualcomm.com>

dt-bindings: i3c: Add support for Qualcomm I3C controller

This commit adds the devicetree binding schema for the Qualcomm
GENI-based I3C controller and registers i3c child nodes in the QUP
wrapper binding.

> diff --git a/Documentation/devicetree/bindings/i3c/qcom,geni-i3c.yaml b/D=
ocumentation/devicetree/bindings/i3c/qcom,geni-i3c.yaml
> new file mode 100644
> index 0000000000000..70716ef11d69b
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/i3c/qcom,geni-i3c.yaml
> @@ -0,0 +1,120 @@

[ ... ]

> +  reg:
> +    items:
> +      - description: SE (Serial Engine) register address space
> +      - description: IBI controller (IBI_C) register address space
> +
> +  clocks:
> +    maxItems: 1

[Severity: Medium]
Should clocks and interconnects allow the dedicated IBI_C resources?

The schema mandates the IBI_C register space in reg, but caps clocks at
one entry and restricts interconnects and interconnect-names to the three
QUP SE paths (qup-core, qup-config, and qup-memory) under
unevaluatedProperties: false.

Qualcomm SoCs with IBI_C such as Kaanapali, SM8650, and SM8750 have
dedicated APSS-voted branch clocks for each IBI_C block (for example
gcc_qupv3_wrap3_ibi_ctrl_1_clk and gcc_qupv3_wrap_3_ibi_1_ahb_clk in
drivers/clk/qcom/gcc-kaanapali.c).

None of those clocks are marked CLK_IS_CRITICAL or CLK_IGNORE_UNUSED, so
clk_disable_unused() can gate them unless claimed in DT, leaving IBI_C
register accesses unclocked.

Those SoCs also define dedicated config_noc slave endpoints for IBI_C
(SLAVE_I3C_IBI0_CFG and SLAVE_I3C_IBI1_CFG in
drivers/interconnect/qcom/kaanapali.c), which cannot be represented with
the current interconnect-names list.

> +  interrupts-extended:
> +    minItems: 2
> +    items:
> +      - description: Core Serial Engine (SE) IRQ
> +      - description: IBI controller (IBI_C) manager IRQ
> +      - description: Optional IBI controller (IBI_C) GPII IRQ

[ ... ]

> +required:
> +  - compatible
> +  - reg
> +  - clocks
> +  - interrupts-extended
> +  - interconnects
> +  - interconnect-names
> +
> +unevaluatedProperties: false

[Severity: Low]
Should this schema declare and require interrupts instead of
interrupts-extended?

dtschema automatically allows interrupts-extended with the same item
constraints whenever interrupts is defined.  Declaring only
interrupts-extended under unevaluatedProperties: false rejects valid DTS
nodes whose SE and IBI_C interrupts share one interrupt parent.

The DTS example can still use interrupts-extended.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221-i3c-qcom-g=
eni-sdr-mode-support-v8-0-592e26a7bb26@oss.qualcomm.com?part=3D1
