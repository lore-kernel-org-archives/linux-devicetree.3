Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796728641;
	b=Ljqy1IkNwupH8vjToK+ySgtcSchbgdD0Ck1LN3SbbLOgd3SK4Y/WJ1Yq5ajxcUmMmvzI
	 Qq3ogqy2B79fnXVzJW/etPBWZiQVfuZWuctbpH1Xpw1EE9dbYPU5rzaViF2blFByHmj8s
	 wse5y+9BOiLrWAuYHuS+mjfYtEMqOq3VTtMv+dFkwPc+RJiIvMOrsLOF4KilQAHOfU2xQ
	 K4kU8DvSGP8TtYswKqavGp6UgyTUpFXcqYzP6zMLR0NRm+QsTlQqlSX8qOzgcQ6uvXYGC
	 WXC9lfUJUPdzrzLTkwOUXjzQYUuJ2XTezKKI9sg5aJn/9IDUTZc7s6ZqewQp6gz72kQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796728641;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=aNpI+o9XwOGEWp1rzj8O9vL/k8aYlYPxpmwbX3CSLhg=;
	b=a+MI9kKeFHqUf/qxc1mYaTZI5QYdzNX8g3AMRtc+vz8chMH+FhhKwihXMXPHiJKo6WVy
	 gZUdVjUGDqPsspaENSipHM/+Ua6/EMXOqC2WjCW0wdmxh7vr7c+p+9Tpnn+4ppl7erF1B
	 xS4PPNYHVd1BvPWRrF7/cqBqVpvlrGCa8Sq5TXFmuOVUuVAKH7h0JKpj6jitB+Kk5Ksp8
	 KbiU8jObZOPjr7m74muzrSwJTkWBhi1OW7ra3UUziDqqrhfd2hYs1uPcf5qX4C7yIhf+y
	 kdq2py3zMVYpmOMVED6ebxEDds/NbRDfaRbkMpRvdx6kNpyd83w6JUbWlv8qbskexmw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DUlzERUB;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=D3ODEy1k;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18FE2606A32D
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 11:17:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18FE2606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DUlzERUB;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=D3ODEy1k
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8BCa0x958704
	for <devicetree@vger.kernel.org>; Tue, 8 Dec 2026 11:17:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	aNpI+o9XwOGEWp1rzj8O9vL/k8aYlYPxpmwbX3CSLhg=; b=DUlzERUBDnj5ozCE
	Qt2+CSEZcSZaUSierHrYRhWOACOhw0cWGpCM4X16X6QjMoREMvjMNIvXodXsLOb0
	N1H/cw1kPFoAL1PDZzZ3UprbFUJvC38poCHplZQ5pbZl1Xm59u7VaS86qTX+PXAK
	0QvUhtMI4lMK12/XA1uF39EVdBZfNW1QgXLzdNvHOAWX76VsBK3OWSnVIiwQRnhs
	6aQpyD5zD02hoeUNFliRMwJkcxnUaReIyPsYrHaCfbiyeIeA2ZByNWF4C1KchFkc
	aDfCsTAEuJpL0EI+m8/LLsij/hSNx/osZUpy1Wod/qxOBm0y7AMlPqPgIyB4IL61
	uQOyPA==
Received: from mail-yx1-f70.google.com (mail-yx1-f70.google.com [74.125.224.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4je4hctu3s-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 08 Dec 2026 11:17:19 +0000 (GMT)
Received: by mail-yx1-f70.google.com with SMTP id 956f58d0204a3-67c58f18a42so7359079d50.3
        for <devicetree@vger.kernel.org>; Tue, 08 Dec 2026 03:17:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796728639; cv=none;
        d=google.com; s=arc-20260327;
        b=iYQwxcxoZA4Jqw1ZGdT2PfRAD7MwMWYdPBdYTH/TnaOYU0t2FKmbZMilEoCSOw0gXb
         4azoC9d9x6Gg0kjCpnH7/FndOYy4I/NzByVjSr+0ltARVjhAp65k64xaxUxZmZpov8jC
         qmJqKeUKY4xjuD5ak13JELEcG1Q/53cl16zD9EjMEcXDeAY+gv2/YWM4O4QSng6onSIS
         S0EZlWQ0kUP4D/8L3axQcYwIWgl6PsjoiKoZCxxNmc8SZkNn/cvdLkL07v8kWagsMwVs
         IC93qIefrEzNfP8rqVHsa8GPQA21y045+UctpKfAExGqGy3ewAjaf4OLDwW2SwRuLYH1
         xKKg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=aNpI+o9XwOGEWp1rzj8O9vL/k8aYlYPxpmwbX3CSLhg=;
        fh=+Kn94FVzl6rE7mDhn4pFvEHlRshbQ57dQ5o19v04Oyg=;
        b=lssTQDqQ/POYjawYYOU4rpceOYSetqQg4VrtPFk68QjwlU600ebmL63MZO0lbGtgkH
         x20WntxaGN4EQiR3o/yoEvq0Ul3dsznbvX3xujvZ/TT3eebYmhRN3xRj3ED8Zv16BisW
         eN5UxllKkHKqKbhMzjK8L8XybDduA9khpLp3dJnSA/vQHrf10dm0tBeVoJ4S/Er5oupG
         wl4saO7aADUe0qA05sxxvQ5uAuGKFqKVOA9zC6a50/ta9nGqjLTxThw3gSHPlNc/BOY2
         0qi6H+bpPmJB32rAeGNsFt53r0pJ0NhDKznv4nWxaHStr3qDNYpzdExoNOZIg1RHC1Iw
         xffg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796728639; x=1797333439; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=aNpI+o9XwOGEWp1rzj8O9vL/k8aYlYPxpmwbX3CSLhg=;
        b=D3ODEy1kMvqG2LXSmEfn4ngGuQvzslNH6GavYkHlapG2yqLM9yV7yMipXCJH+ZgQI5
         xKOvBtrvQkmZmKSn5vsxFgDszPbm1FguADmkwDpCLKif5hIf+a+ln1WCw87c9NFB7tFS
         MKIJ0YCP/PyrOB/PKl64TxB8ddI3CbcgSEIGMBTmucq+9W5qax07+dGwuka7Zq77QUcp
         0XKIVcnDxu0vXP4KUI79gzSOcs4RRmIOxm9AsA1Efox5Gdm3BERWMwdf1FTh5pTOAg9R
         eHBUPokCCNTsa8dHToJW69o3fh7oJaTLOQwJKjvcxXWlhr7MiwIWGCsr4xm5BKI0SmdP
         7iIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796728639; x=1797333439;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aNpI+o9XwOGEWp1rzj8O9vL/k8aYlYPxpmwbX3CSLhg=;
        b=V4zVCr3m+mSP5ZVBSGyWzNDcS9f1ZiSVAKO9savStbHMDj+Lqs7fzi16KVWW1+5M28
         69c3VAzNB9vDB5uV2fkcpQjoJy8JBiTbE3juqEbkfHAigqnfaC0+UDI0XOHnmjtc3tFI
         aCjLKpIMlX8A/kmFuGFIVkClip20gU6Bx/tJKWaq2adGOa6WbxzDZFvDOwKipzvshSzY
         gWFvRNdQu28glII+MXzHumEYEumeI0EjK0wGLnBTNCWCHFOKkR9Q0ejWGLUtTpIHJb9X
         SjCQ8J7zeQxUFvdDm351LxwXekAHXS1gAyRbRFKVEpMIg73rwdM2CLjmt04h5GdWUmrn
         NX0g==
X-Gm-Message-State: AB4q+uH2LRGu9+l8dKnuzBC148f5x7iXRyCP/1cdixDBKkIwkYvYOIif
	XFEonEiYnJDTRb41n0UA5Wd+HiqpRX04SiCIo4+qVilwu1jjcBdv+44aOnG5s7yJMyuPows6yxX
	AEnNwH7vy7s/U+2I7UkoPP9a+kwidn9Mtp+JHFbkEoq3AquJE5ghKqRM4Jzpr94fOyG4+tokrCi
	yvjp3p+3iqPasb3tcVH4c38YtL3UJbEeUZLT1GJf64DtdEdfcgYA==
X-Gm-Gg: AZFdTZeGEJ3zo7NB1Ot1nDbjHVTu+tsGTe7zsSYhkSgXMmTOvTRc8u3CoSExv9jvM3B
	xNjdbTNo6fpPoY9/HDj5CPXDGUq7Jb3TEW9hHxJpdh4Q8OtrIgLXsFtD6i6MFY4WAgeUXzFDFeV
	ZSxxdaS7QxhxWkqMRdJal3xv/pCKzKjD/2ju83hMC0BA7t+MncZpKOZqZD8w==
X-Received: by 2002:a05:690e:43d4:b0:67d:acc0:53a0 with SMTP id 956f58d0204a3-67f7247c469mr3149088d50.88.1796728639262;
        Tue, 08 Dec 2026 03:17:19 -0800 (PST)
X-Received: by 2002:a05:690e:43d4:b0:67d:acc0:53a0 with SMTP id
 956f58d0204a3-67f7247c469mr3149077d50.88.1796728638634; Tue, 08 Dec 2026
 03:17:18 -0800 (PST)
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
 <20261207-nvmem-byte-mask-for-split-macaddr-v6-5-a2598b14abbb@oss.qualcomm.com>
 <sashiko-outbox-253974@kernel.org>
In-Reply-To: <sashiko-outbox-253974@kernel.org>
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Date: Tue, 8 Dec 2026 19:17:05 +0800
X-Gm-Features: Aa3M54q-f1GHj2XsznUJQ8bFw7TJpjVY0_4EyvHgQSN0GnymEZRTp007cV4guzs
Message-ID: <CAPTcHHQMPVOreYDVg8=9RFytuyBdBFiSC-=ByOLPcSmzBT_L7w@mail.gmail.com>
Subject: Re: [PATCH v6 5/5] arm64: dts: qcom: Add eFuse nvmem cells for
 Ethernet MAC addresses
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Authority-Analysis: v=2.4 cv=VeFir1p9 c=1 sm=1 tr=0 ts=6b17e73f cx=c_pps
 a=S/uc88zpIJVNbziUnJ6G4Q==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=gowsoOTTUOVcmtlkKump:22 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8
 a=Mcwym6poZM1uTY6gbcUA:9 a=QEXdDO2ut3YA:10 a=nd2WpGr1bMy9NW-iytEl:22
X-Proofpoint-ORIG-GUID: NZO8hZQHANmqf6WZONmFs1KJsdeyZQEY
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzNyBTYWx0ZWRfXxp0/x1JmdPqe
 D/p1/MJ8z25wjSTCLBY4x0GtOb1LHMvY+9uhG5yCg7kuHm1LkOTa3Ob6QbBYij33zMJdx/xMS5e
 sDC39yjbEwfcovY8ATH8/qJc1UhykF+g5VmzysfSxlqR7nIHx6I1sxPQOYZjEBtD413D5kIQDx9
 oyv2khX1gAOIJidHyr1JmRp8KeMl2HBwp4rvcrYvEL1HmtGT5dqc7FA0TxsHDgeOEhtA1t1wcSr
 dYNxvpDX9Y95NFt1hmra+llxmE1e8tmhzPc50/rH62Pu+1ZgDhylTGUCIa6HbdfBLjPoPvuWoyK
 sWnZZyc8wBsHLGKxiNQ8pUVLU9e5zBbH/TJSQ/XgHw5Cb3m9h+H30xWeL6XfkneU75JZ07u5Xzy
 XoDLmPtnpxtBHmVoyy+NjeLnkiiiZyu6OYm2Bpam/7ao7or3uEhy2GdFgUXhMIRIBEa9cm3Epwq
 gN5LHr1SH2FKLsix+Cw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzNyBTYWx0ZWRfX7I/uRIom9kPX
 kT1ECq2kuDI/RkUQnhipoL03jMdX0kA9E/mX5219SRxTZfnja4QHZTeY5JBZSZHG1dML8dTpWYt
 gHUg7mAxvYKZCDbszNMlbS9OPemT+oo=
X-Proofpoint-GUID: NZO8hZQHANmqf6WZONmFs1KJsdeyZQEY
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 impostorscore=0 suspectscore=0 malwarescore=0
 clxscore=1015 adultscore=0 lowpriorityscore=0 priorityscore=1501 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080037

On Mon, Dec 7, 2026 at 8:05=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 4 potential
> issues to consider:
> - [Medium] arm64: dts: qcom: 8-byte QFPROM slice breaks DT modeling and
>   ABI
> - [Medium] nvmem: qcom-eth-mac: parent-devm priv leaked on errors and
>   rebind
> - [Medium] nvmem: qcom-eth-mac: premature
>   fw_devlink_purge_absent_suppliers() drops links
> - [Low] arm64: dts: qcom: eth-mac cell unit addresses mismatch reg
>   offset 0x0
> --
>
> commit 45763e99cb994b3a5d46b12aed64edffa8a03866
> Author: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
>
> arm64: dts: qcom: Add eFuse nvmem cells for Ethernet MAC addresses
>
> This commit adds an 8-byte QFPROM eFuse node in nord.dtsi using the
> qcom,efuse-eth-mac nvmem-layout to expose the EMAC0 and EMAC1 Ethernet MA=
C
> addresses as nvmem cells.
>
> > diff --git a/arch/arm64/boot/dts/qcom/nord.dtsi b/arch/arm64/boot/dts/q=
com/nord.dtsi
> > index fdbe290350ddd..8804629a99745 100644
> > --- a/arch/arm64/boot/dts/qcom/nord.dtsi
> > +++ b/arch/arm64/boot/dts/qcom/nord.dtsi
> > @@ -2116,6 +2116,26 @@ llcc: system-cache-controller@21800000 {
> >                                   "llcc_broadcast_base",
> >                                   "llcc_broadcast_and_base";
> >               };
> > +
> > +             efuse: efuse@360d4320 {
> > +                     compatible =3D "qcom,nord-qfprom", "qcom,qfprom";
> > +                     reg =3D <0x0 0x360d4320 0x0 0x8>;
>
> [Severity: Medium]
> Does mapping only an 8-byte slice at 0x360d4320 as a standalone qcom,qfpr=
om
> device conflict with adding the full QFPROM corrected region later?
>
> qfprom_probe() claims reg entry 0 exclusively via
> devm_platform_get_and_ioremap_resource().  A future node for the enclosin=
g
> QFPROM corrected region (such as TSENS calibration or speed bins) will fa=
il
> probe with -EBUSY unless efuse@360d4320 is removed, breaking DT ABI.
>
> Widening this node later does not help either: of_nvmem_layout_get_contai=
ner()
> allows only one nvmem-layout child per NVMEM device, and
> qcom_eth_mac_add_cells() registers every child under qcom,efuse-eth-mac a=
s a
> 6-byte Ethernet MAC cell, preventing non-MAC fuses from sharing this node=
.
>
> > +
> > +                     nvmem-layout {
> > +                             compatible =3D "qcom,efuse-eth-mac";
>
> [Severity: Medium]
> Can qcom_eth_mac_add_cells() leak priv allocations on layout probe errors=
 or
> sysfs rebinds?
>
> In commit "nvmem: layouts: add Qualcomm eFuse Ethernet MAC address layout
> driver", qcom_eth_mac_add_cells() allocates priv with
> devm_kzalloc(layout->dev.parent, ...), tying its lifetime to &nvmem->dev
> instead of &layout->dev:
>
> drivers/nvmem/layouts/qcom-eth-mac.c:qcom_eth_mac_add_cells() {
>     ...
>         priv =3D devm_kzalloc(layout->dev.parent, sizeof(*priv), GFP_KERN=
EL);
>     ...
>         ret =3D nvmem_add_one_cell(nvmem, &info);
>         if (ret) {
>                 of_node_put(info.np);
>                 dev_err(dev, "failed to add cell %s: %d\n", info.name, re=
t);
>                 goto out;
>         }
>     ...
> }
>
> If nvmem_add_one_cell() fails, or a later cell fails after an earlier one
> was added, priv is not freed and leaks until the parent NVMEM device goes
> away, while earlier cells remain registered on nvmem->cells.
>
> Because nvmem_layout_unregister() is an empty stub, unbinding and rebindi=
ng
> the layout driver also leaks new priv allocations and appends duplicate
> cells on every cycle.
>
> [Severity: Medium]
> Should qcom_eth_mac_add_cells() avoid calling
> fw_devlink_purge_absent_suppliers() on child cell nodes?
>
> Calling it on each cell node during probe invokes
> fwnode_links_purge_consumers(), deleting consumer links before
> device_links_driver_bound(&layout->dev) runs.  Driver core then never
> migrates those links onto layout->dev as managed device links.
>
> As a result, supplier/consumer suspend, resume, shutdown, unbind, and
> sync_state ordering is lost for Ethernet consumers of eth0_mac and eth1_m=
ac.
> If nvmem_populate_sysfs_cells() fails afterward in nvmem_layout_register(=
),
> the cells are removed while the consumer links stay purged.
>
> fixed-layout.c uses the same registration path without purging consumer
> links, letting fw_devlink_pickup_dangling_consumers() handle them on bind=
.
>
> > +                             #address-cells =3D <1>;
> > +                             #size-cells =3D <1>;
> > +
> > +                             eth0_mac: eth0-mac@1 {
> > +                                     reg =3D <0x0 0x6>;
> > +                             };
> > +
> > +                             eth1_mac: eth1-mac@2 {
> > +                                     reg =3D <0x0 0x7>;
> > +                                     qcom,byte-mask =3D <0x5f>;
> > +                             };
>
> [Severity: Low]
> Why do eth0-mac@1 and eth1-mac@2 use unit addresses @1 and @2 when both
> have reg starting at 0x0?
>
> A node's unit address should match the first address cell in reg, and
> eth0-mac / eth1-mac embed instance numbers instead of using generic node
> names.  The binding in qcom,efuse-eth-mac.yaml also restricts unit addres=
ses
> to decimal [0-9]+ rather than lowercase hex [0-9a-f]+, rejecting hex offs=
ets.
>
> Since of_nvmem_cell_get() already supports #nvmem-cell-cells =3D <1>, a s=
ingle
> generic cell node at @0 spanning the 7-byte region could serve both EMACs
> via cell index specifiers without overlapping reg properties or fabricate=
d
> unit addresses.
All of these comments are handled and replied in related patches:
[PATCH v6 1/5] dt-bindings: nvmem: layouts: add Qualcomm eFuse
Ethernet MAC layout
[PATCH v6 2/5] nvmem: layouts: add Qualcomm eFuse Ethernet MAC address
layout driver
Please check.
But this patch also need to change, the cell unit address need to be
changed to the  dts-coding-style.rst required format.

pw-bot: cr

Best Regards,
Hongmei Xu
