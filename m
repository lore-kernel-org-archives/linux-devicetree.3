Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797259455;
	b=F/m/70y2lCB2EFEQFPQ04DW4T/gNW8VZg09hn9z16zSbY/Ur73zo43O/d8kle6utCbnO
	 JhMJC7nrMp3XZVLu8GR2mTh7CjvGCBJXqDV0YIKIo0oYklZYyVh2ojPGj7ewGL0/6VRdq
	 f9DmZNh+YgxL/BrPzQ7qYIgLWa8N0KRScC6TlwZow5GYQziguBuO9PpkQx4lqT2UQLnx4
	 dntJhISWh4I5Srqdgp6AQDJ8E6mwAZZCmvrihaYVtjUJdBtvcyr3T04bpOAetsUM2F+OS
	 jfWKQH3BgkP9CRwt2IG6+sUl6UkqQ3bYg7SilC5OqdtuGoYxUulJ9AUFcEJCVUnV5iQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259455;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ID8cgSmPdXPY22x2mVSw+AinzqdtCG4TRAUYCBb+ho8=;
	b=nRFDTV4GdAlZALy7nQUtxdyIN8k+N2wZ+B4w7LNrPTAJ2XsSPAI9AxwfcukAG9fULzG4
	 g0sWDAdx8/Xw+V4bxe7zpIGuimXXgoYOts4U1GUo9RyNoiXAXIWi5INLcL6gWZ7aDoZn2
	 8ZKGHwkHah5EA7nTKR8BtjJW+CYIJntjF/F2Y6NTnzIFWhXs0xhGbr/uUhGXLOCWftrEU
	 rWRLlBWRj/sRQQ1rKypNR6f/gjKBoDZA3ox/RaVo3sTTovADq5XA70R6lXePLNtbwf/1n
	 8gfv6Hbjne5wO0Y8r3wOzp46XE5Tm4D8Nz901EwFssjnZPOvQyPALFdrvWtXofq72ng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=etaWKk6O;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 250DA606A685
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 14:44:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=etaWKk6O
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A84CE1F0156D;
	Mon, 14 Dec 2026 14:44:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797259454;
	bh=ID8cgSmPdXPY22x2mVSw+AinzqdtCG4TRAUYCBb+ho8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=etaWKk6OThSs1pU22S+NVJbHo1i+EZgCJT4efJq85auMf6jTdezA0gyV67ZSJfMHe
	 eRB3NQNgR/OhcVGcCZ6Eg2wgBeGpyaCPR1PlrnfxiMAz8EnhP7Ovg7+quKcYqM+kRY
	 aFO6UNIUNLElh8ws5g2EwJ2whYR7rjl4yquKdRFTDNAHJ94aG4Xfjv2xZvW4sG0Ph0
	 3uxVZNNofxAeS06utaNKjRwpUm8zzoWM1FkmDeAeIwGHIBA0vWqxTKHxfu0LKzC79s
	 EJ9PrwTRCccDtjOIu83xFXnLrJ+sKXniWMWH1y6mAnNZuyzyyY27wAAFnIf2sRR04t
	 OSxKf7ASROGdQ==
Message-ID: <sashiko-outbox-268742@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 3/7] arm64: dts: qcom: add base devicetree for the
 Seca SoC
Reply-To: sashiko-reviews@lists.linux.dev
To: "Bartosz Golaszewski" <bartosz.golaszewski@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261214-seca-base-dts-v3-3-b0409c8f564a@oss.qualcomm.com>
References: <20261214-seca-base-dts-v3-0-b0409c8f564a@oss.qualcomm.com>
 <20261214-seca-base-dts-v3-3-b0409c8f564a@oss.qualcomm.com>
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
Date: Mon, 14 Dec 2026 14:44:14 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] arm64: dts: qcom: second reg entry in
  pdp-ns-mem-region@87600000 is ignored
- [Medium] arm64: dts: qcom: sub-page no-map SCMI shmem nodes leave
  unmapped free gaps
--

commit f0614394b01d6dcec599d368e683ce61be80fe7a
Author: Yadu M G <yadu.mg@oss.qualcomm.com>

arm64: dts: qcom: add base devicetree for the Seca SoC

This commit adds the base devicetree include (seca.dtsi) for the Qualcomm
Seca SoC, describing the CPUs, interrupt controllers, SMMUs, QUPs, thermal
sensors, reserved memory, and other core peripherals.

> diff --git a/arch/arm64/boot/dts/qcom/seca.dtsi b/arch/arm64/boot/dts/qco=
m/seca.dtsi
> new file mode 100644
> index 0000000000000..6fce6fe24dbbe
> --- /dev/null
> +++ b/arch/arm64/boot/dts/qcom/seca.dtsi

[ ... ]

> +	reserved_memory: reserved-memory {
> +		#address-cells =3D <2>;
> +		#size-cells =3D <2>;
> +		ranges;

[ ... ]

> +		pdp-ns-mem-region@87600000 {
> +			reg =3D <0x0 0x87600000 0x0 0x8000>,
> +			      <0x0 0x87609000 0x0 0x1f7000>;
> +			no-map;
> +		};

[Severity: High]
Does __reserved_mem_reserve_reg() ignore the second reg entry here?

drivers/of/of_reserved_mem.c only reserves entry 0 of each /reserved-memory
child node and warns when more than one entry is present.  The 0x1f7000
bytes at 0x87609000..0x87800000 are left unreserved and handed to the buddy
allocator, where allocations can overlap PDP firmware and corrupt memory.

Reserving the full 0x87600000..0x87800000 block in one no-map node and
describing the SCMI shmem windows under an mmio-sram node (as in
kaanapali.dtsi and hawi.dtsi) would avoid dropping the second range.

> +
> +		pdp0_p2a: scmi-shmem@87608000 {
> +			compatible =3D "arm,scmi-shmem";
> +			reg =3D <0x0 0x87608000 0x0 0x80>;
> +			no-map;
> +		};
> +
> +		pdp0_a2p: scmi-shmem@87608180 {
> +			compatible =3D "arm,scmi-shmem";
> +			reg =3D <0x0 0x87608180 0x0 0x80>;
> +			no-map;
> +		};

[Severity: Medium]
Can these sub-page no-map nodes leave unmapped gaps that panic early boot?

memblock_mark_nomap() splits memblock.memory at byte boundaries, leaving
0x87608080..0x87608180 and 0x87608200..0x87609000 as free memblock ranges.
In arch/arm64/mm/mmu.c, map_mem() rounds the remaining ranges inward to page
boundaries, leaving the entire 0x87608000..0x87609000 page unmapped.

Because for_each_free_mem_range() returns those byte-exact gaps without
page rounding, early_memtest() (when memtest is enabled) writes through
phys_to_virt() into the unmapped page and triggers a translation fault.

Moving these 0x80-byte windows under an mmio-sram node inside a single
page-aligned no-map reservation would eliminate the sub-page gaps.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-seca-base-=
dts-v3-0-b0409c8f564a@oss.qualcomm.com?part=3D3
