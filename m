Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797858738;
	b=WcnddzbXW1ktKllMSFAw5M42RPxnY+LkHxxLORIppofkWN+TIYqmo4xsjDBBlvsVXR5A
	 lPy8q4dZJRBexBfycxL5xetgb+8m8+/3MdQhHUNfRV36xkpcLiCs1JcOGVNSyz877Gvvz
	 jLVl3Wpe+gr26KI59vfoT2XEpXtilbvYxpHHWyAGlAnLZgg4NoWGcpL7qMOwP6ceQ2r5x
	 bFsdaUhKIjNtpxP0WNZOPbhe4bnTZSRYrY/Jx+1qgcSTrhnbWkxqymDQr3wKA2ocpvcrM
	 hOpRQDwk7i5Qns/RM3vhFIbKat6BU25o+Dg/zEuK4Uzf4BBTYNRlPhXsH/JxQFw57XQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797858738;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ALTxvyn5xzKiBAKf29mQSNkM1CRBr4dv3sDocxi2QM0=;
	b=sELIbH+2b8uHcMbiI/7suIyR4XKkjmETc2z7mAn5/0zyu7fTISZYHDKWsmSlI5dfLo6c
	 k+uI+4urvsfuYMqmFF8Z2YRBxjHw0HWjRi1sPYXCvHCI2Y+GoM4zPpdboZPF9XQyHOfXs
	 HHjLWEtqP3zijMhqIs3hZoEffff+QwcdIZ501eZeSb5qFxO2WSfEJ07yNaKgX87rrjhsf
	 tK4PFTokmONw4QxtxD5MLL1hL9psej8Q05Xy3EOBnNDUQ5Yb2t5YsBnAV3OMjs7kQTuuB
	 G/ZCPEBqDpq3YzYnJ0L6aLOWv11Lw1s4AstBEoqcQBoqRW+UikDf48iKlQKNSYRyXxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=S67n9iir;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JCmgFmXh;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE20A606A31A
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 13:12:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE20A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=S67n9iir;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JCmgFmXh
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBV9tK3295009
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 13:12:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ALTxvyn5xzKiBAKf29mQSNkM1CRBr4dv3sDocxi2QM0=; b=S67n9iir13aD7Ss+
	P1U73+a7ZRF8ImW/MG8esxhaUSfU4hrn+/GfHzb6W5LPTt3InMWFWYo8kW6VWpQN
	lcVbOtpOhdCii7gUeZI+wXGPRTYQjUwvdIHncr/vcx8S9XAjUIUp0ERuAWvadYPp
	ocQsajySygR4QutiQEmSHZ2CBLTub0UNvuPZfNWICObaBY98Py4lA+Fz2LtTET/5
	bj/IkLfAxQoEoYiNCL4b4mocWPYWAXJrthYKXgUownVjEw7j9TvYe4aEeoSTW0jU
	gAmygrX1dj+LoOsgMQdmjgHwH23QOk2f3TwKfOGRMMHLn96sE5Sk98NWAsCwuWLF
	VO8xMQ==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy2qsayq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 13:12:16 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94b17eb5792so48821785a.2
        for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 05:12:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797858736; x=1798463536; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ALTxvyn5xzKiBAKf29mQSNkM1CRBr4dv3sDocxi2QM0=;
        b=JCmgFmXhQuNH17z6XH4TuzrYFgsDvU1TuLeZ5Q+y+I0oLz5nYJu1ahuSBeQIZ4V9lU
         KzmQUF2SloeDhNAacVX/l86MPWEV8M1ur9r+inNrvTkmTIdM1VKCsTwSMS7OOhLCLg+C
         v/jrPm3aJ44g5JvlzZBdufQmZW54x6GN6Ujdbsy2assYpcRcPeERpG46fHy8ZtHgbsZO
         tyUprUWfYpDE8W/KjrclG+pBr1KpbAncRSYLoqVA+8u9kmM3x/Jt0Bm5CvqDfbg4aqYB
         6ID39mvNC0U+qyRe82w/1oLp6YrV8GTSnzj9v3ByzyI2NbAxRrS9EvefBm/dV6UBESSn
         BDKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797858736; x=1798463536;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ALTxvyn5xzKiBAKf29mQSNkM1CRBr4dv3sDocxi2QM0=;
        b=uFJM5MaxMe8m6HzceAySIfGon3Ct4IWT6MgUmxxJOSTo8Sm6rEbaZZVpkqx/2tvsHl
         xxUsT4P3/SXXYMYEXuX9e9+5kzfqCkjf6RST9VmmfAbL/MYt18A2rvgl9MswL00lhmil
         yFqUWAq2Kxsk3H3sYwI9GOP5CmyrTZjYmX3WRjYQjVyOc53f2FWot3S7NQ6lbWrgGOXU
         BgY3sJIiGu8jI+nqo/p0Cim+TTNVzc47wWoJkjgZodpnaRYfBzXv4/P1Zm3nzhkgGrqr
         MtTBFeJqWq0Idx2wf406ISDt6jY19/pD7SEzUWs7wXaB+xO/GQBU22O8yKYq1m3l0pRk
         ooXg==
X-Forwarded-Encrypted: i=1; AL+hErETKYBmfgzHpHTQcbcPS/6B05F49IHc0e3iCZzj5afgRXTRKMxZpoNoMdhBtGMDk93asnJFeKhRvw9N@vger.kernel.org
X-Gm-Message-State: AB4q+uF9FGDwkbiaaAgvSARVf8Tjphtq1I+IkAQpJ56fHRuyHAxqpA4o
	iaj4fq3Ik98iSHn+8tGROIC6kj+zDF/4fqnLdu11TdPMrfj8d1xh4zJdvdrGwJJdyYpzVbbRfXw
	e8YlqLCMm+ahs5rqK8lcWo9joZLq0nGrSeovU1oPQiBP8KNjyMd92/o2xnNN+zCk8
X-Gm-Gg: AZFdTZcHOe4L9ogKNm8YGUT+GXeYtyJdCnN15VdswG8alCVMcgOdZObX29XpIFffHWJ
	6an1Zfwbh/EtOUcaNsJbUgAHrZ6dGeoUfKZFbfoMhLd88bkiU/XdOy5zCLXxkfgky8kxQAc+CcI
	mfe+z6WDvhYPY78nMdwfct26iLxRha/fPg//YuOkXQwzOfjCa5O9MmcJkwxWVGnH3yIjLTLgZLB
	86UcUETHE2o4AhSxIFAWKd4mx+SYuzMVv1x0UBvt8FXNObIB2/fTOBPfD2sRSdD6x6l2PIj5n2S
	0u4miRTnft9IKMPn5150MLtEtU9J/rVTq4Djjy4CcVuGPSv8fjEKUeu7V38uaVnUjAq1QOJL3Qf
	jDtEm4eBkjGICXg4TRo4VSbYZ4UDRpQ0pnpMTl5x69zqlm5nlPwJOx7ZboPClFN1I7F5NOvLUvF
	clAWSoNA==
X-Received: by 2002:a05:620a:a20d:b0:955:9067:4552 with SMTP id af79cd13be357-955906748c7mr25359285a.5.1797858735874;
        Mon, 21 Dec 2026 05:12:15 -0800 (PST)
X-Received: by 2002:a05:620a:a20d:b0:955:9067:4552 with SMTP id af79cd13be357-955906748c7mr25353285a.5.1797858735450;
        Mon, 21 Dec 2026 05:12:15 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6cfb284ede9sm1136608a12.6.2026.12.21.05.12.12
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 05:12:13 -0800 (PST)
Message-ID: <bbe3d905-ea09-440f-87c0-234b3c2e20bd@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 14:12:11 +0100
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
Subject: Re: [PATCH v3 2/2] arm64: dts: qcom: Add OnePlus Pad 3
To: gollusciolorenzo@gmail.com, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261217-arm64-dts-sm8750-oneplus-erhai-v3-0-c98051420bc8@gmail.com>
 <20261217-arm64-dts-sm8750-oneplus-erhai-v3-2-c98051420bc8@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261217-arm64-dts-sm8750-oneplus-erhai-v3-2-c98051420bc8@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: YJhfK0rV3gOHw65QnW03nnbO6f1daEZy
X-Proofpoint-ORIG-GUID: YJhfK0rV3gOHw65QnW03nnbO6f1daEZy
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzMSBTYWx0ZWRfX50ldtoPn6X0u
 uA6DhVxVUc4u9VeEDbKHopEHLYJQX5DhMy8AN8BvOsDo+ZS55La8i01K34dPen3E/GSrWdqdeRw
 vBZaM7OspFDUpeTRYl8fwzLGWNC/5B0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzMSBTYWx0ZWRfX8e3dSrrO7PjD
 At68BYPHjzPhKgaB6Ywd2Shtvtj0hanYy+yI0DdGt54tpwu/WI6wQ6zjzk9M4kHaisPiYwnTXq2
 J1LM+Qnd7xDFerbzfd0AauP3w6qJnMKD3wyyeQBNOSNkJi01nrZlWITyByeK5PBlaUas6NrJpui
 KH3D1K1fX/A5u3XkploYuF6N7rsGr54X1WXfOI+JqkG3/qRIPIR2b8FW0bHZA/dHeTXKvnKjcbh
 Qs5A0TBOsNIXvxxzeyX9n1m0I0EvqBCeohC2gi/pGrBMQ0C7Z53DOJzxKqYGJ1PRuq9ciKIQxxO
 xZ0g6cv6qld1PDio74y7cAAAW6/cvjr9aYLSXTAUC84ELPee3nw5uuvIrLqLhvBrnU2VeCZQrpq
 lgwfBLHvxgoQ7N/8v5Ln7dBnt5PyewavrOyXFghg0PhbE2BqowOYbNGaEaEve355+ruZ2yoM58S
 zn1ck+EZR0IMYQz5tzA==
X-Authority-Analysis: v=2.4 cv=GqLXaU1C c=1 sm=1 tr=0 ts=6b2925b0 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=aND_8AOnDNulRheZ-esA:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 malwarescore=0 phishscore=0 clxscore=1015
 spamscore=0 suspectscore=0 adultscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210031

On 12/17/26 12:52 AM, Lorenzo Golluscio via B4 Relay wrote:
> From: Lorenzo Golluscio <gollusciolorenzo@gmail.com>
> 
> Add initial Devicetree support for the OnePlus Pad 3 (codename erhai),
> a tablet based on the Qualcomm Snapdragon 8 Elite (SM8750) SoC.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
