Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797489923;
	b=I7B1FtGZwyhiC5WqTsj2zVTKPsZ+nK4JWS70wogYHXS6WuarDKsuArgzq5TZv8iInqjR
	 X/QzeVt9qBxdt5KVle9L+jgCChSKgeg3Jbp8efrXVUbs4nMR/uOjd/q3r2E0fcY9XFLmE
	 5wi7f1Nag0mZ7K855EojWyIl02bcIgQ/dCWUK28GWBGrEqV9Cu+JOMhhBl04VBTES69Uf
	 bRZaE7YemIsuXSTGMmuYcUq4TzGIyOQ1RWBcE/d22i1+agmu0BSNgLskr1NukknQ5+BSA
	 dRijqG3D69cNMq1XKQMGuDdf2Ekl9QFLBlpWg/DiFHjb6LRz7yakpB5PBFG1sM989vQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797489923;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=LpvbGOPzw1hDQdpZsVdB0TfhsE01d6pQJqPwCYsNW38=;
	b=FNpU7OMmf0tIY1R7shFzST6cG5nN0O9hJsC2JopwX/I3rZ0mPjn5aLtfEiDDwQrFbh/1
	 LSBvP8WO+1xpNlkGnnSuf5Lxio9QAXOqEjGRR12FmhJ7G1tEyIIhzI+z97lSIbJzZaOWw
	 VFsD+mbSt6NIWaBr7JrQ44QT6KFnFEnNkbSe/wA7KRjff03Id1r6DRU/2hdrfGAhCXou1
	 Baps+LiXrXWFNqOIyoqCvvXfmCcesoE9stGbFy7X6Sp5O1/qJt3s8dKPDyU+dcY640WzY
	 DBdV74r48H4o5R/npeRpcK1L30rWkHX5O3T/jZAan2kc9IaJhtOXLNzMIo/1Qdvq5aA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="Ij4/Wi/q";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aTRNkwfL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 253BF606A31D
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 06:45:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 253BF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ij4/Wi/q;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aTRNkwfL
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH3bE9W1849607
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 06:45:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	LpvbGOPzw1hDQdpZsVdB0TfhsE01d6pQJqPwCYsNW38=; b=Ij4/Wi/q4rcquOvf
	WOiSXEGCDJkhJGVI2vuH7vYxShzP0fT0E5SrcsJ/zhOTXo0UPaP/KX4t7OQF6G/6
	qRdxE05cLEwja/wm1LRC8HruA1idacJ20j3EVBkaKVUKJ4Ctr49bwEBedUIG+9BO
	qW0KyfRI2KygJRHkGS74E50mxctYj9Deud2XIVUkeIJbRQEUuXMIJIQb+XucflMS
	JVaFBpniHjyWyxCAL8pmLALeUJteDiWI4MZYPQSNzm/gTEgNA8YAI3vxLwTIYwKb
	oqelo0j+2bMTw7wut7IcB1GINwYSgLPOk9YvdLYHf4ukRRBvad4eRqtOyAyglJD1
	51dVWg==
Received: from mail-yw1-f199.google.com (mail-yw1-f199.google.com [209.85.128.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkxqxjxxt-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 06:45:22 +0000 (GMT)
Received: by mail-yw1-f199.google.com with SMTP id 00721157ae682-8b51464f007so6575177b3.0
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 22:45:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797489921; cv=none;
        d=google.com; s=arc-20260327;
        b=oxP7Mj/N3UqVe41Ola+29CwPPdmhCDAxGQER3e2V86dYAiHsoRRBAwhgd74iSi1CsX
         n+dwT53RARtRTgGT3mI6KD+3pBRBn2J6MJ6Ykb5Qpby1qhYIoe7lZjQa1EpAqug/C7M5
         8QbX6R4cBahd86dQKSN7q+010T6/aIwJy3xhJUGi7Q/90Nejkt5H2joK4bXXps+yyAPE
         IN5J3Xpm3cdQXMrZ9o9mA+3oHOFgMm0CcxhXda/cEuJSU4k8Y/KXzvvqzdWQ5+PE3JtE
         HEv4ar5D7kMqlltOT7h8TBiUFgC6aFGcRY7zKlNVbY9n/1YW7/iwg53fe50BRoxUT03S
         O+tQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=LpvbGOPzw1hDQdpZsVdB0TfhsE01d6pQJqPwCYsNW38=;
        fh=+Kn94FVzl6rE7mDhn4pFvEHlRshbQ57dQ5o19v04Oyg=;
        b=jChsue8ehx8n8xUMJtq5jv8daor3vRmvp82plzhi6COx6MTytWSHl/GiKUWmmIu63e
         EQvfUKLJNjrrRzJqwly0MCyCPdcJvBe4avoChU1w/WF5jg+DaOzjlxlAfzN592GVdyXU
         Vfu38nZHewlLs3umcgu3t0/AnjqM1H+SPN5VjBgGsEXRJylOvmzrk7R1vZ66IBjcO+4j
         jmXCeKT66QURt8Z9XNExGyLLKWgvyl5i+DeVdX1pWx4i1dx3UIzVT5LGtfULrAEtOAGc
         H4s4OLHAxv4nM34p0XTl3TX5mxYuc8xCE5HXG1csTc+2IPHZIZGL5ScwZ+a4mvXpUud1
         ICEQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797489921; x=1798094721; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=LpvbGOPzw1hDQdpZsVdB0TfhsE01d6pQJqPwCYsNW38=;
        b=aTRNkwfLaTSZdp8uRpfEZ8F+8omWMElND1IToQqpLD4QMyGWP3g6fLCbPpLpX1j6Mb
         ECMuDMzVO2js4ci5tRKPgEkhSZVXH0DPlSdWow+yG3+FRgIKF0CmO9+FZURN7QJbo1um
         CJImVJDnR696oKDz7rUQlivOw8ngMVm4qxx6BIwZo6595zjXpJuLfvFyFzRtaNOIKiXx
         8G4BjUu+2fM6BvjiPo+VEF0+i3AJGkV2XLAWOtx1y+Rtek9fn7hhpi4PQDD6iGZG+Uap
         8rb6G+WZzEcfCWFb/BRI91cniwr1dlq2bl4gL7xdkdA940mgylsl9ewZkuADNMOmN3Tm
         Knfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797489921; x=1798094721;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LpvbGOPzw1hDQdpZsVdB0TfhsE01d6pQJqPwCYsNW38=;
        b=1DL1BaK3DjI9JOaw/UjcrgZgs5VAlcizfUvknbNFatB8Nw/SoiSc9IbdA6/6HMJNjd
         zO5DDRGGyqznrDvnl2Ba8BaG8/ZgLS5ybA62lcO9Rdt5bbQwqS3D0mFUgS2V1ZqORqUn
         25LLVCHm4FWArqOSZeBL9bNElREd5Me8sTZweW2+ElQHG2VcbuF4FPwgv2he73YJGln7
         p3IapjVyBXevv5ChMYt3cHl2UbtxTNrBe+e8IAePxhoZEWIia1q33KUaKMYauOxSPbz6
         HXTZp8H4X6x0VJ1iTN2kZ4jPXNE67XCWlL57PYrY62lKSNvj5i+/LzcvnB1pccIl1lb5
         M67w==
X-Gm-Message-State: AB4q+uEHwIJmRfjR2PXMi74/ZbD6NAYIl9I41+JDPluokYV5uBYjR5t/
	gqiEbU9GJyoDmLhtmpPGRSpIhJnrtHD1K7DlhB23+6Itjiji2mc8hgJD9D1JOL606cxDTjMN50z
	o1UjXz6NX+5rs7Qv5hNRGIC6zkXyYQZD8Nkif9FthCwgfTmZ08o3ZIb2UW4748uCOQ55HRwhM1U
	3af3uHfpq02QRbOHY3bMsER69zU4LNyjoDKvzpw64=
X-Gm-Gg: AZFdTZfEyKB72gLdW7Nzm1OtwSYu/yTTARRIoJG4b/oXhNrz6EdSj48qNSigxGYeVxB
	wmUr7EKwezWsg+FSMT9SOGvCkmchRpZ9kqTIDx+wo5NrxEQcpgqLhpRHKOLN01no1LwoLeeZIUq
	o26oM9ive72X9MrCNkt/TxTuPN2xjl8UZB2ALtYAaE/IInJ13mzgujR/ExPCh3m3JMWBhM
X-Received: by 2002:a05:690e:4183:b0:680:b1ed:c454 with SMTP id 956f58d0204a3-680bd5cd1d9mr244580d50.127.1797489921247;
        Wed, 16 Dec 2026 22:45:21 -0800 (PST)
X-Received: by 2002:a05:690e:4183:b0:680:b1ed:c454 with SMTP id
 956f58d0204a3-680bd5cd1d9mr244574d50.127.1797489920557; Wed, 16 Dec 2026
 22:45:20 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216-nvmem-byte-mask-for-split-macaddr-v7-0-4dfa1b4e15d3@oss.qualcomm.com>
 <20261216-nvmem-byte-mask-for-split-macaddr-v7-2-4dfa1b4e15d3@oss.qualcomm.com>
 <sashiko-outbox-272229@kernel.org>
In-Reply-To: <sashiko-outbox-272229@kernel.org>
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 14:45:09 +0800
X-Gm-Features: Aa3M54roU6IR8yJKbiIS_xa0uAtRJu_eBUrGVGfGSqzMtnPPjWmP12c1q9q4cpE
Message-ID: <CAPTcHHTErJrNYJ9iMiReg-T8GtHzecQJkRyae+Wyc7FetdbhCg@mail.gmail.com>
Subject: Re: [PATCH v7 2/3] nvmem: layouts: add Qualcomm EUI-48 address layout driver
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-GUID: o09TzvievYaHwjW5CBXLPgoRfkMKL49D
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAyNiBTYWx0ZWRfX+Xp7WFLPLgUG
 OUNpudgkt6eueVDpPB+O8eooJFuOR8SofANKabtvMI1UIE02HERwcMM/FybkevQ1sFfcgMsVTc/
 8pCaTPfMteb9aF3rOGkRuTXM/FJ9Kqs=
X-Authority-Analysis: v=2.4 cv=dIszC+Zb c=1 sm=1 tr=0 ts=6b238502 cx=c_pps
 a=72HoHk1woDtn7btP4rdmlg==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=Um2Pa8k9VHT-vaBCBUpS:22 a=c92rfblmAAAA:8 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8
 a=DuBvwlzGAsSB9h3KAr0A:9 a=QEXdDO2ut3YA:10 a=kA6IBgd4cpdPkAWqgNAz:22
 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAyNiBTYWx0ZWRfX9uD/0sq/CoV+
 0A+cBSM7AFC0/d10Z8yxotkFF6DhD7490IrYX7OAzlpeJcu18FSrC3C7cphXMRyaKoxRnopdcly
 uqZdOUPwmOw++iXagbv4sIROICN3/bq0p/iIjDIhN7HBkG56El5JFJ1/WzlNcU/aGhJZXMs3jZ7
 nqpIKdJkcQpEbVzBcS/DjMYw/L8l6SKlz3wlegwG6t+AmXTbgH04biQebdnqL4Y8ZXSy6zrjTdO
 7muOiVSEpRuapOxLFqWrH8lEL8OwoXcLPNhGl1mra6qNelqohBlYAUwYTr22YXM4u7Ph01LXRm3
 PthTHXN9SFmZPYKQtuAWKNYHkw6KEOAX/ZRFr+9RIzMKulEe+qRFZMYhLl+c5rfjKqBlWWGX41o
 5/j8VgkNq8Y2Uih46sG0H2AXsoDE4Jc6bt1ihHc1FgCPfcnWm42R9O2r5j0Td1Ol30PlGb7jRpw
 OZxQKd1xNaroSEys+Aw==
X-Proofpoint-ORIG-GUID: o09TzvievYaHwjW5CBXLPgoRfkMKL49D
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 clxscore=1015 bulkscore=0 lowpriorityscore=0 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170026

On Wed, Dec 16, 2026 at 1:58=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 3 potential
> issues to consider:
> - [High] nvmem: qcom-eui48-addr: dangling read_post_process callback on
>   module unload
> - [Medium] nvmem: duplicate sysfs cell names in qcom_eui48_parse_child()
> - [Medium] nvmem: TOCTOU and unchecked reg read in
>   qcom_eui48_parse_child()
> --
>
> commit 1623d6d82e5f7deb45cfa1a61f2988fb8607ab6e
> Author: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
>
> nvmem: layouts: add Qualcomm EUI-48 address layout driver
>
> This commit adds an NVMEM layout driver for reading 6-byte EUI-48 address=
es
> from Qualcomm QFPROM, supporting both contiguous cells and non-contiguous
> cells selected via a qcom,byte-mask property.
>
> > diff --git a/drivers/nvmem/layouts/qcom-eui48-addr.c b/drivers/nvmem/la=
youts/qcom-eui48-addr.c
> > new file mode 100644
> > index 0000000000000..a0330fdd0015d
> > --- /dev/null
> > +++ b/drivers/nvmem/layouts/qcom-eui48-addr.c
>
> [ ... ]
>
> > +static void qcom_eui48_parse_child(struct device_node *child,
> > +                                struct nvmem_cell_info *info)
> > +{
> > +     u32 reg[2];
> > +     u32 byte_mask =3D 0;
> > +     u32 byte_shift;
> > +     u32 raw_len;
> > +
> > +     of_property_read_u32_array(child, "reg", reg, 2);
> > +
> > +     info->np     =3D of_node_get(child);
> > +     info->name   =3D child->name;
> > +     info->bytes  =3D ETH_ALEN;
> > +
> > +     byte_shift   =3D reg[0] % QCOM_QFPROM_WORD_SIZE;
> > +     info->offset =3D reg[0] - byte_shift;
>
> [Severity: Medium]
> Can sibling cell nodes collide on the same sysfs attribute name here?
>
> On FDT, child->name strips the @unit-address suffix, info->offset is alig=
ned
> down to a 4-byte boundary, and info->bit_offset stays 0.  Sibling nodes w=
ith
> a shared prefix permitted by the qcom,eui-48-addr binding (such as
> mac-address@0,0 and mac-address@0,1 sharing a base reg offset, or two cel=
ls
> starting in the same 4-byte word) therefore get identical (name, offset,
> bit_offset) tuples.
>
> nvmem_populate_sysfs_cells() names sysfs files "%s@%x,%x" from those thre=
e
> fields, so device_add_group() fails with -EEXIST and nvmem_layout_registe=
r()
> removes all cells and fails probe.
>
This isue is real if two cells are defined with same name and offset.
Can use kbasename(of_node_full_name(child)) to retrieve the full as
the cell name.
e.g:
eth0-mac@0,0  =E2=86=92  cell name =3D "eth0-mac@0,0"  =E2=86=92  sysfs "et=
h0-mac@0,0@0,0"
eth1-mac@0,1  =E2=86=92  cell name =3D "eth1-mac@0,1"  =E2=86=92  sysfs "et=
h1-mac@0,1@0,0"

> [ ... ]
>
> > +     /* 1: validate all child nodes before registering any cell */
> > +     for_each_child_of_node(layout_node, child) {
> > +             ret =3D qcom_eui48_validate_child(dev, nvmem, child);
> > +             if (ret) {
> > +                     of_node_put(child);
> > +                     goto out;
> > +             }
> > +     }
> > +
> > +     /* 2: register cells =E2=80=94 all nodes already validated above =
*/
> > +     for_each_child_of_node(layout_node, child) {
> > +             struct nvmem_cell_info info =3D {};
> > +
> > +             qcom_eui48_parse_child(child, &info);
>
> [Severity: Medium]
> Can splitting validation and parsing into two DT passes let
> qcom_eui48_parse_child() use uninitialized reg[] values or bypass bounds
> checks?
>
> of_get_next_child() drops devtree_lock after each step, so under
> CONFIG_OF_DYNAMIC a concurrent DT changeset can modify layout_node betwee=
n
> the two loops:
>
> CPU0                              CPU1 (CONFIG_OF_DYNAMIC)
> qcom_eui48_add_cells()
>   pass 1: validate children
>                                   DT changeset adds/modifies child
>   pass 2: qcom_eui48_parse_child()
>     of_property_read_u32_array()  <-- unchecked; reg[] uninitialized
>
> Because qcom_eui48_parse_child() leaves reg[2] uninitialized on the stack
> and ignores the return value of of_property_read_u32_array(), a missing o=
r
> modified reg property can cause shift undefined behavior in (1U << reg[1]=
)
> or out-of-bounds MMIO reads in qfprom_reg_read().  Validating and parsing
> each child in a single pass would avoid both the race and the duplicated =
DT
> parsing.
>
This concern is partially valid. Previously the implementation is
"Validating and parsing each child in a single pass", but got below
comment:
"nvmem_layout_register() returns directly when layout->add_cells()
fails without removing already-added cells, and nvmem_register() still
calls nvmem_populate_sysfs_cells() even if layout probe fails.Those
leftover cells then remain exposed in sysfs with read_post_process
pointing into qcom-eth-mac even though the layout device is unbound
and the module can be unloaded.  Validating all child nodes before
registering cells avoids partial registration on DT errors."

Then I changed to "Validating all before register" mechanism. So this
two mechanisms both have risk. But current one (Validating all before
register) should be more safe because in Qualcomm platforms
CONFIG_OF_DYNAMIC + DT overlay changes in between NVMEM probe and
modify layout node almost never happens, while partial registration
failure has more possiblity to happen(e.g. a consumer defines two
cells, one is with correct format, one is with malformed format). So I
would keep this "Validating all before register" implementation, but
add a check for reg[2] in qcom_eui48_parse_child() to aovid read UB.

But the partial registration if nvmem_add_one_cell() itself
failed(-ENOMEM) is inevasible, it is the nvmem core issue,
nvmem_layout_register doesn't do cell cleanup when add_cells() fails.

> [ ... ]
>
> > +static void qcom_eui48_remove(struct nvmem_layout *layout)
> > +{
> > +     nvmem_layout_unregister(layout);
> > +}
>
> [Severity: High]
> Does unloading qcom-eui48-addr.ko leave dangling qcom_eui48_post_process
> pointers in registered nvmem cells?
>
> NVMEM_LAYOUT_QCOM_EUI48_ADDR is tristate, qcom_eui48_parse_child() instal=
ls
> qcom_eui48_post_process into info->read_post_process, and
> nvmem_layout_unregister() in drivers/nvmem/core.c is currently an empty s=
tub
> that does not remove cells or their sysfs attributes.  Neither layout pro=
be
> nor nvmem_cell_attr_read() holds a module reference on the layout driver.
>
> After rmmod qcom-eui48-addr, any read of the world-readable sysfs cell fi=
le
> on qfprom runs nvmem_cell_attr_read() -> nvmem_cell_read() ->
> __nvmem_cell_read() -> cell->read_post_process(), jumping into freed modu=
le
> text (use-after-free).  Reloading the module also appends duplicate cell
> entries while lookups keep returning the stale entry from the unloaded
> module.
>
> Making NVMEM_LAYOUT_QCOM_EUI48_ADDR bool until nvmem_layout_unregister()
> tears down cells (or sysfs reads pin the layout module) would prevent
> unloading the module while callbacks remain active.
>
I think this is pre-existing nvmem framework issue which also valid
for U-Boot env=E3=80=81ONIE TLV=E3=80=81SL28 VPD drivers. If this need to f=
ix, better
to fix it in nvmem core rather than change this driver to bool which
mis-align with other drivers.

> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-nvmem-by=
te-mask-for-split-macaddr-v7-0-4dfa1b4e15d3@oss.qualcomm.com?part=3D2

pw-bot: cr

Best Regards,
Hongmei Xu
