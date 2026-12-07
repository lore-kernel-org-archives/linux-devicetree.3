Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796643601;
	b=4X7w/COOwmtgItb+RjnjrWr75QQ1oI58fQCBPkDncmvEBi4BBeWR7PB9u17iWq7MgbWY
	 q2892BsaUiaVZ3HnFNL+TT6bfky2qTL/bvLvobQiLQggy9fWGwr6sBubo/Fn6YaonLpWU
	 1nqe57tpv3qrIjQCppfJACKtmwz1VATdCp0gi6epiyRW9+VV+cmbWj6pcff29CBYOgFRV
	 K3jPh2BVC0Ea5lVta1yF7F/yrjlLwIiXIdQl52oy4KoGnEWRKAreLckn7cJwiOp+bS4uz
	 oYiNxFXi/ICvPEuzWbeYmwKwnSb60APMyz9XiAwObCFDqAym94i4Z1oJtYGnR6pDPMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796643601;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=0Rtb6h7hHYcJuU5fNvsBNrzFi3GPccT34vYkf/2DptA=;
	b=WGF5gfnEZ+SMh2+GqwZqfRJJLfHBWEZld/vwH9Q6cna2rC5D1KVAO7EMfNwlKWqV7qKt
	 bQPbQZqrcD4RHJRnGL15igCEpFvVGTikIKKJB3LZrheNNNbICBUun029VfQNZTqQJU0S5
	 MdWcyT6Z/2X4IRF0SXYbsC63cY7RbZhu6O1O79pHlOT3p69+6q1NqXyQfni+dbzQ9+UjO
	 86DaWcTN/3sHPOqNb+XvQZbDwcyVJpdNdxjYTQ9im6JPDjpaoT7ylR4T/cQe8AFO/FKKq
	 tJIQIuzDMIxdbz43kU+P376nNsEaBHSKAyDT6DeQHGsIQxwidHm/G0Bn+932K+oaoig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=S9sa7j1o;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=T9e0vhtW;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0E7D606A690
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 11:40:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0E7D606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=S9sa7j1o;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=T9e0vhtW
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AQB7m1408789
	for <devicetree@vger.kernel.org>; Mon, 7 Dec 2026 11:39:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	0Rtb6h7hHYcJuU5fNvsBNrzFi3GPccT34vYkf/2DptA=; b=S9sa7j1oYN9fly39
	+j6yA5iGDcDlKqX8l5nfnaSh1P6Xr2l466C7zerNq4o3uL00vMFBs760umRWk70L
	c90LSBXb1jgvuT8ebnvE0VQ4bcWbRQ+ADsYJyAosCcLfDc5oaabnoZg+FKDVe+YS
	BiDtorJZ1IqUZdauQpC0bWqhwi3IVLMm4K1gbLdjHHXILiKwukUYbJiVnqVkdyGm
	puG0Y8C9yw+MWLyjp2hzGv03nmu81a+i98YZX3DkACJzoukSA+3fF508DspXcsTp
	w4wQ9DZHXJ7boJTOCU7dVogiLQav7XhulwAERg4sdce1IGxs0l3nreQZwFy3W1fH
	CZSi8w==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbnvya0u-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 11:39:59 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-93f1f1f2ecfso69756485a.3
        for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 03:39:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796643599; x=1797248399; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0Rtb6h7hHYcJuU5fNvsBNrzFi3GPccT34vYkf/2DptA=;
        b=T9e0vhtW2gW+/JX+VBa/ibxVF7KnwmRift29qgvjZzobCCjVPmAdS1fv9b0bMHQqAK
         +hfDamYoAeQ74PDKzouhVQRQiLsGz2ToCjxAV5BVwVyrsBWsVGSWPzI43W0uUu0yUg4u
         uM0PPfYzF5GKDaHg0bqGLFsepWJuiQJJA0sBIk5++EacFZ+2EI11CEucU/xmHheHlx/J
         EKLjyN2dRy9HfY2hfkYBZEmEZeii4LZubTYbSdxlXEh0dRBSZjjq1D6MokJ5iEujtZFg
         9uqJExR14gu6XDpo/V17JEK1FzgVuhzyZOezCymZr/Hf1+2jg9jl5UeJRoHGNghVQiUE
         mOUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796643599; x=1797248399;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0Rtb6h7hHYcJuU5fNvsBNrzFi3GPccT34vYkf/2DptA=;
        b=rYsf/KhJqDZH0rNg3r90hISqCudVY9F5T3LhqmcjvFRxcZnHTe9zHCwcWZNlnrG34u
         v/+BEkjslXk3DFaAvJKDslSwavFzxFGNdU25gWDsluQjOxLWzosSNfFIy1gR9e9L8J/n
         KpJGV7KRaDg4dx8cB4IPzaGzg8/rmo1M4WTSLEcPpIpdrClOSjUW6VfmkYx0RtA+trZY
         pqlf162QZbXJgLqP95lvHRWN8vTjsRuGLURH4+gomoF/fUEM9+acC/2P5zL+A6iLz+gE
         jh95llap8zxLAGQT002Hh3LB+5aCAILKZBgfPfVps2iquL2OF8nAIS+DeUgJxY0hy7zB
         H1Xw==
X-Forwarded-Encrypted: i=1; AL+hErFcCEW+LEyQ3zTTXg6jvXiWi6LeKiB1H9jl3K5o99S+72MExJPoxPiDaCQp/iit4GnmI9774ZJWYHXH@vger.kernel.org
X-Gm-Message-State: APuU4Z+EUh2JQKh3xBXWVMnBirnFIxbimDTXrF9uSWtBGKL+Fog8j+vY
	itTianL8wqGp1gh8dHxQW2/jcTz7VVxJE5HKA4aioECVNdQOHAiCwpDZHxV8afd4c4QL65x/nm7
	LyZQm+3SRkG3mLVMO+3ZvRbQcs8OaWWptjN9dRVjVpnqA4V4TcAhNx6UfrmaEGqLb
X-Gm-Gg: AZFdTZcBdIbpNyh1HH6mrUBSU2Rbg1MlcrS9AH/uvreHQ/0wAuupA7flodAlit1WxWq
	vnK4/8bIFDS5Lcv0kEHwpT5kyFbP3vedLYA7jcg0ayZwdNCNQEBKmHGTB7M7GZt+GgXw+FyEJht
	tlow3wXLy4gngUAVrvdJO7BtOM3qPGnWJ3jwYGEcZxCZ2kp7RnH9AD5qAWTS6m9YWKCd8VmKzge
	B9O0ugJXY2RExSBTifgXf+5+7/75y7D8aeD+IrpYFvJ5v+nc6EZDy1Iyal1mYxkPyODzaxMNQ4h
	5ratFv09+PhXGw3v+TZZAhSfyQ+REjLWtClbNTrzXi67eSS101ibqDbc/J1OMxHxbEuoYkg6Idu
	TV8W7Ndc48lTPEiUA5jxmyIbSMni3AMfzzTnx6wsTy+8kJvnkwmYXwUJSyn64EZZV9MsG9Q==
X-Received: by 2002:a05:622a:e614:10b0:55c:3b7a:3cb2 with SMTP id d75a77b69052e-55e46018f5bmr102762571cf.2.1796643598751;
        Mon, 07 Dec 2026 03:39:58 -0800 (PST)
X-Received: by 2002:a05:622a:e614:10b0:55c:3b7a:3cb2 with SMTP id d75a77b69052e-55e46018f5bmr102762271cf.2.1796643598314;
        Mon, 07 Dec 2026 03:39:58 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b37fd40sm422280866b.20.2026.12.07.03.39.56
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 03:39:57 -0800 (PST)
Message-ID: <dc9f7c05-f82c-4691-b8cf-a6d12d106a40@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 12:39:55 +0100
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
Subject: Re: [PATCH 2/3] arm64: dts: qcom: sm8150: Add BWMON nodes
To: Val Packett <val@packett.cool>, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, Georgi Djakov <djakov@kernel.org>,
        linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org,
        devicetree@vger.kernel.org
References: <20261207090656.158494-1-val@packett.cool>
 <20261207090656.158494-3-val@packett.cool>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261207090656.158494-3-val@packett.cool>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: jJOjaR-O6KflsEHOBH2czV-CopgTW3Ys
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAzNiBTYWx0ZWRfXxstyj8fK1hjB
 JzMi3GYf+l6d/gXtVB8KwXHkt+jTphMT8JpLJI11s4wejZWnpMs0661ciq3eXUWe6Kd4TgsoP6u
 eg7k6tPOT/mhApGPi16tpwjm2s7UEnh/znrvJ7bjCXMtpBuDlJaxF7zeKFjqo428GuiKOGlLIrW
 B2HayVwBc76JuNbq2bVzPeUphR+JR10Ec6xd44tyWEegIsFvRoVtDDc+ZWLinjcWSN1Gb3uaPqC
 rGsPRWDq+RrwjoEYWHxepU3SbtO43pRTjrMoMdT9qJW5dVHJWA7juFjzbbf+xK3e4AqGLxyi6rM
 iaVq8bUBNimDlPUYkQW5adP1jQzMQiSMFa+qiAH3yCTHQZebWa+A7fDIrAtFsvfg5WjLcV83kMi
 qAF7+vkr2rJ0+5GvbSmo0bv6FTlEWEGyBZ2vH1RQe6ZtDgivE673ZDqH9YZnQ7ngNleXxLZjUpz
 8ZclHz2SoOD+wmLUzcg==
X-Authority-Analysis: v=2.4 cv=N5e8hG9B c=1 sm=1 tr=0 ts=6b169b0f cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=jTyTHdmRRXAO-zSSZMoA:9 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-ORIG-GUID: jJOjaR-O6KflsEHOBH2czV-CopgTW3Ys
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAzNiBTYWx0ZWRfX5Gf8yOFvs3Ol
 5q19s9Ioq6i18AUlO13l4iDb1qSk1vpq+e2IW98tdQw2dZpmAM16b5rEa7ulIX8k/mRKNW3I9z9
 P4/8G2CdeyfM4u2gPBR2MIAsp8DBF2I=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 suspectscore=0 adultscore=0
 priorityscore=1501 spamscore=0 malwarescore=0 bulkscore=0 clxscore=1015
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070036

On 12/7/26 10:06 AM, Val Packett wrote:
> Add the CPU and LLC BWMONs (skip the NPU ones for now) on sm8150.
> 
> The OPP table is derived from downstream sm8150.dtsi/sdmshrike.dtsi.
> 
> Signed-off-by: Val Packett <val@packett.cool>
> ---
> 
> Compile-tested only, Tested-by's appreciated.
> 
> Though since this exact thing (sm8150's table) works on sc8180x, I
> wouldn't expect it to fail on the actual sm8150 :)
> 
> ---
>  arch/arm64/boot/dts/qcom/sm8150.dtsi | 100 +++++++++++++++++++++++++++
>  1 file changed, 100 insertions(+)
> 
> diff --git a/arch/arm64/boot/dts/qcom/sm8150.dtsi b/arch/arm64/boot/dts/qcom/sm8150.dtsi
> index cef84fc3da3e..78f428ce74ff 100644
> --- a/arch/arm64/boot/dts/qcom/sm8150.dtsi
> +++ b/arch/arm64/boot/dts/qcom/sm8150.dtsi
> @@ -1831,6 +1831,106 @@ mmss_noc: interconnect@1740000 {
>  			qcom,bcm-voters = <&apps_bcm_voter>;
>  		};
>  
> +		pmu@90b6400 {

This needs re-sorting (also the llcc node)

The rest looks good

Konrad
