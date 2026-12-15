Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797347638;
	b=myNb/bVvTYHNXSSabbXztno5t8tsAxK7XMOQW80AwUFDnJmwXQq+FZBIqHxkuWV91+TJ
	 rLZLfwSzon2Mf8cjfGe5SbcD00TItXWNTpt4o3CmcdVBCeBBYdGnHYZ+cSO2WuRXSjW+Q
	 UVY7P+xN8x9HxaVz9e5pW5wsemuZqgXxEfgQ37NL/BYYBZFk8Nv7p+478mx4dEW6d7ZQ7
	 W9YagZoaleGhnB+BThnV1r6uwPbak+C0yqXEEAyd0yhKmHXGMG+1i5gVrF2r9rlUa/Gj8
	 +20rtmFEdK4F05rzbZwFWYJ/+lCAt4CEwS22VXI9707u9F0V+2VVzThSV3DskmX4Y4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797347638;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=vNaRCxcOu+KxVjM+/kkIXHhAny296aNkmznG/yB0bME=;
	b=TyYvvQi/ks5eGMAQbsGjHmAArns971D8FV5R8cS2LFYLYtdb5xJE+lx0bmGK2s1Dnjvw
	 ClmbhoqP+IFWl18/dtWyVfrMxVPqkWXPlK9iYBukvFjvY7ISpt7eoDtKoC9eHscUXdDf+
	 JCQo0m4fd4Neae3uDBqUqJ0T+yRenV406y1kIVyYPKNQEQtcnFZ6GUgEqNRvVH5B9sf+U
	 o7arihu/WTUqN7CAGmWRQAyyw8lB1ED0Cnkgca0Ef9FQqrZYHKJoNxerCyiH1IUmmWeXw
	 CQQ6mwuG+aQhWzzjsU/PE/D780Mre028LJ3t5DuzopBHNN2Cob3UEzlSuwQiKVJaEtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KuKEFYzs;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WGj2OqU6;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A271606A321
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 15:13:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A271606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KuKEFYzs;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WGj2OqU6
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1fxP867153
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 15:13:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=vNaRCxcOu+KxVjM+/kkIXHhA
	ny296aNkmznG/yB0bME=; b=KuKEFYzs6wxo8OsPG3OjkinTdVdzoR5KfiqlnAUd
	cswUYxlMrm6G9dh1H7hySonAO9jQ2ItcjZNB25LjuNT0ZD2AMCb01MzZsQs1uztU
	NqUkXZiNZFjUMqniP9xzm3xzOl0GYm1D83dIrIBbrZRuakCK7FPdLytQH/dM9PfV
	nrYZQGlHhlxObBjBT9NKoEesdJi3wQZlTqmQf9tYy4cj9YG1J31aSmvB9vyUz+a3
	H6pufGsFkQCdRLOwuiNgNoOKPW76zXfRVM+Y4SRg23h4r81FcXdYNvGkXxwzuFO0
	hIyhDbT8O5cuk/3RwsR2GkEKj+OnMMTXJdXNKi+EMAsWaA==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjyh0agrj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 15:13:56 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b41333cb47so881390a91.0
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 07:13:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797347636; x=1797952436; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vNaRCxcOu+KxVjM+/kkIXHhAny296aNkmznG/yB0bME=;
        b=WGj2OqU6yG94ohBHO6KDfIHUiPKcGNDVV4oZSB0MsxU+C0gIYYB1bYgBkfdf5S+Onc
         xtfnXL8zY4q/OP1aGYMKRogtoNmzunBF9ecbzfVyale+gU2CjwlkI+D++v2OZxakTr2B
         iMUjZCg3E+svCoib1e/qDdLXguUdIskPcIPoXu+svMNA6MDYhHMEvs4gfeg3d2j4XrVs
         k46azjc09GZrNKk829QPWNGwv0u8mAARrNAdCQ+qdtoQuAs6/EHUMyEHQiQgWbPwRKCP
         jSA4rMlD21llLj7K7MOJktdbVFlfR6vfJBlvyYlo9CCiG9VP1Arx9Bmsr1TuzdP8t0R9
         Z19w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797347636; x=1797952436;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vNaRCxcOu+KxVjM+/kkIXHhAny296aNkmznG/yB0bME=;
        b=c2TKZskqed+h1iGM+EWUNK050d/s85Ggh13fFg/9RA9GAZsldGl8Y2WNc+j16Jr7V9
         0Dd4qgok06QEOgbGEVXVWM65bDJYPuS3ikFL1M3ywI2uG+6/6BpFMWuVxuGop/zts8o0
         dkfWwNy8ZZcEQ/AgvdCstMQFFgUbLAgRJxRf3PQhye5/nb3goOet8gaBtwU4HWO+E81j
         fyBUeAu7sQGg7UUDGVeopAbz7IujxrR49nbsveKMVqnDaWJGJcwHX2TVwWTCsjqbGH6x
         VZgGslDjr817kI71BuEfpu9B1BgpG9C4i3Flq82Nf89+y+79f53ZGCoqvfgLgxYtfqQi
         QZKQ==
X-Forwarded-Encrypted: i=1; AL+hErGD0ADV8c9xmZkYBcEtQFjEgtIUpdtPsceXTw3eMZ+PszAm9QFzduGaOJkajND4xQdf02uJAFFj6QkF@vger.kernel.org
X-Gm-Message-State: AB4q+uHo+YhhSWNMeCWSIEDd4zvxPnPMQQUYEY1++jEM25QviBowC3dq
	jMXYpiNITgwdOQ5itkyHsUwdyqXONM7r0jhkVxVLgQ8C8yP4TJcYPp/1B7EKJXhsk+R8yy4dgvl
	u3O9XoOQIXZTxAND39femTxRrNVuPizHoBxuuRwMatuexYnCbWwzJUDOftdBtqta+
X-Gm-Gg: AZFdTZezevYUGxuhP1Xd+RrbyfF8nHCmrNSdXCxzyNgfspq9/zVyEieGHir8H+WSa6l
	/Jnrj/WDYbyoqkHNQOhkuWR1/IfYPkY5ybPgVDRD2PYzEqjKwyvJByGnoXjx4fTEtp295owld5h
	i1h7dSate3h8dmzFoW2OLAXTiEbku0tNjUZqDF7s4Fnnr80KRQVF0rMeZu8gQrV5DVOcMZcP9Qt
	q/7vK/sZAQCIHv13lZgtoPR9Cl/vNEy1P57zwTJn+CLaPw3uxbw3TiYJZcOHtOK6FaSyoKfYubn
	WHfi4Gij4smmFgXzRjd6omWonuxvOlTB/IzgQrukZbAHV4t5xLc34msoUqHs3Z46ndYPCriqcfk
	yzUgrooC+HD9N7s/Y8S/m8GrcZS6vyMxL6g1/3qfiBuqYccU0BWV84R7Zx71UBEt9UlDVSnlgum
	ukuld8RFZjyfbQ
X-Received: by 2002:a17:90b:390b:b0:3b0:9941:8d42 with SMTP id 98e67ed59e1d1-3b8ea024c93mr7720182a91.33.1797347635988;
        Tue, 15 Dec 2026 07:13:55 -0800 (PST)
X-Received: by 2002:a17:90b:390b:b0:3b0:9941:8d42 with SMTP id 98e67ed59e1d1-3b8ea024c93mr7720144a91.33.1797347635460;
        Tue, 15 Dec 2026 07:13:55 -0800 (PST)
Received: from hu-kamalw-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9351edd6csm4693605a91.10.2026.12.15.07.13.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 07:13:54 -0800 (PST)
Date: Tue, 15 Dec 2026 20:43:47 +0530
From: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>,
        Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Guru Das Srinagesh <linux@gurudas.dev>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        linux-arm-msm@vger.kernel.org, mfd@lists.linux.dev,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Dhruvin Rajpura <drajpura@qti.qualcomm.com>,
        Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>,
        Oleg Keri <okerixx@gmail.com>, Burke Cates <burke.cates@gmail.com>,
        Christian Cortner <ccortner@gmail.com>
Subject: Re: [PATCH v6 3/8] dt-bindings: mfd: pm8008: Add mode constants for
 PM8010 regulators
Message-ID: <kmigyh2bv2ilazg4qgtiaef7fbxrtgzlvjar55nj5m22savg23@hnoqjfhccskr>
References: <20261204-pm8010_i2c_support-v6-0-55c4146e1bd4@oss.qualcomm.com>
 <20261204-pm8010_i2c_support-v6-3-55c4146e1bd4@oss.qualcomm.com>
 <20261207-galago-of-strongest-luck-bbfc95@quoll>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261207-galago-of-strongest-luck-bbfc95@quoll>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2MCBTYWx0ZWRfXzXECpeFf8h8E
 F2D6KFsd3jXh56iBBJO1BCO7adJiVGAkeekfGpIuOawmbiUsSdoNWNFcZGgiXkK6ZEV58fWs2fk
 PUv0gfa6dEid6VaHY7shBkEgBbJe2aXabzI4Hjb/oYauw2+7UMi1PMKkzswkIHf6zOaksyt/INl
 ug2KUjzttLGqDTp7eNsCdXZ2BslJQeDkiCC3BcQL8sYFE9p3fjGoGcrc1yeWnGpTuadr1/Uocup
 Y+JFlgJzZV/V6HVSgL+Z++DlhrwNSorDjaoD4wDtWKezjP17h3aDvjj0iKPZO2EmpF8YoADksLf
 mc1vAnbiQ8i6HOAVrSu1jN9GhmWR/uNUIPBX3t1+I66z/GbE7wGmjZ3LBxsBoxzn9ro5391Of1l
 rNRGNSbWzahVNJLb2cMev4BWFZJwosU23bu+qWYsGWpT8pupQr2VMQXSVSPA0E6+xWWBk9DqM05
 2cduF/ocv62ml0iuzrQ==
X-Authority-Analysis: v=2.4 cv=TdwDJhQh c=1 sm=1 tr=0 ts=6b215934 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=r7wLNM66CcO55qlQdfQA:9 a=CjuIK1q_8ugA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2MCBTYWx0ZWRfX+o4LIoZO+U2w
 ZTGz7qQu6ZEewQodtNJJlUP2Imb+HjIu4VoC8YEDRX64G1CS67oBEr+Q2wJ+XtkuafypLjGCqK6
 Zn4fnp2ONt7K6FA2EJQrC9D6bOMEOKM=
X-Proofpoint-ORIG-GUID: Hjp7sppsppCNxPH_jNfpxjnFF23TDYrY
X-Proofpoint-GUID: Hjp7sppsppCNxPH_jNfpxjnFF23TDYrY
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 adultscore=0 spamscore=0 bulkscore=0
 impostorscore=0 clxscore=1015 phishscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150060

On Mon, Dec 07, 2026 at 05:04:41AM +0100, Krzysztof Kozlowski wrote:
> On Fri, Dec 04, 2026 at 11:20:04AM +0530, Jishnu Prakash wrote:
> > diff --git a/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml b/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml
> > index 2701aa755f31..64d4e26d16fa 100644
> > --- a/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml
> > +++ b/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml
> > @@ -82,11 +82,42 @@ properties:
> >      type: object
> >      additionalProperties: false
> >      patternProperties:
> > -      "^ldo[1-7]$":
> > +      "^ldo[1-2]$":
> >          type: object
> >          $ref: /schemas/regulator/regulator.yaml#
> > +
> > +        properties:
> > +          regulator-allowed-modes:
> > +            items:
> > +              enum: [ 0, 1 ]
> > +          regulator-initial-mode:
> > +            enum: [ 0, 1 ]
> 
> Here you explain the meaning of values and provide path to the bindings
> header file.

Ack. fixed in the latest series: https://lore.kernel.org/all/20261215-pm8010_i2c_support-v8-0-bcc15d4e5c75@oss.qualcomm.com/

> 
> > +        unevaluatedProperties: false
> > +
> > +      "^ldo[3-7]$":
> > +        type: object
> > +        $ref: /schemas/regulator/regulator.yaml#
> > +
> > +        properties:
> > +          regulator-allowed-modes: false
> > +          regulator-initial-mode: false
> >          unevaluatedProperties: false
> >  
> > +allOf:
> 
> Please place it after "required:" block.
> 

Ack. fixed in the latest series:
https://lore.kernel.org/all/20261215-pm8010_i2c_support-v8-0-bcc15d4e5c75@oss.qualcomm.com/

> > +  - if:
> > +      properties:
> > +        compatible:
> > +          contains:
> > +            const: qcom,pm8008
> > +    then:
> > +      properties:
> > +        regulators:
> > +          patternProperties:
> > +            "^ldo[1-2]$":
> > +              properties:
> > +                regulator-allowed-modes: false
> > +                regulator-initial-mode: false
> 
> Best regards,
> Krzysztof

Regards,
Kamal
> 
