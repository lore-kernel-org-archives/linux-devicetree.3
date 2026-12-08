Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796718817;
	b=azGSyHRF6L9mbbF/3NZuYZHKCiRl+WRHdbIpzZsX2pOjiLiIQ+NGbYKVnOdrxzeuCuqk
	 hQ+4yjqh7b+beCfcbh4BdvfbglBLGEu32D/p1Uitu/iI4QNpSvuCM8w0W3a56dCk4RDRW
	 P4mFFEyi/u+cc8IIKmZxGVJS27tKDkw2LPOH2NCMGnWJFtezjqHKMGuzA+QMATqdMBt37
	 bg8kBy89kKblw92S4y7zS8he6vbH3Vm4LpgsgogrmaEl1F/FvRbWQ14cqpjJGlZhvYusu
	 0Q1B1ukxve85OmSW3x0EUViZpywzxWIQC4REmg0IZr2+RkuCmo+ds8IjxLvJXDnmIOg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796718817;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=19pZfG8X+4EzlQRAB9CoeD++MPdg6iZtw2q8xNkOh/A=;
	b=vtK2jp64FS5EORq3Bu7f+zi9D6oHwmelUMzecHbQIud4AYkn5SlbhHh8SAkNsm1IQojO
	 uHpROkaYiELeZiFLVZCdmjR18GceNCvzvhWqlPHN1ggSIUSy45gzVgVCmvTs8bw4BiCls
	 plyXsu7FLXPqSboYPK2CebEv6nJpCTWEggtkSBP+g6bewU8CHmSoeH0i1dRnpcOf4KUMh
	 Ajo3oNzIMcoWXa/2lVnKUK8p0cG3GscxTPnMlFtddyeTojtHDa/+aRW6d/TtCqu14EpR4
	 lR6e/GEOh0CAFOSR+j+DJFTWXsbcCSuPVfpgxIM41NVmmCiMmcX6PxS2fLucp5Mrliw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=l2kYtfZX;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EYxafSxX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90C56606A6A2
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 08:33:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90C56606A6A2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=l2kYtfZX;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EYxafSxX
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B854qr61189735
	for <devicetree@vger.kernel.org>; Tue, 8 Dec 2026 08:33:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	19pZfG8X+4EzlQRAB9CoeD++MPdg6iZtw2q8xNkOh/A=; b=l2kYtfZXXAicx2bX
	KyJq60gf5BOcYwYC1NTL/AbLmH3rrLdr4rS30Eqgd/WwecKHoEuFftfiFKpaPm6N
	txyDnAv4SJyer/ofgp6W+jRw9hvt/E1O7e4QoKvww8fHP4ikSuS5Leu1IP1HT4TY
	J+OS2v8aL6BkbgQzPSVm+iWp843+kt38lz4ATBsRKl0UMaDeL3NAvhsT5cx+2pdl
	r1z++MnBPA7qwd9nt3ogwBOrd9x9GM24HHu65z7BcWxSxxJXtsnlOcS3RWt+Fclv
	m4r+E1Aa0MZEsdAonphdz6CnmCpN9d2qF+iexama0jh7eUVJDrEGvGGtbervS1an
	n38zyA==
Received: from mail-yx1-f72.google.com (mail-yx1-f72.google.com [74.125.224.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jebea8rnn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 08 Dec 2026 08:33:35 +0000 (GMT)
Received: by mail-yx1-f72.google.com with SMTP id 956f58d0204a3-67c0efb7b97so6432642d50.3
        for <devicetree@vger.kernel.org>; Tue, 08 Dec 2026 00:33:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796718815; cv=none;
        d=google.com; s=arc-20260327;
        b=AvqrTpxlJ6oNASQZP2z2/xw5OuDRUFJN+lkgC2jQyhgbsvGjrSi3zfXtKB6vUpxWe7
         omNYwLxTCgoZp+WlyiiwEJcYwPIKZN4gnUYBi1BQBWHvHj7MdRgTxMR+4MtsXRZc1PU8
         UJlvABFTFx0oFH/Vwzqb5tIC7ZjFHuj16LUFx+b1ip+IfxJ9OFk+4xMh/v/2E0d7EFzE
         Ajb1zIRs6zZZEn+estw1Z2zQ3S90xFs1zvDcwrQ7nZRwtFlAW0beSVfJfJpNbVNJ7TdH
         gTmrLem2asPxwi+hOfK9w0xGwsPwaV996CxShEjPHDbbD6Sqs5DxLU+mrnoVfabrZEFN
         xuiA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=19pZfG8X+4EzlQRAB9CoeD++MPdg6iZtw2q8xNkOh/A=;
        fh=+Kn94FVzl6rE7mDhn4pFvEHlRshbQ57dQ5o19v04Oyg=;
        b=GOHSz6zENX8iGWceGjh4ByUu1bYOv3fdThQ76ywPm5CZmJ2d7Rp+6MYIcqU2r1GzyC
         fB/4+Nl+jhjtJNrRVYWAneUXvQl7XzfGsJ2I/hgj0xE2Z05OX6jRAJNfNYflsrtmYheZ
         +tGY374uktwBZ+h1RpW/GyZe/LkhqD/SMVaLQZZrbdanPpNkVVxdHdJsm04D2Dtiw1/S
         U7OxQBoH/csKRFHYJoa9qN6q1xJT7w4vPwiKT/6AmfrODqDqSKFLUOciqXX9JErCTP6d
         KmrGCtRZPoFVzhxoLRxX6vSNphRHEnLye9uQR8m1BleqEpVjOG88yxw9nK5XqDDUsKq7
         dENw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796718815; x=1797323615; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=19pZfG8X+4EzlQRAB9CoeD++MPdg6iZtw2q8xNkOh/A=;
        b=EYxafSxXUqy8j+spSU3Qw7/y57Cu35gMxAKlpJ3QjeQ5tvSNV2T8Q3GRUHof466VMg
         dETLovdvJ4AaS1jzUd8+PRFqmOVBhuRwcEwCzuXvqLM9e/mDP31S4HKBVZwSxiKlDQi1
         naxUarHy1KVgFFxypoayqxH0kNt1oBdqRKeCV4E3wAIQKqT+x+ySbdgsKzglyDoIBE8L
         b0Nefv3/4v53nRzCAgCxtg0t6kjDIA06LeNiRoNiJztiB58GAPG7bejyQwon/pr0wNPT
         aFaKh5wiICxgPXLd5TlXAruS9Wgb/GahipR0HRs45G3Sj8lt9QBqkszSN3oZI3knoJds
         hlRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796718815; x=1797323615;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=19pZfG8X+4EzlQRAB9CoeD++MPdg6iZtw2q8xNkOh/A=;
        b=hZtGSv/D3r3Oa3UQKMKR+sxe5i+H277vfzbmYbNfvC6bUQcKMcNcAJXJrF8m84tG/l
         Jpi5ZIQkJr9UhzwfMcVs5l8IzgQiRffdYHpN4MF/Fb4JGDdQ/o/FlJin7UKIiMQ2mv0S
         obmL+dnm7DT6PFDqNcgba926E1lOZzYOzALLMJUXr2r7bV7IRRyA7DrhBVrq0zdUpYty
         jCSbLTOOQiLm8DvxO8OrLgsaRduJtDSXKLZtBVyS6MdKq8p22yw0zoHcLMY7eZ8uAHnd
         6SlnDEVtlwO2DmfpoOkacQvPTFaI+TZngkp5uKPoLmawCRcTsKCBPu/2q/jvp01gwHr6
         mB8g==
X-Gm-Message-State: AB4q+uHB/8f4cFL5aU0lfcedwCmwX4CYujyGVx4GUBHi656qi9od5ekw
	8Uona9OyJ9sFkawD/iI78N+bHyoy7Cqqs63xMZUn0ALFx32t/eu81yfTC1cAdjyQxO7yP3pk9ua
	YwrTKcklv8C1xFryscpcuLkbTTBfe+USxU68wm8kf20qThMvhu/mhfP3NOeOLlkWiAZvXuic1Gi
	oiPkHd/ayK9rj5JHihfdbCj/LmwR1I0m+ZVM7k0kA=
X-Gm-Gg: AZFdTZdO7p/SxC8+QTY1mbGm+51ugejSKSA+5Lp7nvr3YHFsZ0ENmyIadxxKbPDiWXF
	H3UR++QJhgzCwlNGwn1XlqinvHLfvusYn6PZfzwdb8ASJfFm/krNOn5bfLheGaWAbKQCCmcecId
	9fbQD0R5ALOwOlCpmvnO3EiEGnfDO0IKX1IC2N/SgsjWdwFEBxu8blXirhpA==
X-Received: by 2002:a05:690e:1185:b0:67d:e707:d67c with SMTP id 956f58d0204a3-67f72428d21mr5295029d50.74.1796718814825;
        Tue, 08 Dec 2026 00:33:34 -0800 (PST)
X-Received: by 2002:a05:690e:1185:b0:67d:e707:d67c with SMTP id
 956f58d0204a3-67f72428d21mr5295020d50.74.1796718814331; Tue, 08 Dec 2026
 00:33:34 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207-nvmem-byte-mask-for-split-macaddr-v6-0-a2598b14abbb@oss.qualcomm.com>
 <20261207-nvmem-byte-mask-for-split-macaddr-v6-1-a2598b14abbb@oss.qualcomm.com>
 <sashiko-outbox-253878@kernel.org>
In-Reply-To: <sashiko-outbox-253878@kernel.org>
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Date: Tue, 8 Dec 2026 16:33:23 +0800
X-Gm-Features: Aa3M54qwJeeoP6p40ItCnvEzT6975nDwHlUwYj6FFzLE_LmdA17mcP2qeAz-6ss
Message-ID: <CAPTcHHSeB9VF7MHh0Y_3SQqUfJmkAH2s7rFTqz-j7JpZAyFMyA@mail.gmail.com>
Subject: Re: [PATCH v6 1/5] dt-bindings: nvmem: layouts: add Qualcomm eFuse
 Ethernet MAC layout
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAyOSBTYWx0ZWRfXzlZG8bnL/A+P
 jRdpqE623KN0xxsBMSvBRJiR3cA6GtjUuniMevc/HFXUdvWM8Uccl2BejVVSME1xrZDCtq+aOpf
 gRFQy+PvTh2egGbIF5k4swh7YJ5oSI9ql6Bd5lU37cvGjlqTsp5NmKWbUKlrMc2gtr1WXtjy9Ps
 I+S4s+bMsHfruh0QS1gL/huSF7mFPlp0OR/2xz2auAeLVapoVephWx7oNsdBzHN4MIbQC4jdYU+
 upRIU3w2Csag0E6MWgMJv4sDb6ZmIqLxmQFpcGjQSeCCXemENzAIG+p9zBr+ElF3Z4Nr7MzcXgr
 qfYrQmgsqlNRj9rmPpIfEUrQw6q5XC0zpOoxtXcQMGwpt5dzT18Lgg5WKmc3L/cjNpcWFdFDmEF
 GaFMW0RL9M45XeXHisr2nDgF1EI79rxcS0LQ1WEvd9WUXHX+OnMESbF3eoEA0lSY+/qbpUrZOwO
 WoOo82X1FTTorJppgmg==
X-Authority-Analysis: v=2.4 cv=UePE26SN c=1 sm=1 tr=0 ts=6b17c0df cx=c_pps
 a=VEzVgl358Dq0xwHDEbsOzA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=yx91gb_oNiZeI1HMLzn7:22 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8
 a=XDRZs6hJpjYCx0LoA78A:9 a=QEXdDO2ut3YA:10 a=uujmmnXaIg8lM0-o0HFK:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAyOSBTYWx0ZWRfX2/qhG16HnMwv
 Gk38ZjlCfGZFsZl9zn4is6DW7WSjLVmMBKXdgAruF6/nlebOCMaE+e3bC41tz4prbiBR3VeKnp5
 keiTcZD+bD/TZnNpHYzzpiDkFVqSxsg=
X-Proofpoint-ORIG-GUID: dmo95UkydEsgRGLsPIEo_ymSu_1_cRuD
X-Proofpoint-GUID: dmo95UkydEsgRGLsPIEo_ymSu_1_cRuD
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 bulkscore=0 adultscore=0 spamscore=0 malwarescore=0
 priorityscore=1501 phishscore=0 impostorscore=0 suspectscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080029

On Mon, Dec 7, 2026 at 7:15=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 4 potential
> issues to consider:
> - [Medium] dt-bindings: nvmem: MAC-only layout blocks other cells and
>   splits QFPROM
> - [Medium] dt-bindings: nvmem: mismatched cell unit-addresses and
>   decimal-only regex
> - [Low] dt-bindings: nvmem: off-by-one reg size bound for qcom,byte-mask
> - [Low] dt-bindings: nvmem: trailing whitespace in
>   qcom,efuse-eth-mac.yaml
> --
>
> commit bcf67e2cadfceb286bd23d62597e5544611596b2
> Author: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
>
> dt-bindings: nvmem: layouts: add Qualcomm eFuse Ethernet MAC layout
>
> This commit adds a Device Tree binding for the Qualcomm eFuse Ethernet MA=
C
> NVMEM layout, registers it in nvmem-layout.yaml, and adds the
> qcom,nord-qfprom compatible to qcom,qfprom.yaml.
>
> > diff --git a/Documentation/devicetree/bindings/nvmem/layouts/qcom,efuse=
-eth-mac.yaml b/Documentation/devicetree/bindings/nvmem/layouts/qcom,efuse-=
eth-mac.yaml
> > new file mode 100644
> > index 0000000000000..5c87b2ebd6301
> > --- /dev/null
> > +++ b/Documentation/devicetree/bindings/nvmem/layouts/qcom,efuse-eth-ma=
c.yaml
> > @@ -0,0 +1,93 @@
>
> [ ... ]
>
> > +patternProperties:
> > +  "^eth[0-9]+-mac@[0-9]+$":
> > +    type: object
> > +    description: Ethernet MAC address cell
> > +
> > +    properties:
> > +      reg:
> > +        maxItems: 1
> > +        description:
> > +          Physical span within the NVMEM device as <offset size>. The
> > +          size declares the byte range from which MAC bytes are select=
ed;
> > +          the highest set bit index in qcom,byte-mask must not exceed =
size.
>
> [Severity: Low]
> Should this say "must be less than size" (or "must not exceed size - 1")?
>
> qcom,byte-mask uses 0-based bit indices for bytes 0 through size - 1, so =
a
> bit index equal to size addresses one byte past the reg span and is
> rejected by the driver with -EINVAL.
>
Yes, this change should be applied.

> > +      qcom,byte-mask:
> > +        $ref: /schemas/types.yaml#/definitions/uint32
> > +        minimum: 1
> > +        description:
> > +          Bitmask selecting which physical bytes within the reg span
> > +          contribute to the 6-byte output MAC address. Bit i set means
> > +          byte i of the span is included; selected bytes are compacted=
 in
> > +          ascending bit-index order and remaining output bytes are
> > +          zero-filled. The number of set bits must not exceed 6. Absen=
t
> > +          when all 6 bytes are contiguous.
>
> [Severity: Low]
> There is a trailing space after "Absent", which triggers a trailing
> whitespace error in scripts/checkpatch.pl and a warning on git am.
>
Yes, will fix this.

> [ ... ]
>
> > +additionalProperties: false
> > +
> > +examples:
> > +  - |
> > +    soc {
> > +        #address-cells =3D <2>;
> > +        #size-cells =3D <2>;
> > +
> > +        efuse@360d4320 {
> > +            compatible =3D "qcom,nord-qfprom", "qcom,qfprom";
> > +            reg =3D <0x0 0x360d4320 0x0 0x8>;
>
> [Severity: Medium]
> Does restricting the layout solely to eth[0-9]+-mac cells with
> additionalProperties: false prevent other QFPROM cells from coexisting on
> the same nvmem provider?
>
> An NVMEM provider supports at most one nvmem-layout child container via
> of_nvmem_layout_get_container(), and direct child cells are deprecated.
> As shown in the example, this forces carving a QFPROM block into a
> synthetic 8-byte qcom,qfprom node just to attach the layout driver.
>
> Supporting both generic fixed cells and masked Ethernet MAC cells in one
> Qualcomm QFPROM layout binding would let the full QFPROM node use a
> single nvmem-layout container without splitting the hardware block.
>
For nord SA8797 SoC, the efuse@360d4320 node is a dedicated 8-byte
slice mapped solely for the two Ethernet MAC cells. No other consumers
need cells from this region, so the carved-out approach is clean and
there is no coexistence issue in practice. Supporting mixed fixed +
masked cells in one layout is out of scope for this series. And only
the nord.dtsi will have this node defined carving out this 8-byte
region.

> > +            nvmem-layout {
> > +                compatible =3D "qcom,efuse-eth-mac";
> > +                #address-cells =3D <1>;
> > +                #size-cells =3D <1>;
> > +
> > +                eth0-mac@1 {
> > +                    reg =3D <0x0 0x6>;
> > +                };
> > +
> > +                eth1-mac@2 {
> > +                    reg =3D <0x0 0x7>;
> > +                    qcom,byte-mask =3D <0x5f>;
> > +                };
> > +            };
>
> [Severity: Medium]
> As reported by Rob Herring (Arm) on v5 [1], do the unit addresses @1 and
> @2 contradict reg =3D <0x0 ...> here, and does the decimal-only pattern
> ^eth[0-9]+-mac@[0-9]+$ reject valid hexadecimal offsets?
>
> Unit addresses must match the reg base address and use lowercase hex
> digits per dts-coding-style.rst, so offsets containing a-f fail schema
> validation.  Changing both nodes to @0 instead triggers dtc's
> unique_unit_address_if_enabled warning across sibling nodes.
>
> Adding an optional comma sub-qualifier as in fixed-layout.yaml
> (@[a-f0-9]+(,[0-7])?$) would disambiguate cells sharing a base offset whi=
le
> keeping unit addresses aligned with reg.
>
The @1 / @2 were used to  avoid dtc's "duplicate unit address" warning
in previous version, since @1 @2 violates the DT convention, will
change it to @0,0 @0,1
And extend the address pattern

pw-bot: cr

Best Regards,
Hongmei Xu
