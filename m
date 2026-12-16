Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797444495;
	b=I6NktEHb0PNKrrgruqE8OUN35mtzGbJnWBHl7lkCyQ48qhabVNayaXGVo7Qry2Fu6dhC
	 xV569YW2HndDidiVrudclk+1wLQH6jNxyUIAEtsmmUiiQiRj11DppyBaLumNX5AxGcSm7
	 tVX2D19zb1S/c30LptilQNEYRvSpYhI3PuAubsREvijR1a/uJPF66eAAh0d0bhirEuusU
	 45MLUZ0fToMZK3NzzpKrwlhdcar/NyLkGWAqpfmL/86YcHLj8lk9mL+TtGHk5fXjwg9iA
	 hR16JsKvhK7qJ0eD6hg2ESkAlLfUBf64teAzdSXTdVF/m1h/1aPnLwBzllxI7TOQLUA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444495;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=tO4Hl3Qmy1ezCk+DAx8GyKI+E6efFfuQwnN47TgVB4w=;
	b=l14POVjM6s9tHMQLHr6GJ76HhTsfWJsvobCznXXmRe4G2nCmaLKyTYWZyIfgT4uvzmXe
	 Pxjo+k7A9eGVWkPtJYwAj0vw/9X7aIfZdMhM429ZHAkUvtQJAzTvQqX11n4OA48UfFoNC
	 QrfNwODwOtCJY22LzHT01bQ1FDFhYv+NdHzz+peOs6QFCKZ/0tbgn+eeFkhmly93lbvMG
	 tVlQK1isOhj+Ex26lLYFKuH1fSRdCD7o9HRciNKQ8cvo+8JQarTpPpXzbF6SWf/EOF2bh
	 B9yE0hm50D7fjG626bfECuWl+piDsLOGoGEJxsRFxVXorx/LN0YYQZC7cZxq5dOUjrQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lhrI+WQh;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=A7Ay0FX+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D192606A320
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 18:08:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D192606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lhrI+WQh;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=A7Ay0FX+
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGFpIGp2594318
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 18:08:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	tO4Hl3Qmy1ezCk+DAx8GyKI+E6efFfuQwnN47TgVB4w=; b=lhrI+WQhMsE7fUxq
	XedTVj/2YN3d+WfO6Nd2RaEXlmrLtogUB2RPuKYozy0ampXt0pih0RGk5XrfZaBO
	wFEkX5Tez7CEEyqIe5JskjqnQvgUmSImoZvbybCIxwGRMxz+vBJy7UyaZksctv27
	3wF75thXgCpD+CTa+o8hCukgoxrOhprTG/5sUyest+f64rjjFuE9SLDO5Vc5whph
	WTAalJ8hQ10auUWmxuOYcfOZy3F0t5TlyLGWTIstTZT6aY90ti7M0rUKzIgvHg4Z
	L5CJp9bErBSuxOF7ie41pjtn4TlS42shKeG9XnC9KutzBVxo2fNMaBY3NE9aCz+k
	QIlW3A==
Received: from mail-ot1-f72.google.com (mail-ot1-f72.google.com [209.85.210.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkhhjkv1k-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 18:08:10 +0000 (GMT)
Received: by mail-ot1-f72.google.com with SMTP id 46e09a7af769-8642a91b400so3229328a34.3
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 10:08:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797444490; cv=none;
        d=google.com; s=arc-20260327;
        b=XVZWEJ5GE5OoC70V7uXCKc2O8r3bax/H6e9oV6N/u6D7kJKT3Je/DPhYkBZf6/hOTN
         DoE6qiHfYdj4g1rW10johTlmpzSwgqq215kpPHGnqAE2XPVF4312sG5tJTsoJurvswkl
         Da7DZ8Q1PqCwVV9McE/IETwGasRkmKjI5UiCbnDVLOY+HrEgazmYijeDbyWVINWZwBCU
         0FaYa5OdvPbiQ+nBqD5F0YOGMJpaYrVTq9u6hQrgCpUq6Yk2ESFAcpJRCV3+MZT4k7zd
         Tv6N0V2WZhgEus6wapeKAJlTE7NxT/0N3yfFPbRjdPQdt+QBwbx+6WY/TIkYENhBGDFs
         DfYQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=tO4Hl3Qmy1ezCk+DAx8GyKI+E6efFfuQwnN47TgVB4w=;
        fh=mFvvESzwNMtEMpQelsgxIE/TVtYSZzUJDDV6IZDk1z8=;
        b=rT1HKbZJMlLvOQ2z3gE72CszLf79drFVps6L3+8iLyl5HQzjVzf20koJVuE2uc95Cd
         s/lrjhvSVcsAEMavUxvzhY0NqZQRD7FLVSe8PDphDuLhwWAqszef/1A5/sLkRxEsOKMF
         poZVOmXjADuheKE9stSEx2LHoIskFkNl1Lhe0R3qonvYXN0Nh//c1wdSqWpX3gudfNTj
         mTA24vN2vGHUCYvp2bhurm4zoW5+zxbJNVVyG5zBIZ69DQ5wzZ89J3WI8R44mILshs93
         Hvr6iuhQZ+YMnRvb60rfdu0CWAhJymFgHM/r6iIIkpgxyMiePDlMp7F7cJY++XjvvR0z
         /0Hg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797444490; x=1798049290; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tO4Hl3Qmy1ezCk+DAx8GyKI+E6efFfuQwnN47TgVB4w=;
        b=A7Ay0FX+sndIP+3vkaeOpHBiZT25BsudsTXjxYzIluEPUOcRRl3oVOxRUuQCwTzrKG
         C+wOc9RdKuVucX0L5B4j1x/Q7UXvbhk3b4xFlzQ1avRPA4FKC5CTTFGGWzozj05/ThPG
         nhzgwToxvOAnsLwBSRWjmUHpzNrUWOdr1VDuPW0kcaj7BN8DlvOaaJKO1K+LawVc5AeI
         l5qJ616hT73p1hpuzVg80qBAX8+mV4G7xagBkmSnCcRBr5xXJk5zuChsbLklGPefjtl2
         fM9p1FBa/xVDemsmIxm2zoKacic3HJo1/i39BYdHLzqkFU+AISmj9KrqUpNEgGHLqSU7
         6dVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797444490; x=1798049290;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tO4Hl3Qmy1ezCk+DAx8GyKI+E6efFfuQwnN47TgVB4w=;
        b=X7UjWhCnRKCBQBEuJVm3OltI3pVks5DHvBIiGfcAQa3PJ4u3p8vPfbrIre3/hhQEkd
         0cN6Yqbmj4191kYC78S8tjEkmWsnyQoOvZQRY9415SqDdlwvosrqtLp18Iy9Mv+NntgM
         Fw03EcjmW5QjcuialeSew1qlxLbliW44aBsuqr5kcWwwrAVW0EIVke8chNWX3yLxUwz5
         CBz8RrzFD5APhnZdIVkSECtrR8F6kuUPfJdrd94dIlvyvnBfawGNOHmBdV94Bj5EP4Pj
         DA53BA/1Lq/kOSD6MK8I1kedcxU9k4eT1YdmGsKXX+E6vySFyPQ4CxNk0bmDqoB1GrSk
         ETnQ==
X-Forwarded-Encrypted: i=1; AL+hErHAWv7QL+JLvH6xBB4kRP5bF36rP3xANeyL9Iquw4GuMAvL5irYWvoVv4Rum2FxvSGxUarIP7XiGxU0@vger.kernel.org
X-Gm-Message-State: AB4q+uFp9HmTpgzg/1Fls+Y1uHgUAVAQLd4S9fWAI5Q+AQNVw+PdjZQX
	JS7ebB2Yrik5XRFamJzEP5r+y9SfAFY/Xm8FI3rgY9mJvZhkZn9MDWoGDtlq86KZ45UWWD473dc
	eNqEOJYw5Rd4W5yK841KAYVNHj1u+km2oL8y3+enbvuevehX8YFziswwtlDlr/XzesK81SB+f3n
	xFo9etArFDt0JALcpPiDM02Ls08BCTjwVDuSU2E3Y=
X-Gm-Gg: AZFdTZc+wO2HihZ/A4LB35/t69UbuYUo1NXwQgxNyW8fJ2ZFFHcjXF+G1mY85xJGMQT
	EC11MDhGZVYVrjvk2XRtbiXslEOlMpKwK9RhK8LI/ehFD04hpKFN7Fhlz+ZAA+K2FDo9Sg5BKc3
	dlc+S++YQ+ZFZOqs3V2v8pCKwl239etCMiS5vzbmixX/I60kZ+rSbxd8U3ttgFM1dzJ5Bx
X-Received: by 2002:a05:6820:814:b0:71d:804:2aa9 with SMTP id 006d021491bc7-71f6df213c3mr3159966eaf.65.1797444489879;
        Wed, 16 Dec 2026 10:08:09 -0800 (PST)
X-Received: by 2002:a05:6820:814:b0:71d:804:2aa9 with SMTP id
 006d021491bc7-71f6df213c3mr3159943eaf.65.1797444489351; Wed, 16 Dec 2026
 10:08:09 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211-nord-pcie-fw-dt-v4-0-f32bd46fb9dd@oss.qualcomm.com>
 <20261211-nord-pcie-fw-dt-v4-1-f32bd46fb9dd@oss.qualcomm.com> <20261214-daffy-bouncy-carp-36aad6@quoll>
In-Reply-To: <20261214-daffy-bouncy-carp-36aad6@quoll>
From: Mrinmay Sarkar <mrinmay.sarkar@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 23:37:58 +0530
X-Gm-Features: Aa3M54ru8MTl3hZfFpwsn3ZwNRnDWM0akdlX9MxGWM_kqhX8NC7c_BT1VIqTy1g
Message-ID: <CAMyL0qOb3NuWdkUHsJ8b62BpusGAGPiEdT=Uab-Mg6y9ECFJzQ@mail.gmail.com>
Subject: Re: [PATCH v4 1/2] dt-bindings: PCI: qcom,pcie-sa8255p: Add
 compatible for SA8797P PCIe
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Manivannan Sadhasivam <mani@kernel.org>,
        Bjorn Helgaas <bhelgaas@google.com>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        =?UTF-8?Q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, linux-pci@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        Rama Krishna <rama.krishna@oss.qualcomm.com>,
        Nitesh Gupta <nitesh.gupta@oss.qualcomm.com>,
        Ayiluri Naga Rashmi <ayiluri.rashmi@oss.qualcomm.com>,
        Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>,
        Shazad Hussain <shazad.hussain@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-GUID: HlcwYDIJXBww-Epeu3tHN78gq0eRQBW2
X-Proofpoint-ORIG-GUID: HlcwYDIJXBww-Epeu3tHN78gq0eRQBW2
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA3MiBTYWx0ZWRfX7UaD6n1qrDmn
 1Al0+OXoiLCV2ct0d19qjcifcKmUkxJCU1xUO1sbww+T20+BQ9eru/A3ZAbi6jvki3qPBjbGoyf
 eb7ylW7Np+TDr611ZMr0Ph0QaRkDWLw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA3MiBTYWx0ZWRfX76J8Fk7zdXbf
 6ZkhTdK7aMr+OUkV7/MG7YKK3cFqBmqIit2e6Ud1wADSnOLANVMQHBP6FA930KagFmAayR2sOuf
 zWe8Tcy23MBcJrSIKR+XPBY2jPza8FhicuRXx/N7DwzVvtg4QSLHOxgrcXd7ssydlNcrPUlD8M5
 2XFotMttMtWkV9aNlss2FYCrNz6nqkxBafNbWES/kq+5RfmmD0EsF4hTcT+s0X0XeCVaANmPxl+
 Z3B+Eb8ASA/FSiWr/ETWQRDOFkw2LFHlOw4RqQ/8hMR3GPvz1f07gDkR6qwPClrq9WBO3PuPEbQ
 bmrQ/FHikDMuz7fGG0CAhRgP0ZFpB+mdSz2Z3RPxbfz19fhDaUT9u219XD01pQeJnfCo+B90Kz2
 1Kyls0AZ0Hm6TUqRzojGCE41LeO+RzJiTBcUv/pK2CZgmQYZ2RPbX0QdUfmE3eGT+1TZcTz/T+f
 gMg+2FrmK46GNTX9YMw==
X-Authority-Analysis: v=2.4 cv=M/bYuCws c=1 sm=1 tr=0 ts=6b22d38a cx=c_pps
 a=+3WqYijBVYhDct2f5Fivkw==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=_K5XuSEh1TEqbUxoQ0s3:22 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8
 a=7hYbX8fvEY51C-m_iAUA:9 a=QEXdDO2ut3YA:10 a=eYe2g0i6gJ5uXG_o6N4q:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 adultscore=0 malwarescore=0 spamscore=0
 suspectscore=0 impostorscore=0 bulkscore=0 phishscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160072

On Mon, Dec 14, 2026 at 4:04=E2=80=AFPM Krzysztof Kozlowski <krzk@kernel.or=
g> wrote:
>
> On Fri, Dec 11, 2026 at 04:13:14PM +0530, Mrinmay Sarkar wrote:
> > SA8797P is the automotive variant of the Nord SoC. Its PCIe root
> > complex is compatible with the SA8255P PCIe controller, so add
> > "qcom,pcie-sa8797p" with "qcom,pcie-sa8255p" as a fallback compatible
> > and reuse the existing binding.
> >
> > Allow up to three "ranges" entries to accommodate configurations that
> > expose an I/O window in addition to the non-prefetchable and
> > prefetchable memory windows.
> >
> > Allow an optional ninth "global" interrupt in addition to the existing
> > MSI interrupts.
> >
> > Signed-off-by: Mrinmay Sarkar <mrinmay.sarkar@oss.qualcomm.com>
> > ---
> >  .../devicetree/bindings/pci/qcom,pcie-sa8255p.yaml        | 15 +++++++=
++++----
> >  1 file changed, 11 insertions(+), 4 deletions(-)
> >
> > diff --git a/Documentation/devicetree/bindings/pci/qcom,pcie-sa8255p.ya=
ml b/Documentation/devicetree/bindings/pci/qcom,pcie-sa8255p.yaml
> > index 1f2d098b8638..36209aaedd31 100644
> > --- a/Documentation/devicetree/bindings/pci/qcom,pcie-sa8255p.yaml
> > +++ b/Documentation/devicetree/bindings/pci/qcom,pcie-sa8255p.yaml
> > @@ -16,7 +16,12 @@ description:
> >
> >  properties:
> >    compatible:
> > -    const: qcom,pcie-sa8255p
> > +    oneOf:
> > +      - const: qcom,pcie-sa8255p
> > +      - items:
> > +          - enum:
> > +              - qcom,pcie-sa8797p
> > +          - const: qcom,pcie-sa8255p
> >
> >    reg:
> >      description:
> > @@ -30,15 +35,16 @@ properties:
> >      description:
> >        As described in IEEE Std 1275-1994, but must provide at least a
> >        definition of non-prefetchable memory. One or both of prefetchab=
le Memory
> > -      may also be provided.
> > +      and IO Space may also be provided.
> >      minItems: 1
> > -    maxItems: 2
> > +    maxItems: 3
> >
> >    interrupts:
> >      minItems: 8
> > -    maxItems: 8
> > +    maxItems: 9
>
> I don't get why existing device gets its interrupt, but it needs then
> its own commit with own explanation WHY.
>
> Best regards,
> Krzysztof

The additional global interrupt is used for PCIe safety error reporting,
which is supported on both SA8255P and SA8797P. I'll move this
change to a separate commit.

Thanks,
Mrinmay
>
