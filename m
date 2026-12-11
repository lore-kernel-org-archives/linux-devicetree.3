Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796986534;
	b=yAY8zs5eg3TZYFEEGBIXYVGA+fXqsC4DDpxIA1Hv5YHMAZklCqbVnY3MMgGpiYEuNvMx
	 rDB2xSIH9MS4yim0KcZiobWc700G0X+TNqcqi6/wlrrLhLdaAk44T5HUIrVwvBs4OUaqS
	 fB0ws3CkZoRqQSZDE6HGeOxocCUjXW+TVdX7da4C1wgDhL/YML6hiSbPcoFqSsuBLN4ts
	 r9JjepkiZNxFpPCg2Q6ctdsA2vQO6XQkqr4vqBnjgO0Bpks5Y2k5evQDHbU5Vie9pOVFH
	 Lh8LuXIuEmWSqGOTWTXktXEUSR7zPfND7ie/uXAK0d/nwTIx0wM+mSnCR8ViOtaPr+w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796986534;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=RiBHLq1dAkUXoeM6NGUO8OlW8sstwZuFwbKbULixLbg=;
	b=k0P9BA7zCCXMVVIrQPT01dVYyyiC5fKhm/DCDVpz3PEDMMyI2QCoqM5FEc7VrL3NnBMn
	 ENwPBYWXisseZkmhmoDaGqEW5hLJtAmoS1JfFtzn+HO+9HIXHme2zBNI3+MkbsY6x6080
	 4ig1R1XEYimWIIv4nDPvYRs0lIpm7VEuBESTAJVqRdNFhARgxtcbkAyNH2eaBlNOXk/AI
	 aFZFeKwYtF1GC9RR3nFxip+H/+RE6NpCX4tlLcmanBUYYGy/4Ve1nT0PRxxosSsI4QchK
	 dXCCM8qIWd14JdXRd0ohNBF7wNpH99fT6Q4o48Z9w+3VPbMs9EAoPADPb9lvO5715bw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=N0m1g8F5;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WIph2gaI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C99B606A327
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 10:55:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C99B606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=N0m1g8F5;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WIph2gaI
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pV4u3513050
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 10:55:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	RiBHLq1dAkUXoeM6NGUO8OlW8sstwZuFwbKbULixLbg=; b=N0m1g8F5phBc6nMp
	ajOP1/Gu+TB2FJOhPMBeerDMvr77s2tkkGJOYWLgZFqUN+393FewQElt9/TMgOp4
	NY8V4n64tOuKTAG4ckYV6lSk820Jh2pHdypc98Db4QZSP/w7+9gx5Fs9jQQoemts
	rJVtRTerVMgJqJlOAa20LVusqdZlVItv7sECDKREVvbgMkaRJED6tLJ42f1M2Hse
	KGaXg6FuWf45I2W5Wyx2fm7ejIm45K+LqGlXPI48x5tC8b1DOKwsbUS8jVaWoaMm
	wzps/NwNg/5Pco/0knnJY7EP/X3/FrIVpDEpfYTLgR3+d6nN+TEXEChUXQ7ODmwG
	duGAIA==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg2hday34-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 10:55:32 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8b930598cf0so1724176b3a.1
        for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 02:55:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796986531; cv=none;
        d=google.com; s=arc-20260327;
        b=lgk89Ce1mKbNHxTNjCtTHrWjAvejrod/t9pE5h+g9xSUShMqcH5AsIaXTYqlU5pZBr
         K36bhQlDgjhb0eUbah0OKUkK9IBlKDZSwVx+7/7G+Z9ZQid10jb9ewj2itW5OgB1+XIr
         9cYTM2zyCz0tYTi8Vp8oPNmN9JGB/aXq2v1Vb76Kg6TGusc4/g8EbkEc03x164Tylihd
         BIF9fLTnAH7JEi0Yh//IkPbRsKsj/XDJRS6IbYHZ1tXcgZQXudtGR2dFBl/YmkgDUza/
         c2TQzJegzkT3zK1nquzgP0C2RKoKj41cI+h01vuvE3fdQWa1xjcy7d3B1aOWtVNy+mOA
         zY2Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=RiBHLq1dAkUXoeM6NGUO8OlW8sstwZuFwbKbULixLbg=;
        fh=fN8InOXf1rhXlYpYonFW2p4Zmtwp4B/99hTZYPGVkCM=;
        b=pdO9aVk7F68z+866uWz1vX970Xcg0E+4b87ruFYIR9G/K24LXtgNnDZJuet74ufbBq
         DbBRoZyexcMb/gZmF1oq92KJRi8TGLCqRxWI6mGhizf5z/EdigFdpPSexxGbCjq0ZnRZ
         2ry7/GfuU8ouSIMJYIXTOXPE2JA3PylbcLX00IbOPF9tXpIoUvEB2jYRw65EmYuHLDbv
         Lm3oo219QH+3T1cFt+fRVmgOnQI0HiSubmBL1/O34m2QFUX5axesEraAaYhlcxamKG3L
         1YMZwuymoCVo44h2dQG+6V/Y8ltaV1KxBNNToPU1CNW42hd5wQDL0erMoLXYrNk431ty
         L0Rw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796986531; x=1797591331; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=RiBHLq1dAkUXoeM6NGUO8OlW8sstwZuFwbKbULixLbg=;
        b=WIph2gaICBfbgA+Ggk4nKTMr2GAIZ55VG01DbUvmHNhy++kt1O48aFjHyaxNcYJALW
         82e8dTo9HAtm+2wjGjUXpqUU6o3Tq76e/r64MjKRkbw1zU//MHW7Xl7nut4wSTiIbdcb
         xfqPxPAbAtNv7taAkKwxRPfWIL3Siihvn3eWU6OCclb4vqRBWly5iXcTxMW/ZsopDLfg
         Xc4bSVDxRueeO2OyVlx34kz0jnwo6+jsecLRrKntBVdIWt8ZY+5xqFlf1RjCHlNm0pKH
         k/l5ckiSW/M4kOI5UZLtO6Kif1bZJDtbqIFDd1NC7LNOC847PKQaX8j2Nzyzq+3I9XoE
         vHSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796986531; x=1797591331;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RiBHLq1dAkUXoeM6NGUO8OlW8sstwZuFwbKbULixLbg=;
        b=UdUhjxfJgdoe8niakT5JT1YI2HEoN1NTx2XrHec8JNIXi4KbEYyaBw7Y6cdVSw+x7G
         UURcmCHcd9DwJk041oVe03Ac91DpaOQKS4AEvWkG88MRKi7HQzmMJjIBN1eAXzSp6PUV
         cCEqE2dhpGp1MJmiKEXMvbN2jnASrgoH7SCEWw/xFcvN5h+z8NglX6q9pDo80RPnCfnH
         8Dgk89E4r3rx/dZ95AcapdxaBURsra3k1DoQ2R5kYBtUXDEzT1s2jkioYlS5KB/0slly
         SEq0UPNTBvqF3pwdh4AfGHVdhJ8cAE89Yudqsut03Pr5hrtezz3rAXBWHRzr1nAGSvAt
         wM/Q==
X-Forwarded-Encrypted: i=1; AL+hErHq/EmwYN0qZIXFCS+F2QeVbOAQhW4H4F9WibyQSwKbCH+FqCoxCiUq19wWSbiMgbU8/7e0whQSpFkc@vger.kernel.org
X-Gm-Message-State: AB4q+uFZxwcOUSYJUCg4iFTFBTaD4a99+2p4xIwdLFnBbltrn+Uv1cWt
	+lHU2pxayhJ2kPe9M54LZmZWBoIBq0ORmEKcPnpMcMP0jaemn7/wck9ta280es2XS5cwgAgq+co
	3hCQoeGkvJCvwRCl7e0NRuB+kH5WpQ3DnCyWE+P1vH3xY5CA3X2m7vxv8NviThhrfXSYuqoCs/Y
	UbXyZSdmV3e7m9Ty9D2EtfF/M9EalIrq11SCso/mo=
X-Gm-Gg: AZFdTZfY5A22EZcqbWCINVxgdTOsWfXG241M4rO6seqgypIS7to2cddp+TpogEGBcwR
	a4AW5eP1vuhQEUUPw6brC8jCv3HFYgTeP8AxMHaMPrDCCFmc07UeAzK2veQ/NiYFp7dLL8q7wdI
	BMrIdGuGY4XWx+WtIcCrRWTZ9tdg4J6fFQvzmiWc+WS9EZslPme0NJwCbwu3L+LRpj8d/L
X-Received: by 2002:a17:902:d4c3:b0:2f0:9d08:7add with SMTP id d9443c01a7336-2f47bb1e15bmr25088605ad.58.1796986531149;
        Fri, 11 Dec 2026 02:55:31 -0800 (PST)
X-Received: by 2002:a17:902:d4c3:b0:2f0:9d08:7add with SMTP id
 d9443c01a7336-2f47bb1e15bmr25088395ad.58.1796986530657; Fri, 11 Dec 2026
 02:55:30 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261125000349.3385325-1-briannorris@chromium.org>
 <20261124160343.v2.3.I42273470eab028b2ae2e128d338783b5bdcb4e55@changeid>
 <CAPx+jO_Pjjqu3usy1XczyvMOH-Q+tgkZZF5xfTBpxFDJsAAgiA@mail.gmail.com> <axsFEJe0WMpfkRtH@google.com>
In-Reply-To: <axsFEJe0WMpfkRtH@google.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 11:55:19 +0100
X-Gm-Features: Aa3M54oLVNcUKyEZcbqrCIF-gI-kDrw8SdVkZltS2RlPe6WwkpsVnE2aMb_BOh8
Message-ID: <CAPx+jO_n4JfHynP982fyUNq32m=HFnzo-6biweDZtCnkPWqc8w@mail.gmail.com>
Subject: Re: [PATCH v2 3/9] pmdomain: google: Add CPM power-domain driver
To: Brian Norris <briannorris@chromium.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Thomas Gleixner <tglx@kernel.org>, Ulf Hansson <ulfh@kernel.org>,
        Philipp Zabel <p.zabel@pengutronix.de>,
        Peter Griffin <peter.griffin@linaro.org>,
        Tudor Ambarus <tudor.ambarus@linaro.org>,
        =?UTF-8?Q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>,
        linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
        Radu Rendec <radu@rendec.net>,
        =?UTF-8?Q?Jakub_G=C5=82owacki?= <jglow@google.com>,
        linux-clk@vger.kernel.org, Douglas Anderson <dianders@chromium.org>,
        devicetree@vger.kernel.org, linux-pm@vger.kernel.org,
        Mariano Marciello <mmarciello@google.com>, google-soc@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-GUID: Xkm6jD_88RlI8Y2A1UldbtNM-s6lvFV_
X-Authority-Analysis: v=2.4 cv=RYUFmFtv c=1 sm=1 tr=0 ts=6b1bd6a4 cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=gowsoOTTUOVcmtlkKump:22 a=cm27Pg_UAAAA:8 a=fzzUT357UHJ9MZPZUBsA:9
 a=QEXdDO2ut3YA:10 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-ORIG-GUID: Xkm6jD_88RlI8Y2A1UldbtNM-s6lvFV_
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA0MyBTYWx0ZWRfX8Lgh+715Y6vv
 FfUN31CMQ7Fdn5MEVeouX4C3Er3bM1Y/+iPvYZ+f9aeSdm//ztJ5Kj17IXKyPMuT0iJQhGdzd0d
 +1iUpGkU+oWjcr9eB9gw0/pI6/4XXfyVGOR2kVpRKGbJ2gEzf375OH9jcF7/grbujRZP2Qt5xR8
 9MOj5l8GY/9niDOmdp1asEpvE5eKYs7FSxfnQgAhqqXJIOt98KEiUY8zi/6oAd6kS9tfJo/XGwA
 mYog6MWP2eiyyAnihd1D6IVT1Wo0WSBtTiye1lu+kt9MNCw9561oOv3ks5F+nuJi7aX51eCkH+D
 EZnlU7xQL0MTPShLn7CF0QX/QXo0jVJ4lm6ZrSjOwthBp3xVVAEvWYbQl6pQbDMdFxrZA3EO1ke
 Gj+H6G4NpWbzU4ODZ36QHBGrdVShO8q9p5VJih3oeTn1zQRuerJ0twvjWl5bdHCTQVVMNxU0umM
 Tn6c6KfInrzyiGka67Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA0MyBTYWx0ZWRfX0Zq5Na/AxOi/
 5kRvd2NSXgWYUBWu7x60izcvrJ68wTSMeXBny9xAi5AyCS2EolSWyZDde0AA731Q0ccIkGughWw
 Di/YEl9hpjAs6fjf9gf4QhWVAekA/64=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 malwarescore=0 bulkscore=0 clxscore=1015
 impostorscore=0 adultscore=0 suspectscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110043

On Thu, Dec 10, 2026 at 9:01=E2=80=AFPM Brian Norris <briannorris@chromium.=
org> wrote:
>
> Hi Ulf,
>
> On Thu, Dec 10, 2026 at 03:58:20PM +0100, Ulf Hansson wrote:
> > On Wed, Nov 25, 2026 at 1:07=E2=80=AFAM Brian Norris <briannorris@chrom=
ium.org> wrote:
> > >
> > > The Central Power Manager (CPM) is a co-processor on the Google Tenso=
r
> > > SoCs, as used on Pixel phones. Among other features, CPM manages most=
 of
> > > the power domains on these SoCs. We talk to the CPM over a pair of
> > > mailboxes, and we hide many of these details beneath a
> > > cpm_send_message() API.
> > >
> > > Tensor SoCs consist of various regions called Subsystem Wrappers
> > > (SSWRP). SSWRPs and their sub-domains can be powered on and off by
> > > interfacing with the Local Power and Clock Manager (LPCM) associated
> > > with each SSWRP. Thus, the power-domain mapping tends to consist of a
> > > "LPCM ID" (the SSWRP) and a "subdomain ID", although the mappings are
> > > complicated enough we simply expose a single "power domain ID" in the
> > > device tree binding, and figure out the rest of the details by per-So=
C
> > > tables.
> > >
> > > Most of the complexity in this driver is in the hardware tables, and =
the
> > > mappings between domains.
> > >
> > > Because it may be useful both for reviewers familiar with the downstr=
eam
> > > Linux support for these devices, or for future developers looking at
> > > adapting/improving/adding further features later on, it's worth notin=
g
> > > some major deviations from the downstream drivers:
> > >
> > >  * Use auxiliary_bus. The whole CPM-interface structure was reworked =
for
> > >    upstream Linux, so rather than a bunch of DT nodes and platform
> > >    devices, most/all CPM services are simply instantiated as auxiliar=
y
> > >    devices from the CPM driver, and share the same CPM DT node.
> > >
> > >  * As a corollary to the DT restructuring: we eliminate the use of
> > >    per-domain DT nodes. Downstream DTs would describe each power doma=
in
> > >    as its own node (with #power-domain-cells =3D <0>), and a variety =
of
> > >    custom DT properties ("irq-safe", "always-on"). These are all enco=
ded
> > >    in the driver's per-SoC tables instead, and devices simply use a
> > >    single cell (power domain ID) to refer to which domain they use.
> > >
> > >  * Use devm more heavily
> > >
> > >  * Drop 'no-auto-resume' feature. This was a Pixel optimization to av=
oid
> > >    excessive power-on latency during system resume. It required unsou=
nd
> > >    overrides to basic genpd functionality. I assume it should be
> > >    replaced by more aggressive use of direct-complete eventually.
> > >
> > >  * Drop CPM_LGA_LSIO_S_CLI_GPIO_IRQ_SAFE_ID,
> > >    CPM_LGA_LSIO_N_CLI_GPIO_IRQ_SAFE_ID, and
> > >    CPM_LGA_LSIO_E_CLI_GPIO_IRQ_SAFE_ID. They were not actually used
> > >    downstream.
> > >
> > >  * Drop debugfs test helpers
> > >
> > >  * Replace a downstream "GENPD_FLAG_ALWAYS_ON" (but only during syste=
m
> > >    suspend) feature with simply applying GENPD_FLAG_ACTIVE_WAKEUP to =
the
> > >    SSWRP_AOC domain. This domain is for an "Always On Compute" subsys=
tem
> > >    on the SoC, but it also can be powered off temporarily for reset o=
r
> > >    similar. Any drivers for this component should simply manage its
> > >    wakeup status properly, to ensure it stays "on" in the appropriate
> > >    system suspend states.
> > >
> > > Signed-off-by: Brian Norris <briannorris@chromium.org>
> > > ---
> > >
> > > Changes in v2:
> > >  * Move pmdomain per-SoC info from .h to .c file
> > >  * Remove custom pmdomain debugfs 'state' (get/set on/off) file
> > >  * Restructure pmdomain SoC tables for simplicity and readability
> > >  * adapt to cpm_* interface changes (devm_cpm_register_rx_callback(),
> > >    ...)
>
>
> > > diff --git a/drivers/pmdomain/google/cpm-power-lga.c b/drivers/pmdoma=
in/google/cpm-power-lga.c
> > > new file mode 100644
> >
> > [...]
> >
> > > +static const struct cpm_power_domain_desc lga_pm_domains[] =3D {
> > > +       [PD_SSWRP_AOC] =3D {
> > > +               .name =3D "sswrp-aoc-pd",
> > > +               .type =3D CPM_PD_LPB,
> > > +               .lpb_id =3D LPB_ID_AOC,
> > > +               .flags =3D GENPD_FLAG_ACTIVE_WAKEUP,
> > > +               .on_at_init =3D true,
> > > +       },
> > > +       [PD_AOC_CORE] =3D {
> > > +               .name =3D "aoc-core-pd",
> > > +               .type =3D CPM_PD_LPCM,
> > > +               .lpcm_id =3D LPCM_GENPD_SSWRP_AOC,
> > > +               .subdomain_id =3D SUB_AOC_CORE,
> > > +               .on_at_init =3D true,
> > > +               .parent_id =3D PD_SSWRP_AOC,
> >
> > I think it's better to model the PM domain hierarchy properly with
> > separate PM domains/genpds.
>
> To be clear, I think I'm already doing this? See how cpm-power.c
> registers all domains (pm_genpd_init()) and then for those with
> .parent_id, locates the proper parent and calls
> pm_genpd_add_subdomain().
>
> > Moreover, we have generic power domain DT
> > bindings to use to describe parent/childs domains, I think it would be
> > better to use them rather than hard coding them here.
>
> May I ask: why? It feels like this complicates things (see below), and
> I'm not sure where it really reduces hard coding or makes things more
> flexible -- we need fairly large tables of fixed per-SoC details in
> either case, but now we need to split them across DT and driver, and
> avoid any mismatches.
>
> Is the main advantage in utilizing shared registration code (at the
> expense of a more complex DT binding)?

By describing them in DT, we can allow fw_devlink to see them and all
that comes with it.

>
> > Please see the power-domains-child-ids DT property along with the
> > genpd of helper function of_genpd_add_child_ids().
>
> I'm not sure if I understand your full suggestion, so I'd like to map
> out what I'm interpreting, and see whether the implications make sense.
>
> For the DT: it currently looks like:
>
>         cpm: power-controller {
>                 compatible =3D "google,lga-cpm";
>                 #power-domain-cells =3D <1>;
>                 #clock-cells =3D <1>;
>                 ...
>                 // potentially future additions, where CPM may control
>                 // an external PMIC or other components:
>                 pmic {
>                         ...
>                         regulators { ... };
>                         ...
>                 };
>         };
>
> I think you're essentially requesting:
>
>         cpm: system-controller {
>                 compatible =3D "google,lga-cpm";
>                 #clock-cells =3D <1>;
>                 ...
>                 cpm_pd: power-controller {
>                         // does this need its own 'compatible' ?
>
>                         #power-domain-cells =3D <1>;
>                         power-domains =3D <&cpm_pd PD_SSWRP_AOC>, /* ~21 =
more entries */ ...;
>                         power-domains-child-ids =3D <PD_AOC_CORE>, /* ~21=
 more entries */ ...;
>                 };

No, this looks awkward. The node has a cyclic dependency to itself.

Instead, the "cpm: system-controller" is probably the correct place to
specify the parent domain with a #power-domain-cells =3D <1>.

Then for the child power domains, a child node in DT should be used.
Along the lines of:

cpm_pd_child: power-controller {
      #power-domain-cells =3D <1>;
      power-domains =3D <&cpm PD_SSWRP_AOC>, /* ~21 more entries */ ...;
      power-domains-child-ids =3D <PD_AOC_CORE>, /* ~21 more entries */ ...=
;
};

>
>                 // potentially future additions, where CPM may control
>                 // an external PMIC or other components:
>                 pmic {
>                         ...
>                 };
>         };
>
> Notably, this requires a new node because I do not want 'cpm' to have
> its own 'power-domains' property -- doing so would create ambiguity for
> the other functions within this multi-device (i.e., it would appear to
> be describing domains that should also attach to the clock controller,
> reset controller, irqchip, ...).

Not sure what the problem is with that. We have plenty of cases where
a device node represents a provider of multiple types (clks,
power-domain, reset, etc).

In many of those case, it also make sense to spin of an auxiliary
device/driver per provider type from the parent platform driver.
Except that it makes sense from high level point of view, it also
allows us to put the clock driver in the clock subsystem and the
power-domain driver in pmdomain subsystem, for example. You should
probably do that here as well, if it makes sense of course.

>
> Is this structure what you're looking for?
>
> If so:
>
> This adds a little complication to clock handling. CPM clocks have a
> dependency on power domains. This is easily expressed today, where
> clocks come from the same 'cpm' node and can simply look up their known
> firmware-ID -> PD-ID mapping directly on the same node. Now, they need
> to find the 'cpm_pd' subnode for this. Doable, but would require
> teaching multiple drivers to memorize the 'power-controller' subnode
> name or some similar scheme. Is this what you'd like to see?
>
> (Or alternatives that seem worse: expose each clock as its own node,
> solely to attach 'power-domains' properties to them.)
>
> For of_genpd_add_child_ids(): because these will be self-referential /
> intra-provider children, it requires that we expose PDs
> (of_genpd_add_provider_onecell()) before linking the parents properly
> (of_genpd_add_child_ids()). That seems dangerous, and a regression from
> the current driver proposal. (We could possibly special-case
> 'parent_args.np =3D=3D np', but this gets messy if you start assuming
> genpd_xlate_onecell()... If I'm going this route, I'll see if I can fix
> this.)
>
> Let me know your thoughts, and I can try to prep v3.

See above.

Kind regards
Uffe
