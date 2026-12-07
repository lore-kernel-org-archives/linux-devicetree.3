Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796629517;
	b=r8YF2Ql30KFOHubq8wFB01CZZzp0ZP5Hj4lVu17wQwmNFwMAJBKuCVn6YH9g6JVT9wWv
	 Kb+xuyHv1xnqP4rWQwmjpOP5GYogqIKfd5VLAxCKyFjTXXbSwGSKdtAnFjNAJH/XouU7T
	 GV09XZ6CuXtW9hHV01iT9MM2p+Wn7p7vgoYtaq9tzpFRHEaOGh6uBXkU84DCCb5ZjOt0R
	 ZO1P3GQD+2nULuvRrhIVRHqON9ryPss3ITMsR99SanAwDuk/qSULBkalfUpKhHh0hK9rp
	 3J/bdxCyC6fmsFl4AxP4sbTyLXOUTq8ndddKjK7HC18oRrEurgPU0eSfinRw9ry+aCA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796629517;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=m8kmI5hwl9kln9w1trdftDWl2fVdXH7wLrM0DgCmnAE=;
	b=2eaYjpDnKzaCp/+elqkKqVioh1IDw3xisAxfSROURy2vxk3g0FkdccP4S2ALcB1zyLpU
	 FAUf87pg/kWRgRpPHjWSI35HEaTLr7lw6NVCwU/fuvnC0pcI7LV3NWCeMYuNlz5LVj24J
	 BTPPRn0Dy8sv8hmVd5ghz46yWEo3qtbd8YogigfoTfq+hN0kJHBBKvH4kRUqiZNAPucYG
	 L9E15mNAoN63/2e+HJ7dIWOR9Ccr/LS0I/lv50MA3dcRTlE2CCOOXOdKUe/Z5XjUcrq7p
	 S8ay0zBufAgiYBGAcTXrl0RbPpdLu0c1TAUms6GhGAIz9YoIfxBn7XcDGy4XE+pz+uw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Q7NB7W2D;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CRFhdniL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52DFB606A324
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 07:45:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52DFB606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Q7NB7W2D;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CRFhdniL
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B76k1sE2372999
	for <devicetree@vger.kernel.org>; Mon, 7 Dec 2026 07:45:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	m8kmI5hwl9kln9w1trdftDWl2fVdXH7wLrM0DgCmnAE=; b=Q7NB7W2Dy5mMFMdo
	83gi+R8YN3ewXNwwkznJSi1qHa0dk95p1mk6szcK8o/m+/rcnRCjuRoehoRW7G8X
	8/Hsmd7aq7Qo3TAcIA9N5vbGZ9NeFuQZW+/aBed2MesqGkeStjF8Gtng5aVPn5gy
	eX1jN28ZQ6KspISILZ2WbvDQsuEw4lQVTCd+BRITPINLt1brIxhrkgisTZ5hYehx
	eVL2bcMQuJSPMrOXERjH62kwLCgbucW08KVOjgMXq5txzC16aC4PJ0jeW4ErxWAw
	VW6BU4E6DbBa8vncYzo7LPzWH+GQO6Wo6gGT9qSaJh/kaIEOayHB1UZFRsxkv9/N
	5veuag==
Received: from mail-yw1-f198.google.com (mail-yw1-f198.google.com [209.85.128.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbnj6ahm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 07:45:14 +0000 (GMT)
Received: by mail-yw1-f198.google.com with SMTP id 00721157ae682-8b4ca583164so47631727b3.0
        for <devicetree@vger.kernel.org>; Sun, 06 Dec 2026 23:45:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796629514; cv=none;
        d=google.com; s=arc-20260327;
        b=WeTJnbNoA81RKJixQhROv+wN8J+Kw0CHx61VMcbqENzKgczIRN1AWw5vOPAQvlGTx5
         ehzx7HMsEdqLoZRatFSyftn/ORcXDTj/fYnEYREeAtl4N5xV8gyCtIpPzPcldQoE1day
         fxrgE7iKP34xGup83/g8mQAYUZ48Qqi0Ups5tgq4sC2bxFeRkENla0Vmf85tdIe7tYJf
         3+EzNXTpAi+JxkQ49sNDmpqokrgCAIsM8w2ZINwV6puDng24JLK+PNIg+RwxFpFulnLh
         hVBMwXM4MDptOkGmIuuwX1hJlhbQU6xHyVYDmGCPXxRhePX2CEvVFbKbvjWUvOilK0TC
         CaIA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=m8kmI5hwl9kln9w1trdftDWl2fVdXH7wLrM0DgCmnAE=;
        fh=ROpJJk80fYbuO3g8kR6mD9BASBZFpRBJNHBvrhpppgA=;
        b=X7atMTFYyNYG3JB4CFeMQHlswSYUOO7BmAy7oa8wmaiVA0kUG7VtG9h+11zf3HWSjT
         bDCnVKiZIwwLxpPFb+ZyIhESv1powrukaw2DAnennQxRd9i1mxfGj/riiKHNrgGHGzbo
         IY/aW2SDaBZp+myEGT+sHlMmZ+b6CsSZHPg9NI9andt9FEmPuRRA/W5LpMXif6doO2lM
         hNMlUvyIgee+Z9/m2Q5dpRaJ9ja1M9/2tU/BNW4Lu5wPRN/DOJfkYtQNXv+bZGIa4xhU
         lZQMm3yzIDqcSjKsbYKqHSDJZJzdRo0QoKmDwDDOCdAJjj5DdxOZ9J+UrvdCJPTCVRgU
         w5YA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796629514; x=1797234314; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=m8kmI5hwl9kln9w1trdftDWl2fVdXH7wLrM0DgCmnAE=;
        b=CRFhdniLZfznwEia8pywzJ0Fd25GdY7aCpjkT68Pifj7RIP0NCIrkP8dzM7X4w7oBI
         6XZKYY2O9uVLa1R5af9yDPy5hdYUKJHGLZcQBxm2tWVyj92kScB2gD8mn9zdk6w8knSV
         Isy5S49lQkpKJ4v6HM09BqbKj7yeTbuWGvN7nBzxeGUBrAf9ogPBx14bbEvIdMXEdiHV
         +MgaMYbewTITZVviq778L6dmShdVKg3NtKnnA5oNibVtWbd900aNDvo/CnsPVWeR2v9p
         UGiyH3GTzYSptluiPAQL8Mg+8/FEJ1ZG7l5y+h6zCFwVWlBmp2q/efBzVHxjokuTnSfX
         P0Hw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796629514; x=1797234314;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=m8kmI5hwl9kln9w1trdftDWl2fVdXH7wLrM0DgCmnAE=;
        b=VAyfvYCJc74jlQEXZQ0G/2xjiuUWlqIxyrftfALueNgzpXIKyxXnL0E/uMFQUZrW77
         CvyrASEx7SUBFFqvHgmwqMLoEHPRxGJoxVhAdYCIbeN/MtRBGawcHtNuIf6VM/qiHcyq
         Yqjq4Lm5UKfhQZArkI41vEftm3UHYzrR2SQxfTSnAUK4jYiwIC/hIexgC6OSvCxrMeE0
         OzkfASmbUZ8C4W88cl+TzzM5LyhzShRBWGT7l8EM7b9nestYMAZstPmn6q0k+t154Lcp
         MJ3cJRXrmLU7crfclKFohooFXR8uOeV55bGFqawRjepC+i4+rIq2ArEq9oPBEeFFmxDh
         xMgA==
X-Forwarded-Encrypted: i=1; AL+hErECpAu4ot+8hOZg06zzhoGhqqL8poXCgCKEuU34xSNUfhp0hxiEW1UnvDU0xc9COC53APHx7bLwKUsN@vger.kernel.org
X-Gm-Message-State: AB4q+uHYhYBCXxjV8sNbtEKE0PA3TjqjapeaUSvFmrbAykimIf1Eb3iQ
	GAcamiIBSWF+Oddt9WS8IVF7LhhwxiGVx2KIhrKx5f9GIdJEfaijG5OGSH/1A8yupmplTNlAram
	U3WUdkcHL39rrK70rLpAJpbR487vC1B4zvnTRACZeTbLW+cPR50Mbckt4O7Pzv0M2XhWM0Bxo6+
	szShBovtfv8hDO3HOW38r5QUxlYReU4jsCss9wEGA=
X-Gm-Gg: AZFdTZd4pkORqPhAWhRwBHiB9Of7vlMh+j1ncR9/SyMoK6FCDqnVktndNvFbi9MGRJj
	NkUozJ8UrkTtF5il61IpodL/XQvNvAs+jHr9+vxJ94DqMeDaTa7wzNs/NLreECQvGy2Mndgznz2
	Kg9fLduLQvjz+X2CF3dIfhjwLc+wBUUsI+22c0KQjSX/miXhyJHnTFN6JNcQ==
X-Received: by 2002:a05:690e:138a:b0:67d:c5bc:c2a4 with SMTP id 956f58d0204a3-67ece0288famr5666779d50.39.1796629514343;
        Sun, 06 Dec 2026 23:45:14 -0800 (PST)
X-Received: by 2002:a05:690e:138a:b0:67d:c5bc:c2a4 with SMTP id
 956f58d0204a3-67ece0288famr5666771d50.39.1796629513818; Sun, 06 Dec 2026
 23:45:13 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204-nvmem-byte-mask-for-split-macaddr-v5-0-13c12a99383f@oss.qualcomm.com>
 <20261204-nvmem-byte-mask-for-split-macaddr-v5-1-13c12a99383f@oss.qualcomm.com>
 <ff0c4b91-9f49-4531-96e3-f032c9ea850f@kernel.org>
In-Reply-To: <ff0c4b91-9f49-4531-96e3-f032c9ea850f@kernel.org>
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 15:45:01 +0800
X-Gm-Features: Aa3M54p_CLy-6ShjYsqei0LV95tOrnNEKdO8dVc4oIsC7g3zZAfMIWYJSJIKWb8
Message-ID: <CAPTcHHQ41PZfM2J=zegZc6yDNqRX1KPhLKVzWHDncw6LxWhZvA@mail.gmail.com>
Subject: Re: [PATCH v5 1/5] dt-bindings: nvmem: layouts: add Qualcomm eFuse
 Ethernet MAC layout
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Srinivas Kandagatla <srini@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        =?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAyMCBTYWx0ZWRfX1qzFtNTrtMua
 f+9/lwAAobT/T6Il0D9xrIkKsqPVTRnP0XBna7Yal3SrncXbKWld0Pcekl6xT7rQ4NFZouBH76Q
 Yn+mBlv6Idjgq1tPvoCyyIrdRzMR2wY=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAyMCBTYWx0ZWRfXz/fzdj8zH8Ti
 upRDwxex2VVhgA7yxyWng0GRdq2Oqqd0FQIbb90KcgDAQPY9NjNUyzfHmd7AHgq5Tcxx2DNWU9z
 +SUpxaAbVM2+zpj6RjK2TMY2osQ+xcyF8NhEA6FFVB4GBMO1gr4SEweyJYqCfSzyhIhtrbIsNVW
 uyPf6OE/+NHGM4j1OLNJhqz1PVvx/rly7UsCPv79wKfBisyymF0AVGRHLmlY5LMs5HVe0wb9LaP
 1gZyQ05TqlTBUAH5qExLxkZe2Gyd1KAy67uI0vayWhbPLynVi1q5i/4CJRD0Gb+0mPjBBc6EI39
 uGFviUCFtKNg8xmazh2JSZtnVdAMobrZu1E6RTAnMW2wwe/lO84rk+JDyE0lIcqDC/sSMOhZasE
 czu9PTKN4v/jlw8zicZuw5o3fTkGcqatiHl6kyXpD7C75Qm0lE2YVEw5qBQ7AMMpbs7AcLUl3NI
 zI7gFe0zqKymyARPmYg==
X-Proofpoint-ORIG-GUID: MJuO62ODwbONdJMKE36avLo7UDtBD5wv
X-Authority-Analysis: v=2.4 cv=LJbz05W9 c=1 sm=1 tr=0 ts=6b16640b cx=c_pps
 a=g1v0Z557R90hA0UpD/5Yag==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=yx91gb_oNiZeI1HMLzn7:22 a=gEfo2CItAAAA:8 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8
 a=n7KsIxUFW1OTOCI5_GUA:9 a=QEXdDO2ut3YA:10 a=MFSWADHSvvjO3QEy5MdX:22
 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-GUID: MJuO62ODwbONdJMKE36avLo7UDtBD5wv
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 lowpriorityscore=0 phishscore=0 spamscore=0 suspectscore=0
 impostorscore=0 bulkscore=0 clxscore=1015 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070020

On Sat, Dec 5, 2026 at 11:21=E2=80=AFAM Krzysztof Kozlowski <krzk@kernel.or=
g> wrote:
>
> On 04/12/2026 07:22, Hongmei Xu wrote:
> > Add a device tree binding for the Qualcomm eFuse Ethernet MAC address
> > NVMEM layout driver. The layout handles cells whose bytes in the QFPROM
> > may not be contiguous.
> >
> > Each cell node specifies the physical eFuse offset and size via reg.
> > An optional byte-mask property selects which physical bytes contribute
> > to the 6-byte output MAC address; selected bytes are compacted in
> > ascending bit-index order. Without byte-mask the cell is read as a
> > plain contiguous 6-byte block.
> >
> > Also add qcom,nord-qfprom to the QFPROM compatible list; this SoC uses
> > the layout and its compatible is referenced in the binding example.
> >
> > Signed-off-by: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
> > ---
> >  .../bindings/nvmem/layouts/qcom,efuse-eth-mac.yaml | 87 ++++++++++++++=
++++++++
> >  .../devicetree/bindings/nvmem/qcom,qfprom.yaml     |  1 +
> >  2 files changed, 88 insertions(+)
> >
> > diff --git a/Documentation/devicetree/bindings/nvmem/layouts/qcom,efuse=
-eth-mac.yaml b/Documentation/devicetree/bindings/nvmem/layouts/qcom,efuse-=
eth-mac.yaml
> > new file mode 100644
> > index 000000000000..545aeb1741ce
> > --- /dev/null
> > +++ b/Documentation/devicetree/bindings/nvmem/layouts/qcom,efuse-eth-ma=
c.yaml
> > @@ -0,0 +1,87 @@
> > +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
> > +%YAML 1.2
> > +---
> > +$id: http://devicetree.org/schemas/nvmem/layouts/qcom,efuse-eth-mac.ya=
ml#
> > +$schema: http://devicetree.org/meta-schemas/core.yaml#
> > +
> > +title: Qualcomm Ethernet MAC address NVMEM layout
> > +
> > +maintainers:
> > +  - Hongmei Xu <hongmei.xu@oss.qualcomm.com>
> > +
> > +description:
> > +  Layout for reading Ethernet MAC addresses from Qualcomm eFuse (QFPRO=
M).
> > +  Each cell node declares the physical eFuse offset via reg. An option=
al
> > +  byte-mask property selects which physical bytes contribute to the 6-=
byte
> > +  output MAC; selected bytes are compacted in ascending bit-index orde=
r and
> > +  unset positions are zero-filled. Without byte-mask the cell is read =
as a
> > +  plain contiguous 6-byte block.
> > +
> > +select: false
> > +
>
>
> Heh? So how did you validate the schema?
>
> > +properties:
> > +  compatible:
> > +    const: qcom,efuse-eth-mac
>
> Best regards,
> Krzysztof

You are right. In v5, nvmem-layout.yaml was missing
  - $ref: qcom,efuse-eth-mac.yaml
in its oneOf list. With select: false and no explicit $ref from
nvmem-layout.yaml, the schema was never selected by dt-validate and
the example was not actually exercised.

This these will be fixed in the revised series: nvmem-layout.yaml now
includes - $ref: qcom,efuse-eth-mac.yaml in its oneOf, following the
same pattern as fixed-layout.yaml and the other layout schemas. With
that in place, dt_binding_check now passes cleanly.

Best Regards,
Hongmei Xu
