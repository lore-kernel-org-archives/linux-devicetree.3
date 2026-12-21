Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797845657;
	b=UuQEbenywmlC7puOnlRYAsTYBVTGnRNMxybXkhAY/vMA6doCJYK/AF8QxDrWdsAdH0bn
	 D3wm0eLzRd54acvZy17+gcZb+xiGnrZe/igIQT7l/sXCRBJCwIRTFQX6zsyqHvrDWJm2a
	 YinPVVRABJk4TmHrASluZpgPWxrtUBi6Rx5MD3D2ISYd5UDqHMRvKgfnelCA+EsKiqZvv
	 Wpy0QnjQOnBuJBZCSeEd8DBy7bCmDFEw7hH90VnXDuILhGdA3FXPqzXqrYUfyL83GdP6k
	 1pcwjqNWoA6p46zUdahEPRzj6bXG1r+6X8m0B7xKUtjP45zowJSNDuZg0kJiDiXlhWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797845657;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=VrEVdyFLeQQtU5u+JCO64e19AKDIlRysuxb+x7OT/gg=;
	b=JfiuI3B/3w/Rrkxw99tmNvyHCGYqmqC0l/CWN4ddvQemzuYzuFqfiX6Da65D8RaH0QUG
	 XCUoWSHc/N9OCsQ/fXsLEYCdWay3caN/yNn8HXvEuKS6XHyYfMAaCeudUP8ZhYx/BTTf5
	 YdXIoMDhISkGBBZi9omt7Dcg2CPGO7Rn5GX1WeFUBYTikXVO+pTmh1bawY1HZithTEB7s
	 4ZgFuqm9mO/d/IUfS3Bm7fsDtWGlRuRv0pQlHRF9m/ju5PAx/GaJ8raDVd9TkyIiH+2MY
	 DurZW2nMSqAemTh+w9Jr2MajXF3fTH/8mCZBI2zgLZxi/6UwfPolMSVm6DKxQSz5IJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RPub21AJ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SsBv75mB;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B88A3606A332
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 09:34:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B88A3606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RPub21AJ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SsBv75mB
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL7pQh44038408
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 09:34:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	VrEVdyFLeQQtU5u+JCO64e19AKDIlRysuxb+x7OT/gg=; b=RPub21AJhs3XImRZ
	p41GwgI1y32H1OvAzuQ35ZfZoJxaa1u/tBblaXHSAk7ixku1TuC88AmGMs8FTFuZ
	nJa/xgSM6q7o48WaJjA5+l5kgHU3+KIhtY66Wg2h5GVu3eegyuRxB62TqMcJ45R3
	SLHZMfszWM2MN/q5SkcTOnlGtrLJ84PrE3pyJtmZuDfsjStRTmQ7urJtBW7qOGyQ
	S8+YMPTJlL9B8W6+9+1rkhNUSyfUp+L2vdoL6EiML4PU/2XpbrNEZelmDpH4Ngbh
	3loSTSuLY9dZqj0WcXabzK/OXLd6eKxr2ekR6KHy10xwobkQkJhea7T2e9wQgVAc
	de8a/A==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnk3k5fbt-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 09:34:16 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-56075ab7cdbso4149751cf.3
        for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 01:34:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797845655; x=1798450455; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VrEVdyFLeQQtU5u+JCO64e19AKDIlRysuxb+x7OT/gg=;
        b=SsBv75mBXJUXF61rvbjn8aCM3phwVKA/XAah/L3bhFKPBNGXFmMdAdc6yiegZeEGf8
         WFuQiEA7Heh3lVKD9G8Pat1B/PSr1I5OCTm9O+ufMS3KYT1OH3OzOew0VVevaMlDS5YT
         W7MgQDEQRLIUPgWU4WFLa+TuMhIJUPdvV9SB108yZRe7rruJhO3Mirxtsc7yluA5dQDL
         52pfTe7TIe1dwwPly3JSBQ6sWVuvjfIhiWaTvSVnMdwUVRs+8OCcZRzr0IPkuVjqYcK6
         sMi6bjDkm4bjMopiDMXVXAMZ0Tqjc+kxmPVn1sJLDruc/3Obco9ZJKsZXEard+ltGpkI
         Ecpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797845655; x=1798450455;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VrEVdyFLeQQtU5u+JCO64e19AKDIlRysuxb+x7OT/gg=;
        b=1gP0DBTvEbDjX1QftuJ5XmME45cWdte3kRVOgxRPvCwmKMPsAQUrMtvR4mWJiQjJVq
         jkQ4o5o6hoFFY5LIvXjpFF8kDR/ftJkL+rZ713RBalSG6KF77seuDoWyYbKEVpQxEtFw
         1u99zGBNspIY0qzgsmAdL2O52FBOOHH5zSQNf3U5N18C0hGQkop05ZhUABJYcVpv0Rtp
         /6qOMkKPS/JrpLX7NVkxjt4S19Fy9taqxd6BW/PvXMBZBegurBi7wcUzi2GGAxC9nv2N
         HY9z4hxedozsi3FIKwavMQfwxgZzezzFtS1+pPsJjUM00EslKqnRlpWnFZK8OMYX1gvr
         aabw==
X-Forwarded-Encrypted: i=1; AL+hErFqF8mIl7x0P8ak2Uik+L3gCd1ADnyHAI8OnXd2JaLnzcSum9NuWIUJXQr6RSjZqzMNATqrd/mzLPY3@vger.kernel.org
X-Gm-Message-State: AB4q+uEVUq2dgLgr6Yd53r2cB6pgPtrKPxwX1GABNfV7LIO8vaCGkP73
	vsj0A/fdl/yGmmD4S05hvBTUL/hf4xroNe/4bZUiIjGmeMCvTGssg3NhAmpBKM9KKrdC2ARy6XQ
	36MExvocHLj8nhIS/GkVART3VNnY2B4J7dLbwS/dHcbMHqNMLKfMrD6eadJPJVmzWeiwt/UMC
X-Gm-Gg: AZFdTZfrpO5rd4tjeXtmLk6DA60JafXLROQOMwc18OII4W+bxPVswJILzoLOYbfTxew
	DNIWs9ScVCmD2CeBPqRAdeamg/g04ZwUD+DdKSpbp0VY5qZDkL8fak40DppKX0LqxkjsWIxIsJE
	fRYpk5teoolNX5TM8ULTFHX/0sdrrSHPcwaS9y1BmyMZ7jAurAI9EH9gdmpTUaMzvi+0vd5wRtQ
	+0HWjIybnxt32qq4N5likUQhtOs5ptRrg9TenToK5JeGZHOg7jgm7PE0Y/r5yFhS2L1PgpXJbwQ
	wAPp1FqVwz0HnqcoZ0wUxX2dMj4c3fr0TOatewnOzC1nJzxOds6icx5YtQFr1E7p7m6BrtIBob1
	1sb5ba0EX+0igHZ3DUF5PXhTuYuzsxj8GkFAypWPEZp7lksEjZikELRE51OqZGI75hjFCLfTv3k
	jNkw+iPA==
X-Received: by 2002:a05:622a:4259:b0:560:7c8b:23a5 with SMTP id d75a77b69052e-5607c8b252fmr52846711cf.5.1797845655065;
        Mon, 21 Dec 2026 01:34:15 -0800 (PST)
X-Received: by 2002:a05:622a:4259:b0:560:7c8b:23a5 with SMTP id d75a77b69052e-5607c8b252fmr52846361cf.5.1797845654557;
        Mon, 21 Dec 2026 01:34:14 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a65de39sm163076766b.73.2026.12.21.01.34.12
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 01:34:13 -0800 (PST)
Message-ID: <003c4781-71c2-42c8-83ad-bc44b864d369@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 10:34:12 +0100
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
Subject: Re: [PATCH v2] ARM: dts: qcom: msm8974-hammerhead: Link the fuel
 gauge to its charger
To: emcp@enser.io, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261221-b4-hammerhead-gauge-supply-v2-1-6dd427d1acd4@enser.io>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261221-b4-hammerhead-gauge-supply-v2-1-6dd427d1acd4@enser.io>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyNiBTYWx0ZWRfXz4C3QA9xV/ih
 EeEHz4zO2iNbLEPnm/B5l1fOjj3uGQD2F6mSIggBtFAiSTlP/18VjcA5Sk1AhD/oOC4Y22gxQ3e
 Wia72l4tXzKAB3EyEmf0JNxLmdzP4j8=
X-Authority-Analysis: v=2.4 cv=c7Q+0h9l c=1 sm=1 tr=0 ts=6b28f298 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=KWQafdZA6I-zbl-kF60A:9 a=QEXdDO2ut3YA:10 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-ORIG-GUID: Cjyqfn6UVeQAt2jmeS-g_a_5ky1ghgWz
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyNiBTYWx0ZWRfX3fmxBHVdjj2A
 Rs34G0bfjttKMoACtiXU3FVoQehz/4esvhdBaA0fdUYtAcl//5/7qSOC5TlM5wklULIkY774gSx
 P+Hs8MW3hO9uryfDY7t0BNIXhsTZiJpmPNZ6Ucdoc071pr+tlxqggyJMkEYAyP5uO90+HX6mu39
 WfkjDFNAL5Cos8Koa4QzMcZllOjx8bSegUWCi0SXJSGhJeRL9+Oj9w7zFfTudO6CD9EXEdUlSxt
 1zRqn8KHWo+h7AGy5ocsSxigM70IBH1mDrlvXFVFySkwvdMgLCw+ATdgcoRH3qhCwA/ywzhhen7
 elal9SkXwnr6V51AJprdtwBuqoD0mbPfO1cRliF1RTmhoFvw6aohS7BeFzAfuxbXaYEAhAErUuX
 tLw1Pl/lgf/MbtDiGXTsZrAUDdsdwntHNrY1NSyPqLPKJ0uXgYJzHe3p3iJ/NPjokKbaqZcd+Np
 buJSnDG/CfLTEhFS2Og==
X-Proofpoint-GUID: Cjyqfn6UVeQAt2jmeS-g_a_5ky1ghgWz
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 clxscore=1015 suspectscore=0 priorityscore=1501 spamscore=0
 lowpriorityscore=0 adultscore=0 malwarescore=0 impostorscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210026

On 12/21/26 8:48 AM, Erik Peterson via B4 Relay wrote:
> From: Erik Peterson <emcp@enser.io>
> 
> The max17048 driver takes the battery status from the power supply
> that feeds the gauge, but the gauge node does not name one, so the
> status reads Unknown whatever the charger is doing. Point it at the
> bq24192 charger with power-supplies.
> 
> The driver passes its fwnode to the power supply core, and so finds the
> supplier, only since commit d7dc0a8b2467 ("power: supply: max17040:
> pass the device fwnode to the power supply core"). Before that commit
> the property has no effect.
> 
> Tested on a Nexus 5 running a 6.16-based kernel with that commit
> applied: with a charger attached the battery status reads Charging, as
> the charger's does.
> 
> The code and this changelog were prepared with the help of an AI coding
> assistant. The submitter has reviewed both and takes responsibility for
> them.

Same as the other patch

Konrad
