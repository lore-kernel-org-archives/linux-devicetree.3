Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797477936;
	b=eO5IKkMw2+H7zKpRC7aNtAMPlo91ST/B4qFbhzA2PciDxW68LaG7rgDl9fA97kkdtLUZ
	 06lEIua4HrZNXRdINh5utA8mcYykrypDQ3cMxZhJk6PEE9nDhkTsAyfICEP6VmEF9STFP
	 od9UQyA9HynYRfPpBp+7pA1DGjsljb4rpZGesf+GWfDFVeprA+LbzvXulMzsSNE+NXm7T
	 foR1Khc9sL6upqTHKISGWgUTrWEUVedFMr+Pa44UBPN4sz91qRr5Vl7T7c6joolEG5w8/
	 biEUJv39i+JZWAmVk3fvjMk5k7wxLqZmvQev7fdg+0oBx3tcGLVwN/aCCxqGx2ZUX4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797477936;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Vxh2uXadJ3oaIe4JCQPK5jv0jDu+r+BEyMSG4s6YAFs=;
	b=OUsqS/dighXWKttx2uQcXWChs7s/l55AVC6Rp9XQ9jVYXpe6JlkyfRUDyIAugH1nvKzM
	 7kxYI/Wd0Qssid1KIn9KmYtbNy2Wx7jkCm7gGQXQDmCjVycUGtJIZWSn0XH3yT6ql9fey
	 Xoh/fPzGbcUc524uKTs3FR6B6w8YhKh4pwF1zhsvlwp1XiaN6Iu8/spwebYwkcH0ZD0tr
	 YHpZh/qal5igmFBfdSzFpCZVAZJ/L6CT0UD5sotBOBLltEgdcUfIg0zwapEkSGLdrYek1
	 OMXVZ8cA9ppcSu0gW1cugW/THWNqF9jpnXXDBCCg1YM3aY5pPiJHyNg8gD47Q3DUZlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xj1DAwyH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9DF1606A31D
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 03:25:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xj1DAwyH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4A6481F00936;
	Thu, 17 Dec 2026 03:25:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797477935;
	bh=Vxh2uXadJ3oaIe4JCQPK5jv0jDu+r+BEyMSG4s6YAFs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Xj1DAwyHP5r1SW0Gmqn17Je+GTc90p2mjKSVYzubGQ++m/h7GBEsqXBbMh38QKekv
	 1SNKD6I4yw7oBKhXh5FpEBBXk/iBmoDkRSfIu/eYX2TMojvivJGgTafskLGakKTxp8
	 sETATJ+1vEZdSaxk6Hn/L7GBK/1kftaG1VvZupzheCg8VJgTlfC8THuLL9ChdwQXDm
	 wjfurUOwpSBwLMgkD3d5DGtI2EuzbdeoCq/kk09h1sNmOXqG+Q1FLQpt2yfCL62O1k
	 yiKewtq2yitApCN61b8xkF/BatGcNOhxML92LzQQXtWnB4s2QptV+/9zoTwGxc6ase
	 YrQHxN+klGmsg==
Message-ID: <sashiko-outbox-274400@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/6] dt-bindings: interconnect: add Qualcomm MSM8998
 NoC
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261217-msm8998-icc-v2-1-b1179274bd6c@oss.qualcomm.com>
References: <20261217-msm8998-icc-v2-0-b1179274bd6c@oss.qualcomm.com>
 <20261217-msm8998-icc-v2-1-b1179274bd6c@oss.qualcomm.com>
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
Date: Thu, 17 Dec 2026 03:25:34 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] dt-bindings: interconnect: qcom,msm8998: unconstrained child
  node schema
- [Low] dt-bindings: interconnect: qcom,msm8998: commit message
  contradicts bus clock
--

commit 85d599f858a1c159131935d29d24f22a3ee4b8b5
Author: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

dt-bindings: interconnect: add Qualcomm MSM8998 NoC

This commit adds the device tree binding schema and interconnect ID header
for the eight Qualcomm MSM8998 NoC providers.

> Document the eight MSM8998 NoC devices.  Unlike the older RPM
> interconnect bindings, the bus clocks of these providers are RPM
> resources handled by the driver itself, so only the interface clocks
> appear in the device tree.

[Severity: Low]
Is this accurate for qcom,msm8998-mnoc-ahb?

The schema requires a device tree clock named "bus" for
qcom,msm8998-mnoc-ahb, and the example supplies <&mmcc AHB_CLK_SRC>.
qnoc_probe() looks up "bus" via devm_clk_get_optional() as a non-RPM bus
clock, so the commit message should note that exception.

> diff --git a/Documentation/devicetree/bindings/interconnect/qcom,msm8998.=
yaml b/Documentation/devicetree/bindings/interconnect/qcom,msm8998.yaml
> new file mode 100644
> index 0000000000000..10b6afbe1edf7
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/interconnect/qcom,msm8998.yaml

[ ... ]

> +properties:
> +  compatible:
> +    enum:
> +      - qcom,msm8998-a1noc
> +      - qcom,msm8998-a2noc
> +      - qcom,msm8998-bimc
> +      - qcom,msm8998-cnoc
> +      - qcom,msm8998-gnoc
> +      - qcom,msm8998-mnoc
> +      - qcom,msm8998-mnoc-ahb
> +      - qcom,msm8998-snoc
> +
> +  reg:
> +    maxItems: 1
> +
> +  clocks:
> +    minItems: 1
> +    maxItems: 4
> +
> +  clock-names:
> +    minItems: 1
> +    maxItems: 4
> +
> +  interconnect:
> +    $ref: '#'
> +    description:
> +      The MMSS AHB NoC shares its register space with the MMSS NoC, so i=
t is
> +      described as a child of the latter.

[Severity: Low]
Should qcom,msm8998-mnoc-ahb be defined inline under the interconnect child
property instead of using $ref: '#' and listing it in the top-level
compatible enum?

As written, the bare $ref: '#' lets any of the eight compatibles, including
nested qcom,msm8998-mnoc nodes, validate under qcom,msm8998-mnoc.

Keeping qcom,msm8998-mnoc-ahb in the top-level enum also lets a standalone
node pass validation, even though reg is forbidden and qnoc_probe() fails
with -ENODEV when dev_get_regmap(dev->parent, NULL) returns NULL.

Defining the interconnect child inline referencing qcom,rpm-common.yaml# (as
in qcom,sm6115.yaml) enforces the topology, makes reg unconditionally
required at the top level, and removes the mnoc-ahb branch and its duplicate
required clocks/clock-names block.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-msm8998-ic=
c-v2-0-b1179274bd6c@oss.qualcomm.com?part=3D1
