Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797330437;
	b=321YnOjnkJJYeT9kr5Upk1oPPAPOZzQM6UAN3BC5Er2F6bh/pfJcnCvXFgayFejU9iR9
	 LZC8HDgqTp1GeI5nLovXquxQUtJpX/7hh+Woj18uLtDSiuNPyzVLv6mjCshHyuvrYm3Fe
	 rMGZqgd5zBLdki23d5gRUiDZoG+TWV+PZBadLSLgswqtKeHIYeau7J+/wJnPwWTDPUs9V
	 lUpNTKitFVqowZwIiqKtNmh3J04J7rGOG+gK9Be8tUMw70R1rJpQqsT9teDv/vruYOYzF
	 +exlzr2Bd/szdrFPCDJjKsRKFqXpgqmXZ/SwMWfb/284tcZp49pOt+OcNjH7z0Mmq0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797330437;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=2J6OVOVhWBVZB4Yneb4EFrdEbnaoqLC0WauslP5UxK0=;
	b=mVZ/FyM0AudssUzND00n7AsiWPjO+mMwpCBR5wmEMeU8RMQC57IlJZ6TzW5o9x4TrJvf
	 iiaeYFjQhVHHkBdwrloMqCro967ZHjf7bGRKmk90TQntuMt2X/kCTiJ42RoCvP/6iIEAo
	 pzfAgbN/jmwu1CqGNwGbLxY9oFg9/ueieBJHFBlOwZRvLIPCJ3QgNejThOkuFmPmNhnWM
	 8hgYG+VnTMV47vLCljtlKiJLEqBeL9MRe8BN5b9cy82FCxJrOHxiJ3jHI/0AcET9ykmMS
	 d2GCM3cDVAju156ESJt4vmZZCvDbNkDa0sgvydPeh26q+KPH+ML6O1o2wHLDtuFJ2JA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Leq102UX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66861606A324
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 10:27:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Leq102UX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DD0DB1F01565;
	Tue, 15 Dec 2026 10:27:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797330437;
	bh=2J6OVOVhWBVZB4Yneb4EFrdEbnaoqLC0WauslP5UxK0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Leq102UX50CSgqteJkuDJaDzXdVfsMXZX05XXfJdS4m9CtbG7gb0aL1g4l0w7sSp7
	 hH5+tk0iVblFn7Hei6e/r/HdxfJ4OoUAGfmuJs0hXDZzgsPlIEDM+a3Vr79PAsbNzj
	 KvOdd6jw87ZmY8Urusq5x+Z3okBkU63bKpMFKlHNnvrQrzIVf+jfvH6qBPuGUOWrf4
	 kCi/dZErl4I6RVzAAntPDzv4UqgaamlLSk5pq7jQkQB3T71IdXJpQQ87y0pxG5i1Fw
	 cMpNV219SASUm5mKXYGyqpQcyjBPaFH8Bqyu7zexe1XongWEvooTC+1XwxJK9JiLbc
	 IvpBiOlklVvcg==
Message-ID: <sashiko-outbox-270377@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] arm64: dts: qcom: msm8937: add interconnect nodes
 and wire consumers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Devon Openheim" <devopenm@proton.me>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261215-msm8937-interconnect-v2-1-42faed6566be@proton.me>
References: <20261215-msm8937-interconnect-v2-1-42faed6566be@proton.me>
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
Date: Tue, 15 Dec 2026 10:27:16 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] arm64: dts: qcom: msm8937: icc_sync_state() drops bus clocks
  without OPP bw
- [Medium] arm64: dts: qcom: msm8937: NoC reg sizes equal inclusive
  max_register
--

commit 0d2d00051605a1b09211217d44bb4900fd151d7f
Author: Devon Openheim <devopenm@proton.me>

arm64: dts: qcom: msm8937: add interconnect nodes and wire consumers

This commit adds the BIMC, PCNOC, SNOC, and SNOC-MM interconnect provider
nodes to msm8937.dtsi and wires interconnect paths for the CPUs, MDSS,
GPU, SDHC1/2, and BLSP1/2 controllers.

> diff --git a/arch/arm64/boot/dts/qcom/msm8937.dtsi b/arch/arm64/boot/dts/=
qcom/msm8937.dtsi
> index 7de6447de48fe..752b33193df43 100644
> --- a/arch/arm64/boot/dts/qcom/msm8937.dtsi
> +++ b/arch/arm64/boot/dts/qcom/msm8937.dtsi

[ ... ]

> @@ -659,6 +677,12 @@ rng@e3000 {
>  			clock-names =3D "core";
>  		};
> =20
> +		bimc: interconnect@400000 {
> +			compatible =3D "qcom,msm8937-bimc";
> +			reg =3D <0x00400000 0x5a000>;
> +			#interconnect-cells =3D <2>;
> +		};
> +
>  		tsens: thermal-sensor@4a9000 {
>  			compatible =3D "qcom,msm8937-tsens", "qcom,tsens-v1";
>  			reg =3D <0x004a9000 0x1000>,

[Severity: Medium]
Can reading the bimc regmap debugfs registers file fault on the unmapped
guard page?

msm8937_bimc_regmap_config in drivers/interconnect/qcom/msm8937.c sets an
inclusive max_register of 0x5A000, and qnoc_probe() does not clamp it to
resource_size(res).  With 4 KiB pages on arm64, offset 0x5a000 lands in
the vmalloc guard page, so regmap_read_debugfs() triggers a kernel oops.

pcnoc (0x13080) and snoc (0x16080) have the same mismatch and read 4 bytes
past their reg ranges.  Subtracting reg_stride (4) from max_register in
drivers/interconnect/qcom/msm8937.c, or clamping it in qnoc_probe(), would
fix this without extending the DT reg sizes past the hardware regions.

> @@ -700,6 +724,23 @@ restart@4ab000 {
>  			reg =3D <0x004ab000 0x4>;
>  		};
> =20
> +		pcnoc: interconnect@500000 {
> +			compatible =3D "qcom,msm8937-pcnoc";
> +			reg =3D <0x00500000 0x13080>;
> +			#interconnect-cells =3D <2>;
> +		};
> +
> +		snoc: interconnect@580000 {
> +			compatible =3D "qcom,msm8937-snoc";
> +			reg =3D <0x00580000 0x16080>;
> +			#interconnect-cells =3D <2>;
> +
> +			snoc_mm: interconnect-snoc {
> +				compatible =3D "qcom,msm8937-snoc-mm";
> +				#interconnect-cells =3D <2>;
> +			};
> +		};
> +
>  		tlmm: pinctrl@1000000 {
>  			compatible =3D "qcom,msm8917-pinctrl";
>  			reg =3D <0x01000000 0x300000>;

[Severity: High]
As reported by Konrad Dybcio on v1 [1], will icc_sync_state() still drop
bimc, snoc, and snoc_mm to 0 kHz on boot?

Adding these provider nodes enables qnoc-msm8937, which hooks
icc_sync_state() with keep_alive =3D false on bimc, snoc, and snoc_mm.
Although cpu0-cpu7, gpu, sdhc_1, sdhc_2, and blsp1_uart2 now have
interconnects properties, none of them actually vote on those paths.

Their drivers rely on OPP bandwidth tables, and _bandwidth_supported() in
drivers/opp/of.c returns 0 whenever operating-points-v2 or opp-peak-kBps
is missing: cpu_opp_table_c0, cpu_opp_table_c1, and gpu_opp_table lack
opp-peak-kBps, while sdhc_1, sdhc_2, and blsp1_uart2 have no OPP tables.

In addition, scm is unwired and framebuffer0 in msm8937-xiaomi-land.dts
has no interconnects while mdss is disabled.  Once icc_sync_state() clears
the boot handoff votes, simple-framebuffer can underflow or blank and
DDR, eMMC/SDHC, CPU, and GPU bus bandwidth collapses.

[1] https://lore.kernel.org/r/83bbb216-8ce4-42d7-a700-e334f2931c8e@oss.qual=
comm.com

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-msm8937-in=
terconnect-v2-1-42faed6566be@proton.me?part=3D1
