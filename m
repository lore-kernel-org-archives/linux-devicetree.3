Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797572790;
	b=rZ2tgkHuZj2qOrpCgaNXUzsDFz+8xXtiDq/bOiwtFGPb7nfA+rgpqxnlPOQLzW+kViDC
	 Y4QJo2HddLnTTV5z1n1D2zpOeKyoSl67yUYVq0X2g9SMgpJw0HUSBlwAmX5q/3ZX0xJ3W
	 gWpMcJ5z77CDQOfWxh4i32XghH5s3LtuXE0aCWlEchtp9QREJHloJ9KrO7u8OZEM9Cqul
	 NJvOAFcwNgUyMAWKWgrEEhBgAol7cWtQaSz9541xE1ObIghzF5rz39sjmoTvjrLFMmC2n
	 daAASBec/kKSrUi5mhomnvsLcSxjt9NOVJH6B9/yLfXtGafs8TV8R6C3+oOvtqRGzMA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797572790;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=2QwLodswSDuIAcy2Y2UC4oktx9X2yJpJDrGD5Jyooa4=;
	b=i8tjvq863tqYZ6nWv+k6HQrNq0qTI5UIyF8ZsiXLvKjDY7TvD/RuyD2DTnOFIsx8SASa
	 AjUYaqJN+avKQv8/zYCWlLylp0d7RFY3WgfX3K+phulkN9jX7KsiKIOhPMirrayD00KTI
	 CeTzWXSktvQzzPCUxt5RqnLZZH4d4hOifhegiPUMcM1amTLsc3zrGKthLHKDcW6cpwwt3
	 pXHmyI46BS6QDQONTzjVcFENZcSme3TSZAAdeWX2sphhFjzuWQdwdfPErFLBTvPOK02C5
	 SOOQeD5rfm/+QwWliIUZA3AyQbMu+TcgeV2JNGBYnu2wg7vLRLiGW/RQsCeT3SoJSjw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AN7qa9f0;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bNt5V0FI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCD92606A31D
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 05:46:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BCD92606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AN7qa9f0;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bNt5V0FI
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI3boiZ4144870
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 05:46:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	2QwLodswSDuIAcy2Y2UC4oktx9X2yJpJDrGD5Jyooa4=; b=AN7qa9f0QUGCeXSU
	Qs1g9BsO0L7an9GT+ZcqMVlOgc27Irv2s7PQi5bxOt3/atU6TMlJNEMurU+HRHbj
	Jk0+m4h5BQCGxfez7o0DEnXaPrxR6akPUH6smp/qAun5C5J9VYRTLTtStTanOLYy
	3GhGG7wA7ADGJ2b65Be8qtxB6jZMXqEprnIgbvV/Mm1nAyQDPcGgeYuTTbG+d8o7
	wdRwZVWsmLaD9pI+25n8N1DIia/5kBreZdg/z7U771+92IO+xd8/n3aS1wfM874u
	Nfo6/fUdLSFi517WPk2Xso/yXE/kNiSVodfCLn7SEW/clP7HeagGrgLbL+r0WoDX
	8rD0SQ==
Received: from mail-yw1-f198.google.com (mail-yw1-f198.google.com [209.85.128.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp7ha1vs-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 05:46:28 +0000 (GMT)
Received: by mail-yw1-f198.google.com with SMTP id 00721157ae682-8b4cc42ac12so27924187b3.0
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 21:46:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797572788; cv=none;
        d=google.com; s=arc-20260327;
        b=iH6lOqjbMP7g1zxpWzxFTf7AtUJ1KSszL/4PatEPmGpcYlpRRezCPJOvGO0lrvdnQM
         YRnmF27aTsm1DhlZUi5mExYcKMwgdqzmi78Q8D7snFr3QzALxX3GoP3DTcRA91Oxkj7D
         YrBqkqKoonSTeevyKsR1gTMPGsfY50/Pga1/febFUraiVOIQiawL5u8mAPt3v1rw0s/V
         hUovIg2E7PKtvLAL9/2FbI4v9TGPC27RwjQyGZB/KsDDf6gNTNRZZL+hOpjvIG8bcx7m
         vutRDWt0gpnE9AMUrvzxbKzZJvlZfDNHXAuf6OxvDlZ7egzQeoJSRbUyORAw3QMo8685
         5+nQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=2QwLodswSDuIAcy2Y2UC4oktx9X2yJpJDrGD5Jyooa4=;
        fh=+Kn94FVzl6rE7mDhn4pFvEHlRshbQ57dQ5o19v04Oyg=;
        b=J+XyybjKrQbEdqVUPRyZ12jkfOQo65wYhhEmWv5EH8nDRQybtMUnFa3G7Dfb/cvK8E
         o5D2feXBC+0xh60s68xnPm7RgNWXw6bpHmtBZtGHyHEFVUSRbWYIo+uVAqMwcTXJ2gYe
         Od2dTJ4z/MBI/DNl5RoL0V8XA44H8roHQ59au7EVC4Quny25gPRDs4QI705ooqoWjWFu
         kHd7hy10obJXZ3bdiwjoJqGdB7uaBS+oEYDcdOpCuSxdLOqHavZuD3Nji13fJk6r3XU3
         x2yeuAFBJSOJWtQb8aLS1N+kGBKqP4zywpeFzRgbGY7ExnVJ7TZliI54HEZPhXBB5CCj
         h5LA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797572788; x=1798177588; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2QwLodswSDuIAcy2Y2UC4oktx9X2yJpJDrGD5Jyooa4=;
        b=bNt5V0FI1HkMdnESTI0QzPGJy3CbS+KanP/sYBJ7Bt/o72fs3WlrP+ANXdfqmg+rzz
         OzlqsZmGekWC4aiaKoCoIynUnrvzz8SH7WdqEUJf2GpM0tFzgsFGcDOVEsoboQFHbky+
         lrvLJpAMj9yxT4A7YKE6VENQFjbwEq60BDRtHn+qilkt/JLRqS5vREGc4gu5v5Zsxlh4
         QEukmL1rcf14QTNKG/azAM9Uu2n874PmmyW/jqDEH5E5eQvHzaxeGmsqazqKeTk22wK4
         mKSmANafJ9s1C5UbtUAXtTUUzTdX+OJ+oCxamt2EQxHSSl4tPebR9PmUMYPT4p8ryiBx
         dvzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797572788; x=1798177588;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2QwLodswSDuIAcy2Y2UC4oktx9X2yJpJDrGD5Jyooa4=;
        b=ZY9OCZIrTdYzXbp6QRI8m0VsbDil+KcsYx+ODWiRfLFGLJBM8VxAbjNvS3+o+O20th
         S0yONccvvRs++HQnxczhJ3eG3+t7oXw5zvKMIvrxX4xkNFNdK3Fkix7kaz7g+GtdZgs3
         8T9fkPEDhsNkHxuzbQ/mXVmv6KixIVJZNFv6EAQra9TH7OT7xC9mWqzp44Jiw1znzCFS
         v6J5f0cwukANYVG0Avs1YusstCn8cgxOC6inf2+pUTfeTRBfbYv0jUV/c7fTI/OIFmyF
         Aj3445x512pK4sewnhWEiGzzAscaQheU0NLsV3Sf+9+2I+6E2YZSeufzVWwlcAYU+ZZW
         +VWA==
X-Gm-Message-State: AB4q+uFjxefTm+F/Cb+h5cqwzEOJwlmycYkXiHZULeRatCSVtuj1zmvL
	hLA37nQ4BEZODlaRmChil+5uONEAHJJ+iq4eOARdOEToZsHUCpj7CmYzJzE06ogLNATv0KTBcDq
	T48da2sa6nQHaDc1b1DQvfRD5KO6KHvyFulPeD/YP0N5DYkoPDkum9zvcNEyy4dDmgGWunZIPCu
	dBRj+Kv2+u7Yk3wA1Q85nN9cb6vbkmntQCcNjiUwA=
X-Gm-Gg: AZFdTZclEDHKXNzuhkjrTEJQ+oSapH56FAtVHeK+RUOh7905AA4idIuvjNxb5kbDP5d
	nkkZTudWaml8H0BVDhYaE/+ubaWLcAekC0uDKeE00opFlSt++lT9bAAJe1sy2dYZ8+v1lrKH6j8
	/TYs0xOTQF9tmG9qH+d+FVUrFfU473obRZTizyZBdw+rOtr6WT5LYRuXi7InGTj7yXnYSf
X-Received: by 2002:a05:690c:31a:b0:8b0:d785:b850 with SMTP id 00721157ae682-8b7f3b18529mr5989487b3.29.1797572787916;
        Thu, 17 Dec 2026 21:46:27 -0800 (PST)
X-Received: by 2002:a05:690c:31a:b0:8b0:d785:b850 with SMTP id
 00721157ae682-8b7f3b18529mr5989297b3.29.1797572787328; Thu, 17 Dec 2026
 21:46:27 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261218-nvmem-byte-mask-for-split-macaddr-v9-0-9529640df916@oss.qualcomm.com>
 <20261218-nvmem-byte-mask-for-split-macaddr-v9-1-9529640df916@oss.qualcomm.com>
 <sashiko-outbox-276703@kernel.org>
In-Reply-To: <sashiko-outbox-276703@kernel.org>
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 13:46:16 +0800
X-Gm-Features: Aa3M54o-LAdWEiFDCT7es-W8EUGcg3KUG0ANsEiPTyEEmWKOjjy83zPhGW8aC6k
Message-ID: <CAPTcHHSUWwC1zRoS6-E1W6ep+6RaW2F2OZGR=87BP1sbkh6UJA@mail.gmail.com>
Subject: Re: [PATCH v9 1/3] dt-bindings: nvmem: layouts: add Qualcomm EUI-48
 address layout
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAyMiBTYWx0ZWRfXyNgvFF/nM870
 Y7NLsGYftCtAGsCIEVHEgGLtFlxawjYTt4sSc8o0vk1FL5hvbfNS0JjCYTJCvdtp2ZoAm6uhc5w
 5HEP2CN1jWNT0qPFat9FZ0YctzYiRVrJRpHUeMRRV7dkQucPmonJbAIQoNEl5UgYMEyo+c4ZEDE
 bw/H3/OEp3cizzkD3sjuI9PxvTPCODtRasijjx1askE16MIkIqvM92ZRAPDGPe2OQqKy1Os+v9w
 HdAwjOKXzNrDzI242ncm+HWrftI9a22SCuHPZK/T9aDP+Fx9s7xEVhmOO1wE6thvhqRN5iF/tUa
 Ob5mUg3gQ838JNltPC516QWBgYf78Gsf83xGPrvzseG3mUp/lhZFUUMe4KDoFI2f4u3i+pPP8jI
 MKIs8NWpKt6tpsbnCWY78QY4upMmGA+8eLbPXzBRMMCFDldKoGHdi6wOwBHODv1HoBeveR8Jo4d
 lBAZ94jbi0DBB0iHTbA==
X-Proofpoint-ORIG-GUID: XRRjTg7cqwhLWwnBeVujnQl4QIUw8J2A
X-Authority-Analysis: v=2.4 cv=VOVIDNPX c=1 sm=1 tr=0 ts=6b24c8b4 cx=c_pps
 a=g1v0Z557R90hA0UpD/5Yag==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=yx91gb_oNiZeI1HMLzn7:22 a=c92rfblmAAAA:8 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8
 a=1F2p3Ai5x2K3b-bBoDYA:9 a=QEXdDO2ut3YA:10 a=MFSWADHSvvjO3QEy5MdX:22
 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAyMiBTYWx0ZWRfXychZDTGYkCd+
 mrG1ySBdEwAeb1rbVmwbflMGdqBHeJqFmVYAMVIC09XjqE0Aer9oYKfmrQeMt13wPQl3pXjisf8
 TEV95hkam6G+Y++cDuoK+eiDm7fhlKE=
X-Proofpoint-GUID: XRRjTg7cqwhLWwnBeVujnQl4QIUw8J2A
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 suspectscore=0 adultscore=0 priorityscore=1501
 malwarescore=0 lowpriorityscore=0 clxscore=1015 phishscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180022

On Fri, Dec 18, 2026 at 12:38=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] dt-bindings: nvmem: exclusive EUI-48 layout blocks cells and
>   splits QFPROM
> - [Low] dt-bindings: nvmem: qcom,eui-48-addr misstates cell node-name
>   ABI
> --
>
> commit d23c62c9a031642cd0fc437df6af3d5ef5d4f314
> Author: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
>
> dt-bindings: nvmem: layouts: add Qualcomm EUI-48 address layout
>
> This commit adds a Devicetree binding schema for the Qualcomm EUI-48
> address NVMEM layout and registers it under nvmem-layout.yaml.  It also
> adds the qcom,nord-qfprom compatible string to qcom,qfprom.yaml.
>
> > diff --git a/Documentation/devicetree/bindings/nvmem/layouts/nvmem-layo=
ut.yaml b/Documentation/devicetree/bindings/nvmem/layouts/nvmem-layout.yaml
> > index 3825070606511..66ebda995c58f 100644
> > --- a/Documentation/devicetree/bindings/nvmem/layouts/nvmem-layout.yaml
> > +++ b/Documentation/devicetree/bindings/nvmem/layouts/nvmem-layout.yaml
> > @@ -21,6 +21,7 @@ oneOf:
> >    - $ref: fixed-layout.yaml
> >    - $ref: kontron,sl28-vpd.yaml
> >    - $ref: onie,tlv-layout.yaml
> > +  - $ref: qcom,eui-48-addr.yaml
> >    - $ref: u-boot,env.yaml
>
> [Severity: Medium]
> Should qcom,eui-48-addr be a mutually exclusive top-level nvmem-layout
> that requires qcom,byte-mask on every cell?
>
> An NVMEM provider has only one nvmem-layout child
> (of_nvmem_layout_get_container()), and direct cells outside it are
> deprecated by nvmem-deprecated-cells.yaml.  Requiring qcom,byte-mask and
> forbidding extra properties blocks non-EUI-48 cells on the same QFPROM.
>
> That forces synthetic sub-range qcom,qfprom nodes like the 8-byte
> efuse@360d4320 in the example.  Such a sub-range overlaps a full-block
> qcom,qfprom node and fails in qfprom_probe() with -EBUSY when
> devm_platform_get_and_ioremap_resource() claims the MMIO region.
>
> Allowing plain fixed cells alongside byte-masked EUI-48 cells, or
> handling byte-masking at the cell level under fixed-layout (like
> mac-base in fixed-cell.yaml), would avoid splitting QFPROM nodes.
>
As commented in v8, this intended design. 3 main consideration:
1. Supporting mixed cells increase complex of this qcom,eui-48-addr
layout driver
2. existing qfprom usage are all split region mapping, no full-block
mapping which is really risk and even without qcom,eui-48 layout, the
same concern is always there, the most proper design is the small
sub-range split mapping, anyone who needs to use the qfprom should map
their own region separately, should not map the whole QFPROM block.
Existing examples of qfprom split nodes for Qualcomm SA8797 devices:
qfprom_tcsr_softsku: qfprom@1f97070 {
compatible =3D "qcom,qfprom";
reg =3D <0x0 0x1f97070 0x0 0x18>;
#address-cells =3D <1>;
#size-cells =3D <1>;
};

qfprom_tcsr_qtv: qfprom@1f96004 {
compatible =3D "qcom,qfprom";
reg =3D <0x0 0x1f96004 0x0 0x18>;
#address-cells =3D <1>;
#size-cells =3D <1>;
};

/*
* Vsense Calibration Fuse (legacy address)
* QFPROM_CORR_CALIBRATION_ROW124_MSB @ 0x360CA5AC
* Bits [28:26]:
*   0x0       -> Vsense calibration not fused
*                -> voltage monitoring must not be enabled
*   0x1 - 0x7 -> Vsense calibration fused
*                -> voltage monitoring can be enabled
*/
qfprom_vsense_legacy: qfprom@360ca5ac {
compatible =3D "qcom,qfprom";
reg =3D <0x0 0x360ca5ac 0x0 0x4>;
#address-cells =3D <1>;
#size-cells =3D <1>;
};

/*
* Vsense Calibration Fuse
* QFPROM_CORR_CALIBRATION_ROW124_MSB @ 0x360D4ED4
* Bits [25:23]:
*   0x0       -> Vsense calibration not fused
*                -> voltage monitoring must not be enabled
*   0x1 - 0x7 -> Vsense calibration fused
*                -> voltage monitoring can be enabled
*/
qfprom_vsense: qfprom@360d4ed4 {
compatible =3D "qcom,qfprom";
reg =3D <0x0 0x360d4ed4 0x0 0x4>;
#address-cells =3D <1>;
#size-cells =3D <1>;
};
/*
* BIST / SMC Fuse
* QFPROM_CORR_QC_CONFIG_ROW1_MSB @ 360D420C
* Bit 22 (SMC_EN):
*   0x0 -> SMC_EN not blown -> BIST capable
*   0x1 -> SMC_EN blown     -> BIST not capable
*/
qfprom_bist: qfprom@360D420C {
compatible =3D "qcom,qfprom";
reg =3D <0x0 0x360D420C 0x0 0x4>;
#address-cells =3D <1>;
#size-cells =3D <1>;
};

Will keep this design and wait for maintainers comments if any.

> [ ... ]
>
> > diff --git a/Documentation/devicetree/bindings/nvmem/layouts/qcom,eui-4=
8-addr.yaml b/Documentation/devicetree/bindings/nvmem/layouts/qcom,eui-48-a=
ddr.yaml
> > new file mode 100644
> > index 0000000000000..b353ebc544853
> > --- /dev/null
> > +++ b/Documentation/devicetree/bindings/nvmem/layouts/qcom,eui-48-addr.=
yaml
>
> [ ... ]
>
> > +patternProperties:
> > +  "^[a-z][a-z0-9-]*@[a-f0-9]+(,[0-9]+)?$":
> > +    type: object
> > +    description:
> > +      EUI-48 address cell. The unit-address is <offset-hex> or
> > +      <offset-hex>,<index> where the optional index (0-based decimal)
> > +      disambiguates multiple cells that share the same base offset.
> > +      The node name (the part before '@') must be unique among all sib=
ling
> > +      cells; it is used directly as the NVMEM cell identifier by consu=
mers.
>
> [Severity: Low]
> Is this description of how consumers identify NVMEM cells accurate?
>
> DT consumers look up cells through nvmem-cell-names and nvmem-cells
> phandles; of_nvmem_cell_get() matches the cell by device_node pointer in
> nvmem_find_cell_entry_by_node(), not by the cell's DT node name.
>
> Requiring unique pre-@ node names (and instance-numbered names like
> eth0-mac and eth1-mac in the example) encodes a Linux sysfs filename
> collision workaround from nvmem_populate_sysfs_cells() into the DT
> binding, and JSON schema cannot enforce uniqueness before '@'.
>
The sysfs filename collision issue is clear, I think this is most
light way to avoid the collision, the users should makse sure they
define the cells folowing the dt-binding as much as possible
especially the clearly highlgihted points.
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-nvmem-by=
te-mask-for-split-macaddr-v9-0-9529640df916@oss.qualcomm.com?part=3D1

Best Regards,
Hongmei Xu
