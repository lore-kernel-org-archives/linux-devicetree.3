Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797857612;
	b=riwatbjqAEHdBjIL2zNgYc1InmquWv00b6AWGBzFSJ7vji6/3cvXtmMZkah4Qjwd5nAK
	 nRNpJknPm8Q7rkOIyrrsqaJL1o8DuN3bojrHQOfAozaXJ2Nxm09YlUdAfC67hEzZDyPX9
	 KB5ygZQljoYinYYn5pwFHYAIYa6gLQeS5XGlKnSwU9m+swbCh+SdXG9rzJojGL8XP61q4
	 IlQIUEOsh2Cq4CRxA43i+UrYydlpNA8mrbfbLkUTXxgNR83nJdCHbvojFok2Ho8lra3j4
	 H/aVxL7Bfd+nhI+fVfIPrPUU44RbwdyI+lPT7/AaX6M9RAtQFfXH4Wr2PBQ20NzeWww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797857612;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Mime-Version:Content-Transfer-Encoding:
	 Content-Type:Date:Message-Id:From:To:Cc:Subject:X-Mailer:References:
	 In-Reply-To;
	bh=x4QvF3sdkCG23lTe+l/Z1dE2VLFbUJRubNeJ3QGWrLc=;
	b=rYWfr8OIOicOXS9GiedZObQOw/KvZXt4eSbJrdjB2aHAaRP4svur5xV2XmZg/WV2SxqX
	 1AMBbHeAgYHVQfC1jgiePH0LOLeJhLmSOezPLb80EKc+Pkuda3aJHFk2oUoksy3+vntGw
	 LEAT1q0cdbHYFOr86erRiei5YGn2wBBqXbP7Fuj/l/FJN734uxpWLL0bfj7ap87wWIhZ9
	 dJP/miQTj8jeHqga2DRJKahmddhd8w0Xclz/cOlSXlzmNhywRH/O4BgzVquM7TBMmlQPJ
	 0uteUUpJqabJcjAfIefWcf+Ur1yCZRfI5OM59hbC3fDd9P0YgkvpG8j6zxA8TTv+iBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cknow-tech.com;
	spf=pass smtp.mailfrom=cknow-tech.com;
	dkim=pass header.d=cknow-tech.com header.i=@cknow-tech.com header.a=rsa-sha256 header.s=key1 header.b=CskIItit;
	arc=none smtp.remote-ip=91.218.175.71
Received: from mta0.migadu.com (out-71.mta0.migadu.com [91.218.175.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A99B606A333
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 12:53:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A99B606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=cknow-tech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cknow-tech.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=cknow-tech.com header.i=@cknow-tech.com header.a=rsa-sha256 header.s=key1 header.b=CskIItit
X-Envelope-To: devicetree@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=D1JY8joYQAN2tCYgJeqcByKstlNYCiMa2bfhjEfXWeo=;
 c=simple/simple; d=cknow-tech.com;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797857609; v=1; x=1798462409;
 b=CskIItitiPVqImAa+D0M792voixXLcN1ruilqjc6ytYJCX0r6R3vVh7uoMbCTlXOFeyH1GLF
 hntrCdPFhZOqYzARs2QJgGUIEWhm3OijT00robu5PjYQ2GwBVay6+Xu533qfJtkYUcJUM1ZloxH
 UnaTHmJ9Ighs1b0bD8g+bE/1w1iMsVyO2ddnxQjfPRZik5YNaUVB5nk3K8Q95sTMNHNzsANo52m
 Tn+OuE7uTbiGBk1wXtQ86XqpDWLaWw5bbMo5obMjueljj/YIWBFR5wtG5dKckhFmAD7SoO2TkFi
 p8nikIzof+ZE73Uf6wMKaBQv7keUiBT0soRKo5NSQa3qA==
X-Envelope-To: devicetree@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 8d1d5c89011f36d4;
	Mon, 21 Dec 2026 12:53:29 +0000
X-Mizu-Trace-ID: 8d1d5c89011f36d4
X-Migadu-Flow: FLOW_OUT
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Mon, 21 Dec 2026 13:53:23 +0100
Message-Id: <DNQFBWVX3GZF.2GZAL4CF43TBD@cknow-tech.com>
From: "Diederik de Haas" <diederik@cknow-tech.com>
To: "Midgy BALON" <midgy971@gmail.com>, <linux-kernel@vger.kernel.org>,
 <devicetree@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>,
 <linux-rockchip@lists.infradead.org>
Cc: "Heiko Stuebner" <heiko@sntech.de>, "Rob Herring" <robh@kernel.org>,
 "Krzysztof Kozlowski" <krzk+dt@kernel.org>, "Conor Dooley"
 <conor+dt@kernel.org>, "Chaoyi Chen" <chaoyi.chen@rock-chips.com>, "Jonas
 Karlman" <jonas@kwiboo.se>
Subject: Re: [PATCH v11 05/05] arm64: dts: rockchip: rk3568: Use the
 NPU-specific IOMMU compatible for the NPU MMU
X-Mailer: aerc 0.22.1-1-g4d019fac5ade
References: <20261221115714.99826-1-midgy971@gmail.com>
 <20261221115714.99826-6-midgy971@gmail.com>
In-Reply-To: <20261221115714.99826-6-midgy971@gmail.com>

On Mon Dec 21, 2026 at 12:57 PM CET, Midgy BALON wrote:
> The NPU's MMU is not the same revision as the other RK356x MMUs: per
> Jonas Karlman and Chaoyi Chen (Rockchip), only the NPU and ISP MMUs are
> an earlier (v1.0) revision whose page walkers fetch the DTE/PT through
> a 32-bit bus; the v2 MMUs (VOP, VPU, ...) behind the generic
> rockchip,rk3568-iommu compatible support 40-bit DTE/PT addresses and
> work fine above 4 GiB (verified with Fluster on an 8 GiB RK3568).
>
> So give the NPU MMU its own compatible, rockchip,rk3568-npu-iommu
> (binding added in the previous patch), so the rockchip IOMMU driver
> maps it to the constrained (GFP_DMA32 page tables, 32-bit DMA mask)
> ops.  Leave rockchip,rk3568-iommu untouched: RK3576/RK3588 DT nodes
> list it as a fallback compatible and must keep the plain v2 behavior.

If a new version is made, add the following line/link?

Link: https://lore.kernel.org/r/5663593b-2c53-4632-ad2c-db9efa8e9ab2@rock-c=
hips.com/

(or to https://lore.kernel.org/r/fd4e087a-982e-414f-89b0-96505ca2878a@rock-=
chips.com/)
so that the commit documents where the reason is coming from.

Cheers,
  Diederik

> Signed-off-by: Midgy BALON <midgy971@gmail.com>
> ---
>  arch/arm64/boot/dts/rockchip/rk3568.dtsi | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/arch/arm64/boot/dts/rockchip/rk3568.dtsi b/arch/arm64/boot/d=
ts/rockchip/rk3568.dtsi
> index 7d16dbb27..2117ce4b7 100644
> --- a/arch/arm64/boot/dts/rockchip/rk3568.dtsi
> +++ b/arch/arm64/boot/dts/rockchip/rk3568.dtsi
> @@ -29,7 +29,7 @@ rknn_core_0: npu@fde40000 {
>  	};
> =20
>  	rknn_mmu_0: iommu@fde4b000 {
> -		compatible =3D "rockchip,iommu";
> +		compatible =3D "rockchip,rk3568-npu-iommu";
>  		reg =3D <0x0 0xfde4b000 0x0 0x40>;
>  		interrupts =3D <GIC_SPI 151 IRQ_TYPE_LEVEL_HIGH>;
>  		clock-names =3D "aclk", "iface";


