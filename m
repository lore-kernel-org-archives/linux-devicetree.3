Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797251936;
	b=zQcTI+Q3aqTwJ9AYJgkFYtrcP62fo2C2bAf1oQP+8ma/Xuk/eVD6n1DdaYpFsdXQwdDY
	 q+Mwm8Q+P42JUDAgwmg5evDvaUAi/GQQkjp9DTnxTjV9W4pULpAwsjmglCsDYvXOG41PP
	 63dTY1ui1rLt9fPsECj+6Q19s4fmDJWc466ecUGkmulsvKQDnjUV9kh560hRqTi/csFgc
	 1knx7qUMjoznipmUbJZ8sS3gbY6dSLMC6CI6sfsd6QItJVOSyzcT2rk6OXwl1StwixV1i
	 eX9kRn7gEqbgW97FLC7gA/jcUBt5Bjj3jOxLSIkaN71K/VUu0SiICBKPv//whs3+gzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797251936;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=t8wGIgaWKV6Jt215fX2s0ksA5EnspYRl1CPCpJIu4dQ=;
	b=qUF628vx+mrbSWyHuWXEA10zvJNWECgB+qHYvyo/Bl1Yc1CuUSALMUkqQpxt+FK6Zm3O
	 vzSLmSO0iceOy0WeXS2laFyJoHtczgqLNkC/Pp2jiPW7W/QCPXRVROzxYMFYhMY07Jx85
	 Qe7vbjFxiwYvLWfRH5ocP0SloXVkkCLrb2x1GItc5sJZ/49Kqmf4MbrsAjmr0UDewgIYQ
	 eHemMzJge+xBWTy2HbuH7s7egylhkpas3QyBgoQIMbATCrvxq+y3Q4DbO+Q5N+t8ujRNP
	 BtO5Si6uNm13FtCP9dNCmsTWf0IRuYEMsScVyqs4DJd2sTJx4+75XAUfNtwgBBhIsdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Xo+IXyv1;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=buStbcT7;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDA5E606A327
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 12:38:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EDA5E606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Xo+IXyv1;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=buStbcT7
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBHJwo1079065
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 12:38:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=t8wGIgaWKV6Jt215fX2s0ksA
	5EnspYRl1CPCpJIu4dQ=; b=Xo+IXyv1CX4gWjrRjtXiPWn8mYbAnxVJxss7AwNV
	eaEOkfBhv1J1l827Jgee3Upl6zl6iPpJ7gSQXid76UUofBLpZDwUYH4eftB4bErL
	CdB4IL/FC9Fnb9rQlXSuGdh3ZmivowpAc+UQJkW0fzmNlx6H9XnuWHcTQ6u3GV3A
	O6omoOSq6TnC1Vk47ukPRpQ3pzMvjbc+wuBvJQ2pitjGOyl1euSErVmOUnZedhEU
	bRk1HSsZ/C85QAVsaZlx3ywSskssDp7FxQJMhVe4sONOgDpEPT5iinLNkqXjayYt
	qzjSnazu5cb2XQyVVodm212+yjxAkBhntRvtmfZJmQqyhw==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjf8gradj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 12:38:55 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-54af6c38092so41033421cf.0
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 04:38:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797251934; x=1797856734; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=t8wGIgaWKV6Jt215fX2s0ksA5EnspYRl1CPCpJIu4dQ=;
        b=buStbcT7zb1DgeMQ/yu7RYemzXnpdnJSlAH5svU2w7kYgG0qRggAECCzjP+JgRSw/M
         3LmVNU3u2/e7F6HNEORJawQOtHTQhTEuQH8JokDBcm0lodPrabGXPCiPiZMAvqfhWK0K
         wFcQS2RWWb2SqX7kP93y4EBlmhgHkJqauDj39FlAYAEDrw8fOUW9AarZBL70+OWJ/fTZ
         vc+dMUxJVQdcAwf5EPeqYcN7qpByh1roEFiFofCPvFvu7u9kFVRGaDvmFkTKafWPp1Sa
         n6l/Pn9DdagzLLcAWVScKOWhxwthEdkX/RH+r22+mAOK/SZTyVBqTjoZtGTauB7HR6H+
         9yOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797251934; x=1797856734;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=t8wGIgaWKV6Jt215fX2s0ksA5EnspYRl1CPCpJIu4dQ=;
        b=uuooSOK/b4Tw5xvrHzNeD6EVs0Y8Tj79ujRmzryxzfNqIGKdAwxFMn9FfWIA39F4vi
         h3Kmju8gVxxB5Jmtlj+nBo1QzMUin5Nzdla6Gn2BFHADNR7cp3EU29VwsqrSV7i6F7dR
         rVWVddAtpF2/KqBeSsTkSBDhM68/zqg6oYtHxpQ/sfub7QyBgjqWwLHoejqWL03UYKL3
         Gx3VljhgkHiFLDqHkTZeGq+b+piR9C07XVHzPoB7pZbqzztRRLl9yOrX+39rApMMRb8S
         S08jvQ0Q0PlzdWd6J73/3jXI6KVkLNkKaR9qqXUv9YjugSW27uIHUAZzzsKFu8T2eJxD
         hz1A==
X-Forwarded-Encrypted: i=1; AL+hErGpje1PEgYYmXtd8PD3UE5Vway5DxRtvmQRaezXi48YhzHGWDihYfh6ig8LCpxvWf1lmh5CctPzQ+FL@vger.kernel.org
X-Gm-Message-State: APuU4Z8k41kkP3shXc3OWcmAhsGVL0Q3sdnXdZvrMmQfG48qdtBplDSH
	IhaxEh/g91Nl9KoIMwWv38R4m6eATaX1A1Da+4JSlVOvENGNOx5opmFiWAe+7m2mJR6H10AeTl3
	AHo//aGmRTCyj2L95OetleDb1iTgN4JZTg+HWflLD2IEyyIDmv/gydfr2d97mxmEm
X-Gm-Gg: AZFdTZei24Fzn/hoy5UCAcByDLO+YzKgaeCreD3eu854MftBuYTJhA+OQtoPv525MsJ
	Pzomgbfq/MlmFREwKHwtzddBgYFoi75Lro/kFZvoOHIUMYoWYb/vmAji8dtva3wOEbpcT7wW43o
	hgAuFS4y81bLEw43q7C9fD3HwUcP7Gbl6bzpeGsvcnI26gPwxcXeyhyN1qaI1Iqbm9iv+DcH/Gf
	TBOpn9Dr2nevw1Dtzdb9d/ag5cP1LX1oO4SBf0b13wF/Bp8rO5Oy4S6usvydD1lZaFxGJXyukhP
	b8qQzfakxEqa1zTr5qTse0WcdPZ5LrNgfLLaAU8N7YVq3QCfvDmnak/UTG2Y2Fh/PKdjW8kNXVn
	EG+nyTJTWChOjifgoqvin0++lel9Pz8hKQWZ1z6w+tNkYxavl8B17CHNrKndXXrz/hu1+Bln1
X-Received: by 2002:a05:622a:ea0e:20b0:560:2b9f:4b14 with SMTP id d75a77b69052e-5602b9f57acmr1595731cf.19.1797251934017;
        Mon, 14 Dec 2026 04:38:54 -0800 (PST)
X-Received: by 2002:a05:622a:ea0e:20b0:560:2b9f:4b14 with SMTP id d75a77b69052e-5602b9f57acmr1595531cf.19.1797251933381;
        Mon, 14 Dec 2026 04:38:53 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5601819f68sm169760066b.82.2026.12.14.04.38.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 04:38:52 -0800 (PST)
Date: Mon, 14 Dec 2026 14:38:50 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Shawn Guo <shengchao.guo@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
        devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: Re: [PATCH 14/14] arm64: dts: qcom: monaco: Use hex for fastrpc
 compute-cb unit addresses
Message-ID: <ol4sg5w5fymtcpmajvmk4f3uac6xuvgiozsgp3hl6pzvq3k6lu@twm2eoysqlf5>
References: <20261213075441.37369-1-shengchao.guo@oss.qualcomm.com>
 <20261213075441.37369-15-shengchao.guo@oss.qualcomm.com>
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
In-Reply-To: <20261213075441.37369-15-shengchao.guo@oss.qualcomm.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1MCBTYWx0ZWRfX4YmUyNTF4AjH
 ytlSvd3UlN/oi6rtBOCiaJgR2mEOBjV+mwgOHwaHI36XcIHjjx1b95rXyGyPjrRe0lWkmg+e+Eh
 UhVPIgxyQOEc6mhAsByCOMLDIPWNtm8Bv/10ucvE5QYOiLl2Xyg4iBfuu4pbelHAd4Bi/L+ktO/
 tfV5+kjPBXYUjhvFn8pGH9AkLSFlIXUb6yKmjyDwhFStklK95eraQriwoAaL5I8o8hfWiv2c7pC
 xdXHPmVmfz2+BqziV/pV5e5Iby9rflPcq2OP/0kiuYKCQI9w4qlSv1MxYUDGLfnmZNqRW72jD1t
 q2/oIC0tGAMxceVBSs6gp1I/L6zSg0oUt9UOASceSx/0Fz2KeDujyvCaBIL4CDC9Y7SF+MQO1AV
 Nk2JegD213/vHfMylWb6GaAfhxHLbbYLLiCPovxLJYfBPk3JJQvW+t501VG3kTGVzOo9LEapF6N
 6rTkg/spIEw8Zb8QEng==
X-Proofpoint-GUID: iVgAgXX3A0yC16WVG9HK-2zdmp3iAYQ5
X-Proofpoint-ORIG-GUID: iVgAgXX3A0yC16WVG9HK-2zdmp3iAYQ5
X-Authority-Analysis: v=2.4 cv=L6eI0OT8 c=1 sm=1 tr=0 ts=6b1fe35f cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=UnmyoNk_uxlNfbwS11sA:9 a=CjuIK1q_8ugA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1MCBTYWx0ZWRfX7U6LZCn0RK8z
 qXBCB80gfRKyoGUgsOWnuO54QAhacdAGouteacnHfwnDgRCD/KXex8lu2L4jBv0lWuz5E5EI88y
 VuGBl8A62TsPEOZGPr2igbfzIIoyczE=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 priorityscore=1501 spamscore=0 malwarescore=0
 impostorscore=0 suspectscore=0 adultscore=0 clxscore=1015 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140050

On 26-12-13 15:54:41, Shawn Guo wrote:
> Devicetree unit addresses are hexadecimal, but the CDSP fastrpc node
> names context banks 0xb and 0xc compute-cb@11 and compute-cb@12, which
> doesn't match their reg values.
> 
> Use hex unit addresses for these nodes. The reg values are unchanged,
> so there is no functional change.
> 
> Fixes: af0d19ea5a31 ("arm64: dts: monaco: extend fastrpc compute cb")
> Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
