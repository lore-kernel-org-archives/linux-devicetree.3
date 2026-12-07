Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796605863;
	b=RuVAUU6/zm3fVyVHHjDDvCXwma/EDb9zcKlzGb5fAtj44FORQcyjhhqmWnP3xqkb23hm
	 iJIvOLhPpMqOx4oXZIpHlPjNlWtjVx4jQOqdzRWsqzkztzGRVdzJjiPXF0GBPBlvMpPCt
	 lBJZxZEUXwC2QcldHFLf68rPYywBw0NvCf1wjI2FijV+WMLUb7oMtpeutCEw1xdzPMThS
	 oOgPsHFgvajCYmuyqlVcwWRQscegR5zOPVTTjIKWzuTiiqD7Lf8/HOk0lUF7ZRDr5xNWM
	 KuU0bY//PZblBYiaGxgtkrjjhJh/tMRk8h+1SpoOyY88x/E9URgE3lwjtDgOPnAHFyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796605863;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=hOWaaekZrgFvYlykBe8VXo+mJPJLc7PJ4ZEIzpUUbnE=;
	b=nikFumKmaqirLXXnV1EqdCQ4xF8xlKhwWxjqtk/3yrpw6YnscViNfjJUVWB1Uy+WBQ/7
	 QvZ01R7uMQLEs2NoYcrUQ0/Ql/dDUPkHwIfy3ixhokzzNJ3KejTOGS4KfXnsQS2b5gHHc
	 3TQuRTeys7Zu2TPyl72So59rZKugPTvaRhZBNWnQ/vb2LANm71mqbXL0DqqcsIM6GY2Jx
	 FU+qnxKUEybpZR8abEJPvUb6CugNt3d2BeD9kjwkHnj6ulRU/gPWvQJ56xxYIZiGxjIhB
	 5RlYftTdXdxcIcoSAw+dYGgT8Xo5qclctfKX8A35yxRPXXLA7NaAjdo50rc0lEBLhRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=temperror header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kahFpdjz;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UNLSPxDz;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9460D606A324
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 01:10:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9460D606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=temperror header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kahFpdjz;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UNLSPxDz
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B706iI22776346
	for <devicetree@vger.kernel.org>; Mon, 7 Dec 2026 01:10:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	hOWaaekZrgFvYlykBe8VXo+mJPJLc7PJ4ZEIzpUUbnE=; b=kahFpdjzr7YwlYJd
	tv96nGV2pvUCcUMIIQpH5hjTivWT/uqIwgxc+gllSa5CELKMlO1M1w8bl+j97c63
	RZ237ii8WyCQgzwGBu0EXKw8bdbUoOs0crBbTrhNPjcT9Q+kIAvMw123KgnjXoVS
	IyyULJVMuOYtKhxf+GE4XqcLBIioNa4ZOjVFkJjB9qrLCG/r6nNTJ/XWa9H/ku+i
	4+4w2pi2L69koCPmAfDQkjVANSOkXi6zmv4+TwUxIyOKz7ANZOxaDZ3+3xcY8kRs
	FTeA0ZAHBEokxdAhvA0jKWG3YCLmHAfU6J02JXHyeP6HSPyr3nsFb6o4vzCi6tcQ
	8cjZlg==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbmwvyt9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 01:10:56 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b539019e1aso2581429a91.0
        for <devicetree@vger.kernel.org>; Sun, 06 Dec 2026 17:10:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796605855; x=1797210655; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hOWaaekZrgFvYlykBe8VXo+mJPJLc7PJ4ZEIzpUUbnE=;
        b=UNLSPxDzPoDqr/CiK8HwVsa6WRw0TOsfrJ6ZEtvsyA5LOuyaRMRAnZOdY/iKQdIdFz
         Ej9WidewuxV9fUZUuS2B05zQh1ltZUWO75QoWa1ofxR9e0O1InlDI3bi61z9rNyLKyPY
         QHd3GwfjzWkfqlComAwsZiAuM2Z37Qhpwvmm2o7g5Vw5kT69eSmTftqTadu8aVokvvhb
         U42oo8CWvRJNwP5MRPVDAc+oLoQWaip0Q8gzqz40nVt36mg32fRcz3Ai0z+ki525/KDQ
         RCuN5hv7SCguudurtpJUILN0/seDihQqts2t5z55uwZxjmXaDYDwPMg9mw5wWt8GclF5
         pInQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796605855; x=1797210655;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hOWaaekZrgFvYlykBe8VXo+mJPJLc7PJ4ZEIzpUUbnE=;
        b=MAwgBLr+9AWw0+PX4qDRv4lO9iXNkMIvZx1wfkgnrR5NIsOZbmm4LPbaUqtdrRSDwn
         lOHJkzr18OiXJVNCmvcOnaOS5Cqw2qtzSecG/ufasnKLoWdnmpUnYEfN8QB/aPAqv0FF
         DFwoq0d2GwaxjkBJki/VPK7aBv45UkfWJzNhQ+OxXQL/sztse1A4p/3i3fL8FvnGGt6s
         Zy7co9J/ygpO8U3DamOl/ZLUm9qn1dKUe5N57Er0KLixE9hQBEkQ6kHyLp5v/yJ9+9bA
         LRHu0oDhEL51HqOlNwbECHqu1IiR0a0D7NTKwMi1ipD7utOvitQVDr81t0/+4iqm2qXS
         Uz8w==
X-Forwarded-Encrypted: i=1; AL+hErFBMJVku331H4TEbn4LWDH0DHc/ECWvvRQrqfk2uOHCtr5OjmfKNJ2Q4a4OYB5BuzyJFImogkum3JTq@vger.kernel.org
X-Gm-Message-State: AB4q+uEWX14CnsPLThsgGI0FHXDLOWJjYZGZ8EwxBuM+B1x67FxkpJWv
	brSLDvuamnUka7vxvmJfDCZf9CuU0RCSVESfzlw6zFKZw8DqGtYtE3o5hzh4KqB69kM1C71Gwcm
	OuVJXyWa867bdwR0b4762TBtCkB8GeaVmR5ZJxY3yCkpMnLHvH6rJ35Vo+UsxcYuRAlQge/SO
X-Gm-Gg: AZFdTZd8svTziIAb+hnF4P3KCYJBqt8wmFKMSZadBIQ0ciXPlfdJNM2P4+KYfIMaS04
	C0CZadX4xS8xr7UfXWQw5FOvm3F57I9fP1JNjdrWZtKlWM/wakiatAEwwa6R7lVDuAbUWYAUU0y
	cNIPqtluY7tcatvevhrIYkH6XhkfrhVIGxcqHwbw/JBxIWkzrC4gg9GUMf4rp1ec7U0lRRPv9Z5
	jxEkeo+ArIrzgYuvjY2bwSytD6IxG/NpU7BJxoiN36o5GJlwt3Ja0DNLnfDU1Mtc3ZjN1ZL+hUs
	ILxCDQCIUmlytqwMLtHN6aoSDV+l1pKdOHfbar1pJC3XCthQaRJp3sqeQ5imTliOLqjJ4aqRpXn
	eU1h1fbqFCaWuskWr0pWAWuhm5ySaI1/VGqvbxsU39UfoaHNQy1LQN9pekt5/ITX97BOH
X-Received: by 2002:a17:90b:2e48:b0:3b7:e57f:ba82 with SMTP id 98e67ed59e1d1-3b7e57fbabamr3245915a91.29.1796605855217;
        Sun, 06 Dec 2026 17:10:55 -0800 (PST)
X-Received: by 2002:a17:90b:2e48:b0:3b7:e57f:ba82 with SMTP id 98e67ed59e1d1-3b7e57fbabamr3245886a91.29.1796605854814;
        Sun, 06 Dec 2026 17:10:54 -0800 (PST)
Received: from [10.64.68.243] ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddb881b3sm14155578a91.2.2026.12.06.17.10.48
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 06 Dec 2026 17:10:54 -0800 (PST)
Message-ID: <cb8ceb75-821b-48b1-9b14-7a4c1b41f8af@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 09:10:47 +0800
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
Subject: Re: [PATCH 1/2] dt-bindings: arm: qcom,coresight-tpdm: Allow
 arm,primecell-periphid
To: Joonhoe Kim <26rote@gmail.com>, Suzuki K Poulose <suzuki.poulose@arm.com>
Cc: mike.leach@arm.com, james.clark@linaro.org, andersson@kernel.org,
        konradybcio@kernel.org, robh@kernel.org, krzk+dt@kernel.org,
        conor+dt@kernel.org, leo.yan@arm.com, jinlong.mao@oss.qualcomm.com,
        tao.zhang@oss.qualcomm.com, jingyi.wang@oss.qualcomm.com,
        abelvesa@kernel.org, linux-arm-msm@vger.kernel.org,
        coresight@lists.linaro.org, linux-arm-kernel@lists.infradead.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261203145953.1889-1-26rote@gmail.com>
 <20261203145953.1889-2-26rote@gmail.com>
 <d6e12a58-ddc4-40db-9037-6993bec6bd5a@arm.com>
 <20261204203455.16-1-26rote@gmail.com>
Content-Language: en-US
From: Jie Gan <jie.gan@oss.qualcomm.com>
In-Reply-To: <20261204203455.16-1-26rote@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: dtBXd0EAyTASndJkq6xOuq4HzcN1CdiD
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAwMSBTYWx0ZWRfX1GoPxCuJ80wq
 c7rEGG5uyfpZFUDjiUyoQjKYo/y3K9YbP7mxuG/XZIigghJKr1xnYrhKUrFa+Lo6S8K2Tun7mBQ
 05UCAkK9+KKcrYI9qGiBt4/slsGTqgU=
X-Authority-Analysis: v=2.4 cv=ToJzFzXh c=1 sm=1 tr=0 ts=6b1607a0 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=Yi0U0nCl-qdG9Gu2zWIA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAwMSBTYWx0ZWRfX00k0wMi/OHFD
 UmhP0/jVugJ0QPVXxfHvoZ5m1y8lWRIba70umtrdkFxy9uLfhfggPAIe3k1fw/MgRBmwMer79Cm
 UEQ9MvuuqjfKk2WN6fKi7F3/ZujTAz+bU07Xm+IAAofvu6ciBRhfKOy6CW5LXzHMvXRBTCOMTbY
 Ca6wtMthiyvGS2/0yPETyl5oUmb79T2eL77wIqDvs/dPe6kK2EM4K07Y8Zct2GRyR27Br/ObiGt
 eX1d213CyEU7/4ehIzVAanMH8SyweSSvGY9BOgCJGBcWk7T+t9kITUf87W3JpQ/bNgBRr/Omrqo
 GtgsuqpjKVaYo80ByZdZvvj9NUFy5cAoknuy0DtakpB12Y55XO9dZ4i1sRzUw3ZTIrK36pWVs5/
 3qIWF+xP51M0m9ylQgsxGB1I8SLuqHspE95V38jvWDPpDQA04TwTLokI/xjyvNWutfd631bZ9sJ
 PJ0/uo208+3jbcg7RnQ==
X-Proofpoint-ORIG-GUID: dtBXd0EAyTASndJkq6xOuq4HzcN1CdiD
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-06_07,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 spamscore=0 suspectscore=0 impostorscore=0
 priorityscore=1501 adultscore=0 lowpriorityscore=0 malwarescore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070001



On 12/5/2026 4:34 AM, Joonhoe Kim wrote:
> On Thu, Dec 03, 2026 at 05:12:50PM +0000, Suzuki K Poulose wrote:
>> Do we need such DT bindings changes ? This is indeed a documented
>> property for AMBA (arm,primecell) and is used by the AMBA bus driver
>> alone. What is the recommendation ?
> 
> Hi Suzuki,
> 
> Not anymore. v2 marks the node status = "fail" instead, as shikra.dtsi
> does for its DCC TPDM, so this patch is dropped:
> https://lore.kernel.org/all/20261204202341.1456-1-26rote@gmail.com/
> 

Please mark the device as fail. The root cause of the issue is about the 
power domain management of the device on the secure device(commercial 
device).

Thanks,
Jie

> Thanks,
> Joonhoe Kim
> 
> (Resent with the original Cc list; my first copy went to Suzuki only by
> mistake. Sorry for the duplicate.)

