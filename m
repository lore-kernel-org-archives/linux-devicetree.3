Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796980695;
	b=4vsmQIQg58q90ACl5AI42VoFjrWboMZLmaI2azvh5e46pU1gTpxiHAoMg5ggDDiaGS3l
	 /r0lZ9ANnO1iwucqJVBvjZF2Ruzg3lVMec6KWio+j6+2tcrkqSzor9CDZ5KITPCsFE98x
	 XMJFrgae7Z4EYjHdyi+ooCij6glKhkWfdkKoAgHX0XozMHgFBQ5xdQUXt0hfkAZ4hVjQH
	 N7sULutfPyBXBYfKceSaPiSMyOKbWhQ1KuRfCUmmDmxc4Ju1HRh/oFLJ07+iUZVaohvsa
	 LFqfNFiXagB1N/HWjMhD6bQUKbgOOEjByI/jQZy/mvba4aqwhXEZJl/zXGG0+zvY9GA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796980695;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=TQ6ScvpC3IhsZRUTAjGTLS04gXjiBnIpiG4osFEp/qg=;
	b=3u//FHRwPIOQnK+FWhu+O7F+T/rmeq+Yz1HN+BXe5ueMKfk14hgpQdkNYPoWUOp7g3sL
	 +N4tl4UYF4bUQUpLIoYp/x/UZrPuNA8xRUSulrXt48Dum+kLeDzoyJNkmkCKs179K+Tsy
	 qOomL2bkA2yLMV2D1Zk4IvwgmyMEbPtvEnKrYXAeQd6UjJm01tCCCvwHoay7mRfjWQx2q
	 u06Gv6gGYVCCJ5zVMHuR+toVC44AhGqA4w/jYRgxSHIKU+t8M4H6yNdj3zjqOcJ2z8Xkq
	 yzKF2MQJAcLnFT7BJbwozagmbveTVDxIBKDZPhxFD6jbmhvvGwppjB8MRnuVGAI4D6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=klB6gXUb;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QgfSHtWP;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7DC8606A31D
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 09:18:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7DC8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=klB6gXUb;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QgfSHtWP
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pRI93405958
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 09:18:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	TQ6ScvpC3IhsZRUTAjGTLS04gXjiBnIpiG4osFEp/qg=; b=klB6gXUbwjWNCR6P
	vE/5cMKU1G06J3/upaoTUwEfclx5B3IstC28WgH+T9dboySTo9HYKF3PBD2fFBfu
	P+TRrunnUL3Ayg/JrUTmp+9Hc8PkgivdG1i91dQ1suhfeUc/6Xkqea/ELlp0AzF/
	CMQBzBURz5nx3IuxqR74xAoqbxOz03tXZOUzEu6QA1EzOMccd/sjQL6Xjs2IheEF
	SHUn/BE3+Y7ZYBFcuhFk8MRdYYAaOQ2XzHj6usAZfoCGEwxPvjoV+hiZYZfVvUCV
	oQ5UMMo4WEj0eJoU9lfz3Hx7iadmXC379iARyHZubW3WA/SA65wG5w/dGn9XdfQK
	9km+9A==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg5xb9uyg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 09:18:14 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-536540909e5so2092971cf.2
        for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 01:18:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796980692; x=1797585492; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TQ6ScvpC3IhsZRUTAjGTLS04gXjiBnIpiG4osFEp/qg=;
        b=QgfSHtWPL90GYlwGLFIE9dQ5wkddNITIehxplOBTBjMOZaItAkqABL6zMQkkTT6ZYt
         ELIHlZ8hqKlQ5Rp0+ZMTc1JprIJZPrLDWtIipW/gw1/7wQdz5KGA6f4OwSI9X/YYXjoL
         +QBS/ETAHg1HEpqTI6ofmBvy+poW13U7IwsPMHLWyqdCZw3abUIk/Quye9lzR0y/Pnf8
         SINq9HJfdHirndbbAaiI9Okne3j+BbcfuTw2DV5/E0MBg5QCC8mHUZM0PkmhMWWi2jYW
         vsNREYIKgS+XadznLE4FWbZzV+ZkzCXU2hUDhwTlFf7YQGu7jDi7eP/PgSLfKSnKUpuA
         6xKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796980692; x=1797585492;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TQ6ScvpC3IhsZRUTAjGTLS04gXjiBnIpiG4osFEp/qg=;
        b=Rn8ewdEQ5y2JdTvRnjsVL690M6Ly1J8XXc3xZxD82wxbeR8t8WxFF6GDPExqa15u6o
         S4iSTFHLvyZtnxxI9YHyRoltgm8tOFiASjW1j1n0iNN0Hs1dTAdmRK5WUJHTbp/go7AO
         mK6AqK4pMfn0WsCvOEZ7WmoRl9TU9rAiVIg6yk7HIM3Ytc7BKZc5T5z+PEh59Q2XUTyk
         XThoN1R3Q/5+gdmdSHq5ap/s9boTrQiE6hQdTr53rzwsaY0zQxmRvCElHpzXymWMMnVg
         SlExS8r/w1sFHAzHinGxbsbK1nzBWt3tW7r+znLC3N65Q2HyaVXFGkXD1RZbbfoEcjZ4
         MsEA==
X-Forwarded-Encrypted: i=1; AL+hErG/FzCmjhEB4xPRatEdpGtA3HtTGXhThQtDvwvPjtO3X0gKO0s/qzIhsgeCCaADAJG/IOo1dK4rBz8B@vger.kernel.org
X-Gm-Message-State: APuU4Z+CZr6ed+0J0ep23jABp5cZK0Kv9WmT2hVxTxjYJ8Rb0IHuCUKI
	BlLDYM8dOYT/50dc42aVjXQDN+D7vMV82tq+1aeuYTjikEJBUx7hfXMYHqpc3zpmjh/Im4zjuLn
	LvmiWiThtYSWlZrhcoAB4yzTnSAyPBn76TJsW5mIfBVKJgtTP18JPSUjJ0SCvKuSsH3DfnaDG
X-Gm-Gg: AZFdTZcGEdyzdrK+uHtEE/yHDsUM2b9s1DXo7KjX9DJde2Hq9jHENtRmVGE9LDzpKVr
	yu/QKpi9h2mtBUjcAo6gIVZn+mYy9m06fZ2OPp2sTrUYQBxLLkm3p96MJ9dIlQduReEQP4JX5Lb
	egShLgt7xua2ZVQE0F5OfjmLyy6OUOwRa82Q+7LNXW++CsiY9M9Qc43vLBvUAya21jP7G1NSH2O
	JSpP0XnKzL4Ra49Bfa9EnSdqEgjYOtqkfKIc/gIUFKxE4aNaRmgCDzVlr+luu3P+YsHf4HTWocE
	u+jWavEVn1ot25yMgsn9Mquqiq6eYfLzWjlJsON7YjQXneTTovccuUcGnhbXc5t7XaR9dWti5Os
	vNSUv8ziqSYhN+krNqPvRWsqI+0ArGexZ4P3C/oM5K/KvCjRh5iJZqSriG4+Nr4cdQE/3CkI=
X-Received: by 2002:ac8:5693:0:b0:54b:18a5:ce08 with SMTP id d75a77b69052e-55e98e68173mr39939421cf.0.1796980692184;
        Fri, 11 Dec 2026 01:18:12 -0800 (PST)
X-Received: by 2002:ac8:5693:0:b0:54b:18a5:ce08 with SMTP id d75a77b69052e-55e98e68173mr39939031cf.0.1796980691587;
        Fri, 11 Dec 2026 01:18:11 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0bc65e6sm59603566b.72.2026.12.11.01.18.09
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 01:18:10 -0800 (PST)
Message-ID: <3c0d60e0-b604-49fe-80df-d9315f768fb7@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 10:18:08 +0100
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
Subject: Re: [PATCH] arm64: dts: qcom: milos-fairphone-fp6: Enable GPU
To: Luca Weiss <luca.weiss@fairphone.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org
References: <20261211-fp6-gpu-v1-1-2059105a9356@fairphone.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261211-fp6-gpu-v1-1-2059105a9356@fairphone.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: ofKWS5HXO29Mq20SWTBrD80CPJeOZFRN
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAzNiBTYWx0ZWRfXwPjWdygDfmXg
 RFyLBqek1lGUKxsj0ZjQLISeLYJ226AePFx45jpWKO1qiZYMwYlZ+1I9Ae5InpD+/17eCGGkyuc
 XrAu6PS7wJ66OpN5wonq9RxRooB6119cW67C/y6RTvxNK+YmJ762RLvesQP3yzsp8nDZ5r31EQx
 hSJfGkUXh4uu9c6haum6ABPvlt3UFROOp9p/3Pmuae6wiLzJTVQX3d2IShEIowLgBaNON3Unjj2
 eyaThHpvx0Lo7W+RJUE6FsodfO6dymyPqOLhcent423WiCvJCzo4mQMnsY7qOHN0uRpgE63oEjw
 MwMt2OI6LYl+kbohDGHX/wIQfqtnt+05WDimNTkrh0tKGFT4lT8FUAzfr7TBGdr1hHkgTng06OD
 R4juuP/0dQinfR79flH0UKictb2qaocmQWLkv1x//fPAXge5BxEdkRTU4B3RcxAGX5xuQKm8h1Q
 fkHlwhAArJ6bSSJGY1g==
X-Proofpoint-GUID: ofKWS5HXO29Mq20SWTBrD80CPJeOZFRN
X-Authority-Analysis: v=2.4 cv=LLPz05W9 c=1 sm=1 tr=0 ts=6b1bbfd6 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=6H0WHjuAAAAA:8 a=EUspDBNiAAAA:8 a=HTkqJST8Z-aRQ7syjMoA:9 a=QEXdDO2ut3YA:10
 a=AYr37p2UDEkA:10 a=a_PwQJl-kcHnX1M80qC6:22 a=Soq9LBFxuPC4vsCAQt-j:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAzNiBTYWx0ZWRfX6lx82N4ofFbl
 Gs+JKVDsxhVWUcDBo0yFphGCUGDETdf4c4rAQmU+R6ovACbgS1VSjONVM9F74WYTtQK1rbun/d1
 sox5apIo8CcADQDfEi+fFzrVFpXzSws=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 lowpriorityscore=0 adultscore=0 malwarescore=0 suspectscore=0
 priorityscore=1501 phishscore=0 impostorscore=0 spamscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110036

On 12/11/26 10:02 AM, Luca Weiss wrote:
> Configure the path for the zap shader firmware and enable the GPU.
> 
> Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
