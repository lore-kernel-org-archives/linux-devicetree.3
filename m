Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798016842;
	b=UGhdOUGM/KD6aKmW06c+DLQVAKszKEMKVMWAlEjXo3PJI9XcGJZu3uXWx9eRqUKC9Gky
	 cK79V+1TSGf/Uggvfy+g3nAmQXvJPauHX6EsrDjpmZEue7DJJGfY/uGGZwUAkYkOKGBj8
	 uR+8tU3vZXJVsn77uTH3AifF1IFd4dHx0Q2hKRE8my1YP37tzqsy/UfCdsAtxl6Q9W/JR
	 YTPF+ET7VcyMvt/aQiUwJvJUH4WTTZTcLtXIl0kd5GSLvV2qzhSzIuNwyuSg8LyoyRxAk
	 jE0UJFSUb9cySEduPa1VnlV4LW0+pFAVW56/N7DXkaSrVc1msexrPxS/BQMWbNNfxHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798016842;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=0f/eRWiBOaChx6ndxLhk3hGnOf9tO0BufLvw0PKhdHQ=;
	b=rebJRJLh4SS77bAtuL/7p0UvUBe1uZcEZe17CM6gekfe7jt0XFu45f4YEGc1F0ta+eh2
	 GwcDZxiW0YvM5V9TUMyfBovf2zsXEj3tBVQUe5eJi9qbaeUL/Nnx7xlPBx/iqobyZbF1T
	 qvSovCarwpctZms3037ZawbVFfiwg7LflatTFygP7TgMVO1xnhKuxW23flTL7CQVd/L7A
	 bXS9IohcfWz+k0/fKRPmSiyZ3FvTy9icuFHIhgIpXSCwmOZps19UEJCKgSWRrCOrDwa/T
	 ZHXJYYe7cwuYhmKHKCc2fv3sQIMD6bAuwUW4sXk3U9SBNphmuTY6tXYwjSWKcGM/PlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XuiRDBHm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22259606A333;
	Wed, 23 Dec 2026 09:07:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XuiRDBHm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8D6D31F000D9;
	Wed, 23 Dec 2026 09:07:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798016841;
	bh=0f/eRWiBOaChx6ndxLhk3hGnOf9tO0BufLvw0PKhdHQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=XuiRDBHm0KmDoBm2JaEfS3Tz/7Ffl1BN88zmERc+iy0MqSax/ERW/RIiRpeFcOv7E
	 E7FNBvYWMtx/kkWfk9aHdk3OANQ1Em48fQSCH6oL2/HFyiT7ghf/iMDNw+bNqND5dj
	 JUM4BZyIUdwWNodwEHcuIBjoKGcNIXuXmX+PNRWlljij6FgiPRVQGPrFJ2YykykUAl
	 n/e/n4/NifnAaKpwYjuPcZD4jRC4Y9IF0qCWh2AAK3j2nbrQfg4IjKLhkM1r6i0iin
	 jBf9rUzZEIQDRVajKy+1ouRnal3Bjb/clklB9YznQhrvDDHqn/ikVE/KdhwPB2YGAS
	 q/TncBGEDQ0gA==
Message-ID: <sashiko-outbox-285845@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/9] dt-bindings: sram: Allow dump-table subnode in
 mmio-sram
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yushan Li" <yushan.li@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261223-memory_dump-v1-2-d2c00c463ee4@oss.qualcomm.com>
References: <20261223-memory_dump-v1-0-d2c00c463ee4@oss.qualcomm.com>
 <20261223-memory_dump-v1-2-d2c00c463ee4@oss.qualcomm.com>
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
Date: Wed, 23 Dec 2026 09:07:21 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] dt-bindings: sram: multi-reg children ignored by
  sram_reserve_regions()
--

commit 3750da131aa3ca60862a2a090576b5bfe1c966f7
Author: Yushan Li <yushan.li@oss.qualcomm.com>

dt-bindings: sram: Allow dump-table subnode in mmio-sram

This commit adds the qcom,dump-table-48 and qcom,dump-table-56 compatibles
to the mmio-sram child node schema, relaxes child reg to allow up to two
entries, and references qcom,dump-table.yaml when either compatible is
present.

> diff --git a/Documentation/devicetree/bindings/sram/sram.yaml b/Documenta=
tion/devicetree/bindings/sram/sram.yaml
> index b09a70b3d5765..416156c9c1fc8 100644
> --- a/Documentation/devicetree/bindings/sram/sram.yaml
> +++ b/Documentation/devicetree/bindings/sram/sram.yaml

[ ... ]

> @@ -112,7 +114,8 @@ patternProperties:
>        reg:
>          description:
>            IO mem address range, relative to the SRAM range.
> -        maxItems: 1
> +        minItems: 1
> +        maxItems: 2

[Severity: Medium]
Does drivers/misc/sram.c handle child nodes with two reg entries?

sram_reserve_regions() allocates one reserve slot per child node and only
parses index 0 via of_address_to_resource(child, 0, &child_res), so a second
reg entry is silently ignored.

For Qualcomm IMEM nodes that bind to mmio-sram (such as qcom,glymur-imem)
with a two-reg dump-table child, the second range skips bounds and overlap
checks and is added to sram->pool as free memory, where a genalloc consumer
could overwrite the dump table size word.

drivers/misc/sram.c is not updated in the rest of this series; it would need
to reserve all reg entries of each child node to match this binding.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223-memory_dum=
p-v1-0-d2c00c463ee4@oss.qualcomm.com?part=3D2
