Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796119555;
	b=wMQ1RkrtJ3Hfw77iPl+MaicUtRNrKosqPvwc/EmUTbvINyrrnaIRvfM1Mb8WXrfLbuUK
	 uYObjdPxyJ0ZLVRDQabjkz3NvAWtpgs3v7yAut04DbdT+fVgq4BRLbK+yAqLYDJ2+8uQQ
	 2g5T4ubL0Yrxpbhz5qnZGxaQGU5/4gg2A8/vwCWEjL2r17a8LUBy9ScRO4wbzX4ltr/qN
	 KIUszDDI3t6iC28imf8H15mm0DVzJb6bgxno/jjjhHNzHLCwHRYTYkyQOSA7QZYHtxQl5
	 +ifO/By95ui5NO8GG7nZaBH2Xrt6IGJ+/QtCI9rjK4QQ8Pk8hTMlXCuN7oG6HYleiuw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796119555;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=KT5QDsBFDmKHd2GMLPLr2UvyvFj5z29OKczGhSIgZkw=;
	b=fWAbId2qM85MKO5qHAplrBOzCeyutwmyzSc//2v87nzAKyNooAwPmsoI4K//ky34+/tx
	 nwUB0EjAyo3d5AK3l1j360gQkkLEkJKD+oncYvhHkGm0Ov+9TYbeY1WhMDDMmXFMq7LU6
	 gURXKCK/fFEaGSSJEnLA+Uk6NMIM+v2WcdYHfHnZ58EzeNgqRhazU9TDbWxlsnt21QJo4
	 rqOEdyaNLGtBAVx6L1OiaR5P5MiOzXRgpniRNCFhJr1DbkaQvXOTp7YMP5lbuJs+tgZqm
	 m68mD2+uOjeBZCoFIRwxbX45GEYs6Y3EMlt+B5WBEvJFb2ceb4ptFsTlsh2WVX0Jbiw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ae74F0IU;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XN+sUYJu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BC42606A329
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 10:05:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4BC42606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ae74F0IU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XN+sUYJu
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B184Hre2580267
	for <devicetree@vger.kernel.org>; Tue, 1 Dec 2026 10:05:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	KT5QDsBFDmKHd2GMLPLr2UvyvFj5z29OKczGhSIgZkw=; b=ae74F0IU0GMJsShd
	Td/RcFX49WcSvOD2UKlWk82xO28G8ogWu/s4zA99tWy/K59YlO+V2yCgHj4RiK+u
	zgleeh7nVyox4SjjQRmv/nJ5uwFR+EPSslsDNiHjeezH99i/uFeugjRDXBEg3N5/
	FDZuK5CBEN4lnk4PZjF3aUgsnLBFRJ82Eikx+mQPP0cC/+4tbHLlJNk3qKOucExc
	f5iCN5334Su7JEtGGp/gpJy6v1uZhCB1bYaefWogroFVNeZ4NYhvL+iy+Ezj5doX
	r8PGnruSNuWd0+IItVyTxujM+LIaYd8AaPCAV/BsCmQ/18VjvX7L7OxzXECJWaX7
	np7Lyw==
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com [209.85.215.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9cd3kvem-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 10:05:54 +0000 (GMT)
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-cde75c957a7so6825498a12.0
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 02:05:53 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796119553; cv=none;
        d=google.com; s=arc-20260327;
        b=mAbsfJWHU82jd+T9bhyPt/2vnGQQ+KorkGpRwVIGPGdGcthCtUTVrXKw37UWrJ2Rwg
         ayGvJ7aVSkP4Cnc+VKt1CPAIy1xeZHMRneHVRMug/hytJIE67jriQoVFzgS1A/x4nWfx
         FUgT74zc6H2uYA330RkOz3o2+ljEsGcHYPPf0Hwl4Vz74MKfJrU9kMqTxr8xDB912YAW
         XAXPhvp/scAwZdrVAfANdv490/UPxGza3zAuSSD/563FKpOZnppIZLA1LUlnB5AOIaz4
         mdMK8aJLGzlYmbC4w6TPvcPKk8IdonV01fvXY5D6RaAl5Gnpr3UAP2qhh4QquLc561oC
         dPJQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=KT5QDsBFDmKHd2GMLPLr2UvyvFj5z29OKczGhSIgZkw=;
        fh=UhZrrrrmP/QRutxeGIzDtzo4LvVhieOopmOoJj68m0I=;
        b=nxd+cxvvU9P5zqHx3IjL41pX2XhesHFZ7qAoZYiFHQT9N15qeG4bRNWXWFk079TR/9
         GiypGHmdwjqqpkV45Ww4XvGPdMNOzDeTECYgBdGbXEC9kcVOUBMit32uWDrqEP5aMbyZ
         +4n7Mx7nt5BHqyfg3RBlzoovzMpjylWXKgKp0OT3i2YIMGGyw3AreWcvdWAaVqaHJN5d
         i5dmSlyF1FfcQ/X4gUvz66seEPZq/PIm3oGUaHbcGcV9BgPv25zDWzBrM+E+sYmh3G4T
         B7gn0UVF24bbzQS6T7Rwn5CjUSsh9gdXcR0ohf5QjX5SRWFXqu5kS8wlXg+TSDbWkK+K
         gYBw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796119553; x=1796724353; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=KT5QDsBFDmKHd2GMLPLr2UvyvFj5z29OKczGhSIgZkw=;
        b=XN+sUYJullcrBsKZZWRQk6NN5xVKKIqcOd/ZLoRFYGjBrt8b1DQ2ORJ4NBKpvKhgio
         YN33GJQjnxF12VXphpslR8oNIqDvW98K+rdm7KAYjuwGk9T9EEipASaK8uUUFr4ErD5t
         E7W/V2uawOXIWGhOS586QO8AM4jtlFknPiTK9/Wn/Yb6yVmWEHeMhDx/xwhb6bkZcNa+
         1+HiLTbXpep/TWdP1iP4d8lutyhlj43CTSW6GfgEgDpuQt7EOHMmX1NxaIv+Vrbg7VU0
         g4gnwDSgabHmrxmst9S3cwTSTwLABNdpM9DeP3IP/7rhwQ0aYsiF4Wlb+Q4MI1rESXoV
         7tWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796119553; x=1796724353;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KT5QDsBFDmKHd2GMLPLr2UvyvFj5z29OKczGhSIgZkw=;
        b=YcySh2FMdq/bMHG62UyEXZW+W1APedbrunhxjMT/aT9x+CDtbnF4F1pGZGspd4bIO8
         lzorHSyC1kW4DHIJsa5Vw0ie/ccJuN/b+dLXEmMyzkDUvCG/fkIUFAF9VpDZbbQ97Q6c
         YPundXVPdSNmpUv+AOG7g/8vOe+xHYlDCd+5nT+4FEIxfQxbLmywMcvxi13vCzDnQTua
         zLK+mS73n6uLXC74OZ9ZD4XlnFAcNiEYSauU5bSUB8CJwDAK+SIQKvejW3+EBt0zuPeI
         OIAGmkgbBQO6C4dsQ2J7WD7522oiK7A08im72Yb5hfkWlOJAJ3GVAFuR90yYeJfdSDDE
         hP5w==
X-Forwarded-Encrypted: i=1; AL+hErGObjDybjX0LsinpQCv/C4WJghp1AcM0vLLEifObsEiXd9sx0D6LlFeKQw0VdE9UwBY6km9U98EP7BO@vger.kernel.org
X-Gm-Message-State: APuU4Z/wafQqQEujtH0nViY9qqvRcAws4wxclXXecRgGn9RA9WHiiIQf
	MvVV+tNarGa521LH8AU4pLabdluTG1mAGJGaVTeYO5bfErdiKebExFTq0r0A4uhWEqe+XT5GAZD
	TkZn39+rAC3sau5bHRu3I0kTTqArPEgsy0BbAiMt58q8pkS5KBSL4YB+A8GWhhcBr+a4ERoQR2a
	E98qxUErAYxBpKpz0977ifga1EkNn/xGGNZiSltJ8=
X-Gm-Gg: AZFdTZd9/At6O5tufNhBU4er/k5r7k0bK4rsksG74KKk2ow2q6yZLKnB3PdCZOHr0eA
	HrjzOSmivd51RV+UBCOOR1pnXD2HxCqviH8ffyq9SHRLjHMmYWgrh9YikzlSNO9FMnf+x9szaDk
	eac7nnSyuMqVtD4B9piclwH2pEBjZQW5CtJp1/5dpm3sGcFcL0HFcUELH//w==
X-Received: by 2002:a17:90b:4a4f:b0:3a0:cca0:4a8c with SMTP id 98e67ed59e1d1-3b41c8e0c68mr25156803a91.7.1796119552912;
        Tue, 01 Dec 2026 02:05:52 -0800 (PST)
X-Received: by 2002:a17:90b:4a4f:b0:3a0:cca0:4a8c with SMTP id
 98e67ed59e1d1-3b41c8e0c68mr25156795a91.7.1796119552468; Tue, 01 Dec 2026
 02:05:52 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261127181958.113639-1-patrick.delaunay@foss.st.com> <20261127191823.v2.1.If3d55e03486413ca40ac73f9bf07046e76a00f0a@changeid>
In-Reply-To: <20261127191823.v2.1.If3d55e03486413ca40ac73f9bf07046e76a00f0a@changeid>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 11:05:40 +0100
X-Gm-Features: Aa3M54ouNjmFGwqbr-il9mQFyUpzEfm7rSpJHoAxgr5h3UgKvyXdEYu8F5MvuDg
Message-ID: <CAPx+jO-=eRP0EpVMSEoNchh6mTOXSb+jdAN4Obm2cmDO_VAQ=A@mail.gmail.com>
Subject: Re: [PATCH v2 1/7] dt-bindings: power: st: add STM32MP PM domain
To: Patrick Delaunay <patrick.delaunay@foss.st.com>
Cc: Ulf Hansson <ulfh@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        linux-pm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
        linux-stm32@st-md-mailman.stormreply.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-ORIG-GUID: uPe1VLFebyrbc3nJun51RWfCXT7YjE9a
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA0MCBTYWx0ZWRfXwyVni/ArRunF
 mUgmWkInmgTd4X+M6gyUQ+hY0TdDgtW21hWcNMmSRRmOsz8wqbfuVMePWt87tSeZOUUius2M5Iy
 yJIRRTZekI5+BRfrv+5mJeAg9nH3WDsOb244YzsDzAZ//MqfGlcksyQ5xXSthLaNr5yfsh/vmOR
 ibxAGKPSlR+lCsQVzJVDJ7kcKARguh7iPhS+Ncygie3UWyXwIs3dSJQFQltLyPykAw6FxdftsUP
 CrUsxUXTpF3peREviYgbQQjKTsaHx4RuRkFQ2dVG82vgZBCWs3cbn/lT3KEobvSt/HQNxI482ja
 EQc4yDjhuQHNrghciVtGDEvXF0tATigXr5sCmks2DUmX8NfvVvpBpMS6zODWSyjaCjugsR009lf
 0xP3johj6+GUWtgwFDuDGik/YT3R5yOzwO4M82XN4cAObjqIaKoJBhOzENq9ID+58GuZGSK47tp
 2pLuHYnV2wMy5GBGE4A==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA0MCBTYWx0ZWRfX0hm3jcEr6ZbB
 ABXSDA+kCP6/gXM+0AEl9g6JDIGQSrwzt1uJkL7a+8LpjK8POAoWkYogpcQaJ7eySPi7QxL6z4T
 cuYCIE+KoRoALggn+qFZDXEBIuHAnv0=
X-Proofpoint-GUID: uPe1VLFebyrbc3nJun51RWfCXT7YjE9a
X-Authority-Analysis: v=2.4 cv=HIhWhYtv c=1 sm=1 tr=0 ts=6b0e9c02 cx=c_pps
 a=rz3CxIlbcmazkYymdCej/Q==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=rJkE3RaqiGZ5pbrm-msn:22 a=gEfo2CItAAAA:8 a=8b9GpE9nAAAA:8
 a=AigpRn4E1MYvACxCfkoA:9 a=QEXdDO2ut3YA:10 a=bFCP_H2QrGi7Okbo017w:22
 a=sptkURWiP4Gy88Gu7hUp:22 a=T3LWEMljR5ZiDmsYVIUa:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 priorityscore=1501 malwarescore=0 bulkscore=0
 lowpriorityscore=0 spamscore=0 clxscore=1015 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010040

On Fri, Nov 27, 2026 at 7:20=E2=80=AFPM Patrick Delaunay
<patrick.delaunay@foss.st.com> wrote:
>
> Document the STM32MP D1 functional-dependency power domain.
>
> Some peripherals assigned to CPU1 rely on RCC clocks that are available
> only while the Cortex-A35 cluster is active. Model this dependency as
> a child of the PSCI cluster domain, which represents the PWR CPU domain
> powered from VDD_CPU.
>
> The D1 domain does not control a separate power switch. Device wakeup
> routing is handled separately through EXTI1 and the retention power
> domain.
>
> Signed-off-by: Patrick Delaunay <patrick.delaunay@foss.st.com>

For the record, this looks good to me. Let's see what the DT maintainers th=
ink.

Kind regards
Uffe

> ---
>
> Changes in v2:
> - update commit message
> - update binding description
> - move additionalProperties after required
> - rename "power-domain-d1" to generic name "power-controller"
> - remove "generic" in binding title
>
>  .../bindings/power/st,stm32mp-pm-domain.yaml  | 48 +++++++++++++++++++
>  1 file changed, 48 insertions(+)
>  create mode 100644 Documentation/devicetree/bindings/power/st,stm32mp-pm=
-domain.yaml
>
> diff --git a/Documentation/devicetree/bindings/power/st,stm32mp-pm-domain=
.yaml b/Documentation/devicetree/bindings/power/st,stm32mp-pm-domain.yaml
> new file mode 100644
> index 000000000000..b4118e1e5a38
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/power/st,stm32mp-pm-domain.yaml
> @@ -0,0 +1,48 @@
> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
> +%YAML 1.2
> +---
> +$id: http://devicetree.org/schemas/power/st,stm32mp-pm-domain.yaml#
> +$schema: http://devicetree.org/meta-schemas/core.yaml#
> +
> +title: STM32MP power domain
> +
> +maintainers:
> +  - Patrick Delaunay <patrick.delaunay@foss.st.com>
> +
> +allOf:
> +  - $ref: /schemas/power/power-domain.yaml#
> +
> +description: |
> +  The STM32MP SoCs contain a D1 domain for PWR and RCC, which defines th=
e
> +  devices assigned by RIFSC to CPU1, the Cortex A cluster powered by VDD=
_CPU.
> +  the devices in this domain are functional and clocked by RCC only when=
 the
> +  cluster domain is active, not in Idle state. The devices in this domai=
n are
> +  not powered by VDD_CPU and are wake-up capable in Stop1 low power mode=
s.
> +
> +  This power domain node represents this dependency (see PWR table
> +  "Functionalities depending on system operating mode").
> +
> +properties:
> +  compatible:
> +    const: st,stm32mp-pm-domain
> +
> +  '#power-domain-cells':
> +    const: 0
> +
> +  power-domains:
> +    maxItems: 1
> +
> +required:
> +  - compatible
> +  - '#power-domain-cells'
> +  - power-domains
> +
> +additionalProperties: false
> +
> +examples:
> +  - |
> +    power-controller {
> +      compatible =3D "st,stm32mp-pm-domain";
> +      #power-domain-cells =3D <0>;
> +      power-domains =3D <&cluster_pd>;
> +    };
> --
> 2.43.0
>
