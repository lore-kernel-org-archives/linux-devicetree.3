Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796117534;
	b=N4dbq/T7pEmFwNZdnHy42BiiNP/j+C9/Qxo/Rn7CcQxymBrXrq8gFfzb6SxnXb1v5doY
	 fPNwDkg3HWn3oIAsqcaisgYy1uzJHJb0gVo9X6eG381N+kU1kHgUA7aU/vFhsIPKIMSRN
	 8tvXF6aL6/lax05/n2O5WeN0vX+YCXoGB0+CLi/7IZlDMOM53TL2nuUee9K8LTo5RConj
	 OoD0iHJXVsSSFuQzHKf4cAh4VSgJqW6P+md/3j5tctO2umB7fBzNwpdMQXQJA13zyOXON
	 FA0rTvBMlwg86tCGIXAaeikXhF7+/Rj95P+pDj593IaNDA4WvzGYrCcOd6xPcWKC+fw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796117534;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=ubeZww5nFJsDUnnldTXMd2E7KREnUadstxSUUZhgSn8=;
	b=TocfZMPI63LN04DWvONfn0Wfj7o6ETZTvCE9vMuqHWd+H4Ilxb+ai7mmPS+PNzyMGcv7
	 +s6HE4EdzbGYCdWycixyrsEkFVMjCToWsCmRnOqj6hzi4lI/34/D9gEvhLffKMpKPN/l+
	 i2g+FJmhjfU06uSAdEBArgwxreO1f6zK/4qvTJCYUFidoNWAyV5/09jV/TcjMq0wBkmRL
	 Z+Ip3S9LO+2cdRi3XnRbrOGgnTxBr6TMoQAGSBFiHRVDlNbvgUqgvmzXje5lvs3OgKuAg
	 68gXSxe3S+QmxN8Dc/t6rnslAyHpC5GprgUdMxAsy60ViIMdjDexjetPli7aCK6tbqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=noiEqs3z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4195606A31A
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 09:32:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=noiEqs3z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 059FD1F00898;
	Tue,  1 Dec 2026 09:32:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796117533;
	bh=ubeZww5nFJsDUnnldTXMd2E7KREnUadstxSUUZhgSn8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=noiEqs3zGrWrGPw75Fh7qI/CXr0dwqLFImvypxHOZl9fi04WcT+NotztJ6LGq2svs
	 W6p1Ky40FGiR9GyDNejIZJymqImh54l5GIm0spOFCKWEkSApcZiN1a31NNvTQAiiKM
	 AIG+uT/oUFWsxaOMqTLUgoER7PcZQ/rEs8t/bpeLzKVvpf/Jls7BKvZD6mnNaP9En3
	 4j2pN4jI1XU1kQbspQc7DQchiIh2+fdTFi/I8ZzEfeznZ45vTqLO0b6DtqNhi7lV6C
	 TkwE8ExIeCoWM1XMh6hUw/f0MOfDgmPDIKLgupfsWAL65Jp/J40eI4dTPF70OONzk8
	 K7z1BaUkLOoGw==
Message-ID: <sashiko-outbox-242986@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC 1/3] arm64: dts: qcom: nord: Add remoteproc for
 ADSP1/2
Reply-To: sashiko-reviews@lists.linux.dev
To: "Shawn Guo" <shengchao.guo@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261201091727.415871-2-shengchao.guo@oss.qualcomm.com>
References: <20261201091727.415871-1-shengchao.guo@oss.qualcomm.com>
 <20261201091727.415871-2-shengchao.guo@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Tue, 01 Dec 2026 09:32:12 +0000
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] arm64: dts: qcom: nord: undocumented adsp1/2 PAS compatibles
- [Medium] arm64: dts: qcom: nord: undocumented adsp1/2 fastrpc labels
--

commit be49408b54911e226aa867b1d397f7f53b805242
Author: Shawn Guo <shengchao.guo@oss.qualcomm.com>

arm64: dts: qcom: nord: Add remoteproc for ADSP1/2

This commit adds SMP2P, PAS remoteproc, GLINK edge, and FastRPC nodes for
ADSP1 and ADSP2 on the Qualcomm Nord platform.

> diff --git a/arch/arm64/boot/dts/qcom/nord.dtsi b/arch/arm64/boot/dts/qco=
m/nord.dtsi
> index 56778dd444e4e..3bb719a2969ab 100644
> --- a/arch/arm64/boot/dts/qcom/nord.dtsi
> +++ b/arch/arm64/boot/dts/qcom/nord.dtsi

[ ... ]

> @@ -2274,6 +2320,180 @@ compute-cb@6 {
>  			};
>  		};
> =20
> +		remoteproc_adsp1: remoteproc@6000000 {
> +			compatible =3D "qcom,nord-adsp1-pas";

[Severity: Medium]
Are the "qcom,nord-adsp1-pas" and "qcom,nord-adsp2-pas" compatibles
missing from Documentation/devicetree/bindings/remoteproc/qcom,nord-pas.yaml
and qcom_pas_of_match[] in drivers/remoteproc/qcom_q6v5_pas.c?  Without
those binding and driver entries, dtbs_check fails validation (including
on the two-entry power-domains lists in nord-embedded.dtsi, which the
schema currently permits only for "qcom,nord-adsp-pas") and the PAS
driver will not bind to remoteproc_adsp1 or remoteproc_adsp2.

> +			reg =3D <0x0 0x06000000 0x0 0x10000>;

[ ... ]

> +			glink-edge {
> +				interrupts-extended =3D <&ipcc0 IPCC_MPROC_ADSP1
> +							      IPCC_MPROC_SIGNAL_GLINK_QMP
> +							      IRQ_TYPE_EDGE_RISING>;
> +				mboxes =3D <&ipcc0 IPCC_MPROC_ADSP1
> +						 IPCC_MPROC_SIGNAL_GLINK_QMP>;
> +				qcom,remote-pid =3D <66>;
> +				label =3D "adsp1";
> +
> +				fastrpc {
> +					compatible =3D "qcom,nord-fastrpc",
> +						     "qcom,kaanapali-fastrpc";
> +					qcom,glink-channels =3D "fastrpcglink-apps-dsp";
> +					label =3D "adsp1";

[Severity: Medium]
Are "adsp1" and "adsp2" valid values for the fastrpc node's label
property?  Documentation/devicetree/bindings/misc/qcom,fastrpc.yaml only
allows adsp, mdsp, sdsp, cdsp, cdsp1..3, and gdsp0..1 in the label enum,
so dtbs_check will fail on both fastrpc nodes.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261201091727.4158=
71-1-shengchao.guo@oss.qualcomm.com?part=3D1
