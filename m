Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796799720;
	b=4Rab79eAEhzf6VdU2IGm223XvYW+hcyDFT5Xtg1FyyMIAIB58WlU86/1AVwwmRbwIgKc
	 BHppsTBrtuM3omZJKZT0CboDaee2qIiJKZafHj2ryYV7lXzjbQUkGT2sGU4k3P/YZ6QII
	 Wn0egEYLBUW+6/Cb/CkNU+r2NZn5xmsbGPu/7V1qXMwcHy7J3FJhwo0DKS0xtxJsVFjxn
	 scdkl+4/5y/1OhwtzeLXeGNo/AH3JLI1yhkrewzfhRlJGV8Sp4DXQJaZ8Xh834UvxJmrU
	 lapwxfiZ9152sjKpznoKtmNouElBt6WoY9XgfoGle4JLYAQty673rSXMBG4IH0WxYPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796799720;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=0GCnYgfSP7ZQRxHzsDixNejCkMaaoAffNvwXQ7C1d6o=;
	b=ioTe+ElpXbQLXfMqnGoSEEoJBxixX3AJJGLuzu0URAmyGaH85m1B4y8z+z+u2Hc+7UJk
	 5yjtr1NLf3l6K4As8FtMnLBON4t12vudXNEImeDw39Wf3rEfc75QhOABDaDjCO1fCJjT0
	 Y1OtXJUpViERsSQ82kih0QOAcltyRCsy+IwKNyeEv/15rm4tW2nJkfQkj/OZkAS1sQigM
	 ULa6v3UVeJY4mysZbxsE8ItBIqLmHpactWPHIHbf96ETG/3M0T1HPRfXZ89hd/Ie14uK1
	 Qp8oYvgU3XIJSTUnRfVcEhciRgPAdzsNLwvCQY3NobhCdBhwADNGCrpLEx2OUayuJLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YBQBbCwY;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YTxClfdj;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83F3E606A31D
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 07:02:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83F3E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YBQBbCwY;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YTxClfdj
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B91xpcr3945390
	for <devicetree@vger.kernel.org>; Wed, 9 Dec 2026 07:02:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	0GCnYgfSP7ZQRxHzsDixNejCkMaaoAffNvwXQ7C1d6o=; b=YBQBbCwYrLLWgMtV
	qn8BafYO4ehVlUdF/KmXdKKblXi2AXbZvFXvNxGtZwOffJ5qjLnAI9DQ0TjuhL4J
	qWgSFXvGXD+S0pTB8b9dsFApitp1GUKJvyhaXnux7Y+Vt/DvSlT76uxLti3ZTllC
	+acBSk+dpJuemagZ5usYoC3kXZnCJwKcDTAUryEU+zJt+zjnYnZANkPML4zYyvBO
	46p0QPIlzoJA3Gu/Qty5TxRQPRHswzBWBuJNNl7KRI+7kIW7q4dnvD2+QiYJy/Dd
	tbMTf+spLLElAWJl+c3/2jqMeIT+3ImCi3EWQ8pI05X7W9cjsVk8aKdcWfJhNXq6
	FfZ+4A==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jewtmrxx7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 07:01:59 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2edd25534afso6084815ad.2
        for <devicetree@vger.kernel.org>; Tue, 08 Dec 2026 23:01:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796799719; x=1797404519; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0GCnYgfSP7ZQRxHzsDixNejCkMaaoAffNvwXQ7C1d6o=;
        b=YTxClfdj7bt9EyAfN6kJqGjoxcCE7MtHBnXbyz2EMru8c2aO0L6CIMQNDczRTTF80j
         gAQVqor5BXbRRxlzlDNa9pmR/KbnWnVT0rtIwHlH7mGzUU800iENVTawLvA+mi3qDMhX
         6K6/QZ04goW3o/RNmIpxRVQb9qJ6sqYoZHe6OhHHGlYeKoBvKfPxCcuM0KmPxuhkVPRr
         C+8wr4y7oJtArUm69aTwlt5D53CM/7+hYC29TS1rXcKa5Yy1BOinZnu7jKyIrnwGWN2f
         OsuhuOsQY7dgRYmngRBYu8/ly7mmcd3aTco1+fggEfko92xda7bk+RaQ2DkUzsvPC7N2
         F5DA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796799719; x=1797404519;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0GCnYgfSP7ZQRxHzsDixNejCkMaaoAffNvwXQ7C1d6o=;
        b=CYNeWz+NR1tfsHFoFfecY7ts1wlVrOhAew1YQTpbKLXddBZdW6oX8B5MZVTLGRqRMX
         Sdi7a/zmcBg6+XlKTKyq+weUmdRE9MDX5L4Gs+qRCpNYHYymrgdvAZqzQGQCPMCWwygT
         UESG6Hth+esSWtsIX6vZ22KuZ7Vf42sSMY0gBvV5ICcb/HBH4+noPfQSgLI7VOcgNAHb
         Q9DSgQB8SynyEj9sbAd3uPi1kdL0Z6ulyA53awfeTyrbqge8hITKRZpS3S3MxbW4fVdP
         lrpjQ6s5OlVMusZaoZbxiHEdoxMKtWfFymGNYoe2N/6vrmMo1LJEIFpm2eZ70zORNx1B
         5dTA==
X-Forwarded-Encrypted: i=1; AL+hErFQYMyYlVZG2lfLlVMQASCDHpRYbzDzpZBc7JyJyvoHskccoPt+5SHw5FgPUKHyhLArCCoTd4rafC4f@vger.kernel.org
X-Gm-Message-State: AB4q+uFpN+HjHcsGj9UfHBd4HxBHq6dXq1FhkPjJs+jr6HhongnjyF4P
	LaV6g+hte+nGIrY0olXfkXTOgjmjmN/2qv6GJCUToKw04IqleTclQlmZf2T/TjS1PnrVOYUuP30
	xOlnCTKu9CMpaaxwGjgJJ75Dve+iTe+XUBlbawqc5dpDMBx/TqIMgnc5Ssvh2WFdw
X-Gm-Gg: AZFdTZcMYYxQS65k+URz7dYJFRBKUDDJhF4eg6JDa8prNyGOtBW7hA5xZuY3G3q+jvB
	H0xb420FRgakHuI+FGmMLYEekhM0WiRM5cuR8e6kVc+x+sxN+wYfVdesTQ/Ff1qjgklSKj1Ddz4
	ntDGRrQocBqMdRwxaM1H9DOgmX4jKPK9XcrEPCUim64Myk8hj55VVs1d5WOkisngONBEYjzBf6f
	bEgKzEcb4fM44nDyDOa2IzmsV5eXEz/vvF3gss6WhdoTX+oM3iOZjHv8is8gETnMor3HsllM3ZZ
	gczUf3wuoTyPoD6N4z0ddCFnt7OwfovjF4k8xeFrmTGTn+F+imLz99hq0jGWSPiReLEg+dhon9v
	b5rAZaDpPGYQXGGUXMglgVICJsvg77DmKAvnYOC+VZzoxjuiJeSh6SP0nG1QuGREUvWxHys1O7z
	hO
X-Received: by 2002:a17:903:4b2b:b0:2e4:adb3:c776 with SMTP id d9443c01a7336-2f42c43d243mr18790565ad.24.1796799718983;
        Tue, 08 Dec 2026 23:01:58 -0800 (PST)
X-Received: by 2002:a17:903:4b2b:b0:2e4:adb3:c776 with SMTP id d9443c01a7336-2f42c43d243mr18790195ad.24.1796799718477;
        Tue, 08 Dec 2026 23:01:58 -0800 (PST)
Received: from [192.168.1.113] ([70.95.17.228])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c331c72sm9721345ad.4.2026.12.08.23.01.56
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 23:01:58 -0800 (PST)
Message-ID: <729f979d-668f-4a50-9794-cfcc8301e6a7@oss.qualcomm.com>
Date: Tue, 8 Dec 2026 23:01:55 -0800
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
Subject: Re: [PATCH] media: qcom: camss: configure C-PHY in the new
 csiphy_stream_on()
To: geocausa@gmail.com
Cc: david@ixit.cz, andersson@kernel.org, konradybcio@kernel.org,
        robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
        bod@kernel.org, vladimir.zapolskiy@linaro.org,
        loic.poulain@oss.qualcomm.com, mchehab@kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, gjorgji.rosikopulos@oss.qualcomm.com,
        jigarkumar.zala@oss.qualcomm.com,
        hariram.purushothaman@oss.qualcomm.com, akapatra@quicinc.com,
        bryan.odonoghue@linaro.org, linux-media@vger.kernel.org,
        krzysztof.kozlowski@oss.qualcomm.com, daniel@quora.org,
        konrad.dybcio@oss.qualcomm.com, alex.vinarskis@gmail.com
References: <20261017040529.3832120-1-anusha.nandi@oss.qualcomm.com>
 <20261017104853.148839-1-geocausa@gmail.com>
 <101a2b35-5bcf-48c3-b862-6cd703c67d76@oss.qualcomm.com>
 <CA+7HbhLVV6J4nyU=uLAXG3H_OC_3n4Q4sXvZnqmDk=Cd_J7dhw@mail.gmail.com>
Content-Language: en-US
From: Anusha Arun Nandi <anusha.nandi@oss.qualcomm.com>
In-Reply-To: <CA+7HbhLVV6J4nyU=uLAXG3H_OC_3n4Q4sXvZnqmDk=Cd_J7dhw@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=EvZHPicA c=1 sm=1 tr=0 ts=6b18fce7 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=7xfVe4b1fJH0z6AxzcO0TA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=q8_Xy4whjInirc0r5gQA:9 a=QEXdDO2ut3YA:10
 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-ORIG-GUID: G1LKetKDur7ccPWDSvjWXr418YZh6us2
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAyNCBTYWx0ZWRfXzhPStVEri30T
 EAhHZFUTAOvDGeYwkO3FKPUe7lHSq/knlYnT47VyVjahFQyLJ2wP+kJ2act9oqXXUc8J1r68Phl
 nPSQPGreQjgciAxdmeQ8/p6HxnmWnOo=
X-Proofpoint-GUID: G1LKetKDur7ccPWDSvjWXr418YZh6us2
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAyNCBTYWx0ZWRfX3vxLB8w0k+dN
 Q4jDVtt1/4iB3nKbloMPfLNOkd4QEw3PxCyzdH0B+WwWuZTBtsBw39KzxsFAZaU/RBmNVP83tbF
 ca6FWaT5BRVm5sEr4YN04JuK9+1z+ZGB7/FkAp4iCt2ytpM3iQKjhcW04EWJNVNo+QLNs9sRInm
 nK03utxJDAuwlMAjRZtHSHneq19kq6KnS73d7HwVM0pr8ioa05cQrfc92HRL92wTMDH/tHSKiyF
 RYgHYSGWc4szEC1HOip64NY5hIuUmlizRqcPmJl9YU5x+5DueruVXqVQJhJ0l9LZK+SKnzh9A/3
 S1MvQjvyUHivFYUihZok08QTJVmuUzsBskOc82gt9BZvBRwhfp4LVew2fTC7vH2qIGurXigCKeQ
 ong51ZNHIabVMYO+YnlhZrgBDYpsPD6CeEhLpKRg7nmm4kNnuYegU8/svxe+5ftlBM7ggTqT8+v
 y4lr0frXTy8wsknEYzQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_04,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 bulkscore=0 priorityscore=1501 clxscore=1015
 lowpriorityscore=0 adultscore=0 malwarescore=0 phishscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090024

Hi George,

The next version of the patch will be uploaded soon.
We are awaiting reviews for architectural changes.

Best Regards,
Anusha

On 12/8/2026 1:28 PM, geocausa@gmail.com wrote:
> Hi Anusha,
> 
> Thanks for taking a look at the C-PHY fixes in October. Is there a
> current revision of the series you'd like me to test on the Snapdragon
> Surface Pro 11 (X1E80100)?
> 
> In my earlier tests the front IMX681 captured 3844x2640 RAW10 once
> CSID-680 selected C-PHY, and the rear OV13858 still captured over
> D-PHY. I also verified that the 1.2 GHz V4L2 link frequency corresponds
> to 2.4 Gsym/s on this sensor. The Windows sensor configuration and
> live register trace agreed on that rate, and capture worked with
> those values on Linux.
> 
> If you point me at the revision and its base, I can retest the front
> camera and check that rear capture still works.
> 
> Thanks,
> George
> 
> On Thu, 22 Oct 2026 17:52:53 -0700, Anusha Arun Nandi
> <anusha.nandi@oss.qualcomm.com> wrote:
>> Hi George,
>>
>> Thank you for bringing this up. This will be rectified in the next series.
>> Overlooked this.
>>
>> Regards,
>> Anusha
>>
>> On 10/17/2026 3:48 AM, George Neacsu wrote:
>>> Hi Anusha,
>>>
>>> One units issue showed up while testing this on X1E80100.
>>>
>>> camss_get_link_freq(..., cphy=true) returns the V4L2 C-PHY link
>>> frequency. The media documentation defines link frequency as the bus
>>> frequency, explicitly not the symbol rate; its C-PHY pixel-rate formula
>>> also has the factor of two that makes the C-PHY symbol rate twice the
>>> V4L2 link frequency.
>>>
>>> For the SP11 IMX681, the exact Windows/QTI sensor mode programs PLL2
>>> for a 2.400 Gsym/s C-PHY rate (19.2 MHz * 375 / 3). The same 68-write
>>> mode programming was also observed live under KD on this machine.
>>> camss_get_link_freq() returns the corresponding 1.200 GHz V4L2 link
>>> frequency.
>>>
>>> phy_mipi_cphy_get_default_config_for_hsclk() takes the high-speed symbol
>>> rate, so passing link_freq directly here fills hs_clk_rate with
>>> 1.2 Gsym/s rather than 2.4 Gsym/s. I think this wants:
>>>
>>>     phy_mipi_cphy_get_default_config_for_hsclk((u64)link_freq * 2,
>>>                                                 num_lanes, cphy_cfg);
>>>
>>> I instrumented that path on X1E and get link=1200000000 Hz and
>>> symbol=2400000000 sym/s. Capture succeeds with those values.
>>>
>>> The qcom provider then needs to keep those units distinct too; I have a
>>> separate comment on that patch.
>>>
>>> Thanks,
>>> George

