Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915511;
	b=aCXTQ7/6IULZYApPbKghv2tvIXWujKBkHeHngIRV6/dQBeBa4nb9/zqa3w5uL2TNmEW/
	 rqjJCBqs4AdMFCjD2VwioHfmQJNV8nxghk0ZGah9A5vMph+RjNONn7QyPHv2Xg1BxuYf6
	 wsgt7B2uQrAWGi2ewhGhula2iTySJo2tClSQlJv09ZJ9Se/f+ReBu0Pspee27VYa7Jb0o
	 Uz6bKVBbKg8CsW5VhaLK0VubgLBa9T8cOzmiFn2XsWpWSTRec6Ho/Ab6mLMZxvhqi/tBa
	 GIOjAAtXa5pzdpeiJO+0MrqdEFd6jB/tkTNnergHwb1goHfY+Sfo0sZeaQesWfyiv0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915511;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=7oigzwB7p9wgP6/ZOaHRC7MumKNR2/l1roto3aGgHTs=;
	b=MIjyqgl/v9n06+9cpfOLEI1Qp06nBOjkV6jtto2LvnPeEu/PYSTvHvq/s9R288AEuhWz
	 JP57G9SJUku0akMI9r2XWY4yfpx4YrEgDutePK2ZZhTBH1FYlE+QyuWHXaji4pv2mpL9T
	 8shZRrPYm+Oy5AUjUSOByKc0vtMuBN8l2ucXatPK4peArlVz9sC2622Fsdt1pX+PT+MwG
	 3Cchz9WQX8UWqQFgxYMCAV2xP2NwfLxTpW4ViVx+lVIFaaesfYsq4s9icNqgGo7FbiyeZ
	 0a0OgvybWw1m2en88XpBQM8rZK3aPOE+bQuEoLUrqcMr8qUV1TK/H0xrVfAqrT8f8Ew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R0po7TCM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 987E5606A327
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 15:11:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R0po7TCM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1D38E1F00936;
	Thu, 10 Dec 2026 15:11:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796915511;
	bh=7oigzwB7p9wgP6/ZOaHRC7MumKNR2/l1roto3aGgHTs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=R0po7TCMqnZvisAeHSYoad47PZrvD4FwjLJ4KvstJP9lOeOo/+WzLX6XinidcRI7V
	 rJrXwzEIhiCHRk9cMP6NodGE6SeqzxFxVSTKVGLqAVA67vit3aaK/LAlJqztlOhURw
	 C2c9FRVyKa1HgxiLJ4jpaHUWg61XkNv8frC6CYKPYZbFH5o6bdBCbWsihe8ZyDC7DE
	 f3aT8Fr06Xgdje2rhuYqk9pRepkEbWoofdogUa7CPHCissdrTDT5zhZpXaozvCU9fu
	 74fsURxRRuCvYqpulvRd/gjKSTuRttQLgdCzQYSKDmjTovxidJFu0qQA28C7rkLkCU
	 caUcTTOER8jnw==
Message-ID: <sashiko-outbox-261409@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/3] arm64: dts: amlogic: s7: add the SCMI firmware
 node
Reply-To: sashiko-reviews@lists.linux.dev
To: "Carlo Caione" <ccaione@baylibre.com>
Cc: linux-amlogic@lists.infradead.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org
In-Reply-To: <20261210-upstream-s7-clk-dt-v2-1-1b6840d5905d@baylibre.com>
References: <20261210-upstream-s7-clk-dt-v2-0-1b6840d5905d@baylibre.com>
 <20261210-upstream-s7-clk-dt-v2-1-1b6840d5905d@baylibre.com>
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
Date: Thu, 10 Dec 2026 15:11:50 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] arm64: dts: amlogic: s7: sram@50f6000 omits no-memory-wc in
  secmon region
--

commit 33cdd9c318a380e85f7da9f51a1cacb6be520d2a
Author: Carlo Caione <ccaione@baylibre.com>

arm64: dts: amlogic: s7: add the SCMI firmware node

This commit adds the SCMI firmware node, its mmio-sram shared memory
region, and the SCMI clock ID header for the Amlogic S7 SoC family.

> diff --git a/arch/arm64/boot/dts/amlogic/amlogic-s7.dtsi b/arch/arm64/boo=
t/dts/amlogic/amlogic-s7.dtsi
> index 64440df4f5426..69dec312e7d6e 100644
> --- a/arch/arm64/boot/dts/amlogic/amlogic-s7.dtsi
> +++ b/arch/arm64/boot/dts/amlogic/amlogic-s7.dtsi

[ ... ]

> @@ -109,6 +110,34 @@ xtal: xtal-clk {
>  		#clock-cells =3D <0>;
>  	};
> =20
> +	sram@50f6000 {
> +		compatible =3D "mmio-sram";
> +		reg =3D <0x0 0x050f6000 0x0 0x100>;
> +		#address-cells =3D <1>;
> +		#size-cells =3D <1>;
> +		ranges =3D <0 0x0 0x050f6000 0x100>;
> +
> +		scmi_shmem: sram@0 {
> +			compatible =3D "arm,scmi-shmem";
> +			reg =3D <0x0 0x100>;
> +		};
> +	};

[Severity: Low]
Should sram@50f6000 set no-memory-wc?

This rests on S7 firmware layout and arm64 architectural details that could
not be confirmed from the kernel source: does S7 ATF restrict adjacent
memory in the enclosing 4 KiB, 16 KiB, or 64 KiB page to Secure World, or
is an unreferenced PROT_NORMAL_NC alias of a PROT_DEVICE_nGnRE page unsafe?

0x050f6000 lies inside the 35 MiB secmon@5000000 no-map region in
amlogic-s7-s805x3-bp201.dts.  Without no-memory-wc, sram_probe() keeps a
PAGE_SIZE PROT_NORMAL_NC mapping via devm_ioremap_resource_wc(), while
shmem_setup_iomap() maps the same page as PROT_DEVICE_nGnRE.

If either answer is yes, speculative accesses through the PROT_NORMAL_NC
mapping could trigger SErrors (as in commit 61192a9d8a63 ("arm64: tegra:
Mark BPMP channels as no-memory-wc")), or the two mappings remain aliased
for the lifetime of the device.

Adding no-memory-wc makes sram_probe() use devm_ioremap_resource()
(PROT_DEVICE_nGnRE), matching shmem_setup_iomap() and disallowing
speculative accesses, with no effect on sram.c consumers since the entire
0x100 region is reserved for scmi_shmem.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-upstream-s=
7-clk-dt-v2-0-1b6840d5905d@baylibre.com?part=3D1
