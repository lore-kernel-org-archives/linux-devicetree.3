Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796265158;
	b=CGX+DzRZ78Mr9HJg69GjI5fkxS2l5UHoRPGgcBciXoOrunvvNx4B9ouQ487YALchFFqO
	 yQmagN7Oey4l0pSQu8i2bEVregoYCvdp4Ebp3T4huq1tfI99ISBQE69QC4rHXExlefDgw
	 Dp7MUFiONO9qUXncE21IzNyhnMgi/c07GPPiI0zKIosCaMKrcGCk2P30yisioh2woXnG2
	 L9E7fQiCfoJsUfr+oBzTB12bjSUuqy9NCOUZqxxMqb14Wq45GEXrREu1J4mq12ueOKcF9
	 KGfu/15xi0/y/6s3u1Z61piq4mTaj6KkIKnfBMY++9uhnG1QUNwzMEbGnQdBiUdwKKQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796265158;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=2Q1VHZ7iGCVfBiyLGGaDbPCPyj3KUKPNZ1mblHeWMxA=;
	b=zyvcpxwxpaNOIUiliqDgls6G2C1ngqN2IQL/I8thPfzi4KqeldDR6M5efYwea/fmoiXE
	 cwa0PCAhLo+0CrLa4/FbwA47w+9MOAQC5AhSy0LzEgb2vUBJNLiezXahOFDrBk712iKG4
	 9Bv6+KLGFiDgD/yukGJMCa9sYqsGWPvh1uIbixQnGG7oEmesCbyHvnGzjyqZ1sguzCX5L
	 FBX89rAsK71MG2Mg6Ad++LghDz7kfjBTdBtZVpRWXd+suON9HtxaRlvVd5pNpTyST/isf
	 kvUk1gEd76OuaB8tCrXHyD1WGCpjDl3TVQtkBGRtMgRj8pcDy/lzbkgFEplF/uKK3eA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fOEktMeL;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kJ+qBVoB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B2AA606A32C
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 02:32:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B2AA606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fOEktMeL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kJ+qBVoB
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B305tqb2577657
	for <devicetree@vger.kernel.org>; Thu, 3 Dec 2026 02:32:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	2Q1VHZ7iGCVfBiyLGGaDbPCPyj3KUKPNZ1mblHeWMxA=; b=fOEktMeLp9mwSVOA
	AeKdQD04oDq7IKNYNhYnP9TnQ64pGao4a5YqDT49qrJF/AT28fRK3Z7c7kWB8Pof
	JNeiNPhMAI4zTwPrwJu8ROufgyFOnXRzkvpnOpQwBIcKroF0D3bzSsrS/KvRIawg
	5xO+WHlg+U+pk7r5/Me9DE6IMb0Fkkz9X7io/aya27hDtlPOs2/JUdIWkhq1AFmY
	raWIOuMd/dYvs7NsSVOG7Io2FYa4+/NgAfF3s+iQh9z+egZ3EtgjjaAgSJZCIhgp
	YFCQDhjpT4xsRbtmUrr9nIa7MC64APM13TPpEFaKDagriC49th0GFZhuVcG+jKoG
	t9KTkg==
Received: from mail-yx1-f71.google.com (mail-yx1-f71.google.com [74.125.224.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jaj433etp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 02:32:37 +0000 (GMT)
Received: by mail-yx1-f71.google.com with SMTP id 956f58d0204a3-67c041acd09so19923876d50.3
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 18:32:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796265157; cv=none;
        d=google.com; s=arc-20260327;
        b=jZgtZMqJNu/vJOOIPK7DAbowA1B6b0wjhGIqMY6YYnsGetYxakcY7m+edifw5/eEr+
         W84IqZ6+KfeY10PDQejNewJKkSkFeKqE+rmFdpshhiuHcQD0yqFq7W1dn3+S0NQZ+iyD
         dogdArJECcRQUVnA8EaWo2pVauiXTz7gcn8cyrBxlGejgKLx5PAwcw7MZnKC59nBHpgV
         YTmMm8T1aNicL3C8b8DoPX2ZyN+YzoyeOOB97/NNv9e1jb3Aes3Jwn8y4sVhZGPuG/9y
         htRqaV0465v7FDfMBwPBU55KtqnNUPxvCECtPFXRVEzjQWn+OK+B62vqgpkbi61vnboD
         YegA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=2Q1VHZ7iGCVfBiyLGGaDbPCPyj3KUKPNZ1mblHeWMxA=;
        fh=+Kn94FVzl6rE7mDhn4pFvEHlRshbQ57dQ5o19v04Oyg=;
        b=V4bywv3SRgIK60sR9gf1ZU5JlR0ZwdcKvStEbe8/knAHuw+N79meEonar0UpwmAxZY
         2CMQx64MfqjjwxKvwGhVbJfYpoOUKxUkow0INVZD7FkwcBXQiryhhnV8nIEXOW7h1peA
         J9NWA7SjcyQpQ5GkKbDAHWwe1VD5bZKt1Q55YfiPsr4x28fXmKy2dLxPFJti3l1XnxjU
         UpCEKwHITbB69YVWkznkPywBaoWMQz1StIs2n+O2kh+Jp5QJ8XtRa05XYNp8uW1RXBMZ
         vjj3Ydw3+fbj+f76lAvSuZYcBkdrZFIhQK1lc0X69ZtcwFlJB0Zpuhqec5g1Yqk20SsK
         Fy1Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796265157; x=1796869957; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2Q1VHZ7iGCVfBiyLGGaDbPCPyj3KUKPNZ1mblHeWMxA=;
        b=kJ+qBVoB/0zRYTVDdKckdvH1DrEbO5uD9vMAN6y6Lo0zcd+OwFe0Nv5RUnzWD2b0C+
         qCGdP59LAXs+QA7bgaAt2f63EAPYq4im0cHaKQneNOG0loE11qV2H1JwgMQTF/EfwszD
         xmQ99qmyi68ZEAhjjeQ0W+SKf8I88EGXEsADIvaWLjdvpNN50Eb22M3Cn6/2xgxNRdn5
         gzfPlhd6KFbCtTiIBVM1NAYBzLyLUugRweJj5Gy9ipmG9XCw99q5csY/EyA/YN+EJN8c
         Qe9pjlZsWb3/2auEMiKwrBXmMZXeD/DzRq4STALv4ibv5wOQYaxOo4V6hvhklKwtxFtI
         DzeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796265157; x=1796869957;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2Q1VHZ7iGCVfBiyLGGaDbPCPyj3KUKPNZ1mblHeWMxA=;
        b=WWoTzB97F7pKUIiQBb59aT9VBsYhu/bcXDaSziSDYqNJ+mdQ+zbLoK1kpqcA6s9QzL
         OSSPrVgxhjxzgQNkNc4nYk60ebLrmAhd24uRP7ewclhq4dwpxS+ZaBRNDiJaANzDD5dR
         T3KevVvKIlcAD8OXla0A0cLBJtk31+6Row1BW5V6IfJKalY+10VlD3VwP8DftLh1LKRA
         r9hZzJG9aOFWQDCs0o/mX7mu+YW5rKfTdGyyjyDw9Bu1oX3qmpxLP6VoZxilHri8pwTA
         bblb1ntyyWLSwVcFRufSV+R6QmeHGu0dXfZ1D5lYU2ttn/adjxoMqyLZY8p51wRzaBp9
         Ze/Q==
X-Gm-Message-State: APuU4Z8uo426joe4lTumoFNL6AQpEOogVYFuAZN5tba/Pn37wAtxgVV6
	kevQxe7gjuxqwqF2qGTiICsR6x1rC5CgJLE5ZYiLcCie0FI3KuvJmDsKjy25Dymz+5heZKlMUCx
	IU7vNT/qB6dMxX/TfAk/uoRHG5BzsALw+A/ITSqNESgJIsn9OcmaWatkBX3AUEj8Du6YEKCsL1A
	MoGLylVQqK/GX1zsIpRXUA2ZR9yMzKLxLNDhWog6Y=
X-Gm-Gg: AZFdTZcbgtscANbxUFIN0U4toy22LQ/m4Wklm1kzpZ7a7D7jppvRAjaiSFDvSmfkiEy
	+DxJaRsI6aVGnhbo6r4pr5V4ZMNWr8zyr9rAYV3SUey9mdNA0oZ0O5ubHl3U3KZT8uGBI8AERc4
	N3OBc0hD+YjRQA7KX9txDsI3MM9is8pCaUOy5X3P1LepAKzjO4J1WVP8q7GQ==
X-Received: by 2002:a05:690e:168e:b0:677:c761:6061 with SMTP id 956f58d0204a3-67df42b5aa0mr16220719d50.16.1796265156186;
        Wed, 02 Dec 2026 18:32:36 -0800 (PST)
X-Received: by 2002:a05:690e:168e:b0:677:c761:6061 with SMTP id
 956f58d0204a3-67df42b5aa0mr16220696d50.16.1796265155290; Wed, 02 Dec 2026
 18:32:35 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202-nvmem-byte-mask-for-split-macaddr-v4-0-039f1b0afeca@oss.qualcomm.com>
 <20261202-nvmem-byte-mask-for-split-macaddr-v4-3-039f1b0afeca@oss.qualcomm.com>
 <sashiko-outbox-245643@kernel.org>
In-Reply-To: <sashiko-outbox-245643@kernel.org>
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 10:32:23 +0800
X-Gm-Features: Aa3M54obO6JOe7aR7iBEKB8GisQKFIANdUBV9UpnGmapGDW9G33GG2kU_VJQ0VQ
Message-ID: <CAPTcHHSgpTnSCXPs-ADcKvQ0mEJeN+WDvvPuEyXccDyPYQwJrw@mail.gmail.com>
Subject: Re: [PATCH v4 3/3] arm64: dts: qcom: Add eFuse nvmem cells for
 Ethernet MAC addresses
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDAwOSBTYWx0ZWRfXyBpvN4O55JyB
 Uo63kcy7W0rRTUdY7UQc3ZEF+ssT/GiTxsVbGtCBL8OWBPk+NoUrVtTa6YTE7CHe01bXYFE6ZQV
 Wux8tx4dTzzL51tnighISrtiCSzRePoIi29BMxcKsMw4b1+0vAruyGSxWz7Fp+RioZOyUiMOd0U
 0/y0pqwxBykhmyt0lHlHKsEPcs8OFFzcw22fac/SGDxi5pAlOAA/EG7ZwrpfukAOqgXAezfhhFP
 DBUaJryqeExhh4IDcDwjDDgQUxvjB2QOB7QCjlFIlDFeXxbf05iIRSYmcmqVVzg8G8eB9/oQSlO
 HwvJWTZ6es7IBRXLSpla5CPhEqzVEnlHrkca+4Oy7hC3EaUEZaALBZSGJjfwy5+YylADSvmjWWX
 BCd95jrQbQYIqXSDMaqGmMO9qmUuZZSibwMA2uizFxLn1EOBRpkr064dZ3kkAqYmxLTqm2UB0Dc
 0vexmlouXpchB8Rd0Cw==
X-Authority-Analysis: v=2.4 cv=X7nHu2Te c=1 sm=1 tr=0 ts=6b10d4c5 cx=c_pps
 a=ngMg22mHWrP7m7pwYf9JkA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=Um2Pa8k9VHT-vaBCBUpS:22 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8
 a=jNwqB-lXs22JqI-VDwwA:9 a=QEXdDO2ut3YA:10 a=yHXA93iunegOHmWoMUFd:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDAwOSBTYWx0ZWRfX7i7vG3T9tzZw
 /VQfNVp0NebVNdp+wZ6TTvrP4wJYEnt1db4/bKM2OrageEQM0t5cJEeEHBYHO+qasU5G1zpurui
 FifQlrXmZbhOtKwRfGVWZrrlz4GB+2w=
X-Proofpoint-GUID: 6edelS9Kk_iyQ7vEzdi4yDoRRfbZesEX
X-Proofpoint-ORIG-GUID: 6edelS9Kk_iyQ7vEzdi4yDoRRfbZesEX
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_07,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 adultscore=0 bulkscore=0 clxscore=1015
 priorityscore=1501 spamscore=0 malwarescore=0 lowpriorityscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030009

On Wed, Dec 2, 2026 at 7:55=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 4 potential
> issues to consider:
> - [Medium] arm64: dts: qcom: nord: efuse@360d4320 maps 8-byte register
>   slice as qfprom
> - [Low] arm64: dts: qcom: unaligned 6-byte mac-addr0 cell logs dev_err()
>   on boot
> - [Low] arm64: dts: qcom: efuse@360d4320 placed out of unit-address
>   order in soc@0
> - [Low] arm64: dts: qcom: unnecessary #address-cells/#size-cells on
>   efuse@360d4320
> --
>
> commit 0e88df0ea7f12e01b6e2d01adae2774d3c1a1151
> Author: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
>
> arm64: dts: qcom: Add eFuse nvmem cells for Ethernet MAC addresses
>
> This commit adds a QFPROM eFuse node to nord.dtsi to expose the EMAC0 and
> EMAC1 Ethernet MAC addresses stored in OEM_CONFIG8/9 as nvmem cells.
>
> > diff --git a/arch/arm64/boot/dts/qcom/nord.dtsi b/arch/arm64/boot/dts/q=
com/nord.dtsi
> > index fdbe290350ddd..cfe1f39648fbc 100644
> > --- a/arch/arm64/boot/dts/qcom/nord.dtsi
> > +++ b/arch/arm64/boot/dts/qcom/nord.dtsi
> > @@ -1471,6 +1471,28 @@ rng: rng@10c3000 {
> >                       reg =3D <0x0 0x010c3000 0x0 0x1000>;
> >               };
> >
> > +             efuse: efuse@360d4320 {
> > +                     compatible =3D "qcom,nord-qfprom", "qcom,qfprom";
> > +                     reg =3D <0x0 0x360d4320 0x0 0x8>;
>
> [Severity: Medium]
> Should this node describe the QFPROM corrected region at its block base
> address (0x360d4000) with the MAC address cells at offset 0x320, rather
> than mapping only the 8-byte OEM_CONFIG8/9 register slice at 0x360d4320?
>
The QFPROM corrected region on this platform is not exclusively owned
by a single consumer. Other devices are ioremap'd within the
0x360d4000=E2=80=930x360d8000 window (e.g. a device at 0x360d5000). Mapping
reg =3D <0x0 0x360d4000 0x0 0x4000> causes the QFPROM ioremap to overlap
those regions, and the efuse device probe fails =E2=80=94 this has been
validated repeatedly in internal testing.
The 8-byte mapping at 0x360d4320 is intentional: it covers exactly the
OEM_CONFIG8/9 registers holding the MAC addresses, without conflicting
with other devices. If additional fuse cells are needed from this
platform in the future, they would be added as a separate node at
their respective non-overlapping address.

> In Documentation/devicetree/bindings/nvmem/qcom,qfprom.yaml, the reg
> property represents the QFPROM corrected region as a whole, with
> individual fuses defined as child cells at their register offsets.
> Modeling an 8-byte fuse slice as its own qcom,nord-qfprom device prevents
> adding other fuse cells from the same QFPROM block later without breaking
> the Devicetree ABI or instantiating multiple qcom,qfprom devices for the
> same hardware block.
>
> > +                     #address-cells =3D <1>;
> > +                     #size-cells =3D <1>;
>
> [Severity: Low]
> Are #address-cells and #size-cells needed on efuse@360d4320 itself?
>
> Because the cells are placed inside the nvmem-layout child node (which
> has no reg or ranges property and defines its own #address-cells and
> #size-cells), building the DTB with W=3D1 triggers a dtc
> avoid_unnecessary_addr_size warning on efuse@360d4320.
>
Agree. The #address-cells and #size-cells on efuse@360d4320 are only
needed if that node has direct children with reg properties. In our
DTS, the cells (mac-addr0@0, etc.) are children of the nvmem-layout
node, not direct children of efuse. The nvmem-layout node itself has
no reg, so efuse has no addressed children =E2=80=94 making
#address-cells/#size-cells on it pointless.
Will remove those two lines from efuse@360d4320:
 efuse: efuse@360d4320 {
     compatible =3D "qcom,nord-qfprom", "qcom,qfprom";
     reg =3D <0x0 0x360d4320 0x0 0x8>;
-    #address-cells =3D <1>;
-    #size-cells =3D <1>;


> > +
> > +                     nvmem-layout {
> > +                             compatible =3D "fixed-layout";
> > +                             #address-cells =3D <1>;
> > +                             #size-cells =3D <1>;
> > +
> > +                             mac_addr0: mac-addr0@0 {
> > +                                     reg =3D <0x0 0x6>;
> > +                             };
>
> [Severity: Low]
> Does registering mac-addr0 log an unaligned raw_len error via dev_err() o=
n
> every boot?
>
> qfprom_probe() sets word_size =3D 4, and for a word-aligned cell offset
> qfprom_fixup_dt_cell_info() leaves cell->nbits as 0:
>
> drivers/nvmem/qfprom.c:qfprom_fixup_dt_cell_info() {
>         unsigned int byte_offset =3D cell->offset % sizeof(u32);
>
>         cell->bit_offset +=3D byte_offset * BITS_PER_BYTE;
>         cell->offset -=3D byte_offset;
>         if (byte_offset && !cell->nbits)
>                 cell->nbits =3D cell->bytes * BITS_PER_BYTE;
> }
>
> In nvmem_cell_info_to_nvmem_cell_entry_nodup(), cell->raw_len is only
> rounded up to nvmem->word_size ahead of the alignment check when
> cell->nbits or cell->byte_mask is non-zero.  Because mac-addr0 has neithe=
r
> bits nor byte-mask, cell->raw_len remains 6 and hits the !IS_ALIGNED()
> dev_err() path ("cell mac-addr0 raw len 6 unaligned to nvmem word size
> 4").
>
As Srini commented, this design will be rejected. It needs to be
implemented as a custom layout driver.
With the new design, the driver itself would handle the word-aligned
read and byte compaction internally, bypassing this core path
entirely.

> > +
> > +                             mac_addr1: mac-addr1@0,1 {
> > +                                     reg =3D <0x0 0x6>;
> > +                                     byte-mask =3D <0x5f>;
> > +                             };
> > +                     };
> > +             };
> > +
> >               ufs_mem_hc: ufshc@1d44000 {
> >                       compatible =3D "qcom,nord-ufshc",
> >                                    "qcom,ufshc",
>
> [Severity: Low]
> This isn't a bug, but efuse@360d4320 (0x360d4320) is placed between
> rng@10c3000 (0x010c3000) and ufshc@1d44000 (0x01d44000).  To keep the
> nodes under soc@0 sorted by unit address, it should be placed after
> system-cache-controller@21800000.
>
will move it at proper order.


pw-bot: cr

Best Regards,
Hongmei Xu
