Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797876629;
	b=4QGY6EMcj0mHJLafVFPlwrgmpntYfdxq2qpwT01YzBNU4EGI5JMfzA7dCo3XOZgvhbqC
	 Rj/77GakXj8VxazsqcJDDfQRsFi0PTOvut1hS4DjaVEJT0ye+oQX2u0qEztUqB7Gz8J4P
	 Hi2XWrf528ci8a2R2GZWWZ+RKJE40DHX5fKqVY15Eg6lyq/DRJujpaWQsr0ilffnhV6uF
	 ZChdzg7vEHL94mIR5XkoWoUSq1uhbwoyOn202OAf5NeJkijQ+DQ/srbYWTRvFiRue/uKt
	 RCIxLSSrdVxwi0b9H3aWUriUmnxc6fvLLo+BITUofh3NxNCxpde0pvgQ0KbHFjXG4fw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797876629;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=6UV6JaNCQAIApx+5sVMJsIwsqcFb+fH7zbr+uj7fYf4=;
	b=ba6y5d5EUqCnF5vU/K9q1H16iCyYhxwnBlSGGqgo6hNtjybM5UoK+6fYjavIL2JgrnUA
	 s7PQA6QCtKQE63i9MCx4ImVf6loXjJY6M1ZvliE+WgBaw2jw5l/7f5Bt5ef8HmGbN5Ojs
	 IT08r/CIAav/thd+JtNL9wJMnz+slJj8PQeIRJOVTsj4QrgkTkb7e+PdvtdwlpD8ZAh6W
	 pyH2/OEFgPzvHQMb5SsqMQSiuYI44mQzFqyLYn9qGkeXrSbIawQBK4OdvsL5TTtcOqYSX
	 4yOHy9zGYt49+lF593ubbwfyCDQE5F1uPlmrMjdoWMMAh77cSrjOjNLGNIEYrun5fzA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=K+Ou1gm8;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="P91r/fQ8";
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68F05607B8C4
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 18:10:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68F05607B8C4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=K+Ou1gm8;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=P91r/fQ8
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLFQUUu2416970
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 18:10:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	6UV6JaNCQAIApx+5sVMJsIwsqcFb+fH7zbr+uj7fYf4=; b=K+Ou1gm84MoDG87s
	k3OxhpteGTzPeKx+SqqJkSdGAzXNcuZkpu2vpKg4xQfe66t6tNaJu37vmXq42aEF
	NsBcmxsa0lAy3rx2Bhln4Ym6un0qKXj1CuD5L51Uow+0DGp3bZRCsGDyqhKZ7mpj
	w8QwEEsKkcp9Mp71fo/aoGKSagS9AC1YS3czgR2VwD8n7mRSofFlEtIbyEJoFCnK
	gCLJgrD0kwCi/V9sm9SpdV0Ft+LA33cRFt4pBvarUIT3TQ9aU19p/zjnVipVlwWv
	U+JbcpFRfR+kFkRA82iZE7elSQM1kwwnYmPeHs/37WTsO9Aa5cbXwpNxuDYlzJ4C
	i7EBXg==
Received: from mail-oi1-f197.google.com (mail-oi1-f197.google.com [209.85.167.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq16xhx2h-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 18:10:27 +0000 (GMT)
Received: by mail-oi1-f197.google.com with SMTP id 5614622812f47-4c734afb8deso6021232b6e.1
        for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 10:10:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797876627; cv=none;
        d=google.com; s=arc-20260327;
        b=O7efvZXhtZQsL3RC4U+6+B/wrvSAyNd3FOsrWrWouCz4DrGCvnnjbjZcyyjhPWOBZ9
         cAIHnAbj1jmBxPrWYIDlVa3L9ojwTQyYoS1i5W3glleCAta1h0YiFSe1HuUX9Fvv07VL
         47oA7U0npaJV4KT6HzRghSs/pu3loCGo0WAokAp70PDyX8Pldj+3De2WICg7nIa+Dv6Q
         Xnlad2vgF8+afl/TBbUG94wkD3C0+71GgDV8RAW1A3HzkQ4di5J/X816RVZI3TNtt/A9
         evCV+M5uWuMIlKQzCgBH072qk18PJJdt4UlIyatvS2TB5h/8mpQbE8UJN6jXmQgK5x6e
         t3sQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=6UV6JaNCQAIApx+5sVMJsIwsqcFb+fH7zbr+uj7fYf4=;
        fh=7FrrkSZZDm7Mz97E9yTP1Af56lVy7WmJ7INUvNWw3/E=;
        b=lz07hzcmSJimESa6QMHWamPzIj/e6iZSGr/D/tK2IXLds+XS+6bbUBvju9dkMuUEXA
         QN+q6uLHswQkAboujkr4sM4OCRBEf893E/vEe7fEu3ROhWu/htt2F0JGT919df6c9Vq2
         0bP4CfdUIRMKXGXuSI3+h/OQgXmhp5y3CDnjg9pskmv7Ni8IJxg73raHlxYGLvTJhCG5
         uoH01PLo6o7Wqq8Esn94QCIyd2x6fASXjT9Dg/g/u/MB4dY8K1P/yIPhBrQvEvCd2RMC
         SfoTJCGRuFBYFJiNqZgaHEPkD/0ZZOoocXaM3Xq1ci69LAqz3TN+43w2OCe2mzTlKbc1
         369g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797876627; x=1798481427; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6UV6JaNCQAIApx+5sVMJsIwsqcFb+fH7zbr+uj7fYf4=;
        b=P91r/fQ8KfZI/11AyvqCUIBNYyJ3D6MxAOHrIFGYK/MsZmK95Dw7xfHt9A3Wi3Fuvf
         Lely9l4TFUERORRGk0zZLeb1RvpfDgDL5zMI6xS47yr+Jm3a8HcddhLgrFz9Hk+YZhhl
         bwQgqDt9UvguOZHVwCHIWh5dk/nbN1OWuzDHwQ7q2Bw8FD0GoZ0OimWNouDXX/r5RDDZ
         EFiuZ+0qvbBBkHliZoAIHpGhLDD7ubV9ZBLauiIaRpSeuo+JJfVcoTGphcufLXun5p8f
         /MYxPXapK5LcMBohGPb12Q3FscvXY/hwQ5ypsq8EcOKVbqdDSCN9Z8uAob3HANt+Ih10
         7I/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797876627; x=1798481427;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6UV6JaNCQAIApx+5sVMJsIwsqcFb+fH7zbr+uj7fYf4=;
        b=qCPjLH+vCbElB9+MEV+mFEBQByeRJA1KmghQo9gwANRTyc/BDD3lWrJteT1fbo5Pj4
         T025OZhJo105jzvXhD7+yIHchev1OH7KFMpN6G5mz4NX8jSk0RUL9blnO+1GtJ+f5sKw
         3w+e1qi1A4uciaz/VDdOwqpzTS2AiEmHhYAerdkhVQDrdJUCgAwhtQNJVCUHx1hisbQ0
         tVkUl7RTsSMZLqnOBz411gXvwfvWGVmR1p63TtCxv9XgHmbujmrBWLVIGpubpDscThSz
         h6O81XqlIdY9vQn77rxvS7u4TT73oll9bs/hmAbz6wwWQpdCpav6DreWXF6/iiGkRvh4
         lDpQ==
X-Forwarded-Encrypted: i=1; AL+hErHxm7sn1L9gQKLxWzuGbUsPAApX4lPmS5v0jyYEx2VX5zDT9FljXNhbZPiud644csBiVyKgu1Ron6qr@vger.kernel.org
X-Gm-Message-State: AB4q+uFMY0h3WW2PrGf9IWt+D8gZ7SW1N0xQkeJjS/IAKWRx+Q1+wcSc
	JbyMIq6X2XRSnptI+FaDMEUgQPTs7pbGXiop08uwuZlW/azgdbzwriXeOR5DZ5tHgoRbuvqRoHr
	lUo1MxqvE9mNo3CYurw/faeT9JQIX34/x1i3uobqdaLzXS43wQKOYHznNLXm5xk9718hAVvlOkw
	qAfAVH3uxcQrqaL4HBSG3RopnuXzrWTAHwB3c5tn4=
X-Gm-Gg: AZFdTZdijJbsqFKJW2OoAzH5FgP+mBhMIOpNP+huvbBGF431KrMOzz8IH0lyGzeUttx
	5UeGc8QzaTUc8+Em/TXH9ENqmM0BIctLKjE6Ie0/r1JcVWZfy50sCSxKjLiXkGKTIP7anb581F8
	HoY9L3AqvcH6oDlbvJBosIo2L0cAmgW4pamuEd0yMOnEPXA3jAMT2bpo1RhNggEeLQTswDTA==
X-Received: by 2002:a05:6808:238a:b0:4bb:ac05:9ebf with SMTP id 5614622812f47-58541960570mr7245613b6e.14.1797876626181;
        Mon, 21 Dec 2026 10:10:26 -0800 (PST)
X-Received: by 2002:a05:6808:238a:b0:4bb:ac05:9ebf with SMTP id
 5614622812f47-58541960570mr7245574b6e.14.1797876625556; Mon, 21 Dec 2026
 10:10:25 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261221-nord-pcie-fw-dt-v6-0-373b2dc73f48@oss.qualcomm.com>
 <20261221-nord-pcie-fw-dt-v6-1-373b2dc73f48@oss.qualcomm.com> <sashiko-outbox-281986@kernel.org>
In-Reply-To: <sashiko-outbox-281986@kernel.org>
From: Mrinmay Sarkar <mrinmay.sarkar@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 23:40:14 +0530
X-Gm-Features: Aa3M54pxvjBY93pAvNccTm8pS50Kp0ItPnPgdK2Tne3XLw8vu07n1LPy1m3wtlo
Message-ID: <CAMyL0qMQUx6XP=oxW3bsH2nf8S6gLdES10TgYMqvsCB2VRiYUw@mail.gmail.com>
Subject: Re: [PATCH v6 1/3] dt-bindings: PCI: qcom,pcie-sa8255p: Add optional
 global interrupt
To: sashiko-reviews@lists.linux.dev
Cc: linux-pci@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org,
        conor+dt@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Authority-Analysis: v=2.4 cv=NZ5zRGD4 c=1 sm=1 tr=0 ts=6b296b93 cx=c_pps
 a=WJcna6AvsNCxL/DJwPP1KA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=yx91gb_oNiZeI1HMLzn7:22 a=c92rfblmAAAA:8 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8
 a=Ex6YUc9Nz5_iNZTpMxUA:9 a=QEXdDO2ut3YA:10 a=_Y9Zt4tPzoBS9L09Snn2:22
 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-ORIG-GUID: P65sdlv4xF9f-v5IctKQOumIAvkP_tRa
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDA0MiBTYWx0ZWRfX8QtfRpTVjFou
 MBkyV/DpcELMVXvwx2Prp0XKM2VsQto5kbglwXtuRMsm9oLSpFQ39Vp9rYHjnU1p7W19ITkQIQl
 C5gXcWO3P9mfKF/XQ5AyRACGspBDZ3CKagLgkgZfokqKYCorc3QgbKiCEEDP3Lfonalm8Mgtkag
 XjEQ7uFNpexQ5uPWQ+h/7H1VVwe0WyCJz/8eqYK9DGMRWRZxBX1O0Eia9TQjGOq+9OZRwVviYDe
 mq39uAC8GmzFBzMLgWdqkIkEBauytinC90C9tiCQa41QXit/RWjSxtqJeCFYF8OjFMLfI8keDj2
 ury/d5nWFVaZguPj5A+ROdkRYI6uR/3johNtPE9aiJdopzTa2D12zcCUFdvihBlW0zmFBmzATOT
 CHXOhlx/Au/1CcQ9A/KRUnX99EzaOIAx5cffTTBNd2oHzfoTXpMgvBs0rdR6UP0gEcbsWu9lim+
 m7bDP7iy/EwyzeOADNA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDA0MiBTYWx0ZWRfX9GoYuYNkd48m
 O2PPooNQjBziM5+CZ5YJiCi6hcy7ooguwIYEm9UORq2HEQrKFphInC00BhZqPtUAZkGnlzFjCMh
 V0OGUDD6fPaiR3QvBwPFhMcGxld1SpY=
X-Proofpoint-GUID: P65sdlv4xF9f-v5IctKQOumIAvkP_tRa
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 suspectscore=0 bulkscore=0
 clxscore=1015 malwarescore=0 phishscore=0 adultscore=0 spamscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612210042

On Mon, Dec 21, 2026 at 10:29=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] dt-bindings: PCI: global IRQ added to qcom,pcie-sa8255p
>   without PARF reg
> --
>
> commit 4807df782f86125ef8ab1a296474fa81fbc1dfdc
> Author: Mrinmay Sarkar <mrinmay.sarkar@oss.qualcomm.com>
>
> dt-bindings: PCI: qcom,pcie-sa8255p: Add optional global interrupt
>
> This commit extends the qcom,pcie-sa8255p PCIe root complex binding to
> allow an optional ninth interrupt named "global" in addition to the
> eight MSI interrupts.
>
> > diff --git a/Documentation/devicetree/bindings/pci/qcom,pcie-sa8255p.ya=
ml b/Documentation/devicetree/bindings/pci/qcom,pcie-sa8255p.yaml
> > index 1f2d098b86384..fb99741a1e88c 100644
> > --- a/Documentation/devicetree/bindings/pci/qcom,pcie-sa8255p.yaml
> > +++ b/Documentation/devicetree/bindings/pci/qcom,pcie-sa8255p.yaml
> > @@ -36,9 +36,10 @@ properties:
> >
> >    interrupts:
> >      minItems: 8
> > -    maxItems: 8
> > +    maxItems: 9
> >
> >    interrupt-names:
> > +    minItems: 8
> >      items:
> >        - const: msi0
> >        - const: msi1
> > @@ -48,6 +49,7 @@ properties:
> >        - const: msi5
> >        - const: msi6
> >        - const: msi7
> > +      - const: global
>
> [Severity: Medium]
> Can a driver service the global interrupt without access to the parf
> register space?

The global interrupt can be serviced without the PARF region.
Its source status, acknowledge (W1C) and mask controls are
available in the DWC DBI space  (PCIE_SAFETY_INT_STATUS
and the associated mask register).
On this firmware-managed controller the DBI is the root port's
configuration space, inside the ECAM region already described by reg.
So the interrupt can be inspected, acknowledged and masked through
reg as it is today.

Thanks,
Mrinmay
>
> This schema restricts reg to a single PCI ECAM configuration space entry
> with no parf region (unlike qcom,sa8255p-pcie-ep.yaml).  In
> pcie-qcom.c, qcom_pcie_global_irq_thread() needs parf MMIO registers
> (PARF_INT_ALL_STATUS and PARF_INT_ALL_CLEAR) to inspect and clear it.
>
> Without parf or another status/ack interface, a driver implementing this
> binding cannot mask, inspect, or acknowledge the level-triggered global
> interrupt, risking an interrupt storm if it asserts.  Today
> qcom_pcie_probe() returns early in firmware_managed mode and ignores it.
>
> If the OS is meant to handle controller events via this interrupt, reg
> would also need to expose parf; if firmware exclusively owns parf and
> link state in firmware-managed ECAM mode, should the global interrupt be
> omitted from this binding instead?
>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221-nord-pci=
e-fw-dt-v6-0-373b2dc73f48@oss.qualcomm.com?part=3D1
