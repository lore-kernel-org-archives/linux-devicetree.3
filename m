Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797419566;
	b=RZW2hAkEr8/+2Tat3w3CoeKrB4XBA6LBjb8lmekdrkXorfsCk7Zny4+m8Iu60/om5BW2
	 nzLNDbNMIx1SPPSWYlSyhXdclRTFddGSrz2pyYjHzQTQjdJGBEYR6jXy7uM7skkpVBxTe
	 tiSewees5Ear8HMIgWJn/Q5EKzFn5PFZp36amS8KvyMKVO5RnPXC4+EnVuu+r2F41PHr2
	 4xbqyJMtUO7FU1Wfkpzq10k4U2wYs4+mcxm3oTALd9m9TyfoxIkfq67JAskD+eue1x+z8
	 7edUx3hD5KpdV8IAZJFQJawaMZHecUPM94EVSLxa3eicWl6gJ5dOCAOdEBYlNoz++4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797419566;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=7gLN7Hs+vXUeFkgjmzHMUUSHg0dYsnZ/CfQK0NYDajg=;
	b=c+U8T0sP6ZZvfSGjNyaaKRMzqXZAYgp89DjLmacboC0K2+7g0tM+AI+CLMhUuijFJFld
	 TJpbvXqGjXUIHknQajTLJayd6J3nLV5Qjwf8v3iZmOYuHnR5Hxs9jac1yiMABr7RjTaYw
	 TCRH6TKAud50X+Pm9O+2XyDqOI81Ye2jkuFxKO2hrNx/ZvqLCSpD66NOMIz9TpjeKfc0A
	 ALjk6/Y+nHzN8MM23kqoVTluA0Wt6HkHzyQQMOIgNhSGSoUmIhCgn25HBQGJOeybvZTYu
	 eed71Jm1tvAG7P17FiJkHc8f+X3g7lAeoWk7k2SaV/oUg75XeeodGeX4JuJLGKA6JVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VrYmZC91;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="H/l3rhT/";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B149606A321
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 11:12:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B149606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VrYmZC91;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=H/l3rhT/
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG9qCSE009110
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 11:12:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	7gLN7Hs+vXUeFkgjmzHMUUSHg0dYsnZ/CfQK0NYDajg=; b=VrYmZC91pamSz7r+
	dOMIcxaz5zRjPUznx0z2SXuu37/kAU1/8P4/DMZDFOyzBMpadtGPkLrpNM3BTkv3
	RlvVL+WDpnA3w8r4gvZkqoDxqI8rBTiGDfneLwrZ2QzY4gb2ElpboGdTNGGH6Inv
	netFkUk1nYThK3JbyJpabFmJ5sveD/yU/U31o4j7tgHwYYONnoQkKEQ4ypOGt9W8
	MKw414ggoIi7UVimk9VyNUkjtaQlZqCSiMoK7fewZUbgpHW7emfGX4bSwrw677bF
	0JQRFxUlqhJJaBPMQ5kI4SRiYVimx6f42acfghkLE2Obl53w7p7FcgC1wdfthcui
	d7PsGQ==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkrd0ge2g-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 11:12:45 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-56033a7dc23so2215121cf.3
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 03:12:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797419563; x=1798024363; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7gLN7Hs+vXUeFkgjmzHMUUSHg0dYsnZ/CfQK0NYDajg=;
        b=H/l3rhT/plQfmUQlpsFbdE+GcZjY2aqJcqdsvgoSSC0jqrhmVDH2fj026F/G/oqDRk
         Kk9Q19fsuIK0jZkKOBfLSu65SOP+gvqFXJIQB7zVVQ2Uk1yAjPHwUU0rfxzT2AMe0VUY
         tLPm3tBoyKOuTTHluL/3KzAxUpBk/7EVodnD+YXAw6bSVtB3/FIEx33u9MiuEIYd9d/Q
         KV4QKzOkPx91rMqMn7Nd7IEVycEOZVyu6jHJ4fD/MFg2wJIuaJecXbqz6AvoX0hXrji0
         SwbmGKBO0PhgdkpcAHAFki58lV1J56CtJwWF6VjJrvF/SNYAwqq6Pjr7nZHaZR2HYNrr
         HRSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797419563; x=1798024363;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7gLN7Hs+vXUeFkgjmzHMUUSHg0dYsnZ/CfQK0NYDajg=;
        b=pLw2QSnDYWLjuW7OXvEjlbvLFbs51YeU2xkRgnXJ5a23QX64f4dVOfw/ld+JbgnyXX
         s5M3zi4a+dUjcqer05mpkGsz3bWBOiCnLgAse6oo29WpOLU3TCZ1fvOc3G/Gq6BOlB4l
         aZ272/f/l70+ox7ermgyo7tQ7d7PO+VY+TeGzbvFk9Bxabutq4H13ffov2rBfS4FqYlf
         bSQ3BJtaSoL+f2ued7zV5fbMZ+DnlD3/+zJYeMBaLw1+AriOc0OZcKDYY2UuXJnuIrUB
         IsgOvq5cWLPGY+SpV17WdjhydCaISO35XnqqVcOXhxmAvbpbYua4DMHG1mjMFFymJ9GH
         hKxQ==
X-Forwarded-Encrypted: i=1; AL+hErGs6K5jVE9ltpDhqEYOEmDFrzEoSrGjcLiY15Bc2Oc16Tj/0qM01Qv34Ygi6WQCtqksxKcEKrWKOQj3@vger.kernel.org
X-Gm-Message-State: AB4q+uFloHaTq59xpz/skVXwIZABo0BZY8hbqJZmxGDz9ZFh8MOKapQK
	Gp14tmaTzUDM3DFj36oxsHWoB66u8uuBL3HFaQjwflmW2RBs3BkJibNXFOBbY1fzFIjBmkKvPyq
	xgbyaYrqd92Um1QA4OnuHmPke4fkrFy7DVjrEF+ALU4/qsFNL2VJ51Fn4DDMbSprD
X-Gm-Gg: AZFdTZdoa60YHsQv4HEqOGgdhg2qjns3WjL5EP2xdrKWpyD4/1Xo/9FrbhG6318c1ut
	QWJZCSA3LoiiIT0/6UCWv8D1GnFueswi147eC8PTnlqgLvaa1Jx3kMygo+ZJMjWIzvabajXUz9W
	IbeS6Ibu0yr1+/Si7AVQKeqAPpKd4XHzihnHunU57zVT9OrGSjjfudD+t0Zk2S/K7GitkHOEngX
	O0TLIfEFh9jSBOlIShU57YBtwPJ95DoQt4YByO4h+p9CE5ItPGpg90bVHHsW8TNmNk6+4aoCoGp
	1DZVYxCnM6RiZCZd8f0EznTAJvzBIAcwqoDKzLay4oYbKjuixJKG+aDCH3e18A/Wkq3mE6rEpkr
	ymQzIEO3+dGDvUCz6hCFba51v0UbOATYhJGmn85sD43Xyz+2o4IsOwfH/OoKJJaNMduQC+Uc6Uv
	x0aScclg==
X-Received: by 2002:a05:622a:8595:b0:538:40e2:ba55 with SMTP id d75a77b69052e-5603dae6231mr44099221cf.0.1797419563447;
        Wed, 16 Dec 2026 03:12:43 -0800 (PST)
X-Received: by 2002:a05:622a:8595:b0:538:40e2:ba55 with SMTP id d75a77b69052e-5603dae6231mr44098931cf.0.1797419563042;
        Wed, 16 Dec 2026 03:12:43 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ece8acsm68790666b.49.2026.12.16.03.12.40
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 03:12:42 -0800 (PST)
Message-ID: <b7c0dd7e-c5b6-4f66-927d-fd7bdeff23fa@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 12:12:40 +0100
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 5/6] arm64: dts: qcom: sm8550-xiaomi-ishtar: Rename the
 VPH_PWR regulator node
To: zhongyuan026@gmail.com, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, phone-devel@vger.kernel.org
References: <20261215-upstream-ishtar-dts-fixes-v2-0-a5883c2ebbc4@gmail.com>
 <20261215-upstream-ishtar-dts-fixes-v2-5-a5883c2ebbc4@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261215-upstream-ishtar-dts-fixes-v2-5-a5883c2ebbc4@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: pUD0SxyyY98sJpTcdesdlN_6y-iNjGsN
X-Proofpoint-GUID: pUD0SxyyY98sJpTcdesdlN_6y-iNjGsN
X-Authority-Analysis: v=2.4 cv=DaWCOftW c=1 sm=1 tr=0 ts=6b22722d cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=035T6ktG-qQT827C-iwA:9 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0NCBTYWx0ZWRfX21UnTpC2iBrG
 DdSYhSeqFEVFn2X8BmwB3/FTnf+TLlA2LxF7vp/9V2wYuTzsWqnAJ3/7JeIbmc6Ej5ZDP2o7eZG
 GKz8d1Fs1FkqOz2BnWYWku1Hr+HGDuE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0NCBTYWx0ZWRfX60XyCnaf3uer
 Cgejwtc9AYYbgcsSOlGqb3A7/tp+k4z/G3nkMzFjzjo2fiZrVOasptD7w8QjCRsyU0tkCT/ZGC1
 AaXdwbr5DFiZ2lU3QlJU7It1kbJv5/dOF0n7yr4ZM+pj/voUO+8IuUPBj7U4QS/4Ep6MDHjnYre
 Anso6SNCInLYWqz06YqSi3dZQVWy7B7xGBTx+bL+DwUoosnVjL1u/AKvuqcksbzqNDcUcVE6xfR
 jkYPC6O1zZJBRwKk6fDDba16B5UcDXhKE/fLi0r7MaaRhbiQYaC8nAKq9f272koKDruxbTrmDM/
 L+sxePKtbvcmOvcubKwRfzy3ubti7Mx3rPjxudxh4t7Y9XGVUhJvEyjV+2YfdIk1hwR8VObbG0x
 WfzVhkMdHVLijbMoy7V/vHTPGe5jnj1HCGeKft/8CICav/5qJaZKFo4m1CBkmNbSfuS62HhYnNd
 g92o51lp4dFD7z81THg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 spamscore=0 impostorscore=0 adultscore=0
 malwarescore=0 phishscore=0 priorityscore=1501 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160044

On 12/15/26 6:16 PM, Zhongyuan Zhang via B4 Relay wrote:
> From: Zhongyuan Zhang <zhongyuan026@gmail.com>
> 
> Fixed regulator nodes are named regulator-*: rename vph-pwr-regulator
> and move it into place.
> 
> Signed-off-by: Zhongyuan Zhang <zhongyuan026@gmail.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
