Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796626509;
	b=yRub1ZKG5Rd+MRx6fcmFeBUcVy1t/mw63CV3mdnvKtw0nKQ20RulT1CH/aGD2qM+/Yti
	 2BpqzK+oMRPe4QQ7xOkFkYx0X2SQTqE3ebLQKYW5miA4HKWibOJHGRz9Qqzrx2PTOP3BV
	 jWw9SCYBbdPHw0IVcuTrZ4iNzH7/seKZ3Ra4G93zJ6rkfwr+aT6dVQLov/RlFUCvlpElm
	 5zk7QzohhSw03sq6M1zeFAnLIurS/GJsl0/DJalirIuFLMIxbommu2PbVBintF8cGUUao
	 0LIxGpp6Ie9gp4H0VLZ1io9o+AAjEHPLPGUzJQi+lDUxfWyJ/MpmFdpMiE12DBhTaJQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796626509;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=AjdJS3XHb5tatFyuXKSBls4B2iTP31LjxXzqEx4KYWE=;
	b=A8gSIG8A/bQcSFb/YVYxIE9HnaidRyA1qHhd1U6/uH+JNyqTCddVsV4zGMEvrwKgetSc
	 Ln/RV/B+dl9+NiuaVz2aZzr8LF/2BE9RDwP5FWurW7jUjUKU9wg1nMaE4swDow7ESz7pi
	 4+i5jhX7dGRB72bEamqdUDoi6YExGU3M4zY0rNHJIGpYn0g78uYv/uBtKaZ2YG9UCzGI4
	 e3fWY0/jEyIqJyZoi8Fz9zlxTug/mNQ8iUz02nZ/yd6KzHumfKq9K2NgRSzJhVch510QV
	 Aw57lXFLKNiKCY/d4D6krApP8GJd9NQP/vRXyTD2GtmqTTIVJJxJWF5WiN8A8La/Epw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hnMCihrE;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iqvcXPhU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B136606A31F
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 06:55:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B136606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hnMCihrE;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iqvcXPhU
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B76jvT41900745
	for <devicetree@vger.kernel.org>; Mon, 7 Dec 2026 06:55:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	AjdJS3XHb5tatFyuXKSBls4B2iTP31LjxXzqEx4KYWE=; b=hnMCihrEH1aMMifi
	N02RuoV8UAnE1ukljywfikgq9V1xk8Bxz4BSNfl6/2HoBd2yg2M8kMAe+LY+4Ppy
	rfFcOJPLx5Df2qFZbWpU3A9MnR4MDMx7d517HZZGcj7vyrb5tp1X+EjGjqX1EAjj
	3Tv5xkmYsWs9mQHbFUyI4umaLwzALQae+HqvBSPWu55CrDdswtjJi0J7MLrGx8Bn
	pTDi4p7tHrG2SsuPFzCmps7qjD/qOn48FiX3azNT/h2bWT0j3m71nTry9ZvAu5YI
	ws+bhWpiIxHX/+O0FYmm4elERpjANOS+Ilh7l1dxkWUtVdWtzbP1sg9DDCNONMEv
	exaucw==
Received: from mail-yx1-f71.google.com (mail-yx1-f71.google.com [74.125.224.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdpk0re7c-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 06:55:08 +0000 (GMT)
Received: by mail-yx1-f71.google.com with SMTP id 956f58d0204a3-67be4f2f42eso4792074d50.0
        for <devicetree@vger.kernel.org>; Sun, 06 Dec 2026 22:55:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796626507; cv=none;
        d=google.com; s=arc-20260327;
        b=Mce6KnsQO3Q/Ke7fMW3Jkd657H8gf+5vxhSVMVdYgRCu8MtskWySOZlOvPtQhFeJcL
         16Ozzp6uU9x8npGAAzSazwACxsWAqaku3S1MAjMnMy5PqR8ncMGOzcmwIO0w/2c81Vsa
         BSQ4Hm+h2+ktmQ2gXySTmNk2uw7yYSBBb2oNKW9VIgyA8aRpwUA2eREFE4M3XXuNJ5x9
         6ksgBeJeKfpd291KAZdEBxSLPpMBBHSrvAw82lx4nBgWCejeleZYQWyByq5pBTXGlGjx
         1NFPkqzSdhBRI6dE+KugLejicwOlYvLeEDSRcD8GdUK5j+XVo9j50rbHS6LCeMRJgLi7
         P+QA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=AjdJS3XHb5tatFyuXKSBls4B2iTP31LjxXzqEx4KYWE=;
        fh=zhfYi3/3g4/iyYzdUjCrgB1XYhr3nYZBOUwRRcDbtu8=;
        b=eoPPUNP2A+dxT6dVxCLOhlQIeydl561XgieeWY8DFIrZ8pdlfWBK4ALsp+CycJZi7P
         fVkr27o7IFOqgcXxUORQTBew7TtAqfxUiwfQ1WC3K0xaIHov43jEgqtZnCIVff370azx
         4Hwi/YXcN8z0TRIgNGTBleA/x/rLwuWTA2oU+zs6znDAn+Ifc5bPWwWOLACaKZ8OkKax
         kHt07Cgwpe7wvKl+117kpBI/gJVwscVexqYd+6xaACZ76pMObWtOowrADlQAKCsuyVut
         zM/L0tNZ0imnFarbAL0n+tVyqgwqJpal3G+b781aE5MlG44LLmgvj/m3EVemgBv3S34O
         Iy1w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796626507; x=1797231307; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=AjdJS3XHb5tatFyuXKSBls4B2iTP31LjxXzqEx4KYWE=;
        b=iqvcXPhUQ4879izDICHuUwjyhWNpvyNC9ANHhfBAzbkOPoa3d5+RTC7Lltrje19cqI
         NELOpHD8/I5+3+ygNKejEagkHehRAWDo4DCE/X/lWi4ybT2Z1GZ91QK/qa68Jv/1sCwR
         h1kV//mgWl9uAGkB+w5MEycOddwO3A1tD/EZ+3JKpAYRMgVc474nkAfN8sRhs/JiNM8v
         5KlwKO4VPSXvTdI1hX+9Z3rH6EewrCB0f9vbcikazhCxhBaEtPInMRBGhXqQqEJ57rTY
         UhLQSOTS2iJt7CoyTvz9bS8goDCSQGFq0Q77QGAw+sf5sAh/3UqFd6B+bQADIf/stpgO
         eEvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796626507; x=1797231307;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AjdJS3XHb5tatFyuXKSBls4B2iTP31LjxXzqEx4KYWE=;
        b=lDaumEFVE4tjVMOKFh8M+dizmY/7WPZx8uxH2K61XKViC9m80OuXGwfdq83Je/hW5v
         yeR5wAlrCeg10yPKoZ32g2DwfUOih8Hucic+CqkXLj9zkE3O16zQBwVrIqN8vSZJGtgM
         wg7oqF2wgmkEaooqYTj+UYMYMcgMUNjuZOMp1ZY0sy+TFu4HhSJUHg31IJGwp9vL6V07
         cbU6VoEmiIqc3bojYJriPzzJQ26Ins0udOPlP5Cr7FD6vF24Rba2IjF/r1O+e0g0nG3T
         XQzsYUAuPoi9C0LEF0n3yLeqsUY1O2GHT+v4oaDylqecBgpdc8MulhGSK2y6KCkzcmYC
         QR4A==
X-Forwarded-Encrypted: i=1; AL+hErF+OTNP3ufGe1LdOq2lgxfcN3mahAZEKg43WK2vlRtXUM6mElWVtI9F7hqij52Aux3qS2WiyjxI3mEd@vger.kernel.org
X-Gm-Message-State: AB4q+uFdY4epwRXcmUgMtQwyrQ2JVCU91yZEq5xzioAlofAB+nW5oQ2s
	XxM171Sr2CHA+Eu6AFnKOD3nXGfWTAMSxQvheWEODAQhtcQjpoucUquJ12zb9zsKYcqb4SSSzvh
	qOz6bVfs7vkJBfaSblFDCGfhZkPbdW3PpPAyenZ2fGqysZhaEE3J1OWuI+CR4kLGzS23SHtB7jR
	hpvJ34uwk6IZXn4x4NoUwic9CtP6VUdxZXkEhpzto=
X-Gm-Gg: AZFdTZcJB3sKebheKLVdtl3Ay5U4uHyNdgG6VhEiwpeTonHh85Y2cv8Vo8Wfo4OTjk4
	JsiD5LNkEjxrzDYqY2cK6ibbApymca5ImEoJiuu/M06Hcq3IyItmRk5jpq9MnU8McNGgMaaNSIC
	lqke08teEPXjfUfwyVQ54FQGUmrGnUtB8BBxV1cLSs9mjT6YG3LxgfsUM4gg==
X-Received: by 2002:a05:690e:1408:b0:67c:2674:6992 with SMTP id 956f58d0204a3-67f6a409f7emr3784774d50.2.1796626507130;
        Sun, 06 Dec 2026 22:55:07 -0800 (PST)
X-Received: by 2002:a05:690e:1408:b0:67c:2674:6992 with SMTP id
 956f58d0204a3-67f6a409f7emr3784768d50.2.1796626506699; Sun, 06 Dec 2026
 22:55:06 -0800 (PST)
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
 <179638952505.2348566.14750622000881517504.robh@kernel.org>
In-Reply-To: <179638952505.2348566.14750622000881517504.robh@kernel.org>
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 14:54:55 +0800
X-Gm-Features: Aa3M54pGwN6kU77ipbFy7Zuj0Cwp1GlJmrjaN78L138sfGPciNpQrsHf5gvhr0Y
Message-ID: <CAPTcHHSx=E0NWnmcxDvG0uK-BfO0j+WnaYj6AMKBKLbXZ5-wuw@mail.gmail.com>
Subject: Re: [PATCH v5 1/5] dt-bindings: nvmem: layouts: add Qualcomm eFuse
 Ethernet MAC layout
To: "Rob Herring (Arm)" <robh@kernel.org>
Cc: =?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>,
        Srinivas Kandagatla <srini@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, Conor Dooley <conor+dt@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAxNyBTYWx0ZWRfX1XTpbAnkRQE8
 lwEjyd7QEwkFsex/g6+e9djqUtIoO0f6sHwcw+a65ExtCc4rQsgnrzeS3lQGp2swv8yFZ9erg6+
 2+OETzw0cxsUb+gHsrrVtseHy/atM5II2lW8ic7bqQPTXfKUQZDENddnGeafzQuolcsZnhjXcaK
 oggPKQQ13M8oakSAtMxczmGv7Y5H0NWgEayFacyyxchA3e8MWvwmB1LgI/faMu/cqoJrv7qDE03
 R8yS0qIdd9zYZ9YVbYOKJQpkXZ46z7NaslAvShnR+WdcfiD1wJT1h7MfTjxOna/ay4XtLnlWGzU
 nT2Qo+Qf+q5Dd9A6mrkKcclOqufJEncddhdFNk4E7XdiU8kC7WozyhuVuxWNha8ZOIWMB0m7BfX
 +Z3Y97ckWdU5tMSsQmSyskBeZ6/EBzQ1GpE3COKUessECXoisWGNsIHfI0GqAfFd8OzRwb3Aibe
 sKVsohcMPdTdeJ9l42w==
X-Proofpoint-ORIG-GUID: 2RPClodx6WggLX8vdTr-2Ov6WRvC4bOI
X-Proofpoint-GUID: 2RPClodx6WggLX8vdTr-2Ov6WRvC4bOI
X-Authority-Analysis: v=2.4 cv=SvIFe/O0 c=1 sm=1 tr=0 ts=6b16584c cx=c_pps
 a=ngMg22mHWrP7m7pwYf9JkA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=YMgV9FUhrdKAYTUUvYB2:22 a=gEfo2CItAAAA:8 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8
 a=WDKAYucIsvLUd7uitsUA:9 a=QEXdDO2ut3YA:10 a=yHXA93iunegOHmWoMUFd:22
 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAxNyBTYWx0ZWRfX6crxo+MXatih
 XlfxjU23FJRBU2UrBNDCzknp50MbUD1x/7LCFch8Bc33TdaDC2XuEfVI6bFTzUCjpZpBVYS81Ub
 lTwl/ybkYmAL5CJ3MJWJ4shKyjsNzbI=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 priorityscore=1501 adultscore=0
 malwarescore=0 spamscore=0 impostorscore=0 suspectscore=0 clxscore=1015
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070017

On Fri, Dec 4, 2026 at 9:07=E2=80=AFPM Rob Herring (Arm) <robh@kernel.org> =
wrote:
>
>
> On Fri, 04 Dec 2026 14:22:25 +0800, Hongmei Xu wrote:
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
>
> My bot found errors running 'make dt_binding_check' on your patch:
>
> yamllint warnings/errors:
>
> dtschema/dtc warnings/errors:
> Documentation/devicetree/bindings/nvmem/layouts/qcom,efuse-eth-mac.exampl=
e.dts:27.38-29.19: Warning (unique_unit_address_if_enabled): /example-0/efu=
se@360d4320/nvmem-layout/eth0-mac@0: duplicate unit-address (also used in n=
ode /example-0/efuse@360d4320/nvmem-layout/eth1-mac@0)
> Documentation/devicetree/bindings/nvmem/layouts/qcom,efuse-eth-mac.exampl=
e.dtb: efuse@360d4320 (qcom,nord-qfprom): reg: [[0,906838816],[0,8]] is not=
 valid under any of the schemas listed in the 'oneOf' keyword
>         from schema $id: http://devicetree.org/schemas/nvmem/qcom,qfprom.=
yaml
> Documentation/devicetree/bindings/nvmem/layouts/qcom,efuse-eth-mac.exampl=
e.dtb: efuse@360d4320 (qcom,nord-qfprom): nvmem-layout: {"#address-cells":1=
,"#size-cells":1,"compatible":["qcom,efuse-eth-mac"],"eth0-mac@0":{"reg":[[=
0,6]]},"eth1-mac@0":{"byte-mask":95,"reg":[[0,7]]}} is not valid under any =
of the schemas listed in the 'oneOf' keyword
>         from schema $id: http://devicetree.org/schemas/nvmem/qcom,qfprom.=
yaml
> Documentation/devicetree/bindings/nvmem/layouts/qcom,efuse-eth-mac.exampl=
e.dtb: efuse@360d4320 (qcom,nord-qfprom): nvmem-layout: Unevaluated propert=
ies are not allowed ('#address-cells', '#size-cells', 'eth0-mac@0', 'eth1-m=
ac@0' were unexpected)
>         from schema $id: http://devicetree.org/schemas/nvmem/qcom,qfprom.=
yaml
> Documentation/devicetree/bindings/nvmem/layouts/qcom,efuse-eth-mac.exampl=
e.dtb: efuse@360d4320 (qcom,nord-qfprom): Unevaluated properties are not al=
lowed ('nvmem-layout' was unexpected)
>         from schema $id: http://devicetree.org/schemas/nvmem/qcom,qfprom.=
yaml
>
> doc reference errors (make refcheckdocs):
>
> See https://patchwork.kernel.org/project/devicetree/patch/20261204-nvmem-=
byte-mask-for-split-macaddr-v5-1-13c12a99383f@oss.qualcomm.com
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
Sure, will fix those issues and resubmit.

Best Regards,
Hongmei Xu
