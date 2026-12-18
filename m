Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797564295;
	b=QSOlYaux46/wfSlQCZ9gL8YMX87fmOJABh6N0bPR2lXSW207mlzey7rpwQP8Ni0c9Yl9
	 FqQoT6Z6WB1V+qy44I0AolAM+ZJb1LFQpLLFff1dW/CZZqFJCcJs8nJN/sV8HnkHD0/9o
	 qUj3A9e/e7v0psERra3GYeg61jPAhuZdpKfCBrCNwp25w5B+EPLXu8xdbKWGjpDSSZf6a
	 wE8jYL//dIRB7VLp08Nz4HFbp4mTesPg91u+mQgd8oqmdiIjn/yszOANdpNe7sdsOkDnh
	 +Dm61jPL3I2E3d0QtD2jhmBKhwhx6Qtm9Djww3i7J+owWb38THRd3oRBdwKrbl0h74A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797564295;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ULb22dWGj2M6dohU2Ac+wy1fVpfPg8d0oappKZ7Z/4s=;
	b=TbiTHDsoAZq3lNmhS8XOP3kE1k+Hd2cP1pGnOmx+TUJwMz3LclqRISNXQOIxdRTwyrbC
	 MXwTytBPBywpLzQLg5iBLgdXNRO4SXjN3lYjnzgYhYYRWMX+j1yeLyPd8HKUlV7S/vJtW
	 rehx9aYe2enXK5+OseLMifRRnp3TZC+vsm5kbIUydpYm+2P/Q6r8yxjU6addsxAEvbX1u
	 Ygkh2TXrdmiKlg2wfac7J/rsXo9QXFTp6m7LPjNHFLI1gRoxC8qs26avFvFJbbwieoPl4
	 6fKyWESpcGgiHU++T3nFAR6GKDZVwehJgo+wRpnwCZ8qGKjUH5VLNA99BXA7DgZy/gw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FkrQ59AV;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CKkGBPUP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74AB0606A32C
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 03:24:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74AB0606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FkrQ59AV;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CKkGBPUP
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHNtrW24083870
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 03:24:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ULb22dWGj2M6dohU2Ac+wy1fVpfPg8d0oappKZ7Z/4s=; b=FkrQ59AVmWCqCnDi
	6UYvQQeMMwC8vXwPipoAoDnqNX1t1dE7l+4oZEwfLSaqjHROC/7IGUqlkhU2Iru3
	hEx52CN2TGmzB3SdX/dFJsfTIQTRqWWDpmLnYMy+sF8MRXlgwZSTi/DTg+cHzdNv
	5ViRKzdeI+RhRQdp8iRqKbD5wCmXIdJtCe8Mf2g/wfeuo57yWB5OWdGLk4Qo9hvl
	+oNAe0+0ZWEKD7LCNfK/e5YpvcvwAxM+Boqgf0cYqoyW1WJXHOj1dEd67/r52gjo
	uN9D6soV+gZBwUH4cS9rCZ2oMYuXuEekc+SfldaoeE/1/qDFg4fggLNXM2M79gSj
	cesxgw==
Received: from mail-yw1-f198.google.com (mail-yw1-f198.google.com [209.85.128.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp5hsjj7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 03:24:54 +0000 (GMT)
Received: by mail-yw1-f198.google.com with SMTP id 00721157ae682-8b7c5c67171so23079477b3.2
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 19:24:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797564294; cv=none;
        d=google.com; s=arc-20260327;
        b=sKtiYQTT0kiZjFEw/ZQUekjiEUe+0m7g8APdm1HvbWOQAQWqYgagMmOqUieOhFzZOz
         EiTP0+rYnrEKGEcPJf75gvvXu8I92IuJ5AXfTE1ud4WioCjQW9UCz28qrKBTY7gx02b/
         KUVwjYNPZ0e57uD0VoOWVAq8v1XtSMq+ogYqtwtKcA1HHj6PpCuB36F3OCmXCjvdHnXO
         +/8oI5uCBcZDU/2USiOmLdbhQO7DIcbEIAK5pP0HUo3+lBHCPHCSVXsJ0JYZ1LS4Kgxs
         VnKR4/D4uG9W71GKt8KYt/KMgzCJYLH8gxiGfMOEoly3sc9sARNOLyzRZchobFtBIwCW
         uH9Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ULb22dWGj2M6dohU2Ac+wy1fVpfPg8d0oappKZ7Z/4s=;
        fh=/CjY8u4itQDw/QSmMC4Vme3+FuebEteSB2phK4ASHYA=;
        b=sxsGTW9Ypx1qqM9EBzW3iTjvlYvdfa/nb9Lms1kSYfjlt1GNEKa/u/haHb9gVHq3x8
         wgc7FNJIRuLTkCqvStar8SuTQpFItiANeScyDvvwrPMXvQ+tbio3Ao/aHQ6GBq5f7bXq
         DJO8IFJqcrhrkGEBRazu/paGMYzGK/zoN9mChngbOv9i11GpCcqB1rtZ9sxheUIUmDFK
         jgd6tW8HzY7N5Cia7CF+Zx0K6lEWKxnlyncc5j7LRqK9YFymu8ZzNZgUjvRT0nN5BHNH
         yGbC0lHBkrvYe+L+VqMQCqOL6UlUa2qdDPgH/ubgBEwsgBOBtgLSzdQ/mYzDIyX/n98P
         hl+g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797564294; x=1798169094; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ULb22dWGj2M6dohU2Ac+wy1fVpfPg8d0oappKZ7Z/4s=;
        b=CKkGBPUPvW4hR0vlrYAWDBoz1Cl+HzMOQqnOeeGUaiyqTK93XyCVsvM149xZYYWGDI
         PrBr6ymEg5FdV225eZc7f3rPx4u/oHQOF5Z4HkKFH9tptGsI1cTWcsscjTOpg5wk+FBx
         w1f40fznelAixJavbTv753POqbLmZJcOXsfQ/I4ZMjypP47XCRfJHBw1YYh+DU3Pz8N/
         BY15GSUbIRn/T7d+OgHdvvq/49zsvuiLCIwr+UdIP5g+F+uQVQl4kOEtvf88EVEZ4f+a
         wPlLy/9XhxoLxXUc0ybKtMFrFH9u4bShi4XoMWCq1CwOKSPMNXQLORDL0TsQHAJ8X8wI
         FDaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797564294; x=1798169094;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ULb22dWGj2M6dohU2Ac+wy1fVpfPg8d0oappKZ7Z/4s=;
        b=BstxxbVbr9Qr2T8sKDnb6FLeGL52CwNMQwXgis04lqaQI2SPija0puu+PoW2Ap+z9V
         cJ785wLiWqc7adprucg3yor+axM7AQRu4IepiAkUo9iosFtgfS+Gw9wC+ktuGurSPG+a
         ZR+db2PeNUEavGiUbWEvcxP9pn2wl875vhU+M/iGVD1lRQd+lfVKtYiC1fNSW7boMiJY
         dXd+RPJKNf68FJSwqOuccHz4ez5d5ekVhx/Jrub1l6VIjLXKKWzpNBIrAlBrThdZCW7M
         ErjX/oePOY2K7hARUXR/d1PiAadW9U02BFzy4l52SzWobKxHX9dC/AxfvIGeC8OXva2m
         zC4A==
X-Forwarded-Encrypted: i=1; AL+hErGC/xD78DmjaE+IOPbQTLoUONYphA+Dmj67rHQHkxSRWuiqyhz3cnvtmjQ2xON0XM0ohjJVeqdgmB1R@vger.kernel.org
X-Gm-Message-State: AB4q+uGS7ba3HN9EeTVvTdzR1Gn3XcnNe2jKgvel53xx5PDtyB4+hB2x
	Vdff18qk6Fpunhgg9rK2fIXUgGYn1gFNX/xm8JFtcmKuJHqPYH/OLDZqfSLbD4NvljjfEs7jTnO
	H2Dx0R+1X63lVkzn2op/yHEg1oR5o4NKPFlKiwtSf/rbDFw4UHyolV/CkYJMsTcN19QckGiuPGG
	vUxIU+XdK5uXiblPHHWeqp8z9lqhKYZfz6G6dCKQE=
X-Gm-Gg: AZFdTZecI28qtx2HGNCOVyfRPlOBuZjX2xnFq2wE8nkcklaiVrpmkeIF2S8f0G/ME2r
	XhAWr9r5VWZllRIx67XsyB0PKBXCZdeV43QeMo0cEE6fQt343cBFFjBNlbbbZHrdrE7ceLxNOSG
	MxFY0sExn3qPbAcd/UQGaoJ/InpgqwlfMwDkono5hV0rgXk/wl0vuryIEISOaVr+S+htsw
X-Received: by 2002:a05:690c:e295:20b0:8b3:2eb4:1429 with SMTP id 00721157ae682-8b7d8a419c8mr12944597b3.65.1797564293597;
        Thu, 17 Dec 2026 19:24:53 -0800 (PST)
X-Received: by 2002:a05:690c:e295:20b0:8b3:2eb4:1429 with SMTP id
 00721157ae682-8b7d8a419c8mr12944427b3.65.1797564292895; Thu, 17 Dec 2026
 19:24:52 -0800 (PST)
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
 <179751037721.2824968.14348740136148532525.robh@kernel.org>
In-Reply-To: <179751037721.2824968.14348740136148532525.robh@kernel.org>
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 11:24:40 +0800
X-Gm-Features: Aa3M54pSAEMWn94T0iQXfUNU3q9We_P5kXU-zPkhSQH9lTTgcfBUR8rmEumTXD8
Message-ID: <CAPTcHHTp1Ef+FeD5xQcAUpR3ua+vAjPN6os_Bg-90xZa_B6ysw@mail.gmail.com>
Subject: Re: [PATCH v8 1/3] dt-bindings: nvmem: layouts: add Qualcomm EUI-48
 address layout
To: "Rob Herring (Arm)" <robh@kernel.org>
Cc: Conor Dooley <conor+dt@kernel.org>,
        Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>,
        linux-kernel@vger.kernel.org,
        =?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>,
        Srinivas Kandagatla <srini@kernel.org>, devicetree@vger.kernel.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Authority-Analysis: v=2.4 cv=L/2I0OT8 c=1 sm=1 tr=0 ts=6b24a786 cx=c_pps
 a=g1v0Z557R90hA0UpD/5Yag==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=yOCtJkima9RkubShWh1s:22 a=gEfo2CItAAAA:8 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8
 a=WDKAYucIsvLUd7uitsUA:9 a=QEXdDO2ut3YA:10 a=MFSWADHSvvjO3QEy5MdX:22
 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-ORIG-GUID: DqMmysyrFjTVm-RaNZvNvEvMU2Yhzbdl
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAxMyBTYWx0ZWRfX6P9jOfnASMwK
 y6h+CO7/iyXQ2PdZoogXlz8sr44ufvbzeNqPRvfhxdZGgW5IQHFxlI4EPbLIMr28gsdUnsyVbsK
 8w8r2iao6SuI9FidoXs9k2obQmhK0dCawCiXaFnFYdJam94Tnew3BE2YQzpNsKaUCv+oq5e6qRO
 rIzzAKrEKSKr5+zzHAoWt7YRIQGN4CsJMu8u+Y5AFDe0SMwP0msacwXBvRChmzDlMi/C56TByv+
 f4yRDFHi1qcLMNifSYvZYT9g63+XoPTIbY6a7Up0rBPp5e/5t3ReSrw/UQIOT9IZskE68JVqh+8
 K/YoZmLOpyatOZOelHYj9huCs3jPYPFAdx9bSN6kPs9XrpWSE3ViiFj0JowceUnJcXeH+ePaDvA
 GubVB4IRqaeN/9seHc6x4V6GnmiTAH26nntvrHdtQjQBuj1fcdDfZucBVHyMeEzkZYod7dEOksT
 Y/tLrrntkd1HxOVba/w==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAxMyBTYWx0ZWRfX/PxYBV7wsSdu
 YjmvKWlcIVQiQrQaHOGz8nhu2TopwocklPrJyxAmeLzCI1Mt8TEhobXGp5Tp+GQWxGQnyHdr36r
 OtGY0xILq4oJ4KlEVBaItiNNJ5lQMw0=
X-Proofpoint-GUID: DqMmysyrFjTVm-RaNZvNvEvMU2Yhzbdl
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_07,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 suspectscore=0 malwarescore=0 lowpriorityscore=0 adultscore=0
 clxscore=1015 bulkscore=0 priorityscore=1501 spamscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180013

On Thu, Dec 17, 2026 at 8:29=E2=80=AFPM Rob Herring (Arm) <robh@kernel.org>=
 wrote:
>
>
> On Thu, 17 Dec 2026 16:27:20 +0800, Hongmei Xu wrote:
> > Add a device tree binding for the Qualcomm EUI-48 address NVMEM layout
> > driver. The layout handles cells whose physical bytes in QFPROM may not
> > be contiguous. Each cell node specifies the physical span via reg and
> > must carry qcom,byte-mask to select which bytes within that span
> > contribute to the 6-byte output address; selected bytes are compacted
> > in ascending bit-index order. The bits property is incompatible with
> > qcom,byte-mask and must not be set on layout cells.
> >
> > Plain fixed cells that do not require byte-selection should be placed
> > directly under the NVMEM device node alongside the nvmem-layout node;
> > the NVMEM core handles them independently.
> >
> > Also add qcom,nord-qfprom to the QFPROM compatible list; this SoC uses
> > the layout and its compatible is referenced in the binding example.
> >
> > Signed-off-by: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
> > ---
> >  .../bindings/nvmem/layouts/nvmem-layout.yaml       |   1 +
> >  .../bindings/nvmem/layouts/qcom,eui-48-addr.yaml   | 137 +++++++++++++=
++++++++
> >  .../devicetree/bindings/nvmem/qcom,qfprom.yaml     |   1 +
> >  3 files changed, 139 insertions(+)
> >
>
> My bot found errors running 'make dt_binding_check' on your patch:
>
> yamllint warnings/errors:
>
> dtschema/dtc warnings/errors:
> Documentation/devicetree/bindings/nvmem/layouts/qcom,eui-48-addr.example.=
dtb: efuse@784000 (qcom,qfprom): compatible: ["qcom,qfprom"] has less than =
2 items
>         from schema $id: http://devicetree.org/schemas/nvmem/qcom,qfprom.=
yaml
> Documentation/devicetree/bindings/nvmem/layouts/qcom,eui-48-addr.example.=
dtb: efuse@784000 (qcom,qfprom): compatible:0: "qcom,qfprom" is not one of =
"qcom,apq8064-qfprom", "qcom,apq8084-qfprom" or 47 other candidates
>         from schema $id: http://devicetree.org/schemas/nvmem/qcom,qfprom.=
yaml
>
> doc reference errors (make refcheckdocs):
>
> See https://patchwork.kernel.org/project/devicetree/patch/20261217-nvmem-=
byte-mask-for-split-macaddr-v8-1-fe594aaa9653@oss.qualcomm.com
>
> The base for the series is generally the latest rc1. A different dependen=
cy
> should be noted in *this* patch.
>
> If you already ran 'make dt_binding_check' and didn't see the above
> error(s), then make sure 'yamllint' is installed and dt-schema is up to
> date:
>
> pip3 install dtschema --upgrade
>
> Please check and re-submit after running the above command yourself. Note
> that DT_SCHEMA_FILES can be set to your schema file to speed up checking
> your schema. However, it must be unset to test all examples with your sch=
ema.
>

Unfortuanately my local dt_binding_check didin't find out this issue,
it passed cleanly:
make -C /local/mnt/workspace/hongmeix/nord-next/net-next
dt_binding_check
DT_SCHEMA_FILES=3DDocumentation/devicetree/bindings/nvmem/layouts/qcom,eui-=
48-addr.yaml
make: Entering directory '/local/mnt/workspace/hongmeix/nord-next/net-next'
  SCHEMA  Documentation/devicetree/bindings/processed-schema.json
  CHKDT   ./Documentation/devicetree/bindings
  LINT    ./Documentation/devicetree/bindings
  STYLE   ./Documentation/devicetree/bindings
  DTEX    Documentation/devicetree/bindings/nvmem/layouts/qcom,eui-48-addr.=
example.dts
  DTC [C] Documentation/devicetree/bindings/nvmem/layouts/qcom,eui-48-addr.=
example.dtb
make: Leaving directory '/local/mnt/workspace/hongmeix/nord-next/net-next'
hongmeix@alfred-sh01-lnx:/local/mnt/workspace/hongmeix/nord-next/net-next$

But I have noticed this already, will refine it and re-send.

Best Regards,
Hongmei Xu
