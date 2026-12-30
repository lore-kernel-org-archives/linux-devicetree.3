Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798625295;
	b=zA3VsiYn3+7qDdcoo4BBr7pBtc6j3uO4crwtvJNe4r0vUtmgZsyhueM7deP9188/XHbw
	 l9I28hGs7QIJwt6aRTAQyUQ+BmYY6Mj5Yp5wjoyp6okDd/IfbDJHySA/iXQwyiPlWPC/a
	 fmjhRN8khPW/W446CTC0I1xAInHM+X0kB5tGgwstZbS724UUMTrLTbxT2IwOEvU8CDY8J
	 ICxvzwOTXgRJaZ4VHlcNV7TosH6ZPP4I6dsgSCL8CNLAS7xZme1sgFi48ui3KsbgOISke
	 LtHQ+Uw7KWglvKajMQQEBkUTxl2nno4JN5B4LDAr85T6DiymJ827zddZ0JLpkI9gAXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798625295;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Oip5eDELs6rn6aARdUIJomgeYhP0p3ShWUYgK3a5EGw=;
	b=BIE4Jgi4JzZnK6RmGqekvGBEO/pnfbek7D4dSbbtJWH+05uowEm8mApd/Y4rxGiWCa3C
	 3JElKH9Kc65YG6MMXRRdMOExLWoO0/KQnh+7CO0VvHkcJalgc3/i3sRUysVDtoO0Y3msL
	 4AT0fEIJmopeoz2R5s52tiGzRqBmYceh1o15HufA0mcN3PXKlLQNf8aZHQNeLsSq0c3Jc
	 6ACPj3SSLTcGyOiLUcD8MO8DDy0A2W92w9J7ryRkiduOw5gkljmpBiCVMfQksTdlS6Cvj
	 zw5fEDuFJ3qfO0yaceV/karrQDnelcsBklZrA7TjUQc1BSU0rPWBAJ9EHuXKAdsFleQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n3XgAvjJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABA7E606A683;
	Wed, 30 Dec 2026 10:08:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n3XgAvjJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 12CED1F000DE;
	Wed, 30 Dec 2026 10:08:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798625295;
	bh=Oip5eDELs6rn6aARdUIJomgeYhP0p3ShWUYgK3a5EGw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=n3XgAvjJrWfgSD9+XTid0grYBjA1PWmJsELgweOE3qLK8702QWEsOHtS+FIbxS7Hu
	 rEwy+TnTXoU5ez7YLhNl9gu5jx+Ueteie/BQcvkep9pf4jx8ZV8ZhD6cWdhzZrcDV5
	 xIrkaB3D7d0Qpp4PpWD7sMWF4xy/ESXt6qZQ/vhHEfit2QpGRMfOlVY0I6cjEPzIBP
	 9dbgUIruY7JoPUPaNjL9aJHxz+tdzLfCFs7NQt3lXU8o0rqjXB+f9rVZ/VvQjzVCpI
	 YoGYbHgPEBLp8H7IPxzpgguAT/W7rJUkPXDuMNNJIFdhQDSXtSTQ44QVNvTlCnzjrX
	 2Pnb8vBzh300g==
Message-ID: <sashiko-outbox-292669@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] arm64: dts: qcom: sc8280xp: reserve the Audio PD remote
 heap
Reply-To: sashiko-reviews@lists.linux.dev
To: "Xilin Wu" <sophon@radxa.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261230-sc8280xp-audiopd-heap-v1-1-a620cfb57c7f@radxa.com>
References: <20261230-sc8280xp-audiopd-heap-v1-1-a620cfb57c7f@radxa.com>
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
Date: Wed, 30 Dec 2026 10:08:14 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] arm64: dts: qcom: sc8280xp: missing qcom,vmids on ADSP
  FastRPC node
--

commit 6b4f31b54868abf2dd5a40421be5d5d5127d36e2
Author: Xilin Wu <sophon@radxa.com>

arm64: dts: qcom: sc8280xp: reserve the Audio PD remote heap

This commit splits an 8 MiB Audio PD remote heap region at 0x84a00000 out
of the reserved region at 0x83b00000 and references it from the ADSP
FastRPC node on SC8280XP.

> diff --git a/arch/arm64/boot/dts/qcom/sc8280xp.dtsi b/arch/arm64/boot/dts=
/qcom/sc8280xp.dtsi
> index 6b5d4a065c5f5..54d32eb4146bf 100644
> --- a/arch/arm64/boot/dts/qcom/sc8280xp.dtsi
> +++ b/arch/arm64/boot/dts/qcom/sc8280xp.dtsi

[ ... ]

> @@ -2970,6 +2975,7 @@ fastrpc {
>  					compatible =3D "qcom,fastrpc";
>  					qcom,glink-channels =3D "fastrpcglink-apps-dsp";
>  					label =3D "adsp";
> +					memory-region =3D <&adsp_rpc_remote_heap_mem>;
>  					qcom,non-secure-domain;
>  					#address-cells =3D <1>;
>  					#size-cells =3D <0>;

[Severity: Medium]
Should this node also specify qcom,vmids =3D <QCOM_SCM_VMID_LPASS
QCOM_SCM_VMID_ADSP_HEAP> (with dt-bindings/firmware/qcom,scm.h included)?

Without qcom,vmids, fastrpc_rpmsg_probe() leaves cctx->vmcount at 0, so
fastrpc_init_reserved_mem() returns early without calling
qcom_scm_assign_mem().

If SC8280XP firmware leaves 0x84a00000 assigned to HLOS at boot, the ADSP
Audio PD will lack Stage-2/XPU access rights when
fastrpc_init_create_static_process() passes the region to the DSP, causing
an access fault or static-process creation failure.

Every other Qualcomm SoC DTSI that sets memory-region on an ADSP fastrpc
node (including hamoa.dtsi and lemans.dtsi, which use the same 0xf00000 +
0x800000 split) pairs it with qcom,vmids.  If SC8280XP firmware uniquely
pre-assigns this region to the ADSP, it would help to document that.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230-sc8280xp-a=
udiopd-heap-v1-1-a620cfb57c7f@radxa.com?part=3D1
