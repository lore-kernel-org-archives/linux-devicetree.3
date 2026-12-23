Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798016863;
	b=dG9hsyiGDeBwDWw6vXQoueCifiY1E7aHbU8QWTQfoKhY5Ts0xe9jiNFpK/GKTAVIyDgi
	 5sTmurM/2lAq5x2Alwz6F+aALadSlnFnzkTVT4i4vQyEd1sqMxWD+4kvn480UaNzEnDaa
	 HDlNQn9X5ATAAaNwDrMMJorvRwZKu+/fzXN/+ofND0jWCDUxAFo7nIxgwUN9JlEuzaZRA
	 FC0RufBUnSyKMn00TgWWLiKzGEbIjfspymRWL+pMAV9V/FHHDDZlmCOjHpLTrwQ1jDvsl
	 nq37U6XX2l+pqHaqbRR68G81Jq277mJTWfJlz/S/daf4TAym4k9U89zf2lj76z101Dg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798016863;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ccK5j6YTlm6xejuFev9wL4qwoKa27kXDVkxhCWALMsY=;
	b=dZfJn/IOnWevJegtoTNYbxgsbQqtAZ6rSPtEICvrBLtAXhlbZMbTCUI2ZTZSMMQv276M
	 zVPMoGw09/iLYO3EqOpgX13UbDuAYh/NSih6tQKG+3Cqb34bCvN/jyJSuTLqjVkxbziNo
	 cEv830h9DmllptZmW87wa9c9MUmcWMo6+mhaWkuzsAzDy7SR7rbTJZ5PpCqBxIkWTiC/D
	 JMzGv7sVR2vz5WeeOVbQldYaXa9LJSMifofsbV+Hw5Bkxo5OVNP+mWNFzhtWQqcTfFcgx
	 ZIPjC+vKRpFY6GrOUev+1S+NOnSpVzDd4dX1Zk8K03Ui46Z3UFUOw0NZXyCteEumwWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H0X5vUvi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8121606A31A;
	Wed, 23 Dec 2026 09:07:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H0X5vUvi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4780A1F000D9;
	Wed, 23 Dec 2026 09:07:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798016862;
	bh=ccK5j6YTlm6xejuFev9wL4qwoKa27kXDVkxhCWALMsY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=H0X5vUvi/iP8MW7UCyXwr53yRZoHqGZfAHoB8LcocXNPyg6wVVsaEFax8hFkIM+4u
	 elEKienpk3ogsQ4C/Anr7QgnQSu3KfNhT8T54MV96dEwkYhamBGn2gzmFVfH9GjQhY
	 paxaAWxPyHacrCBShhJSTuVTkF0s0eSmJJLZrx2ReyvUO92CHKRa/NQYz5NTn2QdLZ
	 eeRovgZpugpBFx+bU1nKiJqIXGWm0hvJynf7K9m2TX2XLMOM/1m3aGk4GFuq5fxkzK
	 A1IC5duVx4Nxm8YA6/CWltVCiRIxj1/Pu+d2xHMavtFB2O/WE1ghebazolFJgJJ9KV
	 FIJXKTifHR/bQ==
Message-ID: <sashiko-outbox-285846@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/9] dt-bindings: sram: qcom,imem: Add dump-table-sram
 subnode
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yushan Li" <yushan.li@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261223-memory_dump-v1-1-d2c00c463ee4@oss.qualcomm.com>
References: <20261223-memory_dump-v1-0-d2c00c463ee4@oss.qualcomm.com>
 <20261223-memory_dump-v1-1-d2c00c463ee4@oss.qualcomm.com>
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
Date: Wed, 23 Dec 2026 09:07:41 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] dt-bindings: qcom,dump-table: second reg entry unreserved by
  mmio-sram
- [Low] dt-bindings: qcom,dump-table: codename compatibles and
  mismatched examples
--

commit 96ed07319102e99f611c01c007a10a215e6acb25
Author: Yushan Li <yushan.li@oss.qualcomm.com>

dt-bindings: sram: qcom,imem: Add dump-table-sram subnode

This patch adds the qcom,dump-table binding describing the two IMEM
locations used to publish the dump table base address and total size to
firmware, and allows it as a dump-table-sram subnode of qcom,imem.

> diff --git a/Documentation/devicetree/bindings/soc/qcom/qcom,dump-table.y=
aml b/Documentation/devicetree/bindings/soc/qcom/qcom,dump-table.yaml
> new file mode 100644
> index 0000000000000..78d8a4ceffd07
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/soc/qcom/qcom,dump-table.yaml
> @@ -0,0 +1,66 @@

[ ... ]

> +properties:
> +  compatible:
> +    oneOf:
> +      - items:
> +          - enum:
> +              - qcom,eliza-dump-table
> +              - qcom,hamoa-dump-table
> +              - qcom,kaanapali-dump-table
> +              - qcom,kodiak-dump-table
> +              - qcom,lemans-dump-table
> +              - qcom,monaco-dump-table
> +              - qcom,shikra-dump-table
> +              - qcom,sm8750-dump-table
> +              - qcom,talos-dump-table
> +          - const: qcom,dump-table-48
> +      - items:
> +          - enum:
> +              - qcom,glymur-dump-table
> +              - qcom,nord-dump-table
> +          - const: qcom,dump-table-56

[Severity: Low]
Should hamoa, kodiak, lemans, monaco, and talos use their established
part-number prefixes (x1e80100, sc7280, sa8775p, qcs8300, qcs615) instead
of internal codenames?  Those five SoCs use part-number prefixes across
the DT bindings, including their parent IMEM nodes in qcom,imem.yaml.

Both examples also pair mismatched parent and child compatibles: the
example below nests qcom,lemans-dump-table under qcom,sa8775p-imem, and
the example in qcom,imem.yaml nests qcom,lemans-dump-table under
qcom,sdm845-imem.

> +
> +  reg:
> +    items:
> +      - description: IMEM location used to publish the dump table base a=
ddress.
> +      - description: IMEM location used to publish the total dump table =
size.

[Severity: Medium]
Does mmio-sram reserve the second reg entry on SoCs whose IMEM binds to
mmio-sram (eliza, glymur, kaanapali, and shikra)?

In drivers/misc/sram.c, sram_reserve_regions() allocates one reserve block
per child node and only calls of_address_to_resource(child, 0, &child_res).
All remaining gaps are then added to sram->pool via gen_pool_add_virt().

This leaves the second reg word (the dump table total size) unreserved in
the allocatable SRAM pool and excluded from overlap checks, so a pool
consumer allocating that range would overwrite it and break post-crash
dump discovery.

Either sram_reserve_regions() needs to reserve all reg entries of each
child node, or the binding needs to represent the two regions in a form
mmio-sram reserves.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223-memory_dum=
p-v1-0-d2c00c463ee4@oss.qualcomm.com?part=3D1
