Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796040927;
	b=44jG0t+NGQdnj5p6LmrOU47h5cyK34xLssxpCVrtnvoWGI8vLk0vRunGwy524k8vo84z
	 8Uj6WDCXHFul4QdPkg4lXbB85CWI3t8YZr8AMjKjWGydn4bNGjoFf+rrm11z1gDH9qSAE
	 znXqz7BD18f2y42lBP+3YWuUS94yKJlM654TNSqCUvh+bLUojZpEgyK9h1u56KXssEbYL
	 4uiv1642OEgKXAUi707EnEMfGFrFB3PJim6UighpcoKsg6y0lqFoAtaNFOFhftYBsZAG1
	 OD9EBLQIj8xibpC9PUcsbROxUd2g2xfBoM9yiOSKXNUtKlsZr//vJNhapXl26/4KmgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796040927;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=E1tWCrUdC6cK8DkX0llTMWAudV8CcL+AMxcq1u+8FLw=;
	b=IorureGDuaA5utWa0JwuENCAg/TIL2Vjk5Oh66/2InNUiwjL+IHUNTmWswbmRE5ccjvr
	 AY4V8qX1rtyp1n7GZCYLkXh1yBKn09wGula40u074LbFIgfmlg/C1Kl31oVgvGMPmlL4q
	 oW2RVm+mNciUR+g29/wPuMC+Ia7BWv6KCOyd7qFpjmAgzwExeav41COHMdM2DyQ+O2GwE
	 lYwWodv26tM9wKW7rrhiD3Z1ZbgmoL4WtOU3VbqcI7jpzaz9IVvsbdN9XHjpDXYENPTYv
	 XwpRgBnDHFNoDKgo+VUbdfQ8/lzcHcxFFkS6xNJl9rDHiHJBgaIDPZia1SLYENfJnKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pcB9oJ05;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VA7rT3NK;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5864606A327
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 12:15:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5864606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pcB9oJ05;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VA7rT3NK
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUB4c2F3431577
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 12:15:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	E1tWCrUdC6cK8DkX0llTMWAudV8CcL+AMxcq1u+8FLw=; b=pcB9oJ05HPOKjSsz
	VQBNzJOrqgw6lQmjnDx9mLXbcmz1UHXFtiwaLNhTA18EKVFN8XYDv7iF9PDLZ+/e
	t3xzEGxt+VnxqrVxANPAFE/HzPFhxa8De14MO/5ApbI/xVquXWQM0oZ15yReo+/v
	l4vgmT89NMohhb00kCe29q37nW1m/D64j43TBPKh4Ppl6Tl2NQp18AgAr0fFo828
	pMxiLxXWbzMNaiQ2H+CugskWUyjF+P+qf1/spdyfnEgxSqCRq2+yhBFy8VKZO6hH
	sPfxXNBK55HhA3B/+39PN1dU+7QiryppTZC2uKSHyD8pRxExMm6B4qwlmJjYwyD9
	9ZUiHw==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j97xyg8r9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 12:15:25 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-550b1b21674so23241611cf.1
        for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 04:15:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796040924; x=1796645724; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=E1tWCrUdC6cK8DkX0llTMWAudV8CcL+AMxcq1u+8FLw=;
        b=VA7rT3NKL4qC4uVQSrNtqVWSDq+o4aoF21wNJyn+XMSuigMeru4udinc/Ysh5cMAo1
         wptG3hj2vLELYxwppQiEunB4ST2rNs2U/oTZ/7XUIqMzqbIpnY4jz+AHLfTLm1h37xO1
         ko+5tZ/yOO802gyM0HALNV5rbkPgR2fvGc5CwrNu/QZwg19KRabaAi8KJBofVyOJmQ38
         nhR3oLE7slNtscm5+rRAME9sgW7ksdWwwkzcxLGuvopB/R/XK7KcKUoSKmG4r0OmevZX
         oyHt5Wm7EfR/D8ZXTHcu9FEFC8mchxPlJKMOyDHaq4iVZQMVvudD9DP6NDxv9kj7zP2I
         kZkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796040924; x=1796645724;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=E1tWCrUdC6cK8DkX0llTMWAudV8CcL+AMxcq1u+8FLw=;
        b=TxweB2drYsr5ngKgzCCbW2hJdb25HYB75mJU+YgUCvPA2TX5NhDJ7oggu8K6PoXCo5
         nPY7CS4ijVqDPOn7u4zCDrgEgDHspWsdfXB/kAL6Kb+tOB+JRXjTXk8BiDjees9k6reC
         S+E93HwYCLQM833qZCA6Q+kTlsjJ5jEQZGxmJQNd/M2nRw0UL69MoecBqq3Py4QwQjoD
         esgxq0O9l4FHb29Sc9yyE5lr8X7fgrQhx+LRshuGhS6M8DSm+KHfUtXAmAUBVmzsnOAW
         cgcfy8aRz0G2wICnIBkb/MyYIuFVSys+FN+Q6IcKXvrzmFMf7njaJQVNLF0GlEX8dfik
         TAiw==
X-Forwarded-Encrypted: i=1; AL+hErEKPX8+qW1m/7PFnpQx8p95Oyg4ihKu1O1vWzPu0BAtWXrC2MvQ9DTVXfeG4zimeXYH3j8pDIjP7N/a@vger.kernel.org
X-Gm-Message-State: APuU4Z80maHk4vr+3RfDb0DiwFjY7egcytuEEXWoxXgAqYGOiD5HNXBB
	hlEI+uNFcXDKvuCGHO+UnlJax6pmfqBy0EFd05FBBB5xmQ2zKd0iNQnKwS4Deb28jtwwpu2W0Fi
	cdlWDNDDqOdYxzAsPLnHq00sfYmNu46Xd6DobxqAlTzlswzXodj1UUECwZYUbsd39
X-Gm-Gg: AZFdTZf7Epyt+YFxTUz8aWO+nF+czYu9WEvu+5j4nVjxv6uvcY/wuXS4MWyLp2/7+zB
	e8YKiYcnJPUwnnh68T2TCyrc6azXgbCBFk/7TB51UwatVm3ipYl6QG4qnYcefD8jbD9C35vkadq
	ymU5AwT1dN3Prp58czE53AyWkGiaEbQa36t6+DopNhKNwuCrcvUodlcwRjtLT4nxYefINe2Vyp2
	T5gYps6U3vbExnE1p5zyuc3322rLUZac1wS/heIrTQptAaaPtqonzOm1yTmlYn2+dBYL4vt94cX
	4tQACldMcVhbs+N512IdP1Wrltb2gEVq0dLipNM6+M7H7ND94l0OoigKLMoB+iiRo8Vhc7Rt77C
	plaDTgtspiEv6L3NRoY9nsBCfdTLqmMwIj8AgwcVW4jjY+WwCIdETrji7
X-Received: by 2002:a05:620a:8cd:b0:949:821d:98 with SMTP id af79cd13be357-949baa042abmr6077701285a.4.1796040924255;
        Mon, 30 Nov 2026 04:15:24 -0800 (PST)
X-Received: by 2002:a05:620a:8cd:b0:949:821d:98 with SMTP id af79cd13be357-949baa042abmr6077690885a.4.1796040923555;
        Mon, 30 Nov 2026 04:15:23 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ba36e355easm13667106a12.3.2026.11.30.04.15.21
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 04:15:22 -0800 (PST)
Message-ID: <d57f4f9f-4d49-460f-ac71-075616cfbd95@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 13:15:20 +0100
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
Subject: Re: [PATCH v4 1/1] arm64: dts: qcom: lemans: Add Vicharak Axon Pro
To: Ajit Singh <blfizzyy@gmail.com>, andersson@kernel.org
Cc: konradybcio@kernel.org, abelvesa@kernel.org, robh@kernel.org,
        krzk+dt@kernel.org, conor+dt@kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261126094818.77473-1-blfizzyy@gmail.com>
 <20261126094818.77473-2-blfizzyy@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261126094818.77473-2-blfizzyy@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA0OCBTYWx0ZWRfX8HO7FPOPQJX2
 Qz3L1PZcUqeGeAH7AhgX11tulZ6z8+lBvFh/CPUAql/XDCQvE6T7qnRRqLJyRFkaAOHdoAxm3ZH
 MijHRl60nDnzI5Vwrp2lcmBvk+l8HvZRBCEF7CkGReGgfjonVoya761hoFUpOBhAuTg3R9GFhuN
 +Ru30Fj5zHgyDcvU2EwOGowZtXG21ZwQkT10RO0d6lEf+u0hPlMNuC87iCwnMnI8ZUhO/9IXmhf
 e/xsy3LOhWCunjI37NIqQ6igi0nolOm660wdZo8tlKJklpm/tOrsIitJg2BImusHVe9EpnHkjMH
 BOpp8GgUN69LWotQdxYL/+63aSeAMCXPMKCQo7M18Qqtut393U0xpETcyEqoHubFGNMJ4XuTSTM
 MLOP24MA2Ifbjporxl7Mi4J5YkSG64u3eZOyX2OuH1ZORp3/ITBAeUtSYOGr57bqefnrSXME7TH
 1R9MPe4PwPVUnr84YbQ==
X-Proofpoint-ORIG-GUID: Cg9KOLVlwTlAaWpzzw2uzCXyA7J-0NPi
X-Authority-Analysis: v=2.4 cv=PscG/AM3 c=1 sm=1 tr=0 ts=6b0d68dd cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=cKkmK4qEGt6ZTDJnE6IA:9 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA0OCBTYWx0ZWRfX+BMAFBMviEI8
 Qn3IqgDW1EvkhCe/Nsgkerfxs34Im9EJXLhfkROajKsFLnYKfTEIxNVpwRdSUY5BhpZNEYBNq/5
 qZP0NoMvOHcqXekXZphFUWfNfFDpYaY=
X-Proofpoint-GUID: Cg9KOLVlwTlAaWpzzw2uzCXyA7J-0NPi
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 impostorscore=0 adultscore=0
 clxscore=1015 spamscore=0 suspectscore=0 phishscore=0 bulkscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300048

On 11/26/26 10:48 AM, Ajit Singh wrote:
> Add initial device tree support for the Vicharak Axon Pro SBC based on
> the Qualcomm QCS9075 SoC.
> 
> Enable the debug UART, UFS, USB 2.0 host, PCIe1 (NVMe), GPIO LEDs, GPU
> and DSPs.
> 
> Signed-off-by: Ajit Singh <blfizzyy@gmail.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
