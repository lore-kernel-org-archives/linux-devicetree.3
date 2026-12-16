Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797416794;
	b=UFQKuzs2rThRY6R0GEDOkFR9uxP+oU9g4CaK3AG0H5ieJfeslD9hnGwrLqa1/Jvpyxo5
	 Hixm+vYQMr9yHiPwoBELhB5GYRc+Aq1lHBuqBz1SWU9Tbko3fxKsXnQUCDkRzBe49LoRy
	 x9kNijg6oswJZOLIIcRtaKT8iBx5zOaYG3bTpF0+1XzYhi+5QXUWa0N2Rw9zzaUwwLuxm
	 r/MLOwz42kCzy7WhH57TPcMQrSbJyeIlJWA5zJpRTMN+Aso6DT5eeV8gk5fQITy7LSfm2
	 zDXTPm2PbRLpqmBmBgvTaGhv5IetVyCnASil9PlKl0timYoSiOaxE72LiIrv/3CiDKA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797416794;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=GE7QlQPDbbE7ezVxb7aHf6/lA9YYo1WXQfTpE1IKBfI=;
	b=ZSFL4cltCWEU90UKdmHKTgiY0uUFLuYdekdmepN1ugsrCXYDfLvvXnI3+iX0uqQehm1N
	 uPuirYRC9Hx7EbgGlsDxVqz6WQnOSxLip9jymE3lkHpvtx5moSqife2808o5clOK9qVa4
	 Q7aAQjsuBM/1EYmz+drXa/HWgrt37qlV9wQvZdn1ChPl1j6alMFznbBpHPJvVVBK834QS
	 oXE0T72NXEj2QJG0X1V2W3IxAfOwxXtEsOoDtwvwtSzzu67Guw9iCEiIrRJXO13lWaHDN
	 7fkLURURdV040nhkTrJB9NmHqX2S76rpR+UcVCTOKnhIJr7P+Vos9KETvvpzd/I+q/g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JS20TwUv;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hybeMFlj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B04D2606A320
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 10:26:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B04D2606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JS20TwUv;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hybeMFlj
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG9XIFr2646125
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 10:26:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	GE7QlQPDbbE7ezVxb7aHf6/lA9YYo1WXQfTpE1IKBfI=; b=JS20TwUvUOKlqLw+
	9MkYyPWJgc2luHrF+kni2tRKaLqhWWi3IVJhmoWhWLJHQi1dxosDKYgJvK0PO4wr
	NsclJ77o6fGR1rB62lbK5EFCSOTdsPoUHT1/8UbtNP6NPtffRzMZ3OPyMCVT+6or
	caliSI/fTI630PAYRT64RKhbXQhnag+t1hBc0DU93CZVp5ukC8b/X5F99daTsDMN
	TkN+js6DYnh8vJqECHJ0PkZvM/YnUkjnZ1vbPpB2Bhk6f78ugRx6CqVu5H6Tnei0
	qEtDACel+jBYfyRO73PjEa9kN13tr7hB+JctgkgCCqU8pCJ503o+wtBt1qfzoY/z
	nNiFcQ==
Received: from mail-yx1-f71.google.com (mail-yx1-f71.google.com [74.125.224.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkr46g9jn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 10:26:32 +0000 (GMT)
Received: by mail-yx1-f71.google.com with SMTP id 956f58d0204a3-680accf4d57so328105d50.1
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 02:26:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797416792; cv=none;
        d=google.com; s=arc-20260327;
        b=pX2ya80ZySDnRCmzs5oeBVSpVxLXcMWaZeJ3Dbit7FdEpZ3hlRKu5nbEGaS3dirHMD
         +S9TtDeueRp5CmRMqsGU0kpzmH6wiOXkLh5dFLNb/4tbq9IPCSGgTo7VUcefwaAJt/fv
         htsOZpEeFZnJhF07/KbYbJkI4C/WbDQ75zqU7Jvofo1hXRZ7NTvWIpf/JbJQN1AnqwbX
         rDgRTTnlfgrcqCVyVRpIFM5YeBs9Xw1SQaFjDR54rCgXS+wpl3Ku0gYbfNvW/9yvOsbx
         PkVjv3Ol5N2g9E/4vrDeGRkBA+CvnrTcI6gvhvf/0W0+y9KtFtQJ6QBCwb8sPy/D/+B+
         EPYw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=GE7QlQPDbbE7ezVxb7aHf6/lA9YYo1WXQfTpE1IKBfI=;
        fh=+Kn94FVzl6rE7mDhn4pFvEHlRshbQ57dQ5o19v04Oyg=;
        b=m9rgVfd5cYOJybS+ObG6i79ioyC1FRii7GvKVUkNNwE8P5pasNJvMn8EDAF+F/Sv1K
         kQiNkUjmpx0ca53JGmx4qYQiOENhkN5h3JiT8+ChO3xc9gX3KqI8FX4tTEkviJUlciP3
         v9PYCVUK5vG97lyLBz1O4nPteGlrkCe1WhSRnQwvU61NfVYVfjEx7ihHJ0LtM14zCqRl
         D13gVRfFZz9vao86xMon6eYBix+COtZKcGA+1hecNcy7Bo0P7Hfej/BBfc3rGbhSw1qf
         t4Nm6kLbwaU1yfcd1P58BNyYHPErfNHjB16Qtx1za5KDwn6aqnXWBrBISStQ+RAvFel9
         syOQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797416792; x=1798021592; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=GE7QlQPDbbE7ezVxb7aHf6/lA9YYo1WXQfTpE1IKBfI=;
        b=hybeMFljjtZ5VKg+nFFs5+WDPlHvenLoMicAQgGMM2JN+18s5iox/O07LXP/n2ULe1
         PcR0zrAgo+99a3Y9CIlofNSiz0rcmf7LtllZlQ7Zho4aM5FFpN+SWQaa+ndXV459qbVW
         Hv6ywsl/KOkIloAIYNOz4l2eaKkVR0qnBXjoS4gaAYcY6k+Y7xTy0imoR/xl/RKbjpvq
         d/OaEhF5uGOY/Slo/GwzVSckl8M3+U/umgQbxV3Rwwd/rCqJNLn8vBJsayrczIPeEIEu
         mkNvgmhJZyma00rONPCM09km5AI/saiRD8ZWI8CsBK758BB6kejc/uTYcmqyODyicTqw
         JlHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797416792; x=1798021592;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GE7QlQPDbbE7ezVxb7aHf6/lA9YYo1WXQfTpE1IKBfI=;
        b=DSJyeex9Adg7jsSRogj3Kx4K0HADoiG60QYgr0NT7qT9t4XnvWLacMnf5EQMXJJ3Xe
         /K5T4kQkxgTXZHnLZ7gQk4zzTV7LsrT4d69dyjTVsTAxS8WiGCXwOmnW9QZOy3vmJywc
         XDQDZ5to0in6yRWn9eL3aAcG+hGp+L8ATr8IWOZczuqq5HY0osyqFfTGtRbA8TzC3PdF
         03w9+dBlvkfCRFrKtWlqcMT6oCw6DswUfxY5K6KQ8Dfh4CVL+Fma20nnorMR8eob7h21
         edpSvD7xEFMYOliGozr+KvrGyqFqXm+U4PeJbls3z4RxiUQTsjtUoZsgp9Br+kpB/zLy
         csaw==
X-Gm-Message-State: AB4q+uHbV8FVrB7GRJqoG9OyX3ofL1KBwQ8sAZGjrhFrCkSeHhx8IHo8
	qOlZZ957cGEcv1w2bW02JZ2lNdxxkPfd8Kg6PHXCUqj0Hm67HKRdLupdbkqmP6ftm4KBSoNXf/j
	BABdFcof7XyFPm9SteoVoogbOA+14etdNzqfWAQMw5Hoi2SnUuZwCOJokGYfV4cWlu/HphohXQd
	r6UwC+4l9QKJBjchwN+TE9N/yf5WIBHPwoM7n3Iu4=
X-Gm-Gg: AZFdTZdS6TO3ZkObm4r02NHRXUCGAmZ7o8As9uJQbHRXSvcHH/51wmsBbY3SFsv8i/6
	Q9Z7wX2pK0wv/K58KKCjSCvoMRl7saZPM0BqPF2Uiyty1f14aA5Dyq97cOkePkYktdT2/Z9Gk2L
	oPGQr+RHv6sRdrn5F9NfTpOJbTIq/XXbs33ouR/QyUGEbinvkjra5mf6oo6DPt2OntuaMP
X-Received: by 2002:a05:690e:4085:b0:680:962a:da70 with SMTP id 956f58d0204a3-680a5a7de14mr829577d50.49.1797416791954;
        Wed, 16 Dec 2026 02:26:31 -0800 (PST)
X-Received: by 2002:a05:690e:4085:b0:680:962a:da70 with SMTP id
 956f58d0204a3-680a5a7de14mr829572d50.49.1797416791412; Wed, 16 Dec 2026
 02:26:31 -0800 (PST)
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
 <20261216-nvmem-byte-mask-for-split-macaddr-v7-1-4dfa1b4e15d3@oss.qualcomm.com>
 <sashiko-outbox-272218@kernel.org> <CAPTcHHS2cPDOtvKRYb_QfAPiA2q6c43RLOorfse+hsOd+KdTdA@mail.gmail.com>
In-Reply-To: <CAPTcHHS2cPDOtvKRYb_QfAPiA2q6c43RLOorfse+hsOd+KdTdA@mail.gmail.com>
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 18:26:20 +0800
X-Gm-Features: Aa3M54qocjoFU7gWBNirPPfjcra_NnIJuEZfEZjFj4-I6KrgtYuY7l6_v_uHk6Q
Message-ID: <CAPTcHHR7TY6hw3jjT5EJ9NisN7NGP9oLaveBza28sDJdwaMvbQ@mail.gmail.com>
Subject: Re: [PATCH v7 1/3] dt-bindings: nvmem: layouts: add Qualcomm EUI-48
 address layout
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Authority-Analysis: v=2.4 cv=V4roQuni c=1 sm=1 tr=0 ts=6b226758 cx=c_pps
 a=ngMg22mHWrP7m7pwYf9JkA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=yx91gb_oNiZeI1HMLzn7:22 a=c92rfblmAAAA:8 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8
 a=71OFxRoDBIG-50CFt80A:9 a=QEXdDO2ut3YA:10 a=yHXA93iunegOHmWoMUFd:22
 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-GUID: sfxQKZV0xZroBEOUITLmysCjEOkfN-L1
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0MSBTYWx0ZWRfX/CyZfZJ/YqWa
 pNnCpk9IDSwx3LEWFB0c2INLt7YtM8/Be4PVZagUhckad/8c6XHiNlS6D0ZWsEMeDVYiJIdmZXc
 vEoyOhtvMcT9I7JXZNmHGuYN/0EDsdE=
X-Proofpoint-ORIG-GUID: sfxQKZV0xZroBEOUITLmysCjEOkfN-L1
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0MSBTYWx0ZWRfX2jAXa5dMHbns
 KCiS+ebNChglXWAjxxuIXzRvlqv6w9LtF++vI2YUqWNWrrUM3XoWt4gGUdT1Then9c5Hsm2Ka4v
 Lnc2GXxylnazUKe6tc9TaMpiKNud4moHVYjhKdrcRfawLwJlXzxt8zlu3WPEPI20Wq2SH9iX/ol
 aZT6aEkv+0f/YFEXsdVP68QZClt89EpIQD18zFrdUDpYVWM056lsN9+iR1aVguEhd57DTWOI4Ka
 Fe40Nz+OJ4kP4243YkRRDIhi5a9HrpVp8UiQg94wG0/uuNaPzkl4/SGxEVhbk9clx4zq5oyM2jh
 AP1AK9c7/VYjF3t1Lxp0uagrZrNDbggOIMer0TiYrxjag5ypSu0rQ604UerwArPaI3X63GYcouy
 2RefUBGkcyRlGYk4iji1RQLUsS/XABAY2jHX22GZrJyM2BOrmjfbFYGKkwfMrbN7DEGyPBb6aBH
 MoODsXnpBtlvndPpCPQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 phishscore=0 lowpriorityscore=0
 priorityscore=1501 adultscore=0 clxscore=1015 malwarescore=0 bulkscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612160041

On Wed, Dec 16, 2026 at 3:53=E2=80=AFPM Hongmei Xu <hongmei.xu@oss.qualcomm=
.com> wrote:
>
> On Wed, Dec 16, 2026 at 1:55=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
> >
> > Thank you for your contribution! Sashiko AI review found 3 potential
> > issues to consider:
> > - [Medium] dt-bindings: nvmem: EUI-48-only layout blocks other QFPROM
> >   cells
> > - [Low] dt-bindings: nvmem: undocumented and 0-7 capped cell
> >   unit-address suffix
> > - [Low] dt-bindings: nvmem: contradictory zero-fill wording for
> >   qcom,byte-mask
> > --
> >
> > commit 6aa91820e2623026d6e7d1522205c8531e3829cd
> > Author: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
> >
> > dt-bindings: nvmem: layouts: add Qualcomm EUI-48 address layout
> >
> > This commit adds the DT binding schema for the Qualcomm EUI-48 address =
NVMEM
> > layout, registers it in nvmem-layout.yaml, and adds the qcom,nord-qfpro=
m
> > compatible to qcom,qfprom.yaml.
> >
> > > diff --git a/Documentation/devicetree/bindings/nvmem/layouts/nvmem-la=
yout.yaml b/Documentation/devicetree/bindings/nvmem/layouts/nvmem-layout.ya=
ml
> > > index 3825070606511..66ebda995c58f 100644
> > > --- a/Documentation/devicetree/bindings/nvmem/layouts/nvmem-layout.ya=
ml
> > > +++ b/Documentation/devicetree/bindings/nvmem/layouts/nvmem-layout.ya=
ml
> > > @@ -21,6 +21,7 @@ oneOf:
> > >    - $ref: fixed-layout.yaml
> > >    - $ref: kontron,sl28-vpd.yaml
> > >    - $ref: onie,tlv-layout.yaml
> > > +  - $ref: qcom,eui-48-addr.yaml
> > >    - $ref: u-boot,env.yaml
> >
> > [Severity: Medium]
> > Does making qcom,eui-48-addr a top-level nvmem-layout prevent other QFP=
ROM
> > cells from coexisting on the same qcom,qfprom node?
> >
> > An NVMEM provider allows only one nvmem-layout container
> > (of_nvmem_layout_get_container()), making qcom,eui-48-addr mutually
> > exclusive with fixed-layout.  Because every child is restricted to an E=
UI-48
> > cell without properties like bits, other QFPROM cells cannot share the =
node.
> >
> > Carving out a sub-range qcom,qfprom node (as in the 8-byte efuse@360d43=
20
> > example) collides with qfprom_probe()'s exclusive MMIO request on a ful=
l
> > QFPROM node and creates a synthetic node solely for a driver.  Supporti=
ng
> > fixed cells alongside masked EUI-48 cells would avoid this ABI restrict=
ion.
> >
> As previously also commented:
> 1. For nord SA8797 SoC, the efuse@360d4320 node is a dedicated 8-byte
> slice mapped solely for the two Ethernet MAC cells. No other consumers
> need cells from this region, so the carved-out approach is clean. If
> in the future someone wants to map a broader qfprom region e.g.
> @360d0000~@360d5000 which contains the efuse@360d4320 node, they
> should split the region, skipping efuse@360d4320-360d4328 region.
> 2. Supporting fixed + masked cells in one layout requires more complex
> design in driver and not needed in fact because this qcom,eui-48-addr
> driver is a  small 8 bytes region dedicated for the MAC address
> selection, no consumers that require combing with other property (like
> bits). If this is really needed in the future, a separate patch would
> be needed to implement it.
>
Had a double investigation about this, EUI-48-addr cell actually
doesn't have to mutually exclusive with fixed-layout cells, there is
no technical limitation. Should allow the co-existence with
fixed-layout cells like bits, label, etc.
e.g. below layout should be allowed.
 nvmem-layout {
    compatible =3D "qcom,eui-48-addr";
    #address-cells =3D <1>;
    #size-cells =3D <1>;
eth0-mac@0 {
        reg =3D <0x0 0x6>;                # OK
    };
    eth1-mac@0,1 {
        reg =3D <0x0 0x7>;
        qcom,byte-mask =3D <0x5f>;        # OK
    };
    some-data@8 {
        reg =3D <0x8 0x2>;
        bits =3D <0 8>;                    # should aupport as well
    };
};

But cells with both bits and qcom,byte-mask properties set is not
allowed, qcom,byte-mask property and bits property still mutually
exclusive.
e.g. such cell is not allowed:
eth0-mac@0 {
        reg =3D <0x0 0x6>;
        qcom,byte-mask =3D <0x5f>;
        bits =3D <4 4>;
    };

Regards,
Hongmei Xu


> > > diff --git a/Documentation/devicetree/bindings/nvmem/layouts/qcom,eui=
-48-addr.yaml b/Documentation/devicetree/bindings/nvmem/layouts/qcom,eui-48=
-addr.yaml
> > > new file mode 100644
> > > index 0000000000000..fe5cb0a3bafef
> > > --- /dev/null
> > > +++ b/Documentation/devicetree/bindings/nvmem/layouts/qcom,eui-48-add=
r.yaml
> >
> > [ ... ]
> >
> > > +description:
> > > +  Layout for reading 6-byte EUI-48 addresses (Ethernet, Wi-Fi, Bluet=
ooth)
> > > +  from Qualcomm QFPROM. Each cell node declares the physical offset =
via reg.
> > > +  An optional qcom,byte-mask property selects which physical bytes c=
ontribute
> > > +  to the 6-byte output address; selected bytes are compacted in asce=
nding
> > > +  bit-index order and unset positions are zero-filled. Without qcom,=
byte-mask,
> > > +  reg[1] contiguous bytes are read and the remaining output bytes ar=
e
> > > +  zero-filled.
> >
> > [Severity: Low]
> > Should "unset positions are zero-filled" say "remaining output bytes ar=
e
> > zero-filled" instead?  Unset bits in qcom,byte-mask are skipped during
> > compaction rather than zero-filled in place, and only trailing output b=
ytes
> > are zero-filled as described under qcom,byte-mask below.
> >
> Yes, change to"remaining output bytes are zero-filled" is more accurate.
>
> > [ ... ]
> >
> > > +patternProperties:
> > > +  "^[a-z][a-z0-9-]*@[a-f0-9]+(,[0-7])?$":
> > > +    type: object
> > > +    description: EUI-48 address cell
> >
> > [Severity: Low]
> > What does the optional (,[0-7])? unit-address suffix denote here, and w=
hy is
> > it capped at 0-7?
> >
> > In fixed-layout.yaml that suffix encodes the 0..7 bit offset for the bi=
ts
> > property, but this binding operates on whole bytes and has no bits prop=
erty.
> > In the example, eth1-mac@0,1 selects byte 0 (bit 0 of 0x5f), so the suf=
fix
> > only acts as an undocumented disambiguator.
> >
> > Capping it at 0-7 also rejects a ninth overlapping cell at the same bas=
e
> > offset even though qcom,byte-mask is 32 bits wide.  Documenting the
> > unit-address convention for overlapping cells without the 0-7 cap would
> > avoid this mismatch.
> >
> Yes, this need to be clearly documented.
> > --
> > Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-nvmem-=
byte-mask-for-split-macaddr-v7-0-4dfa1b4e15d3@oss.qualcomm.com?part=3D1
>
> pw-bot: cr
>
> Best Regards,
> Hongmei Xu
