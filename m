Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796627105;
	b=2DnzpcyLBpxIuQ9vyn8I5ANyf987L/0/MnHLvlF7zP0Dm/Mwe9rYhzvJ1f2YaZ0Yjntf
	 jDxD/u0kVLjmH0Yw03pSgkjN8NMlucWKZss8qhJHyucdbu1s7A4Dxn1L/foQAn+HxT4Ui
	 osPr3KdUAeJiAGCnAqnLdJ73ER1vikf6TSrThwarB0tL/BsoQNSvYVysC303oSHJ3AFOG
	 oOJ7dGFY2pZOvoyN+yXPQaxwDljSq+XVbZOCBnNQFbli2A91DEDeziOIsayGxs24HwKbu
	 6k+uyiVFgbz0e8YjtoL9n0yaL/s4r/Rg2hazZUTrBQ2jc0X5CFMXhELqXRLQ8vp6Ulw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796627105;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=twCwOHj3wmQIkYFWaDjIxKEapywvnR3xhgIutcL+V7I=;
	b=OXear2lX/iOCAwRAO6gWS9X7gYrnv+W3HC8jX3mOiTEAq1g/87eAJwRGdBbpa7d9O7kt
	 MrTcJjSc6kDpyOxmWFAQimTY8aGUOJTnLLxn4T0TKNrDEjEHR1iWk6e3TqqDKVI0ebsFm
	 n7Wsf5eoek2ICNYMwUv9Rb+ncyVwUh0Eqshwme4lW/lqiPN5Q4MAk9xwVOKwW5j4SuoIt
	 dIC/7EwLiR0Ywz5HP4zkpCHm0cs5xWB4b0rep/LC6OxQ87H2TyB3cqKmhWoaEPkPGcFGP
	 5me/uXTVQYsUhjGGELOUCLzFmwNCPenilEucWyC7nKVpp3JBC7qjXYUPuZsxv7nOTFw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RO4YZQBd;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VIEledvE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB87B606A31D
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 07:05:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB87B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RO4YZQBd;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VIEledvE
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B76juPC2321806
	for <devicetree@vger.kernel.org>; Mon, 7 Dec 2026 07:05:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	twCwOHj3wmQIkYFWaDjIxKEapywvnR3xhgIutcL+V7I=; b=RO4YZQBdqHeMip1c
	AW/J5RlYrEsub7U/uTILsAE4WK0vtrQYlgmOSLU1YdOecN3d5oB5wiDf0SV8CnM2
	+XGh+uFfzQEjofFiNokNPRvtETN9onEC9LHCW/AjoF12t76w6EUnxBO9zw7oekn/
	3U71ZzMpXCCSlUELVDjC6pY6Ikf1+QKdaIX0HP+V1+KaC7IIIxeWXQ2hZEx6EWA1
	iIL+PCD757A5qPGMHQyVgVOY1O98haeTKluRK8JLpCMTYtTZPbXTBqvM28uE+HE2
	WNKoOZ1BwCsKXeqr4jmJJV8ZRbKYmaHkOCe1WB0BJuX0LztNU5URahnYO63zxDRt
	bZ91DA==
Received: from mail-yx1-f69.google.com (mail-yx1-f69.google.com [74.125.224.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbjs65xr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 07:05:04 +0000 (GMT)
Received: by mail-yx1-f69.google.com with SMTP id 956f58d0204a3-67dbb53a803so5517638d50.0
        for <devicetree@vger.kernel.org>; Sun, 06 Dec 2026 23:05:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796627103; cv=none;
        d=google.com; s=arc-20260327;
        b=ok79kueEKORW/F4A2jitEKtBN1C0DtOn4FbRUW0qNVBv9fhTs+x86Tka3cvRw04aEo
         eL3nox9JQ4AJsFASRsAXh1MYof3Uc85mH84gzhV2Dyj+03YishWbknluHId9gzyRpjUR
         YRLtQYV8s2hODtAd1B9+qXKPEQyU5ZDwJNyyFlM4fC9gqVdYB9OjD+kNt2IFUsXkSg7k
         nRd0wduEFWcjRcQdGck4dbq0evKgjCpNUu9x5/oXRdVWTeThBZGkPgZs2b1fkCcdEzlR
         0bSqlPGLAOWmqvoe6AJEAlZBB2CkOdBsHRuZqyR1LMleBVsCNj0IlJC8u6L7e4d0mBWi
         gH/w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=twCwOHj3wmQIkYFWaDjIxKEapywvnR3xhgIutcL+V7I=;
        fh=+Kn94FVzl6rE7mDhn4pFvEHlRshbQ57dQ5o19v04Oyg=;
        b=A/nfld1vB+Vi6agjsTCH3eHNTffAMirO5K+hIn0r8OuV/2jHKJSoLlE81TclxpotKG
         kIcKG7gnL2Sq2Ygi80AjlOzCbDeB0q/qMVbnygLb2uCf5KtNiKQttz0rEhhamo/a6ot7
         FmWUgDyZHMVNnidNY6SkUeQ8JRVdPltBba5mUcUw0YIKsmWNRa+SSm9PtL79wBPz5YKm
         GOViZgXkYoMqGCCbUt6I7Ax3R87DpKttmhdhgkSyMBfLR2/hu4hqx9Gwc83xgwAUTHwE
         7u1B32cGf7CSh/ovLhIiG/a5W2fZLIoYTF4KDYWMXHzxK03b9ng+Tv8q/AGETkAMbJsX
         8seQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796627103; x=1797231903; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=twCwOHj3wmQIkYFWaDjIxKEapywvnR3xhgIutcL+V7I=;
        b=VIEledvEQCBkkKPZMJSu98xZI6KIkMiayQqDavfdk2parfr1cOOkTuOxf5kIDD7/qX
         FYaGtDFmKn9YsUNEL2wtjKsrU1m2UfAu5kzh9lnH4bshbHqrxlx2pvwirerfy7BP1KJ9
         64F/ASwPu/CS+qdYALhs4ABIfOU2wjm+MzYxgOswFgNHrCqSTHjuuC9ia93nAq9EHPXw
         ZkmbG7ym+nDJRMkBxMVrfXOSH9JE5vp4vHxEbY+X2qFJPJAzeGXRJA91nIplTOOCnMnr
         1QlPB5ZeO/HF8MDmZ+1LasXbukMLq/n8B9e7UwckuYHCfusRgk/r73y/d3zjpIRjnPS0
         snAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796627103; x=1797231903;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=twCwOHj3wmQIkYFWaDjIxKEapywvnR3xhgIutcL+V7I=;
        b=LxDn0tLkZFFse5dVMbdKindEglzukBXcxlY2oEV3+Kv2KTY4oRmPhbu9n7ooCYWT5e
         IsL6P57EFiK3IAYGAbjx9Qfo4Dd7y8DBT+NSXQVOE+ctQ1B6cKEsrKWsgfNWTBPIGIzT
         7VO76CpDvcgVvtetS8D0U9Dj/Di2Yb3uoWWQwqS7+0UCAQLNcChqjZrLRw8IAJsy8l8w
         0m77Q36OtiGoJiJKNiIFZRKX3gBhp0zNcjt7F9xV84d2rmGbNFKIFIVihpDu/zlUf6ja
         4GiDIXULlXEVYqFwsMzmkHmQAkWDBCzGqDKVqXFDL4qH+woNz9jZOV2omk4Ey300Oiic
         wB6g==
X-Gm-Message-State: AB4q+uGnXHHU6Z1913tAGryvFLKnFXFJbQai0PelY0MW6ObCEAvzM1c7
	+4u9hNAZzYYaLZ+myDMaMeAF+8BoIjd3x3gIYQ7562aff6bCerRCdBRL6pVqjd+b183kprOWTmH
	3yuQLFFnJ2O+Qvsbq8/TXnVsGPmh0AY6v9FahwkaaZeqvVf0J0Wxs+UaMoEydAUGTqcc83J3IoT
	byyWtZDZn7ZTQ21/XBl441X/v6LvNf8QLPQypwQHg=
X-Gm-Gg: AZFdTZd7lFh3fbarwez4+vMRMq/x/zZRPo0deMO9HdBtH8F+NebmVY6iYL2Z2g8XmVI
	xHNl5SAsPlHL3bDO/22veP0pR+DEQb4o8MkSEHVQ1BoDq7Wz8pJ31Km9Af2gMg9+kY5Esm6oT5o
	zMolM1Xq6itiuxgh0uc42h4zaSUbecjO+bKubIkBdzW2Y7rgAipQjN5LpKdQ==
X-Received: by 2002:a05:690e:4893:10b0:67d:e6f2:bd03 with SMTP id 956f58d0204a3-67f72422dd5mr2610318d50.68.1796627102921;
        Sun, 06 Dec 2026 23:05:02 -0800 (PST)
X-Received: by 2002:a05:690e:4893:10b0:67d:e6f2:bd03 with SMTP id
 956f58d0204a3-67f72422dd5mr2610313d50.68.1796627102270; Sun, 06 Dec 2026
 23:05:02 -0800 (PST)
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
 <sashiko-outbox-249239@kernel.org>
In-Reply-To: <sashiko-outbox-249239@kernel.org>
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 15:04:50 +0800
X-Gm-Features: Aa3M54rbakDn3VQUu0czGdtdadQKvWgUNAxJG5jInpIO9DnHDgwkQo_DUYB7TlQ
Message-ID: <CAPTcHHTfSShTm7gmxCE5A3e-xxg=parqYdpbV5M1+oYUgiEwaw@mail.gmail.com>
Subject: Re: [PATCH v5 1/5] dt-bindings: nvmem: layouts: add Qualcomm eFuse
 Ethernet MAC layout
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAxNyBTYWx0ZWRfXyBK7yRCotchE
 /j968ubMjGTJOcLQWE57rFRUYXnsnB/N8FIRdbIxZKk5O21vwqDOZP9ISALrQ9d1Me4UwcBLhuZ
 gV/VPrI9rAenlF55vKzsyqhi6qL2ECg7TovhY1YU7sREiXQsbyk07sJghc6WRX2sGU2KtqKDiw/
 sIojT03e5oVdOvWmpJoY9dj/Jc8GiuwQxZnUuLdI3544W1ZENey89BhO5OFCNGnX0+kcDp/giVQ
 MwO/Q8fmeSQ035+AFIUk87IiUSMzeTfPXrxCTAKf+0R456tfC+Wv6EsKzniDTxER5b1rIKC+E3Z
 GqO27xRCC7mcNN37c0WxCaxBVZDZMaOeL5bYkRqicrpWy1MadqQ3XhyYVCKdg8O62gXYRVSiCYq
 tuQIycYWczjn/VAFvqOkBdrjjt40qnUO3VOf/qCDzrPItznh6zWSUtow9HyvBqxn2BgumQw5FYb
 ySjQsohbzUSFNTUH4bw==
X-Authority-Analysis: v=2.4 cv=OqzaWC/t c=1 sm=1 tr=0 ts=6b165aa0 cx=c_pps
 a=J+5FMm3BkXb42VdG8aMU9w==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=_K5XuSEh1TEqbUxoQ0s3:22 a=c92rfblmAAAA:8 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8
 a=9epPM8AGjcWEaf7ySm8A:9 a=QEXdDO2ut3YA:10 a=Epx66wHExT0cjJnnR-oj:22
 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAxNyBTYWx0ZWRfXwW/0fkJpPutR
 DZatYCAqTQ+aimdXGPJQ5hIhPM7E+ncHy7rqU5OgIbg6giEwPKjR98BkbY45/q6XPNw2UuBP6le
 PfeaMgMSrv2dm77QfLrQpn67y6wDXf4=
X-Proofpoint-ORIG-GUID: -7yqy4-NAwMWclnJR4hp9uxm8xNxVkqx
X-Proofpoint-GUID: -7yqy4-NAwMWclnJR4hp9uxm8xNxVkqx
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 suspectscore=0 lowpriorityscore=0
 spamscore=0 clxscore=1015 bulkscore=0 phishscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070017

On Fri, Dec 4, 2026 at 2:40=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 7 potential
> issues to consider:
> - [Medium] dt-bindings: nvmem: qcom,efuse-eth-mac.yaml unreferenced with
>   select false
> - [Medium] dt-bindings: nvmem: duplicate @0 unit-address on
>   shared-offset MAC cells
> - [Medium] dt-bindings: nvmem: example 4-cell reg lacks 2-cell parent
>   bus node
> - [Medium] dt-bindings: nvmem: byte-mask lacks qcom vendor prefix and
>   minimum bound
> - [Medium] dt-bindings: nvmem: reg size marked informational and leaks
>   driver terms
> - [Medium] dt-bindings: nvmem: MAC-only layout blocks non-MAC cells and
>   splits QFPROM
> - [Low] dt-bindings: nvmem: unused node labels in qcom,efuse-eth-mac
>   example
> --
>
> commit 83a0f7d91e8c47c792f2963b9b58a84133cc3b0f
> Author: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
>
> dt-bindings: nvmem: layouts: add Qualcomm eFuse Ethernet MAC layout
>
> This commit adds a Device Tree binding schema for the Qualcomm eFuse
> Ethernet MAC address NVMEM layout and adds the qcom,nord-qfprom
> compatible to qcom,qfprom.yaml.
>
> > diff --git a/Documentation/devicetree/bindings/nvmem/layouts/qcom,efuse=
-eth-mac.yaml b/Documentation/devicetree/bindings/nvmem/layouts/qcom,efuse-=
eth-mac.yaml
> > new file mode 100644
> > index 0000000000000..545aeb1741ce5
> > --- /dev/null
> > +++ b/Documentation/devicetree/bindings/nvmem/layouts/qcom,efuse-eth-ma=
c.yaml
> > @@ -0,0 +1,87 @@
>
> [ ... ]
>
> > +select: false
>
> [Severity: Medium]
> Should qcom,efuse-eth-mac.yaml also be added to the oneOf list in
> Documentation/devicetree/bindings/nvmem/layouts/nvmem-layout.yaml?
>
> With select: false, this schema is never applied directly, and
> nvmem-layout.yaml validates nvmem-layout nodes against a closed oneOf
> list with unevaluatedProperties: false.  Without referencing it there,
> make dt_binding_check fails on the example below.
>
Yes, this will be fixed in next version.

> [ ... ]
>
> > +patternProperties:
> > +  "^eth[0-9]+-mac@[0-9a-f]+$":
>
> [Severity: Medium]
> Can two Ethernet MAC cells that share a starting eFuse byte offset avoid
> a duplicate unit-address warning under this pattern?
>
> Because nvmem-layout uses #address-cells =3D <1> and this pattern allows
> only a single hex offset after @, sibling nodes starting at the same
> offset (such as eth0-mac@0 and eth1-mac@0 in the example) share the
> unit-address @0.
>
> dtc checks unit-addresses across enabled siblings regardless of the
> node-name prefix under -Wunique_unit_address_if_enabled, so
> make dt_binding_check rejects this.  A sub-qualifier like the one in
> fixed-layout.yaml (@[a-f0-9]+(,[0-7])?$) would disambiguate them.
>
Yes,  this will be fixed in next version.
> [ ... ]
>
> > +      reg:
> > +        maxItems: 1
> > +        description:
> > +          Physical span within the NVMEM device as <offset size>. The
> > +          driver uses byte-mask to determine the actual read length;
> > +          size is informational and conventionally set to the physical
> > +          span of the MAC bytes in the eFuse.
>
> [Severity: Medium]
> Should the reg size cell bound the bits set in byte-mask rather than
> being treated as informational?
>
> Allowing byte-mask to determine the read length independently of reg
> breaks standard reg semantics and lets a cell reference bytes past its
> declared [offset, offset + size) span.
>
> Also, this description and the byte-mask description below refer to
> Linux driver behavior ("The driver uses byte-mask...") and kernel
> symbols (hweight(byte-mask), ETH_ALEN), which writing-bindings.rst
> asks bindings to avoid.
>
This makes sense, will change it accordingly.

> > +
> > +      byte-mask:
> > +        $ref: /schemas/types.yaml#/definitions/uint32
> > +        description:
> > +          Bitmask where bit i means physical byte i in the eFuse span
> > +          contributes to the output MAC address. Valid bytes are compa=
cted
> > +          in ascending bit-index order; output positions beyond
> > +          hweight(byte-mask) are zero-filled. The number of set bits m=
ust
> > +          not exceed ETH_ALEN (6). Absent when all 6 bytes are contigu=
ous.
>
> [Severity: Medium]
> Should byte-mask carry the qcom, vendor prefix and a minimum: 1 schema
> constraint?
>
> Because byte-mask is a custom property defined only in this
> Qualcomm-specific binding, writing-bindings.rst requires a vendor prefix
> (qcom,byte-mask).  Omitting minimum: 1 also allows byte-mask =3D <0> to
> pass validation even though zero set bits conflicts with the absent
> property case (6 contiguous bytes).
>
Yes, this makes sense. Will change it.

> [ ... ]
>
> > +additionalProperties: false
>
> [Severity: Medium]
> Does restricting this layout exclusively to Ethernet MAC cells prevent
> other QFPROM cells from coexisting on the same NVMEM device?
>
> An NVMEM provider supports at most one nvmem-layout child node
> (of_nvmem_layout_get_container()), and direct child cells under QFPROM
> are deprecated by nvmem-deprecated-cells.yaml.
>
> With patternProperties limited to ^eth[0-9]+-mac@[0-9a-f]+$ and
> additionalProperties: false, no other QFPROM cells can live in the
> layout, forcing a synthetic 8-byte qcom,qfprom node as in the example.
> Supporting generic fixed cells alongside Ethernet MAC cells in one
> Qualcomm QFPROM layout would keep the full QFPROM block in one node.
>
This layout node intentionally maps only the 8-byte eFuse region
holding MAC addresses. Other QFPROM data lives in separate nodes
covering different address ranges and uses appropriate layout drivers.
additionalProperties: false is correct =E2=80=94 this driver's sole purpose
is MAC address extraction with byte-mask support, and mixing in
generic fixed cells would require the layout to also implement
fixed-cell registration.
Using a single large QFPROM node covering the full corrected region
would cause the opposite problem: any other node trying to map a
sub-range would get -EBUSY from the QFPROM driver.
> [ ... ]
>
> > +    efuse: efuse@360d4320 {
> > +        compatible =3D "qcom,nord-qfprom", "qcom,qfprom";
> > +        reg =3D <0x0 0x360d4320 0x0 0x8>;
>
> [Severity: Medium]
> Will this 4-cell reg property fail dt_binding_check without a 2-cell
> parent bus node?
>
> Top-level binding examples default to #address-cells =3D <1> and
> #size-cells =3D <1>, so this reg is parsed as two entries
> (<0x0 0x360d4320> and <0x0 0x8>).
>
> That triggers a unit_address_vs_reg mismatch against @360d4320 and
> violates qcom,qfprom.yaml, which only allows 1 or 4 reg entries.
> Wrapping the node in a soc node with 2 address and size cells (or using
> a 1-cell reg =3D <0x360d4320 0x8>) fixes this.
>
This will be fixed in next version.
> [ ... ]
>
> > +            eth0_mac: eth0-mac@0 {
> > +                reg =3D <0x0 0x6>;
> > +            };
> > +
> > +            eth1_mac: eth1-mac@0 {
> > +                reg =3D <0x0 0x7>;
> > +                byte-mask =3D <0x5f>;
> > +            };
>
> [Severity: Low]
> This isn't a bug, but the efuse, eth0_mac, and eth1_mac labels are not
> referenced anywhere in the example, which violates writing-schema.rst
> and fails scripts/dtc/dt-check-style in strict mode.
>
This will be fixed in next version.
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204-nvmem-by=
te-mask-for-split-macaddr-v5-0-13c12a99383f@oss.qualcomm.com?part=3D1
