Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797431287;
	b=FGqnx+3LLVTwBEy96TEHBl2bQbA6BVjqIwGmfZztU8f7f9y8UycxnILiv9PCWAaJL4Ch
	 /Odw8FK0ltO9g4sOcsHueyS7elwM/sWOor2+Qnc0V5v81oFYj2dStXWeJDWIPttmEEpqw
	 S2/VYgAfVmSdSqiC2CV1AO8GKgN7ZpBs/hLR1yZ17VCrZ5ebyai+xmjZfIg7d23VBAIa/
	 X1dawLcu8xjkIc3Hh2vUneb4c4C9MRRDObFfcAYK7OrDESj59/puSShI8Tjr8ZnKS0acm
	 O3nDPhAQAt3rybqG5vEz0Cyk1OhW4EMIZsITjDzOm+YE49fSMcBBVdOOhQh1Ll04w0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797431287;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=3OZutSa/4Bofi7ks6eQD3J8I65WhI6iSjFPun50pgD4=;
	b=Ed8tE/1uKmBSF1kLQteyz2wN/FazskUufKhrWMM0kGC7DDXgQGpucbZ5GhdohA+cpPwK
	 bnorozLyR2xn3RfpwY7dCAEJnVZL5aNx2Yf5W+3JE9YXuxnykQvUilV4TgHNIdmEXAS7Y
	 C/fQr4e4FgTYlfd3GE7YcAyiTwioDCAxFvd6xZqeltitZA+p8sOkeM1LnX4WjvG8413D5
	 uROb4Ih9CECFP4MF/4LbDpnEBnBANImRCQOjEjSy25dKwnI45xXCggcvhJpW85IrjTNWz
	 271nGT+R5uSqBfMa+1CchQk4SyU6wm3TI5tARkpdvixaBvEcel9UYjmdbMQZAIsJDtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cZVbGN+n;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Hf2Xh3zh;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 189C2606A324
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 14:28:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 189C2606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cZVbGN+n;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Hf2Xh3zh
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGEHTKW2686180
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 14:28:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	3OZutSa/4Bofi7ks6eQD3J8I65WhI6iSjFPun50pgD4=; b=cZVbGN+nyR5QZceM
	atUrqJg8qsKoTASe/LOnOtkSYLZYHnGan6TvqjAPBOOFQkAJJX7KSCghazzlmqY7
	emYO+nUKgf6Z3oLDtaIFA68y/uXieGLoS5s4FodesfmrL8pyYGCRVuy3r+O6ZYHa
	r5SzKu/3gVmj3/W08kd9UI3NimLJR+G1Oe7ttsdToUfBhvdYPAteGhjvz3AfW35l
	J38X3w8nvu2U7pzbH1mpuPoR3YH8McLlRN9S0qHlUIUu0IfW/WEUxsMbVaBKIOg6
	Meg8C8kRFV5Lwrbb4iQ314AGHU5qVy2sTYdhqREv4Pt5W6XlsYosi2jJAL69FmEk
	Gj5Zew==
Received: from mail-vk1-f198.google.com (mail-vk1-f198.google.com [209.85.221.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkv9cr1fc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 14:28:05 +0000 (GMT)
Received: by mail-vk1-f198.google.com with SMTP id 71dfb90a1353d-5f1210f6638so164455e0c.0
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 06:28:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797431284; x=1798036084; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3OZutSa/4Bofi7ks6eQD3J8I65WhI6iSjFPun50pgD4=;
        b=Hf2Xh3zhm5A4R3WdEvsneQGL8iiSg413BKRxe+6kN8lOCTjHEQyY2sNYIZYg+8aHU/
         wtU7968NWdGF7mlX/CMK2eP7BkgqxGnIbSsO1tFgl8bPucgLi8KO52PyAAQVecEMO8Cq
         xSDHsm8Kvz5l+VuJ7tf8LHIwgOtBy9iffPvCOflCFZpYC8ATkx/ZqyPCa+ySCyrGk9QS
         jUIk2QhdhILRvpjrH3H9Py3O+1L6zzzHxrzBszypSApTdRdRdKeXnQOCofZAvxNfV9xy
         LNSm8nHkaxUXHPIe+Xjv2jqs8xJQFXqv/8tbNwn9+JBTRevn00PQwS8R1WibhXtFbOEq
         XQCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797431284; x=1798036084;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3OZutSa/4Bofi7ks6eQD3J8I65WhI6iSjFPun50pgD4=;
        b=zNNji5EWynQ8zF9TOpz9iGRRMZKLmAAdC4glirOiazzm9CGtz7YvNW0v9VL70VH6lw
         a1CiLSxsUELP91Ob3CZKKUkblq2qYe4KvL5XLTru4NQcwlQOApFf9NEfSe2NazfpYRT3
         78EmdCsxCt3dO64Gswy/KbCRb4QzxOgG0H7u64chBSyb1KYZPtAie37rmGZHgZcqdVh/
         yvcv4vIOvuW7gYn3sqZ2oiyRwWxBhteZOuhnkfN1gV/85bN4qjk2TZmRtY3B6G8cmymL
         i6DQl3APn4JdWpg4Vmhp486by+FGtHU1Sm++7cQFPTPvyaaVZm2QrSGUkYJ+rCvM/Kxw
         zjAw==
X-Forwarded-Encrypted: i=1; AL+hErEqLhTbPWU9/9QaVUCD01ssqf2moi/XSgROb2NGB3HybMH2mhGSj+Zl4GK+U1x5Tbee7KvzFykb9+f8@vger.kernel.org
X-Gm-Message-State: AB4q+uGJIHd6isN79JDg/Yf2buu7Vs8kUmVRVW6bC0ctWVqllmveKkzN
	Ik0awzsOwXZQgonq9b0ESktb4usfNVW1Zx815llGkPtuYxNYGoglVcuYtn5FpBIlyGLCGtS8QqW
	71OvM8OXzKh3wNkOtsvXvtiZ1kDAhAV68So4/2agly1dXiXgWo6LiiyCX8w7VLJIX
X-Gm-Gg: AZFdTZeix+gK/IVzfLeD7BdlRZzQ2Se+/3uCSKYuR9B2KBCN+2V68KkkA30QZNQPp6H
	QUi4sBbeEr/B+U1Lg4eAAP/j27b/MjiOOyerZTfO7nxQfsoa8JD3OD6ziZQcgT+zeg3pwj6hGjh
	W/GdKaAUPzC9xEM6DCDHXeLHINpzB/1+O9/sm/oaXEJ54LXvyhR+B7HRXPYa9U0L9yZt9YyhhHp
	syvLGoAtc7noz/3WF4sHUZoDclAzMtue0CJfgBcW4o3dU/MebqAiF//KQ0IqRMfHV+hzfshbWDH
	/uJ8pX7bHK0xw5OggFp5ehF1DuRGMyrOTQq6MSKix8NYnLDueBMIALv2WUICEvLb7R0o3AmMpOX
	lSSpWeNJ0wmklZ8ztBs/2ISm/m+fx5+7QBLVbQo2NJU0HqQLtv5Rk9E1oHFBH6pIAS/rs75JhOx
	dpeZ/UdQ==
X-Received: by 2002:a05:6122:489c:b0:5ea:b7b5:454 with SMTP id 71dfb90a1353d-5f1ab3de103mr1947137e0c.1.1797431284280;
        Wed, 16 Dec 2026 06:28:04 -0800 (PST)
X-Received: by 2002:a05:6122:489c:b0:5ea:b7b5:454 with SMTP id 71dfb90a1353d-5f1ab3de103mr1947098e0c.1.1797431283838;
        Wed, 16 Dec 2026 06:28:03 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670e90714sm84111366b.13.2026.12.16.06.28.00
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 06:28:02 -0800 (PST)
Message-ID: <ea2004a7-4c8e-48e6-b967-48f1f36d8ac4@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 15:27:59 +0100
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
Subject: Re: [PATCH 1/2] remoteproc: qcom_wcnss: Request the MX and PX
 regulators on pronto-v1/v2
To: arapaille@atlr-engineering.com, Bjorn Andersson <andersson@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Val Packett
 <val@packett.cool>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>, Luca Weiss <luca@lucaweiss.eu>
Cc: linux-arm-msm@vger.kernel.org, linux-remoteproc@vger.kernel.org,
        linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
        Luca Weiss <luca.weiss@fairphone.com>, stable@vger.kernel.org
References: <20261202-pronto-v1-send-v1-0-dff86afc652f@atlr-engineering.com>
 <20261202-pronto-v1-send-v1-1-dff86afc652f@atlr-engineering.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261202-pronto-v1-send-v1-1-dff86afc652f@atlr-engineering.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=G+aJgNk5 c=1 sm=1 tr=0 ts=6b229ff5 cx=c_pps
 a=1Os3MKEOqt8YzSjcPV0cFA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=Knk3v0qlAAAA:8 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=CGHat5Dru42spuiElNQA:9
 a=QEXdDO2ut3YA:10 a=hhpmQAJR8DioWGSBphRh:22 a=L2g3GqtBoyQv0ocsUjqh:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA1NyBTYWx0ZWRfXysr67GDKo/Nx
 bbcExgm8wvdm7w4S1ANP2kF6YJ9SRK6V7sYRRva1k+lEeAzeooEte6+B4P9fNtg9dDTLK0ThBtt
 kAnYnEloHPU9gcYt989VSJTyE444eLQ=
X-Proofpoint-ORIG-GUID: j5Nqy81lRTmt32fSgLnBXSBXCq_m3tHX
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA1NyBTYWx0ZWRfX23Ug7KX/r07E
 +MY7I5Rz4XxmMj6jipKszI967fGMGheqqvSm7tAfnrOKybfkleo8iHRjo6cvwAUsoXjFET5ydnV
 IpKfnJoU90NJHKYURE0ebw3NdeMcHQEOy9CZpoTYU94bPvRyqX7rQnzhKBwTE255rBe1zVwgPTU
 /N2/gZQL+/5XWI09BTArLWtTEdm6ZFMBRZWfBfR4qPZRKJT090Tcxb1lHE5uU33qqWO6c4dTOtZ
 St/gFshe0zur0CH0zeq8XTGsE0nNkPrJTaUqWNS8o1RUpKYhvkpD4Jisq1Px3Wbtyc5Tzt38tuC
 l8VFYI2rTV54A0z34E2PAn7OQQ4bnNoadSatFj1B3rgc43Gwy+EnonaDPs1SqqQJ4fIJnmr2uGe
 uyWVF51+BKjdtkJO+ZZQT+C9veYz2uXDpj/RfamfKdmtehbkODAYQBL/KOPNpWy0i/DE4SBPDMv
 FncaAOKli9AlfrBxFcg==
X-Proofpoint-GUID: j5Nqy81lRTmt32fSgLnBXSBXCq_m3tHX
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 adultscore=0 priorityscore=1501
 lowpriorityscore=0 phishscore=0 impostorscore=0 bulkscore=0 suspectscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612160057

On 12/2/26 2:49 PM, Alexandre Rapaille via B4 Relay wrote:
> From: Alexandre Rapaille <arapaille@atlr-engineering.com>
> 
> The pronto-v3 check added by commit 3dbc90b9c22e ("remoteproc:
> qcom_wcnss: Fix handling the lack of PD regulators in v3") compares the
> number of power domain names with num_vregs, which counts only the
> non-PD regulators. On pronto-v1/v2 that is 2 >= 1, so the PD regulators
> are skipped there too: the driver requests only the first entry,
> "vddcx" (a dummy when CX is a power domain), and never votes VDD_MX or
> VDD_PX.
> 
> Only skip when the vregs list has no PD regulators. Reverting that commit
> would bring back the pronto-v3 out-of-bounds read it fixed.
> 
> Fixes: 3dbc90b9c22e ("remoteproc: qcom_wcnss: Fix handling the lack of PD regulators in v3")
> Cc: stable@vger.kernel.org
> Signed-off-by: Alexandre Rapaille <arapaille@atlr-engineering.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
