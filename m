Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796881289;
	b=qCVHi2fxic5GCA5kiiuZmqvpvU9D5XN+0iKo4AjHVU4RIDRgpSklinyuntWLxWk+riLE
	 EjL7/AvDXa7ZzN0Dmlmmvg54BCAYjvEcDXvJ2nR8E/6rRgySaH6zRe4uBEjjOzzAS5VR1
	 DQtmTqvqLxj/ULxR/fofps5TYcCfjhojsyUifPAoPkHldJJMeGISOoykv7+GbqN4iYCk9
	 gxDAlzFAAY95xz5LsNe9zfMLFMgMTY+yuHU2tzoiymB/sNIEQGQ5Ay/2ijGSPELuJWMZm
	 QQbvPJlmD5SSVEwQ8Y1/19KuCp+bjtKrVrfMWcJ7Ie2L2lQAQKmyf41zORlVvoq7kPA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796881289;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=kAm/FjE2m/WPB3fhA1s/HjW47QDX74oJEH2xGAyobds=;
	b=mmP3nsIRX6HwRTUlWdYhU/ZJsg16k+WqWCqnNRMSG11tjkSCXoCd7LAsQoBlNohPVQCK
	 aRNjhfteTC25QlKVUTRTQdJw7jdMTy+y0cwfSOHpP86Nk/FdkXW1RWo9SEfAzcm3rfCic
	 hHaZouzV9LSTdlC/fVWDq4Zy1zsX8kCR+xd4e6G1itESy2cdTwVeTJ5j3MA+sUNJWnOWs
	 UufhMKqCYiQe5XUm4Wa5Yew/qdOyaywS3GOrRnSOWL4qxHv/T8ldjbez7VMlIKECuMbRg
	 gSPPkKCs89/hoVvNdRh5Yzb7tCZaa16pLdDjAEYL4+gAkhoU8dvAJU7ui5gRSWZX9eQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="V+/Fj92r";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KFnjw7RW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72091606A329
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 05:41:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72091606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=V+/Fj92r;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KFnjw7RW
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA3FaJx008136
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 05:41:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	kAm/FjE2m/WPB3fhA1s/HjW47QDX74oJEH2xGAyobds=; b=V+/Fj92rTXXgn6Kr
	JBtTCcsevPPF1Wcb31FNSsssDUtRB5G2rYGpfsl82dCUlaeNXBWPGxgSgeCj6iP8
	yX5VrSJLTR7drMiRJgImMekqvQH75fVBlbba27KZ7xO/A3iiAGkYRZDNkrbUAZ9h
	zmZi3VA0YR0RfYrKldGWfan+5owpG/ZVHn1Q+IGQnlw5bqKp60VMyXB1lkITNP50
	UWlS9mQF97dmxtDrmgRFXbonj8HcYkt+hPWxeJu3vxSt7uhLYFGbYlYCsSa0ogri
	LIRF+l4Kgklsqz5NPgvG9TyOodgfl4ZlkdgRKfKfggw9eQE70OnFscLmIA0Gte7G
	a11iow==
Received: from mail-oi1-f197.google.com (mail-oi1-f197.google.com [209.85.167.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfcg0218j-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 05:41:28 +0000 (GMT)
Received: by mail-oi1-f197.google.com with SMTP id 5614622812f47-55bf11583d9so903079b6e.1
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 21:41:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796881287; cv=none;
        d=google.com; s=arc-20260327;
        b=cGLzRAXcUX9+dSemkPVIp1vwyInT5urAn0h4p3PMYG+0ht2z8Wp5JHmna9w0XXRaOO
         EocxpL/Qtkpl30LbPDO4s5+g3E9V0EvJ2ZpUEl1haAxdI1leTCAqLV4CjiCzo/bdh3HN
         xLHF4dueyLF/ubg0P8o9HEH5drgkcX/wEb/LoWGqdXDGXDJFBZbc3PlKhkSzJjFwaN5I
         Cxlu1gd5UPJTBarUgG2SFyTXuOgyrPZuFJjyAS2v7tPXIHCU9e0UYnpjw3iYN7ZqsX7Q
         IdACcfebMZlcwKxHfZeWuDwP99pljrgUHF6fyu+z9EAFialUPsRZEqGyHwy16L8u4hVC
         FBfw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=kAm/FjE2m/WPB3fhA1s/HjW47QDX74oJEH2xGAyobds=;
        fh=2Hq6f/DmS1JfuMGVVT2Tp/HnGPi5XQ1lsEeBo6Z0GOI=;
        b=cjbku8n+YkQFx8mfnXIygVT2BWaYCwgQIcuSxQJCG1YoCh1NtUYs7RkwO00er6d5FO
         gE+NvLXHV4pXQI+UUaf+j2Og/dh2botJ0crvskCKuXS8i3zUZEQX9TXMTinZUiR7q4ta
         QEyV4VXRiXvBpoPUCLnziAp9NffGjS/XcCo0UeyiUYIj3j4I2G7dxHn0eih8E4+u9ohH
         4yuQopZvuSOYIlMhM1uKo0E91UbKT2EZP0SUuh0Q+A/Jt6Wud/JH/pSrT3B2aaqC0+tP
         yHaV1i78dzzqXc8Na+AVBegRPXxah0+lNhIJspvfWPdwMGZQWj+cn5vKoFw7IqQgoA5m
         lPLw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796881287; x=1797486087; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=kAm/FjE2m/WPB3fhA1s/HjW47QDX74oJEH2xGAyobds=;
        b=KFnjw7RWsh50h7lQyClBLZAPpbz98K9rVjmTY2qEfL70jCvsyW3ojy6yqh8jAFVmzH
         FRb8/5SIqb6C3e8yUjMvFvzHk9rUFv0wjnRZhHost6wWouSlWF9K6j8cMbeOLY753cfK
         4Q84q/XdlO43fhCLA9HnuV3D+QZuc5s0ga+sVKgZMoZYaX5BVsXGXsy0OGgvXKFwCNEn
         1Ngn1PjZaFpriBu0G/8H3ctx/vsXONxLHyyYvKTEyJfXGO/RZkYJqvYz8w2XyAwvrF5q
         xwuX8B5PUdW2dUY5cjfHUSwsCQ9AyLjYeu7S+/QwEpY0QjX3f4kyMO1Q5zU1ckpIR4FP
         Jvzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796881287; x=1797486087;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kAm/FjE2m/WPB3fhA1s/HjW47QDX74oJEH2xGAyobds=;
        b=1EitrCrbyMx38u+6ggt/hLWDdO4xrhZrSRwPk1rNQp1PvDhOGaSQT8K1DX1BdUNKiz
         DA46pGaVcuolkmXpU6d1GHg2ggS1uzGE4DKXRAVNIhcEhBfUlnpric/fmC5JyecEoZ6v
         Aja8YdydKOKnvj9ON08+HqinzvNMrcPJVhGFNlCzxex0KAdnM6Sg7tG7hcQkmDCIRM/j
         akr6ojfPbUPxKhUtxQvjezzfwtHUbEXQDckKbU8k8VcedYFNTBIpWRAxzdodrs5khKZt
         28kSj+dhcsDTAXWco3nlegLa49acTBMLwr21pNSXcIkxXjHjjVZu8PqwG2EVOO83jowd
         jM3g==
X-Forwarded-Encrypted: i=1; AL+hErHiar7k3Ih/CKKgoHKEkiROFwghxY0xXG39W6AdIVxecgRy1i8IkoSNZ5LXCVRizKCy2KbZNKpljOx0@vger.kernel.org
X-Gm-Message-State: APuU4Z8ZLf+dUrcZz36xlKvWLB2eFaIcQxx9FFR3+vA8cXyJTm4L0TwQ
	V0lRd9F6LmGVWstxF64hOOMMgiQU4V9bJY707lSLyC7jqPAYTfG2hE2VdaMDXVzz6mOhs2Yht5u
	oT+e9cYqlwhp2G7j98eWzS5qiNFxLhnuesNFfB/4FLms4Im1IjFpp/V/gX/e1WKkrTp/wz0HNmp
	zl5a5ePqzozHBK+zC1QR4fE140aBwJ4nPwxRrLJPxVSYdWqi5xIJGx
X-Gm-Gg: AZFdTZeEopcWKLoiXRKGyD8fMnLHzez6o4/psXkorIkA0MZn2kE4bw66rc4KClc/hZC
	mVx7X9bUkXIxwGwevZp5k+S6DNAEoDDdjUQQXW07O6vgzsdph+aMQa+eTxVCm9vaNLmFLMhiHxc
	4Ty22I2Uzkp4ey3om7MbDaPzI6fMcIyR5d7XDiF8OD5uL+230CMQUshSRnaA==
X-Received: by 2002:a05:6808:3023:b0:4c2:e32c:1ee2 with SMTP id 5614622812f47-57faaf59361mr1430612b6e.22.1796881287068;
        Wed, 09 Dec 2026 21:41:27 -0800 (PST)
X-Received: by 2002:a05:6808:3023:b0:4c2:e32c:1ee2 with SMTP id
 5614622812f47-57faaf59361mr1430604b6e.22.1796881286670; Wed, 09 Dec 2026
 21:41:26 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208-nord-pcie-fw-dt-v3-0-b77d42b85550@oss.qualcomm.com>
 <20261208-nord-pcie-fw-dt-v3-1-b77d42b85550@oss.qualcomm.com>
 <20261209-didactic-eager-coot-ae6f5f@quoll> <CAMyL0qMRJX1-QOakf_4rO_=jo90hwZd0gOkgKuQLtEoPwacOvg@mail.gmail.com>
 <30e849fc-ddc2-42b6-9566-59d31cf2ce30@kernel.org>
In-Reply-To: <30e849fc-ddc2-42b6-9566-59d31cf2ce30@kernel.org>
From: Mrinmay Sarkar <mrinmay.sarkar@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 11:11:15 +0530
X-Gm-Features: Aa3M54r5qnkE568pDAqiHxELobIW2akTVh8_wN6F-Zl9X3SmNoES1-DNwrrtrX0
Message-ID: <CAMyL0qN5B5wq1JRAjUj4xxUiUphM8Wsw+Z480J0n7Qf46VDdSw@mail.gmail.com>
Subject: Re: [PATCH v3 1/2] dt-bindings: PCI: qcom,pcie-sa8255p: Document Nord
 firmware-managed PCIe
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
X-Proofpoint-GUID: mFI74PV2ROp6vJw9uBLhEDww-QS3_DAf
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAyMiBTYWx0ZWRfX85PDHVTpBvFy
 Us677oNLdG7dQ/rGmuH0nYAhOL8zWwGVp1wgTxzXiFGfG38CX6kJKZzOYfEZHzIk9uNqjj+N18n
 8bC5qjIjUD85qWy6S/Vj1as9Z9vOQkqEp9Ik4oI2ksi/17gjo0dl5k3VrqGLeeIGE6ziB/1HjNS
 xSYzkm8y1/ezzahDz02whrKt8nwh7D1M082lz5bHgG9PcRrJGPx+pWdH3ewHmp3+009FJXCaKs/
 08EWZgtx4F1F85XSUqeRT4qaLw9evwGho7w9x7y8bueTZg3t4jvArGojctsBS4kkddh9gYMuztT
 Sb1CYJjJ4lyDiMVC/YaOde9rSIRuSRAW5FG09rO7/KjF8j5Zkd4mgKWjCtzryh8N9lODLVH23gw
 atTqyckmCZqXQSPxF4hlhz/axGp/NSbjnlaVZWAXI67PrckBWA5GvCDoyEIfN2UiVE7j8bqFa/Q
 elRr+Dg+GG9FShrWMAg==
X-Proofpoint-ORIG-GUID: mFI74PV2ROp6vJw9uBLhEDww-QS3_DAf
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAyMiBTYWx0ZWRfX04SXNAPHY98i
 ZtLZEmDx7rUYQA9LsOgXKjNMDCnC2aAbggHdey9W2Bxk7P3+mLHPd9QqVCppmLPjKuZ/6FOPcvv
 87BM5mNEcyoSA+ZyPEId1Pd3Q9lOoS8=
X-Authority-Analysis: v=2.4 cv=FoiQbGrq c=1 sm=1 tr=0 ts=6b1a3b88 cx=c_pps
 a=WJcna6AvsNCxL/DJwPP1KA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=3WHJM1ZQz_JShphwDgj5:22 a=VwQbUJbxAAAA:8 a=2OaMoXhupKPQfH4EiNMA:9
 a=QEXdDO2ut3YA:10 a=_Y9Zt4tPzoBS9L09Snn2:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 clxscore=1015 impostorscore=0 adultscore=0
 malwarescore=0 bulkscore=0 suspectscore=0 priorityscore=1501
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612100022

On Wed, Dec 9, 2026 at 7:24=E2=80=AFPM Krzysztof Kozlowski <krzk@kernel.org=
> wrote:
>
> On 09/12/2026 12:09, Mrinmay Sarkar wrote:
> > On Wed, Dec 9, 2026 at 1:58=E2=80=AFPM Krzysztof Kozlowski <krzk@kernel=
.org> wrote:
> >>> diff --git a/Documentation/devicetree/bindings/pci/qcom,pcie-sa8255p.=
yaml b/Documentation/devicetree/bindings/pci/qcom,pcie-sa8255p.yaml
> >>> index 1f2d098b8638..349099e300da 100644
> >>> --- a/Documentation/devicetree/bindings/pci/qcom,pcie-sa8255p.yaml
> >>> +++ b/Documentation/devicetree/bindings/pci/qcom,pcie-sa8255p.yaml
> >>> @@ -16,7 +16,12 @@ description:
> >>>
> >>>  properties:
> >>>    compatible:
> >>> -    const: qcom,pcie-sa8255p
> >>> +    oneOf:
> >>> +      - const: qcom,pcie-sa8255p
> >>> +      - items:
> >>> +          - enum:
> >>> +              - qcom,nord-pcie-fw
> >>> +          - const: qcom,pcie-sa8255p
> >>
> >> So how is PCIe called on Nord withut firmware managed?
> >>
> >> Best regards,
> >> Krzysztof
> >
> > Thanks Krzysztof for the review.
> >
> > Nord has separate non firmware-managed and firmware-managed PCIe
> > implementations. The non firmware-managed controller is identified
> > by qcom,nord-pcie, whereas the firmware-managed controller is
> > identified by qcom,nord-pcie-fw.
>
> Hm, are you sure you did not invent a new naming now?
>
> Best regards,
> Krzysztof

Thanks Krzysztof.
qcom,nord-pcie is the existing compatible for the non firmware-managed
PCIe controller.
This patch introduces qcom,nord-pcie-fw for the firmware-managed implementa=
tion.

-Mrinmay
