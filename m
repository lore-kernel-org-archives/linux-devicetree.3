Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796854782;
	b=DiNXl73MVPJTnhDmWPvg2Wcvh+0JMB50KwKAGM8Cu9J/HodimAs1H2Zt/gfnlMK1yJCs
	 SV+EwOI2jByWEdc6Yu3RIru6UTBQsJNZqq9SWCdbOMLmtZZWK+/y+WRwlTGCESYmMGXIp
	 7Sih7OplPf1qzAJ9H2H2ZpgPGnDc+QdrfRl7d6e/FYSrnirwUePfC0Sid1th7OrEQKdw1
	 uI6UfHGsXKGVRbbcSOJTw9IbR2yqNaE0B7fX223ucuvChZ/vYoqhwpD7Tv9AzzzBkuykV
	 DQyCScOof3Bbkm2Rrdc4uNtWTYDmEp5qWm+5ZTdRM7meyPtID65WM6Twty5QsEcuimQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796854782;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=BKL2hhLtvrohPinUrdAy16U+kS90jCPfvN1BPi94jwo=;
	b=VGhaHbD+3MXvVhYk9hEuU8MPKPnST16NJT05z5Q+pcTQ3Ip9zbxoq7xXiI0I9G4WaNBc
	 4Jcc0HIyiU10+MRk4p9OGUr/xenBQ/06novnbpt6N5S9S7eWyXgWxzgWMQPKjfEyplBDZ
	 73hL+5xs0L4btsxFaEbA+c9spzhxq1P40XWLLEl9hCA4jkmf4DTBs0xYaXsZkiQUVbX+b
	 rolztWvsNa4mEJfZkGSChjMAejayfBm6VOrjsuxv4GoVnPnb2r3p4Ecokd7MyK4PSb3Bw
	 2oaSQKggz4IFxWwTlI6YxW1LOiXBa/6Xqu4poHMRrlGKpH/9gwgcdGT94Zy8kG/6EHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="JMwa+/uz";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F09E606A334
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 22:19:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JMwa+/uz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 898331F00936;
	Wed,  9 Dec 2026 22:19:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796854781;
	bh=BKL2hhLtvrohPinUrdAy16U+kS90jCPfvN1BPi94jwo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JMwa+/uzyvn3KgOJYgJ02+WwTlyS03KFq2m5l/R4iyAOO5J3rmaGHRD97w64ABHP8
	 8a6+Rle/GNsr9WcYnS8bu5D7bXUVnplH9sKNCZutTYeOhNp3Q3DT39nXrlsgEComjQ
	 Gthf6PN4pcuuPILnCpN8aV1MyhVKoIvyBFQVitom6sm6rd3Ykp7UVy8hrLupmTjY96
	 I2JdOP1GCxHV9R2rrSboJOETz1ekH+p0NPfszoPufyEczClNzZHsLIe6YFL68M3Isr
	 nJxPI/utWBC9CF6rES+SfQQ8aRwOam2oZueQq1aHlt0Mr1GOrIp31mxXGvjTW/6yu5
	 TiDZliJHUal6A==
Message-ID: <sashiko-outbox-259784@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 6/7] arm64: dts: qcom: sc7180: Add CDSP remoteproc
Reply-To: sashiko-reviews@lists.linux.dev
To: "Erikas Bitovtas" <erikas99876@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261210-sm7125-samsung-remoteprocs-v3-6-1362e367ffa3@gmail.com>
References: <20261210-sm7125-samsung-remoteprocs-v3-0-1362e367ffa3@gmail.com>
 <20261210-sm7125-samsung-remoteprocs-v3-6-1362e367ffa3@gmail.com>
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
Date: Wed, 09 Dec 2026 22:19:41 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] arm64: dts: qcom: sc7180 cdsp_mem overlaps board
  reserved-memory regions
- [High] arm64: dts: qcom: duplicate cdsp_mem label breaks
  sm7125-samsung DTB build
- [Low] arm64: dts: qcom: remoteproc@8300000 placed out of unit-address
  order
--

commit 29558bf2222f9029010bbc9d99861d89f6c02706
Author: Vitalii Skorkin <nikroksm@mail.ru>

arm64: dts: qcom: sc7180: Add CDSP remoteproc

This commit adds the CDSP reserved-memory region and remoteproc PAS node
with its glink-edge and fastrpc child nodes to sc7180.dtsi.

> diff --git a/arch/arm64/boot/dts/qcom/sc7180.dtsi b/arch/arm64/boot/dts/q=
com/sc7180.dtsi
> index 81aa0edf9dd23..8781db28a2032 100644
> --- a/arch/arm64/boot/dts/qcom/sc7180.dtsi
> +++ b/arch/arm64/boot/dts/qcom/sc7180.dtsi
> @@ -692,6 +692,11 @@ ipa_fw_mem: memory@8b700000 {
>  			no-map;
>  		};
> =20
> +		cdsp_mem: memory@8f300000 {
> +			reg =3D <0x0 0x8f300000 0x0 0x1e00000>;
> +			no-map;
> +		};

[Severity: High]
Does adding cdsp_mem unconditionally to sc7180.dtsi collide with active
reserved-memory regions on existing SC7180 boards?

The 0x8f300000..0x91100000 range overlaps venus_mem (0x8f600000..0x8fb00000)
in sc7180-trogdor.dtsi and adsp_mem (0x8e400000..0x90c00000) in
sc7180-acer-aspire1.dts.  Even with remoteproc_cdsp disabled,
fdt_scan_reserved_mem() marks the extra RAM no-map and logs overlap errors.

Hardcoding memory-region =3D <&cdsp_mem> in remoteproc_cdsp also stops boar=
ds
from deleting &cdsp_mem on its own.  Following remoteproc_adsp in
sc7180.dtsi, cdsp_mem and its memory-region property could be left to board
DTS files that enable remoteproc_cdsp.

[Severity: High]
Can defining the cdsp_mem label here break building the sm7125-samsung
DTBs?

sm7125-samsung-common.dtsi inherits sc7180.dtsi via sm7125.dtsi and already
defines cdsp_mem on memory@98900000 (while its mpss_mem covers
0x8b000000..0x93900000), so dtc fails with a duplicate_label error on
sm7125-samsung-a52q.dtb and sm7125-samsung-a72q.dtb at this commit.

Later commit "arm64: dts: qcom: sm7125-samsung: enable remoteprocs" adds
/delete-node/ &cdsp_mem; to sm7125-samsung-common.dtsi, but that cleanup
needs to be in this patch (or cdsp_mem omitted from sc7180.dtsi) to keep
the series bisectable.

[ ... ]

> @@ -3067,6 +3072,101 @@ npu_noc: interconnect@9990000 {
>  			qcom,bcm-voters =3D <&apps_bcm_voter>;
>  		};
> =20
> +		remoteproc_cdsp: remoteproc@8300000 {
> +			compatible =3D "qcom,sc7180-cdsp-pas", "qcom,sm6350-cdsp-pas";
> +			reg =3D <0x0 0x08300000 0x0 0x10000>;

[Severity: Low]
Should remoteproc@8300000 be sorted by ascending unit address?

It is placed after npu_noc: interconnect@9990000 instead of between
funnel@7810000 and sdhc_2: mmc@8804000, contrary to the node ordering rule
in Documentation/devicetree/bindings/dts-coding-style.rst.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-sm7125-sam=
sung-remoteprocs-v3-0-1362e367ffa3@gmail.com?part=3D6
