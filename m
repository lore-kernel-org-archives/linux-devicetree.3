Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798099662;
	b=c+uM+RLqVLJehkws0o+2EkjTCh2QgEHbj5Y+11QVJh1FBKE1Nvje5MAoPrcAv8NfQHi/
	 zFgrL5HWg7GKtKmxCHtvgZrx6X4pauGFDhNc6Hnjhs481fGZTX7saZvvOGHxYp862UXWY
	 wKrxUtnITtzaMNG8TxwNzgSzgh2Z3MesAjeyw4GFn6Y0ujwNtG+6U7QGE2E5lqKfA07yV
	 D8/7AGahYijQ65t1OL59LJfrWvERJP1XaIldZbZPm6l11d7YsBVed+yU1ptEG8zFTyMPQ
	 EA/ZhT94mvl2La1jo9vP9zWE5yQnUogbuAZSMIuL2fEJV6z+sPXEunjQ7Dhi2UNrE8A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798099662;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=VbhTIqIHWM54l+iDHCHsj9PS6QrcrRohzF69EkB/qIQ=;
	b=QtgpZ1m6JM5L0ItcVdNvDyhyJDmseIJknUSjevkDAtnBdllGQzLspqqdoX0C46imt6rw
	 szEBpLiP/wBF8i6ai8OexErO21nlXaXNLoVyq2uuHFGv1k8gYTG0kVTZDum2KOURf+88n
	 9GPTW/ArqMtU5YM+y/YceVu+Efw53yqv+/yrHkwDrjmDF+qKFFp6Z1wICMPPd/ejB5rBx
	 Mvr4k2rZpEyWdzK/Rr9kDVQo/wOoxKoM/Ops27lpfUoClHQ01kMF2wtjb0S7y8YmfNc73
	 4ffWTM8IVHMymTImtrrkBfCFa0aab5JwrVn4ACBkdXx3pW59lYGrVBw0QRhtUDDfqFg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ktuy3KUS;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="JD4JGR/2";
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86AE8606A322
	for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 08:07:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86AE8606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ktuy3KUS;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JD4JGR/2
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO5SUJn274541
	for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 08:07:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	VbhTIqIHWM54l+iDHCHsj9PS6QrcrRohzF69EkB/qIQ=; b=Ktuy3KUSn6Xnhs71
	lAvR7ky+Vi7gEZ1kNSmBB7QxavC12B9J748DXbMhH6Jrr5YPCJNurzPW8O3iba5s
	JdTgCDjPqPjDHTrf+SGC8fSfSHPkiFjQjgHiT0lNPId7bz6oEC9xf3qdq0ws6ocw
	uz2UgmfUZXyGhcc5gouG+3jv/HWe/IgiH8hVDTwHIaoDE3KFX9uisX2JYtKb6Mk2
	wQJtsQJ+E3XbdIxwv3dcxMNQodThZzg0F+4egIt05iO967z4TxQxSPitmmNig1TU
	aRvgQqRVIScVmQAf3fFsGkA1V4NYGgKdvsT+owxbxmmV+D28DdkDCm8dOO3fKIkb
	N5anNQ==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrbaxbssj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 08:07:40 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-38d15a426ccso1234890eec.0
        for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 00:07:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798099659; cv=none;
        d=google.com; s=arc-20260327;
        b=S6ON3x5YsvlZ/jF8llsAfSMNGlY/5qkS7HvopD/KJhcjFEGeoL2yD+qv+/fybFE4BZ
         jZscndXNmxSFC6tAmLTnGuORPG14KampV+FoM5a/fd6+zEBkR4w0Oez6xEjBOzALYT6S
         GVfnNHtReoGgvQZRV5B9nWWvlU6rK2gpkDO+jwCc6znhjIj8wO30dAAk+NTIxYiQYzci
         f40f7bIuT97DUN3TchcgYobWI0FXNgu0iJkTXnuU7PKeNSbEtrQu7b4870rTyTJYUTQa
         PJrJwdhIk5bM8yqpYWC9upD6skMuYwDovig68Uz2t5K1SXeV8DFfUj7AY/6OThJo/HSK
         WzPQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=VbhTIqIHWM54l+iDHCHsj9PS6QrcrRohzF69EkB/qIQ=;
        fh=CiItdQUUsp5+k9RTByNN3yLdvltj4UkLclnltlQOoQk=;
        b=Lf6yzSgRfHvU/t+MhK77TAT27wwvA0C1559KubAlCVhNWDhLqnZkUQVS4yuxCLCs7M
         8M4eR4S1+cwEnbpMbZKhMSx7j6oVDfCtwSM2ZRV00iEdTxZsjwGINgU4BLm1NZLhTSTn
         O2nLKigXOvl4/WHAF7CgCwfWLfUgwks02JRSmOOMLf9CiQETjumvNQc/1RbVYSmWy7ZG
         dibjBg+yocUhRn9Bkj0rzo1qJ9ClFRFdWKaj9CuFCIfMIuVTfjpP0DIxG4YWjZj7aHm7
         fnlWvU2kxPnlnUSMgA0c02e++3NTsOd9f+EaTO0lA1L7DC733vU2bDyZeug89Txbs5PV
         N0kA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798099659; x=1798704459; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=VbhTIqIHWM54l+iDHCHsj9PS6QrcrRohzF69EkB/qIQ=;
        b=JD4JGR/2VA4rLXEUkAsPPRtTB6eIIClhzLRJmhKtAkmJyuu+xt5lshYVZbPOWiJjgO
         DQzUYx/XZHkmHyfc4cXAkTGgC51/IB6GnRPUXDDC+Rz1GXjPSGRyMBl1kTswrvMxpoS3
         ppOF0e/b85rZgPMVqolD49GJrCEtUzjmGwckf7cRx3SFVoDAtYywTxpuqEuKCUEVqUA7
         Jhaoaq/+IlZI5+1z76LoPhofZS/3S2PGnti13oD0v0IDhUOp+aMLODuvwAcpmw62qfuU
         w5sPUHduHNdnBpimyKoVX0hjlI3ypQxs9m5vdekyed0BDh6gKGUwP6NxEkM1mrw5ORIp
         wuFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798099659; x=1798704459;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VbhTIqIHWM54l+iDHCHsj9PS6QrcrRohzF69EkB/qIQ=;
        b=iX6cqDQAgSdb89DnZP/T+B2tsPudJ7SwhQgz3rorvz5IVCGKJUo3Gl1m9OO/KWkp3l
         m45qHziy3OVth1jJHeGkEOkk38UOm96v5NRC5quHATIJ70htkmTL8VStTsdUzIHELrRN
         2oEwXPp1VHC8Q7XcmTo6Btjs++wEelsw1Z/Azl9noa855Zk/aeYzWYFSe7o4k2n0wjFt
         ifaqZ+i8uFHjI0Fb6DWY29ThXvklhM+8KPDm7EJPLFplr2lbTbZF/w0Nzz+tEU6K9Fhf
         YzxYuHS5wFm/mMfMs3DVWzD8NOMeh3YtHR43qgMF4se3byk0Na/mA6Bo7FRyxv/TY5nm
         QZ2Q==
X-Forwarded-Encrypted: i=1; AL+hErGS/AMCb2Dy3q4nUQu0ukImEjIfy92et9X1iKBY49cU+km1rqd0lt4pvTG0l5kjtgRQf9KS3sxQtYRc@vger.kernel.org
X-Gm-Message-State: AB4q+uEeKQn0b4okKG/5V0rFCjIcmf1ppA+UMkA28w3Am5mQubCLoQJT
	Nd/2RSjUVagyTwuzDyn8yE+J88sZvjzjkTD/upNkEW1ug16oPj5QkSD198G8u+TNKYxtWefbzh9
	GKkh57o8njw/hd8r6PKfg41Tx+GB4Eis+RUcVDGf/Fbaw63BPSMwLmvZgogo/n/Ynwsxsm2xvUl
	7rkEIlGD/GcpLU6EaAdLRA56wi3cX6HqD8OC3C3iNjxWJwulS10w==
X-Gm-Gg: AZFdTZf2GD5h2srikW9ngKaUeuWew/rJY+dE9PytPUCQIquGiV+W7cAY2cpqdsCqShn
	zWcRp5MOuBFBFlYad4itYwIY2W5msZr6EaEOrVvd6glLxvoKze7bHJIo2xM3/IMg7kC9nn6KVCT
	+YopSeZsAoW2KirAC21gjlbkk+k1rBGRQ4NYpxEhiA1TkbnSY97XfUvNcyers1ysckiA==
X-Received: by 2002:a05:7300:d507:b0:38a:7bfd:91 with SMTP id 5a478bee46e88-38b182a904amr11585529eec.13.1798099659282;
        Thu, 24 Dec 2026 00:07:39 -0800 (PST)
X-Received: by 2002:a05:7300:d507:b0:38a:7bfd:91 with SMTP id
 5a478bee46e88-38b182a904amr11585495eec.13.1798099658743; Thu, 24 Dec 2026
 00:07:38 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261224-qca6595-bt-support-v2-0-7c2117cba675@oss.qualcomm.com>
 <20261224-qca6595-bt-support-v2-1-7c2117cba675@oss.qualcomm.com> <sashiko-outbox-287022@kernel.org>
In-Reply-To: <sashiko-outbox-287022@kernel.org>
From: Junlin Zhang <junlin.zhang@oss.qualcomm.com>
Date: Thu, 24 Dec 2026 16:07:27 +0800
X-Gm-Features: Aa3M54pF0DGCWt4Ej7BSQN3XxFcFpNTD9oRNSG_VmaFtpMzvH2iLw9KqBSzNSbM
Message-ID: <CABEgwVNhovBL5dAVCE97df__v2zsoMh3-VgL13uoz-fOK6s-3A@mail.gmail.com>
Subject: Re: [PATCH v2 1/2] dt-bindings: bluetooth: add qcom,qca6595-bt
To: sashiko-reviews@lists.linux.dev
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org,
        conor+dt@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-GUID: aUW62Heg-EKMuwGhlg-SEYCyP7Sk2Qp7
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDAzMiBTYWx0ZWRfXw7ULkTRbLPH0
 buWlOyI4ZlFtSRllRniLaVgKVj2XHyVPbX8K0WVeQA4cwO9B9iuvhuYVU0E8F3SWVheIM2PouzG
 AM6c19jlX77g2zHMUAZxaP3ApqmyBok=
X-Authority-Analysis: v=2.4 cv=Q+NHcI2a c=1 sm=1 tr=0 ts=6b2cd2cc cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=3WHJM1ZQz_JShphwDgj5:22 a=c92rfblmAAAA:8 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8
 a=Id6OZTSu1CPwhTTulxEA:9 a=QEXdDO2ut3YA:10 a=bBxd6f-gb0O0v-kibOvt:22
 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-ORIG-GUID: aUW62Heg-EKMuwGhlg-SEYCyP7Sk2Qp7
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDAzMiBTYWx0ZWRfX/oVfLFiokTZg
 v+Srx+6ExowJ0ESXfLLJ2mXVKbvCAvevPdDm4BbmfKliFhawcu1YEv96EWTCzetQus1xxZK00Ir
 ylznOtpNb2FYZT3gZovqv5IklQzVEBq3SayVolXG9TfECCBKSYljSsIVlsdD6XUCeev1SGP+Sxk
 YLhZozqUpUkpUysGPo9wkEK6uy/g7iVkkxRNIBuf2FlGLMGTt7YM40e33ogW8l989sjyVMQvNcj
 /Ba5zgjqcC7PcWxGLRYeUaJrNv2huceo7twDUOND6XqqPPIUKsBNAhSVBL72XXQ/AFfHqY1Ib+o
 rm40km/Sser/RjuDRhHBIXNdAGNqt86l7m74dOJnX+fiXkYz9Nd6SoHN8s249y7Pg8XauhAx1n1
 oXsgWVk7Q3Zl5n8uNyBuafcU6IWOHYckF9aj+YDi6deEIJTmtmox/D5V9zcH/0vMRhIRbzlb5h/
 K1g8C0qcymZulCuaYkg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 lowpriorityscore=0 clxscore=1015 spamscore=0 adultscore=0
 priorityscore=1501 phishscore=0 bulkscore=0 impostorscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240032

QCA6595 is currently only deployed in M.2 Key-E form factor. No direct
board-mounted configuration exists yet, so the exact GPIOs, clocks,
and regulators cannot be confirmed. The binding will be extended with
the correct optional properties when such a configuration is
developed.


On Thu, Dec 24, 2026 at 3:46=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] dt-bindings: bluetooth: qcom,qca6595-bt omits chip power and
>   GPIO properties
> --
>
> commit acf87779987a27d45b155c99481de631f21211b4
> Author: Junlin Zhang <junlin.zhang@oss.qualcomm.com>
>
> dt-bindings: bluetooth: add qcom,qca6595-bt
>
> This commit adds a Device Tree binding schema for the Qualcomm QCA6595
> (Genoa) UART-based Bluetooth controller.
>
> > diff --git a/Documentation/devicetree/bindings/net/bluetooth/qcom,qca65=
95-bt.yaml b/Documentation/devicetree/bindings/net/bluetooth/qcom,qca6595-b=
t.yaml
> > new file mode 100644
> > index 0000000000000..ee06a53ea26ee
> > --- /dev/null
> > +++ b/Documentation/devicetree/bindings/net/bluetooth/qcom,qca6595-bt.y=
aml
>
> [ ... ]
>
> > +description:
> > +  Qualcomm QCA6595 (Genoa) is a UART-based Bluetooth controller in M.2
> > +  Key-E form factor. Power sequencing is managed by the M.2 connector;
> > +  no regulator supplies or enable GPIOs are needed in the Device Tree.
> > +
> > +properties:
> > +  compatible:
> > +    enum:
> > +      - qcom,qca6595-bt
> > +
> > +required:
> > +  - compatible
> > +
> > +allOf:
> > +  - $ref: bluetooth-controller.yaml#
> > +  - $ref: qcom,bluetooth-common.yaml
> > +  - $ref: /schemas/serial/serial-peripheral-props.yaml#
> > +
> > +unevaluatedProperties: false
>
> [Severity: Medium]
> Should this binding describe the QCA6595 chip's regulator supplies, clock=
s,
> and enable GPIOs instead of assuming an M.2 Key-E connector?
>
> Because unevaluatedProperties is false and only compatible is listed, any
> board integrating QCA6595 directly outside an M.2 connector cannot specif=
y
> its supplies, clocks, or enable-gpios without failing dtbs_check.  Requir=
ed
> hardware properties also cannot be added later without breaking DT ABI.
>
> In an M.2 Key-E topology, pwrseq-pcie-m2 creates the Bluetooth OF node
> dynamically and qca_serdev_probe() skips per-chip resources, so other chi=
ps
> in pwrseq_m2_pci_ids[] (qcom,qca2066-bt, qcom,wcn6855-bt, qcom,wcn7850-bt=
)
> still document their full chip-level hardware properties.
>
> In addition, commit "Bluetooth: qca: add QCA6595 support" relies on
> enable-gpios and clocks in qca_serdev_probe() when probed without an M.2
> pwrseq handle, both of which this schema currently rejects.
>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224-qca6595-=
bt-support-v2-0-7c2117cba675@oss.qualcomm.com?part=3D1
