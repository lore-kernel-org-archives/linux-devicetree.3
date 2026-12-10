Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796895757;
	b=oCTfZz1i2ejCNjWAuPbL4nn/UxGXmno/1cbOiGG6rM1UWdFU7Yq217anIdYJN9MnnxMM
	 F5LgYnIGDwnZ9UoEe/S7Lz94GngyCbuOabAxWCpvNpyJykzgHlvYslPy00D9jX5HjpWyE
	 OUiYJn9BDjkg80ABvkyLh/NYj+d2kXmYBoQ7sxXPrK5sMKvDYck0LhzK6rAkX7HgtgCip
	 nefsgtuW1/v16p3T1f5y6ujE/M6eIPxu5ZhLCqbzNC0wcg2YBT/eAs/ZYL3U7Kh42S5wK
	 DfSe80nDrUtAoFJfGJHLPrpp/UaruQUEiL3cmT5BHe6S+Jexl6HDCNmfjr62PQpqdHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796895757;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=+qHbirnKy5xDBU24rE6OOipzRjvbUL9VmL4ehOi0mtc=;
	b=cHZqiaoohPHXXWPXK+EaC1DjjnHM18ifejYhZpWsUVG1wJiTmNoN5byJvHW6tpNWuGVe
	 fZy9Xxtir73/JSo75SXxD2fa/ZQTTfErb7W/TQd26ADuEHgsNRHHCx0Xu48aJ0n1PojxX
	 a+2X6G/MVDN/H084e+xt4j7OF1WJA3qFIfuwW+ARpA/1JoYc7YEVW7xZEzjCKueqU3wbi
	 ll+RrehVKP4iSPPOWxT9IcCqNgCW0n8W5krqSyLTDguyQz6LczlkHsu+gPBgXsk7d0ipq
	 DdgyzVb9V+aSM+/SjEdqLMt0OvB9w5GTZDKY1cgFNUUBm2I5OlZetDYEDH5Eu4pXkTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TD4N5iHB;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BrNagShk;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27B2C606A31A
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 09:42:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27B2C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TD4N5iHB;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BrNagShk
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA6sWuh3135487
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 09:42:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=+qHbirnKy5xDBU24rE6OOipz
	RjvbUL9VmL4ehOi0mtc=; b=TD4N5iHBESi8Uy3f4VCzfwaQT5Q6lFh73qotGjOM
	ussvQdhEjIlIPXI2GICq4sqm7ugNNiK7bAo4i/P9nyuxTX41vk1ATL4zHjf66Iow
	9hRYJi9PO4honfypHrA6oDSKkCokL9IBaeuV7crCCn+JXQdpVN66pr76rY5Y7nFP
	LoVDv/RaXFVmO1dswxDPAyT2Yd8rSybcKSzy07K4bG38nmHbi4x0U2f8TQXhW3z+
	sJqh9+wmQYIgiNmKNNg6L90IsOQzoCv/5PUsisMTEJnMLFSf/1rpD9RGM9MAejva
	GCR9Sxz+ubISg1nikODRsuDu0AaRP1kkbWs2XN88E81gGQ==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfb523hfg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 09:42:35 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55b9c13273dso35187151cf.1
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 01:42:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796895755; x=1797500555; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+qHbirnKy5xDBU24rE6OOipzRjvbUL9VmL4ehOi0mtc=;
        b=BrNagShkLOYz/jVOUGp3z0pl+aJAPaqQLNBdoQzgQ2hnF1t2FR6DKqPsLUUKj89WDM
         bQ1p+E4KI5A3e2lM+dBEnwekl4pj0HKUPEiTo2L7L6/nHCeSNk3ATKiMDZUPz/WM0Za/
         cLJnc9qWsdfcfO1OTUplJm0FEQ+jgQLBQHc6iINBCIUSNcjdGdouBTuoA5cRnotaEV0L
         whAPbHEAJ7izeshXceoRpH43P/dceuuSVE5thSSVIlzAZoB05KtjQzstDbr69AkE3ODo
         ylF1xmdbdx3Z6fnpUcix9m3FGe/UzcfIf8szb1b1EfTf3mmc0NY1I9+rP41KvSCESt4n
         aegw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796895755; x=1797500555;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+qHbirnKy5xDBU24rE6OOipzRjvbUL9VmL4ehOi0mtc=;
        b=tFE29/7CrsG/fgHAKn1s2Hi5p0eM9xQxlruLcubw1SarfJKOagu6Y//KKd3OKXSB08
         9MFBp7peH/BTvorM10+Gk4jXGwVTP2PUjGzlmhTbOg77auOGEGkPyR5d1+SqjHYYwXj2
         tlVqC4Z9xj0aDd89KsGGo96G77NFY2F0ifNxacniDJGR1GeBROQbwnPXRZ0PLGp/lH3m
         grDmccPmTa1rUxe4er9HsvrsguDDhB7gaNU62MwC7KJMjnl4bZm+SFOsiSi9oDD5Pw6V
         3p9InerQp2GvgUM5IYAvrDD/1pODV2kYwj7LTFiOBnOcghWD0numh3AUorWqgwlxKrxo
         UpJg==
X-Forwarded-Encrypted: i=1; AL+hErFhzeTdEY9gdprCDZGoZUSIa875/wQex5fgGAiv2SEk/T/5plchXYlQ1tW0rz0U/e7TgDsLZKzjgcJq@vger.kernel.org
X-Gm-Message-State: APuU4Z/zSZ4Q0tuR2dS6Pln7USVTE6Sdj2AJtNQfwcYQ0mmjE72asGQR
	wEn38SQrOSguYN1zjVGlqxONnBA7cJIOsBhvVzfj6sn8kGWAcVTHpJAmbElsQlfHIZtCx9qynwi
	gEHx2st99h3+DN+F/oHHGHTcbz8l5U1uJQ3VoyJIEv2C8UzYUip8nyiZcxIAvLsbS
X-Gm-Gg: AZFdTZevPNa90fLiJiaXRSSXgKiDsj/IiSeBieKYrSSLCJT2AGMw1/Nsn2qe5LOdoVj
	cVqNKYYokZKd7TdjcAJNrk4gn0MUyhSUN8QMcEY5HETagZC2ZKib63p/ybo2zHNGcUBZ5NqVnqP
	OSwEOXkZxBWW29aGeTCJIz391sVu4lASRNF6a/r5kJRmGnO2nV7wUm5cSAFMvzhGLNC0isBhi+Y
	Uibubcv5/0RTnpigEun4d1fIbP95d/KOSEtSA05dcOlCwKSeSZF/5iVDyUEoKG9yrZRO+XQlqwe
	KlMyNbkhFegDpuaPjjFsLk9lCFAq+NdcJynLpJAatAwtEpRcAcGHalAQ3teZpISlT/qq2AG1FGa
	jE8Gd/PDvmPCWxqT5UW6b95RyxdpQSmFBm11qjuxgOjgcF6yGIL0HqIXmKO8hEIY=
X-Received: by 2002:a05:622a:4207:b0:55c:66f0:5bf0 with SMTP id d75a77b69052e-55e7da5f593mr78089001cf.39.1796895755102;
        Thu, 10 Dec 2026 01:42:35 -0800 (PST)
X-Received: by 2002:a05:622a:4207:b0:55c:66f0:5bf0 with SMTP id d75a77b69052e-55e7da5f593mr78088861cf.39.1796895754332;
        Thu, 10 Dec 2026 01:42:34 -0800 (PST)
Received: from localhost ([130.25.105.85])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1b4d6e31sm41962565e9.14.2026.12.10.01.42.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 01:42:33 -0800 (PST)
Date: Thu, 10 Dec 2026 10:42:32 +0100
From: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
To: Alex Elder <elder@riscstar.com>
Cc: tglx@kernel.org, radu@rendec.net, robh@kernel.org, krzk+dt@kernel.org,
        conor+dt@kernel.org, p.zabel@pengutronix.de,
        mohd.anwar@oss.qualcomm.com, danielt@kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Daniel Thompson <daniel@riscstar.com>
Subject: Re: [PATCH v2 1/2] dt-bindings: interrupt-controller: introduce
 toshiba,tc9564-msigen.yaml
Message-ID: <axp0CMM2LySyWsO_@lore-desk>
References: <20261209202354.2239914-1-elder@riscstar.com>
 <20261209202354.2239914-2-elder@riscstar.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="Q3OjxRQ7virXqZ+d"
Content-Disposition: inline
In-Reply-To: <20261209202354.2239914-2-elder@riscstar.com>
X-Proofpoint-GUID: j1Gqd-LZdBSMfRg_rbdmyUp4erf0BuE7
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAzOCBTYWx0ZWRfXw4Q2zkPM6TEf
 5E5qN9LccDHQCTMKPJC9837ipVWJIfNK2rd04BgWty7vdu6i0H/KTp5ikSbK2wJpON5vX2c+gjk
 M3VD8lN2Tn8nD0fjXvDfNrmHY+GNG9o/MsWMkOk3ZGKnUkc8HlBITlGYtEq5lnVMUfJVcInI2Lj
 SVDobJyql0gHaqKqZepZUbL1QntozQE5Jz+3Uj3jFlT1vrUvdAtmHyDMizuxlQS++pZS3ybC8WJ
 N4cWJk8PRlCVKuu6QT6HPbqOT/BNISXPyjsGrbi++oMjux2UYpFkvbo1rxnYgprH7KnXeLA2//i
 mMOCAvVi/bMSaevyfkCeJF96MVSkt/gL/s/up339jvbB6sl4B/2nFw8SNeCGbTXD/HwpZeuC58C
 JN0de72NKA3YwjSMdDbgn1cMzYTRF8i8WzYLiXR8zBhV09SYA9AawKggPj2DXbVt4loqKmMqEgE
 T01COcVOlOvM5QPl2Pg==
X-Proofpoint-ORIG-GUID: j1Gqd-LZdBSMfRg_rbdmyUp4erf0BuE7
X-Authority-Analysis: v=2.4 cv=GZSCDgXL c=1 sm=1 tr=0 ts=6b1a740b cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=RcFDq6c+avmIvxkL9iwlxA==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=gEfo2CItAAAA:8
 a=ee_2aqc6AAAA:8 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=A20cEniohcL2LyGIub8A:9
 a=CjuIK1q_8ugA:10 a=nO58WG8w-XRYWEvZ5HoA:9 a=a_PwQJl-kcHnX1M80qC6:22
 a=sptkURWiP4Gy88Gu7hUp:22 a=VOpmJXOdbJOWo2YY3GeN:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAzOCBTYWx0ZWRfXy9UA0IGPLbtF
 apu33TaccjGijH946XKgNIP+JKnAl0RxZKihSlQ5qya+T82JIqnvz2ioBMnEJ7kxNXbUhKtQ3tZ
 z6/vyQycMkfILhIuvOy2rEzodgPtgAY=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 adultscore=0 malwarescore=0 spamscore=0
 clxscore=1015 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612100038

--Q3OjxRQ7virXqZ+d
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

> Define the binding for the MSIGEN interrupt controller present in the
> Toshiba TC9564 SoC.
>=20
> Co-developed-by: Daniel Thompson <daniel@riscstar.com>
> Signed-off-by: Daniel Thompson <daniel@riscstar.com>
> Signed-off-by: Alex Elder <elder@riscstar.com>

Reviewed-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>

> ---
>  .../toshiba,tc9564-msigen.yaml                | 71 +++++++++++++++++++
>  MAINTAINERS                                   |  7 ++
>  2 files changed, 78 insertions(+)
>  create mode 100644 Documentation/devicetree/bindings/interrupt-controlle=
r/toshiba,tc9564-msigen.yaml
>=20
> diff --git a/Documentation/devicetree/bindings/interrupt-controller/toshi=
ba,tc9564-msigen.yaml b/Documentation/devicetree/bindings/interrupt-control=
ler/toshiba,tc9564-msigen.yaml
> new file mode 100644
> index 0000000000000..fa427a5b46709
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/interrupt-controller/toshiba,tc95=
64-msigen.yaml
> @@ -0,0 +1,71 @@
> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
> +%YAML 1.2
> +---
> +$id: http://devicetree.org/schemas/interrupt-controller/toshiba,tc9564-m=
sigen.yaml#
> +$schema: http://devicetree.org/meta-schemas/core.yaml#
> +
> +title: Toshiba TC9564 MSIGEN Interrupt Controller
> +
> +maintainers:
> +  - Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
> +  - Daniel Thompson < <danielt@kernel.org>
> +  - Alex Elder <elder@kernel.org>
> +
> +description: >
> +  The Toshiba TC9564 is an SoC accessed by a host system through the
> +  upstream PCIe port on the PCIe switch it implements.  The chip includes
> +  an embedded PCIe endpoint with two PCI functions that provide access
> +  to various peripherals within the SoC via their BARs.  The peripherals
> +  include an interrupt controller associated with each PCI function.
> +
> +  The TC9564 MSIGEN (MSI Generator) implements an interrupt controller
> +  with 23 hardware interrupt lines.  It aggregates these internal
> +  interrupt signals and delivers them as PCIe MSIs to the host.  Each
> +  PCIe function has an MSIGEN instance.
> +
> +  Each MSIGEN uses a gated clock and reset line.  These are provided
> +  by the clock and reset controllers internal to the TC9564.
> +
> +allOf:
> +  - $ref: /schemas/interrupt-controller.yaml#
> +
> +properties:
> +  compatible:
> +    const: toshiba,tc9564-msigen
> +
> +  reg:
> +    maxItems: 1
> +
> +  interrupt-controller: true
> +
> +  '#interrupt-cells':
> +    const: 1
> +
> +  clocks:
> +    maxItems: 1
> +    description: Gated clock from the TC9564 clock controller
> +
> +  resets:
> +    maxItems: 1
> +    description: Reset signal from the TC9564 reset controller
> +
> +required:
> +  - compatible
> +  - reg
> +  - interrupt-controller
> +  - '#interrupt-cells'
> +  - clocks
> +  - resets
> +
> +additionalProperties: false
> +
> +examples:
> +  - |
> +    interrupt-controller@f000 {
> +        compatible =3D "toshiba,tc9564-msigen";
> +        reg =3D <0xf000 0x100>;
> +        interrupt-controller;
> +        #interrupt-cells =3D <1>;
> +        clocks =3D <&tc9564_clock0 2>;
> +        resets =3D <&tc9564_clock0 0>;
> +    };
> diff --git a/MAINTAINERS b/MAINTAINERS
> index f6574caff6e43..9c0dc4d77bd46 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -28886,6 +28886,13 @@ F:	Documentation/devicetree/bindings/clock/toshi=
ba,tc9564-clock.yaml
>  F:	drivers/clk/clk-tc9564.c
>  F:	include/dt-bindings/clock/toshiba,tc9564.h
> =20
> +TOSHIBA TC9564 MSIGEN DRIVER
> +M:	Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
> +M:	Daniel Thompson <danielt@kernel.org>
> +M:	Alex Elder <elder@kernel.org>
> +S:	Maintained
> +F:	Documentation/devicetree/bindings/interrupt-controller/toshiba,tc9564=
-msigen.yaml
> +
>  TOSHIBA TC9564 PCI DRIVER
>  M:	Alex Elder <elder@kernel.org>
>  M:	Daniel Thompson <danielt@kernel.org>
> --=20
> 2.53.0
>=20

--Q3OjxRQ7virXqZ+d
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTquNwa3Txd3rGGn7Y6cBh0uS2trAUCaxp0CAAKCRA6cBh0uS2t
rJQ6AQDg+9l34AejbAdQS+CIwf6/QQisetHlQMXtQPUq3diCKAD+LgtwUNZBkq/s
LsSBgFykcC7MeoxB5nt05o3MRBftKgQ=
=mUqA
-----END PGP SIGNATURE-----

--Q3OjxRQ7virXqZ+d--
