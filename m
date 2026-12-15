Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797337137;
	b=xePOdZHd8yn11dKzAEeGjxmUq5EIdUbFfu2YW+23l4+3//im+narLhmV77IacY85/Zg9
	 XNmKldOnCjTN6mgqu6jODwJIWxertRNbpspUKvENWu1umsw6Jrzl6ybwxCoSc01MflxG7
	 algp4FjxSwj2xFQ3VVM0Gdr3Z0I+L3MvtC1JJJvJHNSBqR1MDznQzLyAB3vPg0B9YxtzF
	 c2aBYLaZNp4xaE04gqyLny7vAJr66Pl0ukyYCTO6mfdX2rvkR1eRh958FxMBMZnxFTNAJ
	 19MOgs8ePt0QCytQKWxEWiIaSwN0bBxN01wCIxzHU3oewoG/gXma57DnmIoC1iX24Xg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797337137;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=BBpDY9yZ7GKy3oRYBolSCyXQ3e9nilPGC9aR16HuPRE=;
	b=0xsqrKt2rO/MSn9BF8lTO4YsEoFpYVwIVyO9LrtCfi8+DkKbwX0zK5ubx8JJ+JCsGQtN
	 q43Xi6ci9C1WnSafBxFA94VuTBwh95l9dkIbuHheaqLLC5A4cQq23vRGUqWafCJjn9NxY
	 dOHV48IRAW+cRAvMpIuG7Ox7OwGC43k1BaMjevafv0UNRl4BLNGd/yppIR6jgOm/IbD16
	 Jcr/kx+9BDGIP65S6KWU37HrC2jmD3EAQdBTJ9VZBADECq/idI3aflMX7ViIPYVTEmy29
	 dJLbJOKu/nYUMDG8+X4znUwuOW6gHE28/FSOGyjzVhHn9NwyYIgz+kaZyuIVJThehZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AWTlnE3v;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=G2kpyU6c;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 574C3606A31D
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 12:18:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 574C3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AWTlnE3v;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=G2kpyU6c
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF8kTWr4125708
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 12:18:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	BBpDY9yZ7GKy3oRYBolSCyXQ3e9nilPGC9aR16HuPRE=; b=AWTlnE3vOKO1h8+4
	L8G/AZVu32KH1zgLIAHNLZGq8cXeop1umM4U1VoL1lxwUyTjZZtyr2BSNy0j1BSO
	EVMjkImqdXH8pF/5oyZg0C2L2JIUUqh8HKe91HqvIesRJk5xRM/HIBhrz3JC68Q/
	wWO29V9XrVz3xYiG2p680JYzd2xLX4zkewOKt1Xk6wKmrH5evmOlahc19LOzwFIN
	xrat9wjKCT+K9RaT+heUgjKtiF0AEzPAmcxxv7cBXTwPHvuzmOrOk+pAge1SsPkF
	Rs21z4KaZjusk9jgVRYyrIcVK6m0ubfmEan4PMklu1BWBMRUXIWBr1OhynWk48JL
	AtzHwQ==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjtuf2qpp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 12:18:56 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f0717e54b0so604695ad.0
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 04:18:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797337136; x=1797941936; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BBpDY9yZ7GKy3oRYBolSCyXQ3e9nilPGC9aR16HuPRE=;
        b=G2kpyU6chPo8ebAvhG5TQTd4zW0ULLN6WH5vhVVQ9yDx9nZYMI1vLTDTedJzMxhK8u
         +7FLd9Hahwz6Fb09gdrbCmm67K15pLjHQk1t7YAItl6uMF9w93r7S0nJSpu7WZcIiGvq
         gQYZ8eKQRl7CfBMqtswaaaBUeg8c+juSOlRcPUyCZb6J79bQ89O1S22L+/p7kUQcBz0j
         V35eSJIgUxMatkM38jooTQ477Q39G7p3JkOtCD/DImteYXPFPDrOF1NjBERJ543bur2n
         bwCTSTqRwmDU50FoVL4RrGKOABndov7EUUP/MQxSBHnIa4MHxRMfw54xwLkGKcOISh75
         hu0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797337136; x=1797941936;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BBpDY9yZ7GKy3oRYBolSCyXQ3e9nilPGC9aR16HuPRE=;
        b=wd1jWuNtTc3nuaWc9NyRdrjvj0y5Z7gB2ZMd92p3UdmBRRcsN9C1fJqK3Xqf5s2Jrd
         21AdqUzAkuNEofbUICTC8B72ScQl69XJ1oQDcLMzt55GyG4/etP1Rz3Xz3oBhxukMQ1Z
         5PlwPqzjFnzaso+fQdS0zL+/bKI8TW10sYGuetDa9VHGhbj7zx5WNf9/zbTumuPexwZz
         cymNA/2EoyY3Ht4Nb2ZaykPMTyKEpNbvwsedCSApvgf/e4Oby6bVegtI0Nk47aWxVIWZ
         hh5VcznWbEzooKlv8zlKLxmbs5+cg/iFbdT3oVpG1OIlC1kTZVz+PjM78/XmtwSNSNM9
         Zt7Q==
X-Forwarded-Encrypted: i=1; AL+hErEybqsFNF74uM0BT3Y5jWdKuu0DyucOnaND2qRNthYOPPNCjqbk5Qz9iXgIT7UcjBj+H47jxUu3m8ky@vger.kernel.org
X-Gm-Message-State: AB4q+uH/gq4WsG0Tp5s3A+0b+Qc+018aHFKfzwT7M9Sg0ufvcA3XPKwV
	8MGcvg6AtjxfGBvZu21qoZDcu9iPvqjSspwQNKrHDtaago/71sDD2/oF8f0WhxEoQolj2ZKtX4d
	GmlRCkULWQJflW6bRpSJs966QzJH3BkOtR/GaNrG9wHL+b2W/u6fP1bwC/ys9wE2D
X-Gm-Gg: AZFdTZfgL3Li9l1Osc+oQYOYD2ghKDFG+Nn4UL6MrCkmTXvaWl1G78WRIV+XEXhOIKA
	gGSmhof67djU4PkjS2VpM1Q824SUulPpAnt5LHXKwCh8vR5iAdGKMYmGQvbmxjcZ5pQ8leoYjhn
	4w1EmJC7sxFHbUPXravgzkLam4A+L2JAO3XaoaPFjVmE+zPmb6fHiId8axb5uLM/DyNxnxqg42j
	/9wZDT4O+aXBkPbQh5RI5VntKiN8aQmz7VyzpLNh0NBfXAoahjMqPxnVe1y9yV86eBvCiATHYW1
	hW7ZX7g79qAUciiQMxC1EE6hKbddmD4VzChQOi71LVUzMtQyegpAUWg51p4MWTXS9plKxq2xjq2
	4Cos/TT7ADR51K5NhR3am+hJTSVow/kj69fLoziHJlW0evlvXk03BbGk3EoFglBelAoX/Yf4dS7
	U46gpMA7jVFNFTiVarb/9FvjLx1JmnTheAVXqIfr6A9F6e3v1Ml1s3BIQZhIA42OBTsw==
X-Received: by 2002:a17:90b:4a46:b0:3b0:abb7:3fdc with SMTP id 98e67ed59e1d1-3b8ea01166emr7896294a91.60.1797337135438;
        Tue, 15 Dec 2026 04:18:55 -0800 (PST)
X-Received: by 2002:a17:90b:4a46:b0:3b0:abb7:3fdc with SMTP id 98e67ed59e1d1-3b8ea01166emr7896254a91.60.1797337134891;
        Tue, 15 Dec 2026 04:18:54 -0800 (PST)
Received: from [10.79.117.95] (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9352ef7e7sm4013036a91.13.2026.12.15.04.18.50
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 04:18:54 -0800 (PST)
Message-ID: <af21b2a5-dca4-4ddb-97be-233a324084f6@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 17:48:49 +0530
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
Subject: Re: [PATCH 2/2] clk: qcom: tcsrcc-seca: rename the compatible to
 qcom,seca-tcsrcc
To: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Tyler Baker <tyler.baker@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org
References: <20261215-seca-tcsrcc-fix-name-v1-0-a2106e51f378@oss.qualcomm.com>
 <20261215-seca-tcsrcc-fix-name-v1-2-a2106e51f378@oss.qualcomm.com>
Content-Language: en-US
From: Pankaj Patil <pankaj.patil@oss.qualcomm.com>
In-Reply-To: <20261215-seca-tcsrcc-fix-name-v1-2-a2106e51f378@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=cuoOAF4i c=1 sm=1 tr=0 ts=6b213030 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=IgCXStm6BVK3_8f6X38A:9 a=QEXdDO2ut3YA:10
 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-GUID: su9kBfU-t4Lq8zki7Cvi1lSkBCkFNulu
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0OCBTYWx0ZWRfX4g/k9Bnphsjt
 7wyHMWFHOTIp1ByVaB5l/GLupwuilFk4SoUP4l4lPpbOJcEIDpDCCyPhZ4Jwshd806YDDmY+N2F
 i6eCKWTh5UI+rRF4Triwl0cBIBRDexVJgF95QEBkTddKfq7XAKLPXUIytMkAT0yiM8d7IIzDvvD
 O02tcYT32GNAce+voFe48ZAvRVMAjoz3AP+ta+xnMfOJ42BKsPns2J45m0VlSOUPfjlT6quXjE0
 3qqYyEnO7rDWMbrEoFyaAB0FbF5u7eGbbxxfflUGUVMhQsrVPDjXa+ncSCmt+yZ+jHvbWemzn/4
 pvtxi9bLxJbBHNWt+0vcpVwW5crzSXvzF/vA2TFlZZAgTntK1J8hZCEBfQ68m8SOLw8QiQL045W
 TI4C5/veG89tpmMxrVGDS5G5LDxIaKMn1lvKNBcmR3GVoyjplGlik2ILLi7itksMqLbT8lSIQ77
 9X69PmIzRwpCRA6TG0A==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0OCBTYWx0ZWRfX9/d4j1u9P6Yk
 2MZK/n5K4igM6g8p8D5T1IodZ44jY4MLdi7uoWp9jQVHf0DVhf5KJlvK3pWV8bhMQlj80XMS4w3
 g5qxOBUAYpKwZOx2po+H0yxsmwIzQUw=
X-Proofpoint-ORIG-GUID: su9kBfU-t4Lq8zki7Cvi1lSkBCkFNulu
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 adultscore=0 bulkscore=0 malwarescore=0
 lowpriorityscore=0 spamscore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150048

On 12/15/2026 2:17 PM, Bartosz Golaszewski wrote:
> The binding now uses qcom,seca-tcsrcc for the TCSR clock controller,
> the same as qcom,nord-tcsrcc on Nord. Update the driver to match.
> 
> Fixes: a222eaf811c9 ("clk: qcom: add the TCSR Clock Controller for Seca")
> Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
> ---
>  drivers/clk/qcom/tcsrcc-seca.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/drivers/clk/qcom/tcsrcc-seca.c b/drivers/clk/qcom/tcsrcc-seca.c
> index f24d9d2aad69df7fc89e43fb35426ebd3493bc1b..d9b23ead16978653c3852e76cbddcb800ec8d82c 100644
> --- a/drivers/clk/qcom/tcsrcc-seca.c
> +++ b/drivers/clk/qcom/tcsrcc-seca.c
> @@ -121,7 +121,7 @@ static const struct qcom_clk_ref_desc * const tcsr_cc_seca_clk_descs[] = {
>  };
>  
>  static const struct of_device_id tcsr_cc_seca_match_table[] = {
> -	{ .compatible = "qcom,seca-tcsr" },
> +	{ .compatible = "qcom,seca-tcsrcc" },
>  	{ }
>  };
>  MODULE_DEVICE_TABLE(of, tcsr_cc_seca_match_table);
> 

Reviewed-by: Pankaj Patil <pankaj.patil@oss.qualcomm.com>
