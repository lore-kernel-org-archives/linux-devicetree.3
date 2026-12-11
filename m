Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797001716;
	b=jlpNl5U7YMDNZJSK3M4EM0i7PweVwpZlyrKEHyFZZhqkgx8Cx4jSLv7wEYFI/qRI3oqK
	 Phgrezr37hcwMADAssPeBj78jZjeYlfAB0s67KUopViCievh4e+TMffvASILBYRF7D/gA
	 Gt6cLdg8ekDIFjsf3ONZT3dR/YgIOY9eHQ9VNvut3NqFLRwi0LqP2XuuLHadSKLlUv+fh
	 0F1dn5qFoShcObOIBE4sclhKWp8GhI/eOBLCJ26Tz5FVlrAjR0v4XIcyjyNYEiA08DzxD
	 K3tmJ0sxQ8G5teQukmGpwWHRLlIqkFLm8k/ZtnSxD0a7S1d8LlgVJson234Jo6edjeA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797001716;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=R1gnkHB9z40I/mMLSv2APDo3a6OkYWMqu8HtBs7f0AE=;
	b=TF6+IiC41SBZwMMMnYdZgd75TCyFU2WbkqbReREhJGSR18HkaZOel8H2ErLvLcDksSH5
	 iNexc0ziKgxCgxMYG7qztEWn4VfL5BihbVr0jJ4trWk6ScJQwvRbTN2p3vj4kp2X4wepN
	 vi98KxJDsRXJIz3NNboo3l2LkQ7x6o/QGEhUSyLrrACvaBXn8MFph6he4OnA+ouVivh40
	 0qp3OcAmEFT5mxQsC1Hrl/iwV0Ar4dEUoWsFqLowkJMWc/NoU5+h+pAfdnhZ9O1atkwcD
	 2GQiQAOcar1lRfZfTJAOqhxlQpFQ92pQGPEDELoekJQqDOTUx726kXvi3zY5xqsnq3g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mZujek9o;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=E7xnnBby;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10EC9606A31D
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 15:08:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10EC9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mZujek9o;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=E7xnnBby
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBEvfgP2837528
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 15:08:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	R1gnkHB9z40I/mMLSv2APDo3a6OkYWMqu8HtBs7f0AE=; b=mZujek9o+s5dyZuP
	7VeOpbNod64W6TdqLLd9hOZbe2l9TQpVeJzJRQfReAQ3i3T7BBuK7hZsfZoc/f+r
	NsnkG4SiO33+cvgbnMpy3mapRIGVOXlfUGUZwJEW8GNleiVSQLb7ZMGLAm0bBFzZ
	dR7EMVjeMbuHOKRXdEbPjsJaLZo8zn3Btuv51cU2mWvm6kN2gdJyO5psUvmRf/eS
	cp+Z0XT82T6gV7ocjJ9jsa+gFFsHgGdlwGfgudmcJi+UBQJuVRho2PhOdMnqBxUa
	wGyMI8/kOKWE5SOUoB06Ke7QONURMzmDUxy2i1Jvup0f7cdlH2XyAizhAg1tB3EF
	d0lccA==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg2h1usxg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 15:08:35 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-93f3969a2a7so124146785a.2
        for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 07:08:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797001714; cv=none;
        d=google.com; s=arc-20260327;
        b=nCXfnwxBLbUncIBzTEV6gDrmBvi+Qn0J8V6cBJ5K4kjRj7ij6MLFgJ26H7BdgPTf9R
         qOu8lOsF1selVkG3iyvJtAjSNiT4tUJFdjmzj+ol737NEdE8x6XKRe4nfIPmO9MFhPT4
         pFV3W0/bAydgQreDH20/tru4LqFXHd0+KqZTXpxT7DBfncqzIELVZXrdWrNNfxZ9+YY6
         Gj0gkuvvS9oqvVJ/GcHIhPpxMQAuxG0niaT01Mwc1FnpOgsTCapYl5jWRWDlG8//PS66
         ykGG7f+JjcRRu5b8nFmfRqkdorITIlHiVrLxt0jG9sR7zTYGs6svXSdlm3cVOGwlbKhC
         W84Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=R1gnkHB9z40I/mMLSv2APDo3a6OkYWMqu8HtBs7f0AE=;
        fh=p78If7aY/9l1xgniyeUcXKF55D1xLNAqRBaHiYze+5c=;
        b=f3XTdXcgmcKCi/zcIK0+WUoFerIgLlEEW4I0ghmdP6g8qcW7adImj8O9ijE3nO2i8X
         X2Nas6Ro4u5yk1g2RHC30kivO2CBhBYSFwwVK7SBpClMoJUB9631OWLNVyXYa6zYXWmU
         WeK8lW+C9fM/Dwpq09LrCYYHWv+AsIGrY2zVWJBrN1m2gFpxVk4aiyX154gOmvxAccja
         y2dhf0iLy6A9nt6BFb/pQOKmIt5ux3H4ENnrgJOcjGfyMKXf4bi3ufppDdLZdsSptyIs
         87M1VAofOkcWrqzgdQ3CyC6m/d2htEdiQnOI7qnsYYaaKMR0YFYoC+6CnyavoGkILbp/
         M2HA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797001714; x=1797606514; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=R1gnkHB9z40I/mMLSv2APDo3a6OkYWMqu8HtBs7f0AE=;
        b=E7xnnBbyKC4UXBLUFH0kLkmIsGBnHVEFuQjAWHMtLlpV6YYbiScxebz9K1LM40+Wiz
         dEXMHDDzhTMOyQ4DYunIsCxW78XvFzC0eE/ccDplAOFhvhgM/x1jJ2Zh+7PfQLr9s4c+
         l5+Hpv8u2Hfzaytq2kVu96n5wsotBxjsPC6HZsfp2ZlG6/ZISyqq0RJX74wGEo4LRGOa
         i0Wub2CGcdUbSxdn3byjxBhxZLH16uRNwAqjmIfkkf408bzwfIM5lOt83u1Jsra/PxZu
         v4X8ZA0/1fGSzPhedwkkX3DFDwgGIgKcrHxMmb7EXHa2lxwaFaYI1QqXNTpE3HIWEQmO
         wD0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797001714; x=1797606514;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=R1gnkHB9z40I/mMLSv2APDo3a6OkYWMqu8HtBs7f0AE=;
        b=0HS5zj7qzvVnu3kmb2U93b+kn8BfQABLIZ81TxE6wYsb06+4K7Uer6YqNJb76lTwA3
         IbuACpH6ZE8NDacs/uSr2EVnv5MMQtNYpCOwdmfn3cxVgVxM/h5LqXlyxcIT58BbXXhX
         ZK7icOqXreJNArKeI7wwm3GcRIf58RuVEutZZ11x1CdiCOFDgiv6W5egFXi4/5qVvBvq
         lyC/7DJkZ9Cif5OjQucjl2ABFuUtFDFeHAQ/LG1aDre90jaLNvf2ewtvxlV5yNauJhAl
         0HzkUd+EoSZ51+hCD7B6MmHEo6RpaMspjxy8hrDBNVCulFR6rf+uCYONP2UNyZRlb0eb
         6c8A==
X-Forwarded-Encrypted: i=1; AL+hErFwMETAmpHm++UO5uu5W7lMFPZSH8mBx+0Ynu0VpnuQZFyK2F39OITOnbkyY//tUxnjTB9Mizd8DeZ6@vger.kernel.org
X-Gm-Message-State: APuU4Z83nbwo35nCJ4AZbVGIeO7Km40MfkhRvxEAxl2qydIHX5HU+Uxj
	rBlsNudeWeLPvitO6VeLTo3ltKNHPV53XNK8AvZqJtZBILwdmJgTO2YXgSkkF6GTEElIdpJrDbp
	y49oEu0gDzQUieLwENyUi2+yEX8jL0FkG+oTrRo8L51Vo62+/ZMPFEwdut6od/hPu8dDrnb5C2/
	pHasKOq1dqgT5jxH3ogVkr13p4gYZCeLrRUjhxfLE=
X-Gm-Gg: AZFdTZc9s/t8UZhU7asZy043tvlevEK0u3Z+5fAmR3bvC9AgMWgJTywGLQifbGp3mFL
	2HK9v2ghkS4zlDYdcs7ct1fygMx06etRkLkp+h1M51szxvWcnbyZFb2F42gMyvSDOketYvmCYcm
	FkMC25ZM7gCFgknKP0d14OIB7T7JVO4Hgbz5wMfnH+GYjk5ByNHtq4WI+R+sN26W6yZ4BN1z8Mj
	hN0mGBKfcCLo4JrOCa9uzMtMruHdENnCyFyfP3SehCPnXZpsIOjCYFLtXgT3XIOkAJzSGjUJkTv
	/Si5UDgEUg==
X-Received: by 2002:a05:620a:410b:b0:93f:2e72:8389 with SMTP id af79cd13be357-94ae6db2673mr385945885a.54.1797001714073;
        Fri, 11 Dec 2026 07:08:34 -0800 (PST)
X-Received: by 2002:a05:620a:410b:b0:93f:2e72:8389 with SMTP id
 af79cd13be357-94ae6db2673mr385939385a.54.1797001713617; Fri, 11 Dec 2026
 07:08:33 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261105-ccu-v1-0-3accc4b901de@oss.qualcomm.com>
 <20261105-ccu-v1-2-3accc4b901de@oss.qualcomm.com> <ca83b1d4-1f2f-41eb-bbd1-32bff95e002a@oss.qualcomm.com>
In-Reply-To: <ca83b1d4-1f2f-41eb-bbd1-32bff95e002a@oss.qualcomm.com>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 16:08:22 +0100
X-Gm-Features: Aa3M54pWGmVnqPG-2RwRo57zvGF2S2bzesy6olmHYkfJSfwSqJ70a5t7K7K0OuQ
Message-ID: <CAFEp6-0V2iickyOVUXeD0N49mP5dvaF2EmqdBVbZD8JBKB=D2A@mail.gmail.com>
Subject: Re: [PATCH RFC 2/3] dt-bindings: i2c: qcom-cci: Document Nord compatible
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>, Lee Jones <lee@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Robert Foss <rfoss@kernel.org>,
        Andi Shyti <andi.shyti@kernel.org>, mfd@lists.linux.dev,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-i2c@vger.kernel.org,
        vikram.sharma@oss.qualcomm.com, nihal.gupta@oss.qualcomm.com,
        vtumati@quicinc.com, bryan.odonoghue@linaro.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA2MCBTYWx0ZWRfX1M0TrOYkIyv5
 ueWNyQE7KTkO0zLuJ8nrNtvKCLjehOOcAD0scdYZ4JgmpOpTx83NKEiiAmuvCFSTqu3qxCtjXIO
 6/XwXQRbMa4u8GTt4gvV5pnc6rJXNtRZP1pKPQgaVPdd3Ot28h7u9Anu02i0o/kk62PU4M6I9vV
 sPUrKlFN8IwaK4D8hxtjAa3JKFnQHc9XJ3zeI6bVUyh/zY1jW1NYctx4jfF9SQsA9QujJ9TzOCB
 20XOEtUyYY8g4cRAyusnOwa7c4WXnDaM+yc4pdFzgetWpZG+fUPpRqW2fwISNs5cPcY3p2/X0Bj
 9Ydmwqhtf/aciKHfP/LH2JfxtMI+kmBs/BTUZV9PXLNck3CkIsJwsNH58+gPOQrb9GyuiefZ5YG
 dXXkPhpd1um2iLMxyE2IPcI0JrXRhoazApfStZy2zVprt0+lkLzzKALc8be9oKgs1GmLmofF/tb
 +zRuRn84VkAqggCgx0Q==
X-Proofpoint-GUID: txtIaqWWZwnwYtDIVy3rJQ6zyj1WoQEC
X-Proofpoint-ORIG-GUID: txtIaqWWZwnwYtDIVy3rJQ6zyj1WoQEC
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA2MCBTYWx0ZWRfXz9VzmC0raDUe
 /QV9eQIWl4D4CJQ4viqoCj6MQAiyZX6RVKCAOl89GDSnycDme2TqdQnPff2cwBrK082jIDB4NtO
 jVI0sa/1F3G1CxuMcxplVPR9YVyCJB8=
X-Authority-Analysis: v=2.4 cv=MoLHeGae c=1 sm=1 tr=0 ts=6b1c11f3 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8 a=OMsEkRIW3ffy7jh4DesA:9
 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1015 priorityscore=1501 impostorscore=0 bulkscore=0
 lowpriorityscore=0 malwarescore=0 suspectscore=0 spamscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110060

On Fri, Dec 11, 2026 at 3:34=E2=80=AFPM Konrad Dybcio
<konrad.dybcio@oss.qualcomm.com> wrote:
>
> On 11/5/26 12:11 PM, Wenmeng Liu wrote:
> > Add the Nord CCI compatible. The CCI is based on the CCI v2 core, but
> > is wrapped by a CCU. After reset, the I2C ports are routed to the CCU
> > and the CCU output mux must select the CCI before any transfer can
> > take place.
>
> [...]
>
> > +  - if:
> > +      properties:
> > +        compatible:
> > +          contains:
> > +            const: qcom,nord-cci
> > +    then:
> > +      properties:
> > +        clocks:
> > +          items:
> > +            - description: Camera subsystem top AHB clock, needed by t=
he CCI
> > +                register interface and to access the CCU output mux
> > +            - description: CCI core clock
> > +            - description: AHB clock of the CCU wrapper the CCI sits i=
n
>
> It's sort of my fault for not paying more attention to this discussion
> earlier, but I wasn't aware that skipping CCU impacts bindings.
>
> I see there's 5 CCI hosts and a CCU next to it, all wrapped into
> the "CCU wrapper".
>
> Unfortunately, the CCU wrapper's SWI seems to be CCU_TOP, which starts
> AFTER all the CCIs' address ranges..
>
> Then, CCU and CCI are mutually exclusive, but in my reading of the
> doc there is a usecase (gpio control) that the legacy CCI is still
> useful for.. do we know if that is consumed anywhere in the real
> world?

As far as I understand, CCU is a QUP-like controller with additional
features for specific automotive use cases. It's not intended to be a
successor of CCI, but rather as a temporary solution until those
hardware features eventually make their way into CCI hw/design. There
is no plan for an upstream CCU driver, so CCI is what should be used
in mainline, it's a bit unfortunate though that this is not the
default config/routing.

Regards,
Loic
