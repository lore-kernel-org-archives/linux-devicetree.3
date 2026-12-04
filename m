Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796371441;
	b=plzuCP+mbsNocrdJFOVoCav1SfmPxoA2OXKGdf2QvMVwqkP+bfXDUcWDuPIJ1Wa2J1gQ
	 eQVn4aOLu60PLaCjV6vzRGWYa58O9JmVhh6Zv5jci4MYdotO/AJDx+RDHrc6u4AVvbA88
	 n3gL58pVK65faw7OFnSEvyLGHG3ZaYuZTLjHQ4hza/wjG9VUm/QrajOGbEgfoOaTB/wPN
	 hOnoQU2tOv5m44MO7dht4TgSJxSDWc9iBJlE2kxHAy7cV5z7Az3FL60jJu2ICnbI54M6b
	 NnhhVIXmGPpBlw/PF390GUyhGsT2bX6GkJ+zoqPgmnW+eVijznK3EdcpsZwLIO4aCpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796371441;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=VTbRaUpKbupIQeIlERNuCLJOiGbBfh5aeVsyJXWNhI0=;
	b=X+ZHZvikC17r4rnrFuqJP81JLWOYUfjp2iRVSRCatWH9geTNcGBFnSFDY9T0yOTcH6yc
	 anjwUganmhnlwuyOCwTzTgTUVS+Fw6mRz9czBEsnpulmq3kaOpps5jr+X6ns9/uyMRDmg
	 /Yir08LEn0OzgAKLWoOZwc+FJDrezh9ZYkcSNHvfkpDD07WnleuZ0k95D6jAxQtuX9zwL
	 eRhxZKCL6FN8dLTOZCpuhMj2JTQ6cPRaePbIAqmjT9/gLgiDt+JtLXQGHOl3Kl7J11t+Y
	 p8EBXcTS93bhOsJSAE+1Xxf7kbPj7ROi2b5MiT2aeFNXzKK4/72mU9D31F2pbPRLmKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LBQimYt8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C949606A335
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 08:04:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LBQimYt8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AF8ED1F00931;
	Fri,  4 Dec 2026 08:04:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796371440;
	bh=VTbRaUpKbupIQeIlERNuCLJOiGbBfh5aeVsyJXWNhI0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LBQimYt87UaJf9UcI6hBDDa4Fa5o3D5iOLQJZpZ6b9V2soZl5LkvuywHACantPvQl
	 nd3ny4piL5Ls1NdTRm8C0ami+WPaEUoUgpFWFmW+o+oQNGTOpDQNd+RWhLmgiGiNEd
	 x8ERgeuV/WdNXweyqf4PJvNn0bBBAtPiWixerBHUA4C2EzJiNkb5Qb/nEozPhSFXqe
	 xHlz8VDvTCMuf4vBpiwnTUnck2HcZ7e9BVUVv3SnarfZla5ZfriF0iz+kxeKvQhchl
	 L3hlHluzllEX8lh9yAWibv3UpVhqEawktcr3DkOdaDFBKLrNCoI/62fgVJ6f7PPcOG
	 IBG5DNd8xXwNQ==
Message-ID: <sashiko-outbox-249361@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 03/10] dt-bindings: interconnect: add the Qualcomm
 SA8775P Titan camera NoC
Reply-To: sashiko-reviews@lists.linux.dev
To: "Atanas Filipov" <atanas.filipov@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261204075339.4077387-4-atanas.filipov@oss.qualcomm.com>
References: <20261204075339.4077387-1-atanas.filipov@oss.qualcomm.com>
 <20261204075339.4077387-4-atanas.filipov@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 08:04:00 +0000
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
- [Medium] dt-bindings: interconnect: sa8775p-cam-icc omits SF
  interconnect path
- [Low] dt-bindings: interconnect: interrupts listed before clocks in
  sa8775p-cam-icc
--

commit 085b65dd1d0ba9ea1689d5501bbd079ea5cb2c7c
Author: Atanas Filipov <atanas.filipov@oss.qualcomm.com>

dt-bindings: interconnect: add the Qualcomm SA8775P Titan camera NoC

This commit adds the Device Tree binding schema and interconnect ID header
for the Qualcomm SA8775P Titan camera NoC.

> diff --git a/Documentation/devicetree/bindings/interconnect/qcom,sa8775p-=
cam-icc.yaml b/Documentation/devicetree/bindings/interconnect/qcom,sa8775p-=
cam-icc.yaml
> new file mode 100644
> index 0000000000000..88fe0033074d6
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/interconnect/qcom,sa8775p-cam-icc=
.yaml
> @@ -0,0 +1,148 @@

[ ... ]

> +  reg:
> +    maxItems: 1
> +
> +  interrupts:
> +    maxItems: 1
> +
> +  clocks:
> +    items:
> +      - description: GCC camera AHB clock
> +      - description: GCC camera HF AXI clock
> +      - description: GCC camera SF AXI clock

[Severity: Low]
Should interrupts be listed after clocks and clock-names here, as well as in
the required list and the example node?  The canonical DT property order pu=
ts
clocks and clock-names before interrupts and power-domains.

[ ... ]

> +  interconnects:
> +    items:
> +      - description: config path from the CPU to the camera config space
> +      - description: camera NoC HF port to DDR
> +
> +  interconnect-names:
> +    items:
> +      - const: cfg
> +      - const: hf

[Severity: Medium]
Should interconnects and interconnect-names also include the sf path, with
SLAVE_CAMNOC_SF added to qcom,sa8775p-cam-icc.h?

The schema requires the gcc_axi_sf clock, and SA8775P already defines
MASTER_CAMNOC_SF in qcom,sa8775p-rpmh.h and qnm_camnoc_sf in
drivers/interconnect/qcom/sa8775p.c.  Sibling camera NoC bindings such as
SM8250 and SC7280 include cfg, hf, and sf.

Fixing interconnects to two entries with additionalProperties: false preven=
ts
describing the SF path in DTBs without later relaxing the schema and handli=
ng
older DTBs that omit sf.  If SA8775P intentionally omits the sf path, the
commit message should explain why alongside the other differences from SM82=
50.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204075339.4077=
387-1-atanas.filipov@oss.qualcomm.com?part=3D3
