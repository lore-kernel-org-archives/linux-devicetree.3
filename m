Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798548231;
	b=2Vb1porRFN/rQJSRBbT95YVI9Ovnj6YvGDi7AyTfNxQodcSLehOC49wiNYtXjZUDfaPo
	 QCbEcYkmWWLFzL294MaKnk86E05f+EjzTmIzD0RLgiTgewAiEwdfYV6mNG+WXu2PkXJUr
	 U/Pqa2WKw/gKU9I63kdH8V5L1D6O0JzbN0bFn00A+WQK5a5aqeeAnFHGEE7mp9x69fd2A
	 EiIYgFSjrGd8VFBEt/w5yddKjSmnb6nchy2xyutqqzWCaOOFQe+ICmI9Hl73i/z5mEaFb
	 FwaT7wk4hBPgpZgw24Zy5z8kioNcTz5V9LbWhqVkV37fKU1ROhD3M/+IJ8oLw1GrA9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798548231;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=zRgW0XmB/dABf9Hc1EhC4NQc4d8lUYVRNE4Qynv5fvU=;
	b=qFBqaRLWSZtT/oSl7skd8gnLxDyZv1BzbQQQrk3Qv0ySb9jn11qbWAo2EOK46CoNe3DV
	 aDxZ9jxJJQ+xy+asHoqTYMy3CZ3iSSV56AywsZK/PAA0D7aqMK0wesXtqtH+oA57X4BST
	 JQaCQlSezmrmF1VXol3TPrykucE3S37gWfMNxlNGCvFXEI/WP1URj2GXppJ27HXr5TNmg
	 /kInFOuiGflj/ol7+XKOi1YFB7sxc5D7qvlILtDJvVsxlxYjYLvzjAozNmsVLvExq0VpN
	 jRyYpl4gNUpk3GKR2lrsOgDMuHkTNP6ElmKaw/Rgzi8ztvE7Ic7ZpGb/Ac4mmyBjlKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EAnKzVH+;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JTRN0vzo;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3241606A31F
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 12:43:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3241606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EAnKzVH+;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JTRN0vzo
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BTBkZSV2066364
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 12:43:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	zRgW0XmB/dABf9Hc1EhC4NQc4d8lUYVRNE4Qynv5fvU=; b=EAnKzVH+b7bGjyWk
	6ToXn33bwcq99AYFrGSRFbvQexe88lNoW9oiCpsZOQTmeNkrBAHp1BzNyELm+YJQ
	vxilny+34SMw9L6KwLllpW6B4FKEfCbRpX8xu+mPjqUpGi6dxl+oaObwT8tGC7sm
	O5YQs+d5cvRSbnirFGE8OLFpe7WY/JlI96qRP+znWe5bSasZW9jZMSY7Hb8MpdJX
	gdq9I4S/HtQF2eRFw03fIAI9U8B6Ldyf0+Ej8dJFEJJxCXlCoQUKO7/TSwXPGESJ
	iuWvtZXQ2yfo1LBWHls9Iob/eeTlea8jzAyITgLvrS3H4HV9c62C7OG49ZLf5MrU
	UF5GXA==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4juuyd2xe4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 12:43:50 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f59742e5d1so59665865ad.0
        for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 04:43:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798548229; x=1799153029; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=zRgW0XmB/dABf9Hc1EhC4NQc4d8lUYVRNE4Qynv5fvU=;
        b=JTRN0vzofxVHWwEY+UX6ZNOIMfJze6G7Z02KEV1x4NZnHeCfSQWf0NoJLBLqT6G5P7
         KUewnc5yKV+m8JkGs+F0gzBfYezxiBwj9q8kSdSr6d/GtmyivWMOB/iTS5mX9xmBFCQR
         4YciRLGQhitRwcUXiDSnEgL6WDM6+6c0eRiqVimbqVvT/KEBOGJbwcIhfiI8athxm4A6
         TDZ9fRg53hPv5DNtF6375dh42Ja1DR107GZXnPxIJ3a0vhBx8oaw0wxXzxJRSSkKQkWV
         kqwOJAV16/U92MZGXjfVxDyXfcGDrzm8IR5uK2BpUS2VRu0R5dgUKy7/sFDUULpgmTNL
         GgXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798548229; x=1799153029;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=zRgW0XmB/dABf9Hc1EhC4NQc4d8lUYVRNE4Qynv5fvU=;
        b=IMIEWxTpLP6JiDLcoQVbOnee4nZsH2G7QaD4sc2yjnUQoOB3gGKtC0YdbIoJMsq/wY
         3Oh68b+WcUr1hsD9FFi+W6gyEhtOWJbt1ZFAifMdGXQ9MAGzt57pX9JsH48QceuTfp5n
         /YUPzEurC2G1X9M9WnpP1pjL4h2HnJg4OCQtsLODZuHYnJ2KWLPrqO2H/exA2RNXkgME
         3FP+Gs7m6C7EhwCQkJmzb0+StVrHyp20shLPaNeLEO2HCBze4V4C7tVb3dR6sU4zvnBx
         b69FLzecvALh1A8bFMi5g5jAit1csGkb1zmOX6jRsO7yGHvx/CWfDDlVv2EBXeYeQhB/
         UTYQ==
X-Forwarded-Encrypted: i=1; AL+hErFXfmhdLLvwl507oW820i+fAA206wgKpgGluVlx54VAHWP0JjIqMf/3i4tjP5vSOJAy+InC2PSybThU@vger.kernel.org
X-Gm-Message-State: AB4q+uGvhVO6ZkNz8OXKNKjSERyW1FCAEIqdvhMhY6JsZ5osXtKl9mUs
	Q7ru6gKMwoIhXOTuneqOEB8+gcyMZIhUeE9bUN7dknPgVLzIl+7b+BIFLFiDH19jQVosEL2RiPT
	wAGu8V6IrOJCGadJfb8nHkhp/LyfarKqvKFYZumXbFBKOdN6yD4+RZSMC0Hz091sp
X-Gm-Gg: AZFdTZfnVu1KBI7NEDFNHxgWhlk67aqxJMupuAKQKObw+ULPSUPXip2SX9MaB9CiVym
	Z2KUu84ZArAEbxPejyDyUUlrZuBlcwILW8LDhfT1vsZ6o7HfxkltFZNGS1Gc/dk4z+38ZMdBNvy
	PETTM5i35y+oJBTGs5o5OaZDvE5BTTwQkc/H5XVL7qJfpWLKN0lU2vGFe6P52+hhmS2HkzA1eh4
	2Hqo3h55FFmc4O6lN5Ff0GdbjQaEGdl3BBzSfbG41bG0hP03DP6UkUavJuV0FyJ7AcXPpdDWbR4
	pjq71zM/Q2Fa2iXvacOsKAfc7gxMoe9JpPQa219hX7aHHxS0PyJn2lRIcod/1YJioFHv0wyDSnr
	3zzr/pAQS5/NKZHOoBdNM498AOfEL5Y0xxNtiOMZEAVhiYhr7VySkOCek2okOXYfx56OHG09hhd
	uuyI7W4ZdBRbHuEA==
X-Received: by 2002:a17:902:e80a:b0:2f7:55ba:f3a6 with SMTP id d9443c01a7336-2f771d47d60mr186340145ad.3.1798548229456;
        Tue, 29 Dec 2026 04:43:49 -0800 (PST)
X-Received: by 2002:a17:902:e80a:b0:2f7:55ba:f3a6 with SMTP id d9443c01a7336-2f771d47d60mr186339885ad.3.1798548228947;
        Tue, 29 Dec 2026 04:43:48 -0800 (PST)
Received: from hu-kamalw-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5a1a9c691sm196147625ad.28.2026.12.29.04.43.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 04:43:48 -0800 (PST)
Date: Tue, 29 Dec 2026 18:13:42 +0530
From: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>
To: =?utf-8?B?TG/Dr2M=?= Minier <loic.minier@oss.qualcomm.com>
Cc: Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Guru Das Srinagesh <linux@gurudas.dev>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        linux-arm-msm@vger.kernel.org, mfd@lists.linux.dev,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
Subject: Re: [PATCH v9 6/7] dt-bindings: mfd: pm8008: Make interrupts optional
Message-ID: <kzjnt3f2ucbflmjpszsuchb2tlh34ucwjheastxihrg3pdn7eg@rnbjo7o5bli3>
References: <20261218-pm8010_i2c_support-v9-0-d2559081e265@oss.qualcomm.com>
 <20261218-pm8010_i2c_support-v9-6-d2559081e265@oss.qualcomm.com>
 <azOQDCIs3PovUFo4@tern>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <azOQDCIs3PovUFo4@tern>
X-Proofpoint-ORIG-GUID: UBVY5XKUSqV_uIJoXgGEoPszq-gWp02B
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDA1MCBTYWx0ZWRfXx1oBArIpgFW+
 P5Z12jussjVov9x+HLDbAD6wzpBxMNiPK98OSxtkSPJVFPWZRvPZfeNROuQlFgTZGi3b4V59qKT
 cpIXUMUqyaAYOl4m0mJ3By96llmoVAM=
X-Proofpoint-GUID: UBVY5XKUSqV_uIJoXgGEoPszq-gWp02B
X-Authority-Analysis: v=2.4 cv=Ue7E26SN c=1 sm=1 tr=0 ts=6b33ab06 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=8nJEP1OIZ-IA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=byeC8nSCOf91uNi9PnQA:9 a=3ZKOabzyN94A:10 a=wPNLvfGTeEIA:10
 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDA1MCBTYWx0ZWRfX3FhRzMfjdEzP
 TuyS8iV17O9cHJe2RYy/T3O08Vv1X83GZoxH7CxhALVcU6sCFmRZRiGjDi5GN6rEkFUoYRNSOIn
 XoXATlCoxOFLENqV4s52OUREEtCjVDWpg3+VT/2si9uwrAfC/CiGO1YYrqjOzz40TrCjlTrsj7U
 EGTRu2M/hSsK+qnrpaJN9T6MknJ2D7kNx697trNu0/3c7Ujj3Jd17bbx8tMb6HvBgfjo4XWO4hq
 Brb64jHWlcvvpLSnaFbsi2cr0TYJemnwiaMr2R2pywdh3nn6LsgJ9/ItWfjtvEwUROL1UyZ441Z
 Cv8BectkUiOMHOHud3KbSvLSzqcjeDz8FgZRxIKtOnjFARVEwj2/6v0pA9lmXgA6RpYBX6xR4sJ
 AHsTm4nbl/wn2CuLiofEkQ0YM6ARDC7YXcRZVSEiIjAr7LXexKCX3XH095gfCIeob/OaDAZ8yIx
 vLqtmkp8N1GAR9ytYUA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 phishscore=0 impostorscore=0 spamscore=0
 lowpriorityscore=0 bulkscore=0 priorityscore=1501 malwarescore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612290050

On Tue, Dec 29, 2026 at 11:48:44AM +0100, Loïc Minier wrote:
> On Fri, Dec 18, 2026 at 05:14:05PM +0530, Kamal Wadhwa wrote:
> > @@ -113,7 +113,6 @@ properties:
> >  required:
> >    - compatible
> >    - reg
> > -  - interrupts
> >    - vdd-l1-l2-supply
> >    - vdd-l3-l4-supply
> >    - vdd-l5-supply
> 
> Along the same lines as the interrupt pin, could vdd-l1-l2-supply be
> made optional in v10 as well?
> 
> On the Glymur-based ASUS Zenbook A14 (UX3407NA) and A16 (UX3607OA),
> LDO1 and LDO2 of the PM8010 are unused and their shared input is tied
> to ground, so there is no supply to point vdd-l1-l2-supply at. I'd like
> to send patches to A14 DT for the PM8010 that would omit it, and
> dtbs_check flags it as a missing required property with the proposed
> bindings.
> 
> Something like:
> 
> --- a/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml
> +++ b/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml
> @@ -113,7 +113,6 @@ properties:
>  required:
>    - compatible
>    - reg
> -  - vdd-l1-l2-supply
>    - vdd-l3-l4-supply
>    - vdd-l5-supply
>    - vdd-l6-supply
> 
> The driver is unaffected: it registers all LDOs regardless, and the
> regulator core only resolves the input supply of an LDO when it gets
> used. On the A14, the PM8010 probes and registers all its LDOs without
> vdd-l1-l2-supply, and both cameras work.

ACK. Will add this change, and make the vdd-l1-l2-supply as optional - needed
only when ldo1 or/and ldo2 are defined.

> 
> Thanks,
> - Loïc
