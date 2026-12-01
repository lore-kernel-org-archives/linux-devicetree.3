Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796119704;
	b=OGkBJLicTKCLN5uYqP9DkCr4CSHFRMcV4O9GuVTE5oAUgoL+CCn+5Qfq2xz78UC9Qwif
	 e/Zc2xeUHRZjAOmdsrNr9NEIACiXwL35LU8O9HARp6qgPU8mS2usUrFsU8zq0i4gAcJ5i
	 7YjPGwlAiTgSbFBTHQO4Z78nTuk2W6bF1LQD6rQN1l2kinwFdlmS6+KL87QYOjcvrLOqn
	 g1Bo7Rcl7dNEXWNfqSEu6r2cwPxw53xdG8SK76Rr+YXM9B8IxJ2rTgIBtwKDCLG53B3Is
	 Fio1Aoow0vufKyOpeaYUDsChngWKqirD1hBqez/jPfrmd6qzo3HNpwARZVFn480XKvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796119704;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=AmMdQlOD1ZO51+S51pjA7cK2ewK/kaIUwuT0drTuK/8=;
	b=fenRKnWeRDCMAi4kbFgjQIxAoCy3keSgzCgxUf5+8xSP4tveigjDBWscE14kwXfeSkQr
	 qXqha61u2ZCGLuhOiloAceukB/gjd2nzjppaSczh3yYutnIri7Upwl9W3O55CzVzdJpAL
	 3WyWnEPjj2L7mZderX14BWSHsazFv6VrRllk5kcaaDuc9HTE4jlSwnRXblTpNG+yYiNvV
	 ldBtmev6LbKutjTDjWZlW1/AAL+P43n3iTyRLO+Mk64s01UkIOHm25JcNTpUSIY3B9uxu
	 NJEloN6LWhTNP13VNO0fT9qsFjCbTOQhmPqTM2TVPN5xjjEGyo1fhXAKhZ50zGYkRdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BVzVCguv;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZfIyG2yV;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5C12606A31A
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 10:08:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5C12606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BVzVCguv;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZfIyG2yV
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B18aRoG851806
	for <devicetree@vger.kernel.org>; Tue, 1 Dec 2026 10:08:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	AmMdQlOD1ZO51+S51pjA7cK2ewK/kaIUwuT0drTuK/8=; b=BVzVCguvFCURx19O
	yKDysWg4mF+/Ta54/doQHLNjbGcAm+qKLXAADFVYKisKciEalOfGfBPn5UMJr8Xp
	+02LC3xl9jDrQxwqVxdyOVEq+tyfWEjqTmcFuXNJh2GgvqhSjBpvCseMxLssWR9a
	X+GgkXwdFG9J+W9DtuOhJtZfJ1tbpcP0f0p/mE5k2bZMZiXcraF5oSlvXrw/fOph
	47lm6SPDAfbo47DALsF4KF7tjrufWZlNEslym8J1l3RZ8sdPNuFjuGVuLDiVa4iB
	OCQFThf0uOCApAnTyUvXmjYJW+ngWrG682WzcAER3cMtaK/14K2JR7/sB1Br0yx+
	G3NJCQ==
Received: from mail-vs1-f71.google.com (mail-vs1-f71.google.com [209.85.217.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9tvg8d2j-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 10:08:22 +0000 (GMT)
Received: by mail-vs1-f71.google.com with SMTP id ada2fe7eead31-7cc081f3066so437783137.1
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 02:08:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796119700; x=1796724500; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AmMdQlOD1ZO51+S51pjA7cK2ewK/kaIUwuT0drTuK/8=;
        b=ZfIyG2yVPDl4UkJuSqhhV3j/wsMSC4x/xnyxGIGCY6LjvKq+n1/+xifj5h+2jqBGwB
         Gt+xKivGd1Bgr3bcn3BWk3Hv3H+X/mAKnLS6EIRnjzTbvBVJk5nJJ46J+26FvMsqzvIK
         d/elwDNH5vgQgj9uciTx9NTVbrTz3apehmBJyvdYnDHnTJ/8Xs05ZHBUkUYDAO8q6N1V
         40b1t/rEvEV8gTgTShZJUC37M8UJGtM8G+CWG4RqmNwLHs4qOCtmqSLYPRiJlTDz/ndK
         n7Cix16czYFdwJEbNfCWBMbYsVQ9kt2X3jzOwsbU5ehVyRHdlZZTp/FmSuw2NywpPG9I
         Fbbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796119700; x=1796724500;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AmMdQlOD1ZO51+S51pjA7cK2ewK/kaIUwuT0drTuK/8=;
        b=Uhfut7LlidOLO/CQUGtzVjTTAfePshg154Cbs/kRM8EMMHZ1RFkniNOVXuXzLvgYR0
         gVXAf4YPPSxYQ87PTrtLj/GR6W8mUaiVTT8KlD0kD5efIO10k8dscbncWGmSwQ7xMmu5
         JCW5erqyD4kJIObCkly/PCzfSDKc28LznSmFmjF4R53o8IB9diXc3RBKmSKFeXHH37Mr
         6I/0dW+hNL/xMiE4giGmeGtvhjAr1/5fmT1beYrGnhQF5B4m0eXAKQaNz2WOrLiThRPP
         mIJgAM4TCPYJoLxwboXeZy3OqVBD3m6LpZbcDxyJ2YHaUIsjU4fe1/yfH8hjorEywETc
         7Hfw==
X-Forwarded-Encrypted: i=1; AL+hErGqMcQSMXmq2eNa/5h4+U9nax0dgKaAK7e3osL++koF+aL0n/aVcK9RDN9yLHbgqUr/HTvcj6hxDc4s@vger.kernel.org
X-Gm-Message-State: APuU4Z/vaBWNV8hS2Tl41wGbZqLo0ByHxu2cpHuWfPQqZwCcBAaEAoQ+
	9XDr/1N5I3rX00+X6wjnjbkLWocfwmvkiTt5raA6/7MSgHE3VYd3Bj5fyXXKBmqIVTGFzKZUlTe
	pIZyQrq9jVK7cFrNTl/K/iFxTz1P98q5pPVPCER7dAgL2paM7Njb28SSXPpVhphVM
X-Gm-Gg: AZFdTZcSyQNcd9V0RVpwOy7EF/XW8HVg4YmJ6qBwi5RvVnw4oEyfxNYHsH30FFtNlSq
	9RQDW/F1pSSoRmH5BEfIyYYK5LkYlvcP2t72w6XWoF8EvvE6Q8HMRJlEc6LZTcnPzLKZliMrdKK
	jzNd3U+7H4IbdrWxIAJjjgU5wMv3Lt4XpKNbqsfQ9TmqK99OgQkSNQhteaTC4xeWt30ZCH5d5+z
	M1824GPUaCMHZUfrhZ7osZXCWphE0HSBp7SK1CT4/ydXrnuKn9IJOaJud6G38rPLiMpy8BO5OvM
	/Zqphtjgh6iy6VS3KGcaY7iIQINsK40hwtl2OnsnEsKKPHM9nc8xXEzNtOfAgeFkAKIgVlfjvEg
	KQ0Vq1N/hsLnqA/Kb4TFs1gZi9MpmnLh2gqDTJBoDIO5RSGPC6NHbQJcMisk9WsGlwBexoA==
X-Received: by 2002:a05:6122:6b86:20b0:5ea:b7b5:454 with SMTP id 71dfb90a1353d-5ee8adec997mr28049075e0c.1.1796119699904;
        Tue, 01 Dec 2026 02:08:19 -0800 (PST)
X-Received: by 2002:a05:6122:6b86:20b0:5ea:b7b5:454 with SMTP id 71dfb90a1353d-5ee8adec997mr28049063e0c.1.1796119699484;
        Tue, 01 Dec 2026 02:08:19 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513afc42bbsm1218929066b.61.2026.12.01.02.08.16
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 02:08:18 -0800 (PST)
Message-ID: <9cec8dc0-72eb-42c8-8d03-6231b44f2883@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 11:08:15 +0100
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
Subject: Re: [PATCH v3 5/5] arm64: dts: qcom: sm7225-fairphone-fp4: Add
 battery temperature node
To: Luca Weiss <luca.weiss@fairphone.com>,
        Jonathan Cameron
 <jic23@kernel.org>,
        David Lechner <dlechner@baylibre.com>,
        =?UTF-8?Q?Nuno_S=C3=A1?= <nuno.sa@analog.com>,
        Andy Shevchenko <andy@kernel.org>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Laxman Dewangan <ldewangan@nvidia.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Hans de Goede <hansg@kernel.org>, Jens Reidel <adrian@mainlining.org>,
        Casey Connolly <casey.connolly@linaro.org>,
        Val Packett <val@packett.cool>,
        Daniel Lezcano <daniel.lezcano@kernel.org>
Cc: ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-iio@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org,
        devicetree@vger.kernel.org
References: <20261113-bat-temp-adc-v3-0-743979a8fd90@fairphone.com>
 <20261113-bat-temp-adc-v3-5-743979a8fd90@fairphone.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261113-bat-temp-adc-v3-5-743979a8fd90@fairphone.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: 1pN7TJKYC-ml2mRr7KsALEOh6uBFxO3E
X-Authority-Analysis: v=2.4 cv=I8nw19gg c=1 sm=1 tr=0 ts=6b0e9c96 cx=c_pps
 a=P2rfLEam3zuxRRdjJWA2cw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=6H0WHjuAAAAA:8 a=EUspDBNiAAAA:8 a=lHOzC1Qmorwl0DmwTLYA:9 a=QEXdDO2ut3YA:10
 a=ODZdjJIeia2B_SHc_B0f:22 a=Soq9LBFxuPC4vsCAQt-j:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA0MCBTYWx0ZWRfX39+R21nRCQ95
 d0QJnWFga2Py/7BsFFF9Q+g7Fe7WrBSNgt1rLL40LmYWF7bfoItOiBuUPwvEbh4j0HZBoJpA0LB
 xCAeXrp+HULrFi8479B2EXXKyPe0ftvAyKKae8Q0GaM5KwALN27QXddp80detU2HMvrlvmLKiXT
 P078aqqaf98Ssa1FQ1NsfMJVQiSPACBAgnXhjKtOOAgKV4NeFp5NcrZBbG2re8QVIF9d2XjoPEl
 Op5NYyf1IcUugEgExOQo9vispUWvqeSk2QMw2vSWeHRbp6nskVnwwNYpZXwI5Wa00tcxgiMyV/G
 KPdUDFNg4l+AVteVl1OXfhd6+OYdeKEjXwnVJSE+SzzClaJBlbH9x1sUl5DPrH35qVj9ZeJ2MP0
 kWy8fmimWPAZ9zeVLeItFcZJlyQ1Gk/09gmH2x2f2NyH3rcWu4S6o353K7nuQ9eGkayMnbTuxTA
 xueJe3dAedRdhCwoC8Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA0MCBTYWx0ZWRfXzbf5mghsLVHB
 FG++gFtiO5OuZ9wTiZiks1Sit7r0djA0CJR4YkCTxn5D3L3NAsp2ZRKto0abvr67ApOV14xbQOR
 A5IflWJzHHPGHA7Km3UW5QvZgFg96W0=
X-Proofpoint-GUID: 1pN7TJKYC-ml2mRr7KsALEOh6uBFxO3E
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 priorityscore=1501 clxscore=1015 phishscore=0
 spamscore=0 impostorscore=0 lowpriorityscore=0 malwarescore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010040

On 11/13/26 4:56 PM, Luca Weiss wrote:
> Add a generic-adc-thermal node to convert the voltage read by the
> battery temperature ADC into degree Celsius using the provided lookup
> table.
> 
> This will later be used as input for the fuel gauge node (QGauge on the
> PM7250B).
> 
> Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
