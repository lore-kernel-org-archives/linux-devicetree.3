Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798016755;
	b=cblUOFRoGkD2jpryesulBIrW3ac6IEpfIuX3S4I2HhB4DI7dfN2AUUzYR7vyorsMPTCv
	 R7NMxY+wMe7VZYWsaFIkwRo3ItVhiqtI6yrmgYVGufGBwwCo65suJYm33SJRNy57fdniP
	 V8ZZp79Vrt6EjuS0GcqCcRw46EMZxunC7cwTBfh2TCuN4phocr3gNefQNlgPn87lSuTtG
	 Nd7bRdlTEUk79LXpYiUHTVYebRxSPMfco4PkIDRmEV7w00jZ9JiS//v3nVBGuZldYXjyE
	 Y1GnlG3POGqSDKWAk1UxvnYj0bA7O73JePfzGar7IsB62kDPkGNyx6F1aWDre2QEMLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798016755;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Z3P4pnP6tXDqcKFFX4vnfAaqGyIgXxAbh0f4NHOcU+U=;
	b=i61L4rEakjSi2UcxN13ZGuNX6QN2QrkaerLhrMLFQm4iIaCvc0MIZih6DRuoMZW1FzCn
	 tnsIered1VvckqCYBZQyVgxT3Xv6zIZIBAwZgdWF3Tyx1Rl+7sRogR3CrXrLi65njbPhm
	 0F3avCr700KwElCk3XHFYUeLA4TBMDMlJVIxb1lBgSuALWYflCTm+KdB7Buig5j+U3Wua
	 mWL757sE5e3NWhkmUXLiZ3Pw7v5EhFweXnJ4f43R62GCdKQ2zyZ4vq4SYnafnr38cPeDe
	 NyMhyJzfioBM2bMsVnDliRfpTQnZNfH0GWpJLzx2OK/skvOmtQ4uJvqbnhONceGeMCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kMcaONo+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61F1A606A31A;
	Wed, 23 Dec 2026 09:05:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kMcaONo+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E7D881F000D9;
	Wed, 23 Dec 2026 09:05:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798016755;
	bh=Z3P4pnP6tXDqcKFFX4vnfAaqGyIgXxAbh0f4NHOcU+U=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=kMcaONo+yKZnjOs5h/+EU43mbiBMmCodPVfzH0V2Cks+mn6ZuA3dmqOc7ADiiaC8J
	 a9zQTXwV8or8Ougo0nxaHyanZEXpTPeixxzTP6gKPQM9mW+l3ly+RFfNwKoL5rV75d
	 9jr9DGni66iv3f/ADVQbZVre7mKptoAxkX2MZu9LAkf6TVX9af58BvEuR3YlEX1EEc
	 WC5d+tIadAaKYTUeVGEl55sDhmZS76pURlZKuy2y64L1QlZDtt5qhvLkvLiYd+Fw2L
	 AaXbjjh6lYIulmniyaxJMTxvRMF7eAfUPIrTbFAyn5AFZdo1Y4qXfx+wEuQUipLBMs
	 zYwMxT1D0oJpg==
Message-ID: <sashiko-outbox-285842@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 7/9] arm64: dts: qcom: shikra: Add dump-table node to
 SRAM
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yushan Li" <yushan.li@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261223-memory_dump-v1-7-d2c00c463ee4@oss.qualcomm.com>
References: <20261223-memory_dump-v1-0-d2c00c463ee4@oss.qualcomm.com>
 <20261223-memory_dump-v1-7-d2c00c463ee4@oss.qualcomm.com>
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
Date: Wed, 23 Dec 2026 09:05:54 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] arm64: dts: qcom: shikra: mmio-sram leaves dump-table reg[1]
  unreserved
--

commit b7c9e610763a21adec1510f7798c0cde1d00697c
Author: Yushan Li <yushan.li@oss.qualcomm.com>

arm64: dts: qcom: shikra: Add dump-table node to SRAM

This commit adds a dump-table-sram child node under the Shikra IMEM
sram@c11e000 node with two reg entries for the dump table base address
and total size.

> diff --git a/arch/arm64/boot/dts/qcom/shikra.dtsi b/arch/arm64/boot/dts/q=
com/shikra.dtsi
> index 6860db1756982..5c1f020df83e0 100644
> --- a/arch/arm64/boot/dts/qcom/shikra.dtsi
> +++ b/arch/arm64/boot/dts/qcom/shikra.dtsi
> @@ -4218,6 +4218,13 @@ sram@c11e000 {
>  			#address-cells =3D <1>;
>  			#size-cells =3D <1>;
> =20
> +			dump-table-sram@10 {
> +				compatible =3D "qcom,shikra-dump-table",
> +					     "qcom,dump-table-48";
> +				reg =3D <0x10 0x8>,
> +				      <0x734 0x8>;
> +			};

[Severity: Medium]
Does mmio-sram leave the second reg entry (<0x734 0x8>) unreserved?

sram@c11e000 binds to drivers/misc/sram.c, where sram_reserve_regions()
allocates one reserve block per child and only reads reg index 0 via
of_address_to_resource(child, 0, &child_res).  As a result, 0x734..0x73c
is skipped for overlap checks and added to sram->pool as free SRAM.

qcom_dump_imem_set() maps and writes the 8-byte dump table size to reg
index 1, so any gen_pool consumer allocating from sram->pool can overlap
with it and corrupt the size word or have its allocation overwritten.

Either sram_reserve_regions() needs to reserve all reg entries of each
child node, or the two disjoint regions should be represented in a way
mmio-sram can reserve.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223-memory_dum=
p-v1-0-d2c00c463ee4@oss.qualcomm.com?part=3D7
