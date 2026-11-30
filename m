Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796040906;
	b=JF8pm3lUmqs9eOkv6cJ6uvEQPikT6WBvRJdC+YWekHUJJmmcjJl6XHzdoPqhoOacZZgV
	 hjUcw4+oeNyMZWDbwYAH162LkyniOhpuWP4d5gGOY9k3Bn5fX4/KILojoKvltHhign5Zm
	 RwkIkYjo6d5RnD/BuOq5nelZq2ji6fCc4w/GqPLipjTws6xpi830Q/M/JYt59oyFa+joN
	 is9ZpTp+dZMvY3GQ6FXs4xlmsFr6PuEGRbLY73bQ8JIQI4rvbjqGqNwZfCr4pUuojg3Rr
	 QSRV+RLmrjcgOVSLbWtk1BzL9txMR0Hzw+jLMLdB6Ee8K2qtOOujqekFhhflYi7cxUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796040906;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=m+q3uNY91YmbAx1psii7E/JWbDeeIBC52SSdYbV0Sb0=;
	b=FaE5nEaXc6DsVn8Xgzhhpp/3/EObEnMvWQ6eZhJIyw1ClmgQBg1fxJKO1h0bp2MY3VwU
	 xn+BnWu3Oq2FoO20sRoJon19eIyQ8skDEDiGyOkMFpido316voBTslMkeEWLY1IXL59VP
	 ZagAe/n80GihvdNPLROIMSpeDjGiVCJTz9BMuiMFxNPHDas3Ejc2769y1bNnSz+loOASv
	 amC3XOjWiK8nEdnmOlov2aEIAgKBA/M3RmhAJxTiIlNUildVJoGxkYZxkdIzcoJFWQHQM
	 t8Nr7J+N10aAeG8yeHEUqWVQC4HbAhVH8qPI23w8qD3GNxnNfUkZBPELuiSaBfo8daQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JecmMcUy;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ImMFSao2;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6DEB606A329
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 12:15:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6DEB606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JecmMcUy;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ImMFSao2
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9UuT8576127
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 12:15:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	m+q3uNY91YmbAx1psii7E/JWbDeeIBC52SSdYbV0Sb0=; b=JecmMcUynFO7Ss7n
	o6IvllT4xzNqWMC34kMdemrhDtJXqwJjm4II7xf3MqHgGL1oovCksjc76NQoE0R0
	u5WtGWi8c9d1JYRm+ZvKgMtppN7MdAXDy/QI8PiTWPsgdxXpnz+o0rA01yi0260v
	ZY7A3L6eBLNC30mn6utlBzTHaTfWmpaWw7kwQy742weilrn13erUDDnKwqBTRNLe
	WqmhYcnAdcJXvJcCbT5nEgQDLugwKjZc1gV5vtcHnbJuw5N5PhT7PSxIdejINsNh
	qYLu8KCQphj6s1O+H32ux8IygEBr9iqaAqvrgx588MOsz2gg7zL2OC7+tOmKZlSn
	47aNNQ==
Received: from mail-ua1-f71.google.com (mail-ua1-f71.google.com [209.85.222.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j94jrh68d-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 12:15:04 +0000 (GMT)
Received: by mail-ua1-f71.google.com with SMTP id a1e0cc1a2514c-99e18abec80so171361241.3
        for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 04:15:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796040903; x=1796645703; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=m+q3uNY91YmbAx1psii7E/JWbDeeIBC52SSdYbV0Sb0=;
        b=ImMFSao2LYoqT804fIsseR8ABfXkuHq0b6tEuWQEYD3xHBYLslKp23UiaQHwe1WTdw
         WJzEDh1anVK3kGbkouZSs6eG3dWy3RLhDGBCUCf9ci89fmXzH9ONwkRDnwnta2izW3hu
         P2/ht7qu+2WzzTZz6kcSiBghvvAHwaSIogkuGpwxn/Y+ogQ4JQwJbVzn3TiHONzHSF9x
         bAhW0HsLTM8ZXBQu3zKF8GtajWqe8eWJKvnkptq8JvhgsMjWBVXj//WtKiZQ60jd86js
         CBStKUvzCXyiAnx2mD9OEQDaT1nlpWUbZL56r1w8ovnA/sCtUCdekEVZECjf+gk0RyRO
         nPKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796040903; x=1796645703;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=m+q3uNY91YmbAx1psii7E/JWbDeeIBC52SSdYbV0Sb0=;
        b=jROFGYoiK6BQAiDU8stWmm3oNH1SZ2u3WW76hblDnwV8RkqwMPo+UOV8fGOeNJpyXP
         PLhguJ2XwixDHCTnN9ARDJW8AaC/mqOmBbcF1ridDH8BQvbOl+3JpnBg0uco8Ee1ov1k
         uLQgFgbonXN4uh4RGHzdaWYOKF0mlHAOK6xv2a4vD7MGe5EneMQ6LU/epHeAF3gS1DZS
         2KaAq3BTEuE72HnvxEfj3DkXagS6+rcVDOTGvXAQDRxv0L/ebYfEsRQln256yUQ6DPqu
         tfRdYv7CsHBcU852DixAGAjVXOyglaC1WzqM5vKcvGlj/R4e7olfPSSZ5QSY/myzK6uQ
         n4OA==
X-Forwarded-Encrypted: i=1; AL+hErE3ccJQgGg3+VV6uhaeN1MC5l708qhOcItNPbloFen36JYDTpxFMvLRy0cZKqk0zBQ7Rw7115qDN5Ka@vger.kernel.org
X-Gm-Message-State: APuU4Z9x+Jf5AkdUQp4rYzhwJJ+UiX+g7qcs0U8CI7PfoOYpTKgi4qbL
	kKl7gtLuUUQv0PfSZuq3aOiAG7PdNq+cfue74SCDHsJxG0aY2Ahpn8vtQmrBkTZpo0zXhkaoVtI
	jHOMGbHmA77zDCHCLJIGvpquOTXEmHlHnJ6aID/K4Sm+EyZSWFC90TRZDCus8FmqM
X-Gm-Gg: AZFdTZe/uigGTTc+3JNcIBEqha+/eSGmaxqaJRcyYTpidzJ3AjgBe3bK+cp/0BXaaGL
	2wWQHtm7rvQQkN1+k3iQeLHGgz8u74gUJCsLiR/u6Xk/uKiEmPjtdvQDiMXwtO3T7V0Haf9Rp8G
	P0+TqadgX/S1nIn5ZKwjgroEVjPztNaG/IP8l4QIoxx/QQNRdEYN7yQHRJlLNPBlRKI7X4LchIz
	7p93qbwen4CjO4rznWym9hrj7EzlJtRM66984soy0IUApp6AAbXa8VJgnp8FwAAhetdktwxgDhn
	Hs2x3QKA+QDcZoIQC0CQ+5yzzZmucH873OiRSMKxCtLqtOdq0uXIBm4i8a0z7l8TCtuay+fP6s7
	BcQ5Jigd3zpxiQK4A/vM9Uqko5DAQ78EQaCQRNlaNhNdjc9vgnWFfnCBZwj3aUpExo1QD71g=
X-Received: by 2002:a05:6122:8495:b0:5ce:23fe:84d8 with SMTP id 71dfb90a1353d-5ee8ad0e69dmr19881792e0c.0.1796040903073;
        Mon, 30 Nov 2026 04:15:03 -0800 (PST)
X-Received: by 2002:a05:6122:8495:b0:5ce:23fe:84d8 with SMTP id 71dfb90a1353d-5ee8ad0e69dmr19881755e0c.0.1796040902627;
        Mon, 30 Nov 2026 04:15:02 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513aec3c60sm1119948866b.50.2026.11.30.04.15.00
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 04:15:01 -0800 (PST)
Message-ID: <3bc1a018-2456-4b93-a16d-9d256a217f4b@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 13:14:59 +0100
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
Subject: Re: [PATCH v3 2/5] arm64: dts: qcom: nord: Add gpr node
To: Shawn Guo <shengchao.guo@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>,
        Zhangfei Gao <zhangfei.gao@oss.qualcomm.com>,
        Bartosz Golaszewski <brgl@kernel.org>, devicetree@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        Abel Vesa <abel.vesa@oss.qualcomm.com>,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
References: <20261111073121.3707030-1-shengchao.guo@oss.qualcomm.com>
 <20261111073121.3707030-3-shengchao.guo@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261111073121.3707030-3-shengchao.guo@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA0OCBTYWx0ZWRfXzIZU53u9cxFA
 /seq5ft197IkZ1IAyvCSws+z4oSnuoRju6SUmF/uSSy0PN/hd3U2EWCg6D3m7XA+mMpKe5pNxY2
 s9M+WgNvbcKiAQU0mztDQNpF2zbAjASw/wy2Oxex9Z5PL8y6KH85xyJqr8s4tmEse2L0xmlRtJi
 u9PfPnSiir/HJw/2vwMJJI2tXQsBqKW9Ejf4IYmVHIgQKek1XVQzK7sCR7PdX8SKW4XnW7+rBFJ
 YBFD566B586EwYL2sGCH90BAZuGqwm0JxcK5zH8Q74GiblVyo1r0wfRQuKpbLi4WBykxZZ5f//I
 cSvI8f54G2dN62MaqRT+ujtz9Wy76CGndN7My6XAmo34Z99cGrgRsmCdKevYE8XC6j035c61hOO
 Pe6zxD657IjEqkFSq8CjSESGtih9z1CLsLja9ozlTl8RnhW3DgNfSMOW6rLGCAuyZxs3+ovM8aL
 ucCeP0AYZyBvueAcFfw==
X-Proofpoint-ORIG-GUID: vU9q5wUjjXU-eja4H0Y0McZeS9FtxN3_
X-Proofpoint-GUID: vU9q5wUjjXU-eja4H0Y0McZeS9FtxN3_
X-Authority-Analysis: v=2.4 cv=NepzRGD4 c=1 sm=1 tr=0 ts=6b0d68c8 cx=c_pps
 a=KB4UBwrhAZV1kjiGHFQexw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=iSz2WJSI46T3I7h2rz4A:9 a=QEXdDO2ut3YA:10
 a=o1xkdb1NAhiiM49bd1HK:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA0OCBTYWx0ZWRfX9xCfoUgWZAkp
 VQxI8ax8PF43OQ9gkMUJid47kzJ9V2IlcrqLwr3KcvutcF+FIXq0ztCGHJx9VOvGrMBA/CvUGPB
 WVT145UxC3ENl8U8FtXekd8KyWBjGnE=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 malwarescore=0 phishscore=0
 priorityscore=1501 suspectscore=0 clxscore=1015 adultscore=0 spamscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300048

On 11/11/26 8:31 AM, Shawn Guo wrote:
> From: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>
> 
> Add the GPR (Generic Packet Router) node to the Nord SoC DTSI along
> with the APM (Audio Process Manager) and PRM (Proxy Resource Manager)
> audio services. These nodes are required by the Q6APM audio stack to
> route audio packets between the application processor and the DSP.
> 
> Signed-off-by: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>
> Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
> Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
> Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
