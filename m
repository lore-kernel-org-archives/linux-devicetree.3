Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797565818;
	b=JbUFRTmk/J3CICtVJKnWX9o8++rA4cuP1mh2w7vJTs9TRzPRweMbdNUOhEBlqimwfkG9
	 p2OggMG+lf6baP0p4bk7rS4vhahKMHQCf7OeYc6X8AU9piR/2GZjQjiTx+L6mfK16JXmT
	 XYpmHrmEQpTYfdwgg9ki9/X9nklqG81ELVBWIpgt887CxqU1xSWneyOFzBTWzEQYzEVQ7
	 xl3kxojvxoUhCM2RQhcFzIA+FV6bh1iRrNntfLliIpZZe7YDK7PZfU1E6Wb/+oUdCyOJL
	 9qSnGIXVHhSFLP0LzjyRkxzOFbucXVkepTpFSPd9FKGbosdtTM7hXOQdZAmtUiwYC0A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797565818;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=d6BfWN4CDCwPJolZ/NgbpXLQbJD5RKtbUNkPW0x/7yM=;
	b=WpDomhbl+K5ba1+i4fUIXecZ65yoDLyx9YwxtAdfVRjUCh2tv+7CmfCDDqu0xgT2p10c
	 bnEDXwwRd8eNAODXWzxeV60F0TXZRVwyvDokBRPm4i+xLkcZRI8XiV8Q/kZar9wo9bVh8
	 dnu3J8Yn7A2ihONBuRJukBIOTm/S+nk5unKvLTqBs6Ly6rbdr4XdFHHKzJM6hEd5Mh8pj
	 Py2r/hG20h5+gsr4+z1v7diKrwy9mEx/t+hmaKETru3popHFWi8qS5HU507rx1XBl06oK
	 UhjtdGY+2pSNFNZ+W8yWDi8jhh4cDXhySd9DeTSCcKASFGqyWrzeZSMEEmqcMXzVj6g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mYwz49jd;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CTKZNphP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A5A3606A32C
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 03:50:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A5A3606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mYwz49jd;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CTKZNphP
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI3bYhe3234056
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 03:50:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	d6BfWN4CDCwPJolZ/NgbpXLQbJD5RKtbUNkPW0x/7yM=; b=mYwz49jd/SGpg0ps
	ETWaZYOBWr0BaXkg+ApKZ79B3xoxxFVpszmC9wZh9WdcTgTDbv0WiOx3vGPiTcmS
	mpFQIaehq7odsFQ3DxVkCRURcHA43Hm0y5cnwlsMhefEXjRknbwpU6qENSKjg4p8
	zycPED5Iagvu3OdV2x2vlThpsbFw5/YWRqU81WpiCyFCVIg9esmdMjnEgOAbwzPw
	RN5sNYX2MlAt7O8/em+CjxtfcSusubqz1LXcwoVSlFIE6eD3SN2544nLI+FqOHHO
	f3eJeaVbdCbWFUl+MGgodPGXWk42/ar4ToY6qPDHyBuQnP3PJjNLB1atLZbp2U4+
	8Ko2dw==
Received: from mail-yw1-f198.google.com (mail-yw1-f198.google.com [209.85.128.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmj90trs3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 03:50:15 +0000 (GMT)
Received: by mail-yw1-f198.google.com with SMTP id 00721157ae682-8b7cd49730cso25995167b3.3
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 19:50:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797565814; cv=none;
        d=google.com; s=arc-20260327;
        b=F8ncFsEUvHoBjsE6iwfGqmTBD9KIB3P6Zrdcg5zREnBpXsWeZGRKSps/lP0ZR1pPdz
         BeAfFasmcr80lNekIIFoWXMbOIxFCxqAiyi63ezm90I6kN8KDOIaj3hPMFsRCdsUOjai
         d/mPj/JXoWRGWb/miY+amc4JvF7Tupssqnyp1JChvB5VQ0zl0gfAIasiREWoaIgqndyW
         Gyg8pgMXBngvMhpR0NgnYQJ2atD/ESTjW1frO6bZ4B8DvJ55hvlU279EGB912eGvPB7j
         A2EY70evhQ1wLi46zm4ovKemBDsr439fAOC8ibpTamOhl0KHtLx2JUnnZ/tBCIPM1dCB
         ADcw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=d6BfWN4CDCwPJolZ/NgbpXLQbJD5RKtbUNkPW0x/7yM=;
        fh=+Kn94FVzl6rE7mDhn4pFvEHlRshbQ57dQ5o19v04Oyg=;
        b=rEuw41aTbEWvlltKPGfWhzskPJr3aGMLhXrgD/RoOi9ctageclm0svbgL9oZ47jdE1
         i1Ab2QiYBMTYk/pcgpJxsAIsTKUVlqst89W+kfE/EI2HINVTvT7e5FNAeKbKnDTpExEA
         lHen7x3o51nodB/G61YOT/c7VKxHBiUDrIUy/51kJaPh6PGXjhHbaQ32Bxv3yucIwkRg
         IHdjJfvT6FWtVC62rSWiiJ8KRNWk5WjLngPDenJOmRzTUD0cEgl72BvBseQoFKNmUmFk
         udNM+GgrC+dqpv5iaMIl5W0AG45/+wrG7PNY7EyWxp47LRn0U/W+di2g3V+RCDdV8/KT
         iBhw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797565814; x=1798170614; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=d6BfWN4CDCwPJolZ/NgbpXLQbJD5RKtbUNkPW0x/7yM=;
        b=CTKZNphPkA1z83obLzmxAd4GqgLDYKIG042GXJPZ7gletRz8WRSegy1YqqKCViWZfI
         2V8T6O/BuOAhxL874IM5BedgBX2qs7Y/g7wHyS4FB0AyiKVThs+xMoVYg2t6rN4QknV0
         6IYO3mGWpSBeQm3+3um+I2dq5D/iK2N3oPvgqlvIJoa0GvjHAXZz3llBIA2gqo2+iDcf
         nUnZU0gCDDxucHyB6s4g6O90bqt96dVJYnZGiYjEm0gx7/M92PP91oAIzhCj9eG0tfX/
         ulkc9feX1jSAUYS7sVWsgOBpXXCXlGqof2Zk+rbAjnN2TnXcXB31euicn2Jt/L2y1QRf
         hW9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797565814; x=1798170614;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=d6BfWN4CDCwPJolZ/NgbpXLQbJD5RKtbUNkPW0x/7yM=;
        b=BVKSDGtTsFQCzObnhJFtaiHVaiIfXv4kD8wsLsS5eo7npQpMd9fqMObAHFSpmiWlZe
         6EVbewwYAfoHcsi/2B788ErXsOvmwHnHn1SceCP9UMCnSqN10jtxfsDalioB1WsLjLTC
         pZZPGi7Jy2OTIs6b7R6dqmzxJBdQkdcKZeOLRYowfZjV5yv5MFUwKfQNAkK/gv54JQfC
         b0dgw+42oXUREkpfJ5iReZONvu+9DRVIab2cExPOSYmwnhcNE94V5RZw8H7WzgC/4v66
         Sc6stTYxDLOUAn52Qw0hcsvSjHLI7foSu+NHltHfZYpvwl+Wi9W5urOggRAJvrhYAf3D
         bgjQ==
X-Gm-Message-State: AB4q+uEV4ZjPO6D+LPsPEF6ptEuGVs6+09UzRDK09QddSV9lp0WlgxF5
	hI0hp8eahjdrPaJejgPRy+oBA7qJUVzu2zLpt41LrVf4jVmvlWcoQlIWFziz6bc5Ya87yd/sfzY
	DQ4qXjUeKhiB8Vu6QvyZ+OTXyRJi4JIVX44OBOoLVkyh28Me9Py2PHjIZlgzGYIBnjsgiTAKLfz
	41IFT3LAP5n/JUirmedtQBst1O27VRlyB/Bo878O25o442LUgl4qpf
X-Gm-Gg: AZFdTZcQJYIVj71CijNt/CQvd6uRjoxjdShxI5J54v/Gz9S17rsNMYepLnMnajNK3OH
	MPaokncISfapBDjPd/zCInmDF+zGfbjKa1cS0/0QP1aVwPJwNm9dso4y2/tiTQDuB4cifhJwrbg
	L8pUgWNNxwGG9E9kqJv+UXhx5Sv4mXrrSWNQ+FSXsA3rJNUw0r77TuWCY4cMSBV2tdKuim
X-Received: by 2002:a05:690c:302:b0:8b4:e905:e785 with SMTP id 00721157ae682-8b7d89df2a5mr19037207b3.43.1797565813443;
        Thu, 17 Dec 2026 19:50:13 -0800 (PST)
X-Received: by 2002:a05:690c:302:b0:8b4:e905:e785 with SMTP id
 00721157ae682-8b7d89df2a5mr19037017b3.43.1797565812736; Thu, 17 Dec 2026
 19:50:12 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261217-nvmem-byte-mask-for-split-macaddr-v8-0-fe594aaa9653@oss.qualcomm.com>
 <20261217-nvmem-byte-mask-for-split-macaddr-v8-1-fe594aaa9653@oss.qualcomm.com>
 <sashiko-outbox-274789@kernel.org>
In-Reply-To: <sashiko-outbox-274789@kernel.org>
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 11:50:01 +0800
X-Gm-Features: Aa3M54p-scxefFLQfO2o3HKwEtZmr0bWLZL5pUf1zEGjAurw_r3wDZAda2fKQe4
Message-ID: <CAPTcHHQa5pxak7Rje-B1vi34cP4p6g6VCL5+cNZ89Pr4oMU7LQ@mail.gmail.com>
Subject: Re: [PATCH v8 1/3] dt-bindings: nvmem: layouts: add Qualcomm EUI-48
 address layout
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-ORIG-GUID: rYjZfbtx4Km3Dt5B0mf1EOS2BF40mvig
X-Proofpoint-GUID: rYjZfbtx4Km3Dt5B0mf1EOS2BF40mvig
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAxNCBTYWx0ZWRfX+O5Mbdox1aXT
 MD6iIVsboCn6Gq1C3pP4dVoEFcXqejzvD8F5Pp12ctRn7FQYqMD8psY4hXqBKrQ7vO7+Y8aTUav
 nlTveORhXY1ipr1WlVz/nr9xtoKp10NfDocamagi2KY7WKe8746K28CL/Nyj9JWstMpxKxe1r2A
 JK4A0qsBPw4TJCPw2un4huTbAKjdvBBEEKev8V7ERxX8r9/jF91hyuHCILscX1ltGzGng3nzUjv
 4WLENzgLsmqjDoiauB1gRupAolTbzOzltHL35iTFXRQlKDNlsWkuiYMbm/UC9w/UjgMtehSizJX
 5hUalIJgNPki+LBUvFJ4W5jigemq4NKdGt7ae7NP8U8jfPxufRBWTfjIkhzoV8TKC4ZR4qNtQ85
 7o4+80Di06XoR0foirpj8InUOJUqnXGEhdGOAGuckNRkhEflsFMBlR+OGDqPbKCL68Ue6JeD1I4
 pDeEDvQpwe1XeH9vx6Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAxNCBTYWx0ZWRfXymPba52PZm8o
 TQ+KgJToC14MdFWEPk40z1PsOP539eKh3qyTD1hrwDHxQsm1mCB/Ngc/eS/OA/nhOeT7zg4Wu6/
 ZXX58ZjQja29OBf+D+N74POTSLUKIyA=
X-Authority-Analysis: v=2.4 cv=HpzjiETS c=1 sm=1 tr=0 ts=6b24ad77 cx=c_pps
 a=g1v0Z557R90hA0UpD/5Yag==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=_K5XuSEh1TEqbUxoQ0s3:22 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8
 a=ZD60fR8D5OLEL43wue0A:9 a=QEXdDO2ut3YA:10 a=MFSWADHSvvjO3QEy5MdX:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 adultscore=0 phishscore=0
 lowpriorityscore=0 suspectscore=0 spamscore=0 malwarescore=0 clxscore=1015
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180014

On Thu, Dec 17, 2026 at 4:37=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 3 potential
> issues to consider:
> - [Medium] dt-bindings: nvmem: exclusive layout relies on deprecated
>   broken direct cells
> - [Medium] dt-bindings: nvmem: bare qcom,qfprom compatible in Example 2
>   fails validation
> - [Low] dt-bindings: nvmem: cell nodes use additionalProperties true and
>   omit label
> --
>
> commit cfff88a41d76d76276c4bbc3b2e1b804cda195af
> Author: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
>
> dt-bindings: nvmem: layouts: add Qualcomm EUI-48 address layout
>
> This commit adds a DT binding schema for the Qualcomm EUI-48 address
> NVMEM layout, registers it in nvmem-layout.yaml, and adds
> qcom,nord-qfprom to qcom,qfprom.yaml.
>
> > diff --git a/Documentation/devicetree/bindings/nvmem/layouts/qcom,eui-4=
8-addr.yaml b/Documentation/devicetree/bindings/nvmem/layouts/qcom,eui-48-a=
ddr.yaml
> > new file mode 100644
> > index 0000000000000..68b868a9e3895
> > --- /dev/null
> > +++ b/Documentation/devicetree/bindings/nvmem/layouts/qcom,eui-48-addr.=
yaml
> > @@ -0,0 +1,137 @@
>
> [ ... ]
>
> > +description:
> > +  Layout for reading 6-byte EUI-48 addresses (Ethernet, Wi-Fi, Bluetoo=
th)
> > +  from Qualcomm QFPROM. Every cell node under this layout must carry
> > +  qcom,byte-mask which selects which physical bytes within the eFuse s=
pan
> > +  contribute to the 6-byte output address; selected bytes are compacte=
d in
> > +  ascending bit-index order and remaining output positions are zero-fi=
lled.
> > +  Even cells whose bytes are contiguous must set qcom,byte-mask explic=
itly
> > +  (e.g. <0x3f> to select all six bytes in order). Plain fixed cells th=
at do
> > +  not require byte-selection (chip IDs, calibration data, etc.) should=
 be
> > +  placed as direct children of the NVMEM device node alongside the
> > +  nvmem-layout node; the NVMEM core handles them independently.
>
> [Severity: Medium]
> Does requiring qcom,byte-mask on every cell under this exclusive layout
> force DT authors onto the deprecated direct-child cell syntax, and does
> the NVMEM core actually handle both independently?
>
> An NVMEM provider supports at most one nvmem-layout child, and
> nvmem-layout.yaml makes qcom,eui-48-addr mutually exclusive with
> fixed-layout.  Direct child cells violate nvmem-deprecated-cells.yaml,
> which forbids that deprecated syntax in new bindings.
>
> The NVMEM core does not handle direct legacy cells and nvmem-layout
> independently.  Once nvmem_register() exposes direct cells and sets
> sysfs_cells_populated, a modular layout driver probing later returns earl=
y
> in nvmem_populate_sysfs_cells() and leaves all EUI-48 cells out of sysfs.
>
> In addition, of_nvmem_cell_get() calls nvmem_layout_module_get_optional()
> unconditionally when nvmem->layout is present, so direct-cell consumers
> fail with -EPROBE_DEFER if the layout driver is disabled or not yet bound=
.
>
> Carving out an 8-byte efuse@360d4320 sub-range node as in the first
> example also hits -EBUSY against a full-block qcom,qfprom node because
> qfprom_probe() claims exclusive MMIO ownership.  Supporting plain fixed
> cells alongside masked cells inside the layout would avoid both issues.
>
> [ ... ]
>
> > +    required:
> > +      - reg
> > +      - qcom,byte-mask
> > +
> > +    not:
> > +      required:
> > +        - qcom,byte-mask
> > +        - bits
> > +
> > +    additionalProperties: true
>
> [Severity: Low]
> Should these leaf cell nodes use additionalProperties: false instead of
> additionalProperties: true, and document the label property?
>
> No separate schema matches and closes these cell nodes, so
> additionalProperties: true allows arbitrary or misspelled properties such
> as qcom,bytemask without failing validation.  The layout driver also read=
s
> an optional label property that is currently missing from properties:.
>
> Because qcom,byte-mask is already required, the not: required: block only
> serves to exclude bits.  Adding label to properties: and switching to
> additionalProperties: false would document label, reject bits and unknown
> properties, and drop the redundant not: block.
>
> [ ... ]
>
> > +        efuse@784000 {
> > +            compatible =3D "qcom,qfprom";
> > +            reg =3D <0x0 0x784000 0x0 0x1000>;
>
> [Severity: Medium]
> Does this example fail make dt_binding_check against qcom,qfprom.yaml?
>
> qcom,qfprom.yaml requires a two-item compatible list with an SoC-specific
> compatible before "qcom,qfprom", so a bare "qcom,qfprom" fails full schem=
a
> validation.  Prefixing an SoC-specific compatible such as
> "qcom,sdm845-qfprom" or "qcom,nord-qfprom" fixes it.
>
To answer all the comments:
As stated in v8, I switched to try to support  qcom,eui-48-addr layout
co-exists with fixed-layout, and try to fix this issue: "Carving out
an 8-byte efuse@360d4320 sub-range will prevent other qfprom device
when the QFPROM is mapped as a full-block node".
So added second example without realizing that the direct cell n=3Dmode
is already deprecated. Now with further investigation and
consideration of avoiding increase complex of this qcom,eui-48-addr
layout driver, plus the existing qfprom usage (all are split region
mapping, no full-block mapping which is really risk and even without
qcom,eui-48 layout, the same concern is always there), the most proper
design is still the small sub-range split mapping, anyone who needs to
use the qfprom needs to map their own region separately, should not
map the whole QFPROM block.
And to make the logic unique and simple, make qcom,byte-mask as
mandatory is more proper, as when you define the cell, explicitly set
qcm,byte-mask property will tell users clearly what the cell intend to
do rather than let the users guessing if a cell is without any
properties.
For the cell name issue, to meet the unit-address rule, clearly
require unique cell name is the most simple way instead of using full
name like eth0_mac@0,0 or adding any extended property like "lable".

pw-bot: cr

Best Regards,
Hongmei Xu
