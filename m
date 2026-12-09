Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796854884;
	b=cILxnhh+AsbgMWD0ypbHMI0P8SpnD4Yb0EbjiNHts/QUEcwtPwZz2oGbVbepk+VwmyEH
	 PWw3ljueTI3Pi4qrbBSRS/G3m48c/4YUPXNa/y30SQ1UcxhMeviR/dij8X3wOBZwSLCSQ
	 Jk+gIDJBR+O6KGHFTVH2skS2tXLnHaaKvcnCXsOLN9S/lbZUPxraPI3g5iS39T9NSJlkZ
	 jqvMZsQykz4l7Z5hQyWWeXMs11dRZk1bQ5G6IRyEs2MyS91CtwcuzFhGtOSJMcoZZLbGA
	 kJv3N/cQAGL26+WvskfrpuGC1EaBRzGnNNAzal2bWyLIH9gDG+HYcp/qbWVcZHRqlAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796854884;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=DzjPgRpQkD2VafsTSRIagpaf3a9yPtmpt1qsmt19kI8=;
	b=LsPJjn6KzZutUPtC4W3ceOmTdnHqi6oQblhfBbEt1hKAkPSXZBsiLHNl58++U1NMYn5C
	 58TfOZ9K8Zn3bg3bFGst+FAwxl2sqPpw1LsqFNB0CwOfp0LFbsfFzGWZqSvTEA4RfU2Zo
	 IshO2SaBusELJjCKgArWJDyNfHuGdBOtrh/xE0n/45PRfDUoyVI13artCUFjQ3rvIrrMI
	 KffQQsYJzpjxcDPLuRhVA2p+THmDlZJbkX2/Wu9XMWubhb9zFUTfl+vnhLkBh2IoSq/ob
	 6ybIgdAoyHlyz2Zw0BkfjdnwFukBnO50XFutAR3QgYPVucrIdEmVpQ1oCmIxE0mSAkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WNpc8gjL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5132606A31A
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 22:21:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WNpc8gjL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 31EC31F00936;
	Wed,  9 Dec 2026 22:21:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796854884;
	bh=DzjPgRpQkD2VafsTSRIagpaf3a9yPtmpt1qsmt19kI8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WNpc8gjLHFpu2dX7WQLczhedWWOtLOGnw0FnwSy6JcVf2xE6FKH7bchqo6/L6qcl2
	 v/nV5yNH+6sWXRfRuyUPZV/3Ak3X9PYp4HrXUVujc0FJwOP1WKfCNqCmVjVjgpjzqD
	 CjW1m6FmlZ+/RHH/G8wo6jZYQV6IzOs9krgBqlA/d89OrVAq+PpMIwUEj5eSDvVyti
	 GP6Tlqg8y7iWBmJi4fePfGJVKCyIg1MezJeavgNlTajhkDDbTfynBqC/W+p32F7bRw
	 cVdTKe6kQloaQyFwf3AWeXa0FFDnr0OcH9wtrlgJoxFile++OQLu+J/GmltCJhxibV
	 JeWt3NNDYT0zw==
Message-ID: <sashiko-outbox-259785@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 7/7] arm64: dts: qcom: sm7125-samsung: enable
 remoteprocs
Reply-To: sashiko-reviews@lists.linux.dev
To: "Erikas Bitovtas" <erikas99876@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261210-sm7125-samsung-remoteprocs-v3-7-1362e367ffa3@gmail.com>
References: <20261210-sm7125-samsung-remoteprocs-v3-0-1362e367ffa3@gmail.com>
 <20261210-sm7125-samsung-remoteprocs-v3-7-1362e367ffa3@gmail.com>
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
Date: Wed, 09 Dec 2026 22:21:23 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] arm64: dts: qcom: deferred cdsp_mem deletion breaks DTB build
  and bisect
- [Medium] arm64: dts: qcom: sc7180 cdsp_mem overlaps reserved memory on
  SC7180 boards
- [Low] arm64: dts: qcom: undisclosed redundant cdsp_mem delete in
  Xiaomi DTSI
--

commit 0f2df821515cfbdf40b0bae12c612682a3df78ed
Author: Erikas Bitovtas <erikas99876@gmail.com>

arm64: dts: qcom: sm7125-samsung: enable remoteprocs

This commit enables the ADSP, CDSP, IPA, MPSS remoteproc and Venus video
codec nodes with their firmware paths for the Samsung Galaxy A52 and A72, a=
nd
adds /delete-node/ &cdsp_mem; to the SM7125 Samsung and Xiaomi common DTSI
files.

[ ... ]

> diff --git a/arch/arm64/boot/dts/qcom/sm7125-samsung-common.dtsi b/arch/a=
rm64/boot/dts/qcom/sm7125-samsung-common.dtsi
> index 8ad5d3947f592..4b7c31db0c4c1 100644
> --- a/arch/arm64/boot/dts/qcom/sm7125-samsung-common.dtsi
> +++ b/arch/arm64/boot/dts/qcom/sm7125-samsung-common.dtsi
> @@ -13,6 +13,7 @@
>  #include "pm6150.dtsi"
>  #include "pm6150l.dtsi"
> =20
> +/delete-node/ &cdsp_mem;
>  /delete-node/ &rmtfs_mem;
>  /delete-node/ &ipa_fw_mem;
>  /delete-node/ &tz_mem;

[Severity: Medium]
Does deferring this /delete-node/ &cdsp_mem; to a separate patch break DTB
builds and git bisect at commit "arm64: dts: qcom: sc7180: Add CDSP
remoteproc"?

That earlier commit adds cdsp_mem: memory@8f300000 to sc7180.dtsi while
sm7125-samsung-common.dtsi already defines cdsp_mem: memory@98900000, causi=
ng
dtc to fail with a duplicate_label error on the Samsung DTBs.  Fixing this =
in
the sc7180 commit, or omitting cdsp_mem from sc7180.dtsi, preserves bisect.

[Severity: Medium]
Leaving cdsp_mem: memory@8f300000 in sc7180.dtsi and deleting it only for
SM7125 leaves it active on all SC7180 boards; does that overlap their
existing reserved-memory regions?

The 30 MiB no-map region at 0x8f300000..0x91100000 collides with adsp_mem
(0x8e400000..0x90c00000) on sc7180-acer-aspire1.dts and
sc7180-ecs-liva-qc710.dts, and completely encloses venus_mem
(0x8f600000..0x8fb00000) on sc7180-idp.dts and sc7180-trogdor.dtsi.

At boot, __rmem_check_for_overlap() logs overlap errors on every SC7180 boa=
rd
and the unused cdsp_mem carveout permanently removes 5 to 25 MiB of usable
RAM as no-map.  Omitting cdsp_mem from sc7180.dtsi so boards declare their
own region (as with adsp_mem and venus_mem) would avoid this.

[ ... ]

> diff --git a/arch/arm64/boot/dts/qcom/sm7125-xiaomi-common.dtsi b/arch/ar=
m64/boot/dts/qcom/sm7125-xiaomi-common.dtsi
> index b9cff60efe6fc..8703dcd0021ab 100644
> --- a/arch/arm64/boot/dts/qcom/sm7125-xiaomi-common.dtsi
> +++ b/arch/arm64/boot/dts/qcom/sm7125-xiaomi-common.dtsi
> @@ -13,6 +13,7 @@
>  #include "pm6150.dtsi"
>  #include "pm6150l.dtsi"
> =20
> +/delete-node/ &cdsp_mem;
>  /delete-node/ &ipa_fw_mem;
>  /delete-node/ &rmtfs_mem;
> =20

[Severity: Low]
Why is this Samsung-only commit modifying sm7125-xiaomi-common.dtsi without
mentioning it in the commit message, and is /delete-node/ &cdsp_mem; needed
here at all?

sm7125-xiaomi-common.dtsi defines cdsp_mem: memory@8f300000 with the same
reg and no-map properties as sc7180.dtsi, which dtc already merges without
a duplicate_label error, so deleting the node only to immediately redefine
it is redundant.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-sm7125-sam=
sung-remoteprocs-v3-0-1362e367ffa3@gmail.com?part=3D7
