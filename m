Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796636923;
	b=K1JmVOb3iBE5XBQ68vIueLhK45XZh5ZjRMV6NEN/165iilHvGS1zGUMX7l+Sb1D8huoe
	 CwahhgeP2VvjCPsvEi+gvwuqiY4Wq7lf9sm4pFLmlACUETVxlYspju0G4XnqtsMtAAUD5
	 vuCbqqrH5AAV6gRYSy5FV5ZlbTVTFdOwu8LOWEAQy4/t/RLKZC9UDV9cNBOe8yal/45aP
	 a3v540YkX2Eelj5vUDzbKhqjeysBvk1H7A+zSkEiQ+rD1Id/NTC0p1jLqBqACxZx3NDLk
	 tlLl+QI/feGdz2W9KsnMfcv3UZSfUgdBIuccbsgO26QAMWjuqsuhxNGqm+UOI1s/U1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796636923;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=pKxVcq5fN32yEUESiKqBAXv+LOpDNT6I++oOQGbuSrw=;
	b=x40/CHirXTLOr59ILHL9d/OsMuYSDRD62KpEH5SzVx9gTW14GULgBfeoCkEAoBvFWQFJ
	 sUV6QbswkXOzUbQ/mGq3XIgyYzUy14rcEakCCof8kvZktRUE/evrDSVgUzahZ3XT60RmO
	 ZOBX5Yfi8xdOgFqS5u2Cjl96tuBUrDQ7Cfdyrk3v06bPUXKpePlV/AZX4Y78MgZILD8+/
	 oIkynx4pl+fG4eGEDmrvKObdaqYlRYJe54Va3OzH6ZhVMAJb0xKsDHbCyuPGf39MyqelP
	 pfC/1UFXmuQrX3cSS77oNgmnlwbHzx5AS0YcGozrVYQnJqUQfGh0MP9RT7rAdXZuDNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Br1cZCkb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55D9E606A68B
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 09:48:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Br1cZCkb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D02E51F00A12;
	Mon,  7 Dec 2026 09:48:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796636923;
	bh=pKxVcq5fN32yEUESiKqBAXv+LOpDNT6I++oOQGbuSrw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Br1cZCkbA5m/pKkDWFSglvNje1w5dnAnDSWz/43l7M9ibngImWvfb2oRteGR7VFTV
	 ZvUPwQQYs0cpNp7IXc5KTWXXBQvrB5vMkdTVKZZU6Ljy/YXp/Zs4S5qMDeAT0Q0hg/
	 wENPDg7gZex2Z4Jm8amzCK1mEFNgYBMdLTmulDNel5kCWCvBvhPCMDmRKcclQf/E2U
	 VXll7ogXC/kPsmxx5LCj7QFyBMwL2AXthbdLzq6Mn3WL/68FObJ9Nv5pAhZ9p0LK8v
	 2QjR7WAitqcpNno9Iq6fVlClQZanHNjexxCHyMUmwFBz3zmPuoTeD2ljpSpAua3sEe
	 7TuxMvNAy4S/A==
Message-ID: <sashiko-outbox-253734@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/4] dt-bindings: iio: dac: Add ROHM BD7971x
Reply-To: sashiko-reviews@lists.linux.dev
To: "Matti Vaittinen" <matti.vaittinen@linux.dev>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <f1269fd5a90b6b826210cf2f05e62cbf3ac44da9.1796635514.git.mazziesaccount@gmail.com>
References: <cover.1796635514.git.mazziesaccount@gmail.com>
 <f1269fd5a90b6b826210cf2f05e62cbf3ac44da9.1796635514.git.mazziesaccount@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 09:48:42 +0000
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: iio: dac: rohm,bd79703 allows vfs-supply on BD797x0
  and BD797x1
--

commit 46a423f07bec1edbb1b22fa33bc3e8483542d330
Author: Matti Vaittinen <mazziesaccount@gmail.com>

dt-bindings: iio: dac: Add ROHM BD7971x

This commit adds compatibles and documentation for the 10-bit ROHM
BD79710, BD79711, BD79712, and BD79713 DACs to the rohm,bd79703
Devicetree binding schema, and requires vfs-supply for the BD79712 and
BD79713 variants.

> diff --git a/Documentation/devicetree/bindings/iio/dac/rohm,bd79703.yaml =
b/Documentation/devicetree/bindings/iio/dac/rohm,bd79703.yaml
> index 1ec44e62f50bf..4a37c7c39789f 100644
> --- a/Documentation/devicetree/bindings/iio/dac/rohm,bd79703.yaml
> +++ b/Documentation/devicetree/bindings/iio/dac/rohm,bd79703.yaml

[ ... ]

> @@ -57,6 +67,8 @@ if:
>          enum:
>            - rohm,bd79702
>            - rohm,bd79703
> +          - rohm,bd79712
> +          - rohm,bd79713
>  then:
>    required:
>      - vfs-supply

[Severity: Low]
Should this conditional also have an else branch that disallows
vfs-supply?

Because vfs-supply is declared under top-level properties, dtbs_check
still accepts it on rohm,bd79710 and rohm,bd79711 (as well as
rohm,bd79700 and rohm,bd79701) even though those variants have no Vfs
pin.  Adding an else branch with properties: vfs-supply: false would
reject invalid nodes that specify it.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796635514.gi=
t.mazziesaccount@gmail.com?part=3D2
