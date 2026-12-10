Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796891533;
	b=mfvGZg1toJncId0r3vKPApZIz7sGyw8Ne6DwK3YCiDWfX1o/rLPu1sUkKmwQ4A581Fzq
	 ohwvoCnz//+Bw4ENxXzxia26Dw29bQayTS7cobiGjpK5Y4BB+McxiD5BllMMZg65CllOH
	 O9o5N1hMwKVYp/rF9wW9NxkLohIGmSL7PNqXHWC0vZqr7/ZWpJhTy3nGSgiaCkBJpWPG+
	 Y5tMXaZzgOKxzYbjrghe/qWJfsdi5faUqE4vc0Sj5czz+007cCE8FFoeSR8II4ajrXlt6
	 gpxmLqobuqmFwu+++FoIH+h0XKIOZ1NL/1ZSinRV801X29powj85u4Hkb1uT63JuOGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796891533;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=2g9Z/rKULBrGuk2QHEMFRPTt3aTNtjnw3//1dKp9f3c=;
	b=Gv+L5yEgOgXubTxVckK20QG+NCn0hRKyxOlo+mqvtLm3FVamKiXwzhRRh4LWoJ2BPQAq
	 fO2WHy+EidzkyU8MSpxktsqTCj8QJCeRA05/tJiQrrkYD9oeCESIJ1ksM+63VAqMo1l2U
	 vwFUHS8qy815r8oWcdSYgH72swdF2uVdbg2EpuKE0gTdy6+bGd7RJs88XTo76RakEwMVL
	 nYJVQPbub4HQsu1q9jfQb+rKjFNQMIPrwrB33Kqb9VyAjQy8ZRMTSZ9/N2Pb36+LoWTw8
	 FGNZcvYAXxRZ7MVRgDTry8FcTS33ZBGRYIqWy2aOcqWgY3Lxp5+xDCyaekxA6QUzlOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EkjI5m6T;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Kje2elxE;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCA52606A323
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 08:32:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CCA52606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EkjI5m6T;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Kje2elxE
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA7J1I13177849
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 08:32:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	2g9Z/rKULBrGuk2QHEMFRPTt3aTNtjnw3//1dKp9f3c=; b=EkjI5m6Td1YMBxl/
	Nd9+5vhbN2wv5g1i1oVu2LM2pugnD+VSNKt0EGdynuTd6ZMalEoQT+/SItbEpXSH
	9DE1VOoUrfKkb9V9gASFelfWdAJPk1m03wvjHTsmYoqlmhoWxxUgmzQ+NGpWAX8y
	hKix5Ih0uFdLF7RzPviT4k67WVCCEbZzhpj4pLhR8QxmN19BcqQLO+K057bBka14
	PpciBNnrOAHz58u7ZfTdPV+xk9D2lh9AuQTGG6T4z+iHurmW1rb8Hpujd7yacGS4
	C+4cJNdhKg8ZhYgxQ4/y0nMbv/aWUD/KsKJObEEqZZTz3a8N6QyrUcScJO4uvmj9
	5apXrA==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfqk8g8d5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 08:32:12 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b58410c467so1955804a91.1
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 00:32:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796891531; x=1797496331; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2g9Z/rKULBrGuk2QHEMFRPTt3aTNtjnw3//1dKp9f3c=;
        b=Kje2elxEuMYApSmEV4pGJsTkdidcnDmpuQjqiw7tJcsOR8W7r3E4d+kehOLSH6x8qR
         V8u0v60uOvxkFy8Clndkd+jNhpY/v1ax1g2nOVFxx0zbYqT7hcm9BkG1D+FPLrCoHswU
         qMSesq3CUlGBSS1tJhTyHSoQpE9azVCohXOGLlw6Sfq9SmNIWHbzr7Qs03XSOkgDhSaN
         dDGUmb19cG63e3q0/qeg5Qj0/aUvdRaJML5vQ/LNT5aVqsE9Tf54qpoEuf4sK3OUe8gM
         IDkO3jiNNRETtMjXH0C7zTvfIyUkAP6PQzxLaKammakiGir9H2/yE95ImR8ZuObrslB0
         Z8Fg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796891531; x=1797496331;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2g9Z/rKULBrGuk2QHEMFRPTt3aTNtjnw3//1dKp9f3c=;
        b=J1/D1ZSOzqlfRDvvCXI/sd2CjgAxchEcdkFKabjcR45uDLixRh9La/AYixEfx/ZqQ0
         bxSbbqYqVhdpsh34bXgulalgJGUCUSltcPV8fSKsxZvnJeQkvhNeJW1MGXQ8ex7+jIJ7
         +vZD19z294zchRfMQkyNWSbrXLd9K6vWvwSWm+VRuTJmw2eNrAJps+uoRe717fpRlMGE
         qfFU9yvwa3oAAZCG2cjAq/6cXSynZWbhaYsTymVFLRkCe7g9Z711/Csb97zpfJKqLz3a
         RAsb7B9kJSqiihkaeWk6pfJCLpMJCHQQhwZIigsW7/r2ysIEwvSvWyH1txJSq3/IDnsp
         NCaw==
X-Forwarded-Encrypted: i=1; AL+hErHFBPKSInASIqPfAa0unVGHyZj97NryyG0FPwuIe8Mgxt7KaMWzu2iLLxQBwLNGP8AHRaiU38MXKSLR@vger.kernel.org
X-Gm-Message-State: AB4q+uEe9D4gMHoqPrgvQQJsrGS917Wq8dNWgVP/86aqGwcpW941GpJ6
	EndU2vO2rlb3SBya3ul5qUp3mc7EpPy1RoUuEMQhSskvf1Cp+afmiGC+TB9tQEoqc8tXKgMuB7k
	l820YmI322kqexrGCAYAmM1/NDNM2j9eRIARlAtxJuhyL9QRwMqio7Jp0J8v1nHd1
X-Gm-Gg: AZFdTZc9pByVYcNMuL/smf+y66PdyCxwwxY88rHdvOef0m/20mK+X1OIudjmiP+3OZu
	whFYsVxxKRL9w7SqeQcLDZZBBxh+ilZjWr7sJiuHmHIoUxqBQy7xkrj5mGhh3ddW2uGjvnpSX+c
	rpD1n+B2v7t+bOjETlqcBd9mWUXY3OTl7GxyicKQtIIjIxTPd2RGndlw0LQ1wZYa4QM126jiv+T
	brMwizjFn9lL2GK5P2FHF3QIFcBO8YUdhbpKFVv7uishHkVQl2Fa4N4u2RddpXfAJ3E+fHfgsfv
	LM19+hdKNlsXr90X3+HRHITUOUgA/3O7IknwzCKbmH+BUMXJbbXiDoPEtv27p/YAId0M+VBuvag
	AdOznvDqrNm9ydywSUlh+hljohn5TUfjCgJlb6sJFJLleVTbbLWTxkhSPwygoL3H6EaW+xlzIdl
	DluAM=
X-Received: by 2002:a17:90b:224f:b0:3b5:67cd:80a7 with SMTP id 98e67ed59e1d1-3b86f35a65bmr5389714a91.17.1796891531097;
        Thu, 10 Dec 2026 00:32:11 -0800 (PST)
X-Received: by 2002:a17:90b:224f:b0:3b5:67cd:80a7 with SMTP id 98e67ed59e1d1-3b86f35a65bmr5389691a91.17.1796891530652;
        Thu, 10 Dec 2026 00:32:10 -0800 (PST)
Received: from [10.239.133.243] ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4f88fba11sm3409303b3a.3.2026.12.10.00.32.06
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 00:32:10 -0800 (PST)
Message-ID: <6bbad323-7701-4712-a4fb-0ff8f5273378@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 16:32:05 +0800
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
Subject: Re: [PATCH v19 8/8] qcom-tgu: Add reset node to initialize
To: Suzuki K Poulose <suzuki.poulose@arm.com>, andersson@kernel.org,
        alexander.shishkin@linux.intel.com, mike.leach@linaro.org,
        konrad.dybcio@oss.qualcomm.com, james.clark@arm.com,
        krzk+dt@kernel.org, conor+dt@kernel.org
Cc: linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        linux-arm-msm@vger.kernel.org, coresight@lists.linaro.org,
        devicetree@vger.kernel.org, gregkh@linuxfoundation.org,
        songchai@qti.qualcomm.com, Jie Gan <jie.gan@oss.qualcomm.com>
References: <20261117073305.3854951-1-songwei.chai@oss.qualcomm.com>
 <20261117073305.3854951-9-songwei.chai@oss.qualcomm.com>
 <22588319-72eb-4cfe-8034-4d6bf17d9969@arm.com>
Content-Language: en-US
From: "Songwei.Chai" <songwei.chai@oss.qualcomm.com>
In-Reply-To: <22588319-72eb-4cfe-8034-4d6bf17d9969@arm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=UO1Ijyfy c=1 sm=1 tr=0 ts=6b1a638c cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=7CQSdrXTAAAA:8 a=aO9wjV38XZb3NMbED0oA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=rl5im9kqc5Lf4LNbBjHf:22 a=a-qgeE7W1pNrGK8U0ZQC:22
X-Proofpoint-GUID: hBv9SO-Edpz0gY4Vn7MZ_ogvdC_y8uQS
X-Proofpoint-ORIG-GUID: hBv9SO-Edpz0gY4Vn7MZ_ogvdC_y8uQS
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAzMyBTYWx0ZWRfX9NBBC4msPBAc
 CPZbotPWVES9B2Bv7eS37DKjk9HrYBNW5p6o8R0UjUe2dBovt19SA95HWMRnq3XC4hmBiI7UPKT
 0NmsguMlDTTe0WcGHcdlRzxcvsBmxdUARUpvDE3B6Gx2haAB6gF0A2JWMHI8Dzqvv3A5Nxc3FyX
 1aWjAN46yWZpod6fPemkvsmjnDV96rC+NOzd/AJs3GSZBUDM9V4BdnoVnLi8U2mql6mQ9US6sCG
 dzj4M06H0lJ4fUQpI4pNym29gMgJBkpivq6g7som82MuJTySpjDIxqWsH7X411mS7MEl/IeUNiK
 2jHLXIghagah4DiU/jLEoP5qxWUQGMegfOtLNfAeAnmGgf+MHoc6baX38Q3fgWBLk03xxVzmumK
 IZN+CGg/6mbl4/yhKLG5sG7vpGJmJLqt+WitV7Vp6EQKJUSpi8iBhND6slX2IcYxsNLD5EnsDI+
 FAgiqCyFmnJVfLCOZoA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAzMyBTYWx0ZWRfX0UMZWgRJU0Qm
 zzKd8nZYA3sbLpqyrbvfKQHAdSjpYS2ejq5QYm5a8DU8FsswBe51ZszhKS0MrU/iAMLQ36cDEdp
 aPL1p3iGsTig6K5PwaRrWUhppnCwhLc=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 phishscore=0 impostorscore=0 adultscore=0
 spamscore=0 lowpriorityscore=0 bulkscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100033


On 12/9/2026 6:53 PM, Suzuki K Poulose wrote:
> On 17/11/2026 07:33, Songwei Chai wrote:
>> Add reset node to initialize the value of
>> priority/condition_decode/condition_select/timer/counter nodes.
>>
>> Reviewed-by: Jie Gan <jie.gan@oss.qualcomm.com>
>> Signed-off-by: Songwei Chai <songwei.chai@oss.qualcomm.com>
>> ---
>>   .../ABI/testing/sysfs-bus-amba-devices-tgu    |  7 ++
>>   drivers/hwtracing/qcom/tgu.c                  | 85 +++++++++++++++++++
>>   2 files changed, 92 insertions(+)
>>
>> diff --git a/Documentation/ABI/testing/sysfs-bus-amba-devices-tgu 
>> b/Documentation/ABI/testing/sysfs-bus-amba-devices-tgu
>> index 71187071cbc8..b3a2fb9cba6e 100644
>> --- a/Documentation/ABI/testing/sysfs-bus-amba-devices-tgu
>> +++ b/Documentation/ABI/testing/sysfs-bus-amba-devices-tgu
>> @@ -51,3 +51,10 @@ KernelVersion:    7.5
>>   Contact:    Jinlong Mao <jinlong.mao@oss.qualcomm.com>, Songwei 
>> Chai <songwei.chai@oss.qualcomm.com>
>>   Description:
>>           (RW) Set/Get the counter value with specific step for TGU.
>> +
>> +What:        /sys/bus/amba/devices/<tgu-name>/reset_tgu
>
> Minor nit: "reset" is good enough ? The user knows they are dealing 
> with a TGU.

Agreed, updated to "reset".


>
>
> Reviewed-by: Suzuki K Poulose <suzuki.poulose@arm.com>
