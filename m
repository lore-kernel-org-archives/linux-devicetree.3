Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798016786;
	b=OKn3bf6ohPYI2pRYF5SzpZpLUxXfSoh+Q6ZX7OtIaFs4NoUYcXx1KAaMyH0jgryMFVp3
	 1bczFzvC3qRZ23eRDuU7sCDs8rPly+MUwNb+AGl7lsf+6RuhclewC8JtIPLvGMYyyNsp4
	 rKWYKizvIoYXikxj+VW1zrQn1Ija6pZaHoYfjy4zAf4BJLPh6UljlfZu2nq4PzrH9SwY6
	 Zg4yBnYN6Q8VT2DKS3zjYA9DdZWBjCZ4JrmnmiYbbSep9enYMHOn5lit4qtxOqojATnLI
	 lylfLhWQqq4anHaK+0ezvbnIkis5emxoJrPv6lAOwNhypvJOC0tk2MCxk1/i8bC5qLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798016786;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=zRM7sAWH0cT9JTvsWtM6xlzy+8dwVsRoC7B2bkzEFJw=;
	b=r+utprLV16GtKrncm9Rg/OtjGkiqyjp0ke3E6sKbSVKWrPhSOZVYsNPuuJ1QFEQJ16K0
	 UT/s93KXxDW0BO8uYP37lPdPXJtPtCzV8T1Mdt3/gMay2c+E8xVEYW0ruNGFBcLtrdYYT
	 Dp1geOpUOUatFxz7Dkp//aKZKPBi2exzgIk84nE7q7H1d7w6oAPQHixMV9xRLnXtjzOPC
	 TUegG8Lnqwr+kAXEwNmiqhPuzFc4nqk8S2S4pYpMEeV4DkXam+g3u/jn91QHRSVlaYuLT
	 qHeSMCMz8YZUwI7tZ22ytyaNds5yO2pe6uDLkJjnKCpidwL7we9RG7P6RwbizcQPhWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LMgPsXZZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C4BC606A31A;
	Wed, 23 Dec 2026 09:06:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LMgPsXZZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A48E31F000D9;
	Wed, 23 Dec 2026 09:06:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798016785;
	bh=zRM7sAWH0cT9JTvsWtM6xlzy+8dwVsRoC7B2bkzEFJw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LMgPsXZZN0pTQKTdkBEWbRwYRPxHjfSRKPIiHQ621n8jZaRf3bYTNMVgnvTEDUZRu
	 M46s+u+1wKMfzG4nPiUKRgyKI086nyzpyzWcoKfRA4wXZ2RBCrnKTrltgDWrCuOufQ
	 9zHv9yfYEk75rZHTvBnJBQ69N+0g5BTecjnyWMMn1ZwHmYWazV8YOHJ7CCU53KxPXc
	 J4J9kTBC/QtGBXpSgsp7YQZt2N8EiAQSNnPRnvoG3HR95kaYpIZfcmBFmXXwC430h2
	 OfcX1RMdZzix7iQeKH8Vcowj1xne67gbXWwx8FV2+W/cPGQV5huxSutzYFy5TLKIKy
	 QbiQ8Q75CFNrw==
Message-ID: <sashiko-outbox-285843@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 5/9] arm64: dts: qcom: kaanapali: Add dump-table node to
 SRAM
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yushan Li" <yushan.li@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261223-memory_dump-v1-5-d2c00c463ee4@oss.qualcomm.com>
References: <20261223-memory_dump-v1-0-d2c00c463ee4@oss.qualcomm.com>
 <20261223-memory_dump-v1-5-d2c00c463ee4@oss.qualcomm.com>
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
Date: Wed, 23 Dec 2026 09:06:25 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] arm64: dts: qcom: second reg of dump-table-sram@10 unreserved
  by mmio-sram
--

commit c96c2e07ce6c50e08360a7c8591a5c7924c2cedd
Author: Yushan Li <yushan.li@oss.qualcomm.com>

arm64: dts: qcom: kaanapali: Add dump-table node to SRAM

This commit adds a dump-table-sram@10 child node under the Kaanapali
IMEM sram@14680000 node with two reg entries describing the SRAM offsets
for the crash dump table address and total size.

> diff --git a/arch/arm64/boot/dts/qcom/kaanapali.dtsi b/arch/arm64/boot/dt=
s/qcom/kaanapali.dtsi
> index cf17ccd20d3a1..9e9f9710d55b2 100644
> --- a/arch/arm64/boot/dts/qcom/kaanapali.dtsi
> +++ b/arch/arm64/boot/dts/qcom/kaanapali.dtsi
> @@ -6809,6 +6809,13 @@ sram@14680000 {
>  			#address-cells =3D <1>;
>  			#size-cells =3D <1>;
> =20
> +			dump-table-sram@10 {
> +				compatible =3D "qcom,kaanapali-dump-table",
> +					     "qcom,dump-table-48";
> +				reg =3D <0x10 0x8>,
> +				      <0x734 0x8>;
> +			};

[Severity: Medium]
Will mmio-sram leave the second reg entry <0x734 0x8> unreserved?

sram@14680000 is compatible with "mmio-sram", so drivers/misc/sram.c
binds to it.  sram_reserve_regions() allocates one reserve block per
child and only calls of_address_to_resource(child, 0, &child_res),
silently skipping reg index 1.

As a result, [0x734, 0x73c) is added to sram->pool as free SRAM and
bypasses overlap checks, while qcom_dump_imem_set() maps reg index 1
and writes the dump table size there.  Any consumer allocating from
sram@14680000 can get this range and corrupt crash-dump metadata.

Updating sram_reserve_regions() to reserve all reg entries per child,
or placing the second region in its own child node, would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223-memory_dum=
p-v1-0-d2c00c463ee4@oss.qualcomm.com?part=3D5
