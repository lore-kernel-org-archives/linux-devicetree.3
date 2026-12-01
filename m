Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796135806;
	b=VHeDrvFmWlXF5C2CSn1ohybUqD5CorcZSvsum2QSz1Dqd65oKNQQa97Pm0L6p81XsE+5
	 SLal1crEumV4meirULgwCDr26O4aIR9a7Rh3om70fqfJZ08la0CH5XVTQgPxufYx1MU9s
	 bednQF3Lhq0y4N5TlaNVR5SpkCQunqeq7rSSjltQJQDB33ag3Zu5DLiQwxmN5eOAoTLMQ
	 k1PxsKtgoRjpto9rjxughdwPhq2xxGWtBCSSkZT/be6G5CVOL2BPfHmOG97arQ4+ec0DT
	 mYNSssS2TbCitQmnmVTcJnV5B/6hi+1/V4sbmx2MbVV3qVCIonQPOOXQi/7uV8ekJ5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796135806;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=TJfU0fhVhxoPyFUXbfJFLAFrcwH9a9sCirZ5t5A2DNI=;
	b=CBUbkNOaqSiEATuChw7BOFDQHJHsYg3DQEi6LomAgi5r4lSj/m+M9VIYKruFXt9F612m
	 j7btyGN9vk9oVNLK3wc0MKwmb4x9EzZ/4Qmfkly1N6xp4HTGdfnD7FKbcAhzGu+gIctNZ
	 wdVMB8+HgOKoa2PuRtdBbX26fW1OGpUrAmlCDbRvjTas5YcP1St+POKcdh4YefaeDy8V9
	 SjlROcngqiJ6UEo1VxhmWRkb6Y4/Ia6keAH+oHkHkTGk42bAnvFcR9vx+0W+68oAhI8b0
	 CsxpRgWpdQhOoLh09qJ3Fb+0rlCT42J3iEA4oMRuaCuva51/lbj14zzAFr75jGTADIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=We4AB4Il;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Zn6pZ0VB;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD9B9606A325
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 14:36:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD9B9606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=We4AB4Il;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Zn6pZ0VB
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1D1cW01172536
	for <devicetree@vger.kernel.org>; Tue, 1 Dec 2026 14:36:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	TJfU0fhVhxoPyFUXbfJFLAFrcwH9a9sCirZ5t5A2DNI=; b=We4AB4IlXD57/gfZ
	Zrj4CYlR11lykBazhZB5gZb3EHtcZ86flSsa5Am2OYg3uNNsFqCmiBP0KPRLcxRA
	6Ta6u2S7SLhFJXMJn7jXsO2LM20jsAWyo4KGh1i5107I2qoKvKShsCvxnZ3eXtlq
	3S3BLX7y5GQbaVy41LO6Yy7zvYU2zEXMlOUfry0gUQw74b6OpiZadJwifFCY2Bj+
	9NKHdY9JPf1vl62n5u4M1BRrJ7EEINbiiX4ptVx6MUMIVnkGxRnWZcaFY+fG+sYq
	E054NsOuG+MR6GPiRvipq0c7JQUz3XIn2jTDt/a55Yyo7ugPIH6GtTWsUqCoFq91
	7ilROA==
Received: from mail-vk1-f197.google.com (mail-vk1-f197.google.com [209.85.221.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9pts2fwv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 14:36:45 +0000 (GMT)
Received: by mail-vk1-f197.google.com with SMTP id 71dfb90a1353d-5ecba171914so611957e0c.3
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 06:36:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796135804; x=1796740604; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TJfU0fhVhxoPyFUXbfJFLAFrcwH9a9sCirZ5t5A2DNI=;
        b=Zn6pZ0VBbs6aZdDnAP1xZFLLogkqb5cywucaJfgUPZ4fASD7kjwrwikNWjxdqsUPt4
         1lE0sZGQZj1d0fWAaYtLMnikTUi4Zi3Vzum45A46OD4hjrQOhAOXg/umuagw1b4qaJgr
         PEja7lzUQfJvS46b0PYSiepsM74HpyGyKbInU+0EpZo00+rPMul3Sn9FvNXZ0SZI7TQX
         KqgLypMpoRbFESFlr4BeddwQLGWA43CtHaO4ib9s+KzON7ma9jaHjNkkjXVPLZayt5sw
         kZuXkTPfHvivWkArzwkBD5OGafhlhHj6sdDJf9gwQH2RyYjIzvWznHq7BAIHmH12rj7q
         XgGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796135804; x=1796740604;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TJfU0fhVhxoPyFUXbfJFLAFrcwH9a9sCirZ5t5A2DNI=;
        b=B5zWfrU1fWv1Z0qL6mKBvNzodmOsRXf+vYI5Sqenf17xMIUxdD4l/JOI4DarFZQ6cU
         a/GUaQLCQbwgIIVhUtLvXl+eLeUuOBErxu74u60CcpNK+6RBd/pSQc5iaaz6KyZthaS+
         eTWoUcAT0rLg3ewAo6Nf1n2IoCXz6ATua+xmJdMDLzjwOdcioxKLXwrtSLPfevYV1KPL
         xl7zJzUPPNB34Na4O2wUwzMZuUP8O9vupVaxDLPXL6UmVDg1bCysVK1xDFcXg0eYdjz/
         C7zXbElAlET2nPzgpaERFDX3jd8le91fmiGlUn3gZOzvE4+aBo7pSzt3kqbVkHEalLSQ
         BoCg==
X-Forwarded-Encrypted: i=1; AL+hErHXoe2r08z49q/7VytuXsQnslL6QLhrwa3a6zW5MGpM05PCeRqxSaB3u5K+b/ijichnMbGX255fb9aZ@vger.kernel.org
X-Gm-Message-State: APuU4Z+N1D7yXPSnboph9r0EcoCfhkUsk5foM1y2/rRjZJFlYVEDi7cR
	jpi/9OVjpj/IApE+6UmOphNuaqN85sQ3wYaTEZhvwpxvx76pJCp7T7QnqbZuATHqQb7258WQZLz
	rUbXu881ylXLpzYhUhzCE6s6psLvxqZuDIieWhSIrfzdpUT7ofh3PGuSCqj2PR06P
X-Gm-Gg: AZFdTZcEGQrmFdAdf0Mu9a5TyTKZq8bvEmBwz1BN98S1KQywyP/YO9WKiozuEgbg7j0
	VRV/W/df2g07YrDZvjVZebGk/oJdHNenzqF/KhtmKxUFkh9EDR7dZWBryOeyR2ql38CP/2tgliE
	O6VQpWEEjcfuc4QGKcBu8g5ijGw+1cQL4tKbU6hvYRswi9RMgHg28Q3U25gNZPT0s2X8IQmUrOx
	5aFgIoFFw7lAfi5LkI+nQNLtQyZkrX4pMOcPG2z2WCQUelDv+vk5s1DCiJBpEK3rMUz9kCPo5zO
	fh23oyiw0hHbIsz4TI5jrT2ZRDTqyGLZu9Dn51nxpX7/B5y1GlFphpLKP97EOEKzB0E1XBy0FEr
	vda4yrzoSM0BoQkalYRcLRbGPOFBY8s881L1TdLtvsT6F7hklvOBKjrmwUp9jcl65COEaHg==
X-Received: by 2002:a05:6122:6846:20b0:5ec:b437:e670 with SMTP id 71dfb90a1353d-5ee8aeb50e2mr28623326e0c.3.1796135803956;
        Tue, 01 Dec 2026 06:36:43 -0800 (PST)
X-Received: by 2002:a05:6122:6846:20b0:5ec:b437:e670 with SMTP id 71dfb90a1353d-5ee8aeb50e2mr28623270e0c.3.1796135803493;
        Tue, 01 Dec 2026 06:36:43 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae679e3sm1277486866b.22.2026.12.01.06.36.40
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 06:36:42 -0800 (PST)
Message-ID: <460c07bd-a2c2-4f73-bd2d-a12584c4976c@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 15:36:40 +0100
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
Subject: Re: [PATCH 1/2] dt-bindings: pinctrl: qcom: Add qcom,remote-owned for
 ownership update
To: Pankaj Patil <pankaj.patil@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzk@kernel.org>
Cc: Bartosz Golaszewski <brgl@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Prasad Sodagudi <quic_psodagud@quicinc.com>,
        Rajendra Nayak <quic_rjendra@quicinc.com>,
        linux-arm-msm@vger.kernel.org, linux-gpio@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261106-egpio_fix-v1-0-569d220a4748@oss.qualcomm.com>
 <20261106-egpio_fix-v1-1-569d220a4748@oss.qualcomm.com>
 <20261110-modest-significant-ostrich-8dd408@quoll>
 <396403af-1505-44b7-bf21-8c656c64c936@oss.qualcomm.com>
 <a2683841-a169-4cba-81fa-823553f37159@kernel.org>
 <bdbccc0f-36d8-4718-bfa9-b30d2fc2f677@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <bdbccc0f-36d8-4718-bfa9-b30d2fc2f677@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA1OCBTYWx0ZWRfXy7seGEtqGEyE
 Et717mnngpM2ZDrMLyJ3+k0QINbwK/S3PLIQOFx+jfztau8VTw6gSYMFHir1fWHEl5ndFfimLY8
 caEK94lzkxKq+ycr18cg2pk8aURuU/P75tNnFbTy1bYJ4TiNp83XMn240GQliPEjhCHQ9TmLSq+
 aEXzQP+aBQDDOMkQo87UiyJkLHSfe8X4au9o4FeklCnIuyM8xF7j5bbzTEz2z49kf/p5ZnR3O0R
 KSiIb1fPIBwsXcVuL1Vy890FGygV34ve4kBeBggrClJE0qB9FJlbiMzRxqAsdfsQxj3K5vT74Ls
 ODwzWvMQGY8yap9Ba0EScLy0tU8rQmZyq8EiO8ZNmqVM4Od9a+FhAqxCBgmIAXrr5ZJGBxu4Mcl
 wyynb5EsGfio+MyIF3lVdJ4oH4H5milL7Ok8GBQiFU+jzst4CZSUFQK511nRJ4/hKUgw95ezQVr
 kXtdOPerGut8xN3q3Sw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA1OCBTYWx0ZWRfX+sOOARQZcAuI
 U7pNFTXtDVOFv6JjX/VcVb92eDFEFTZNToNegKiRInN6TFOI7wd+SUx3SDpiMFHHzIWtdntwL4S
 OCYgxK0N9OWiankdQya+nFGsjcT+M/E=
X-Authority-Analysis: v=2.4 cv=Cqoq4X4D c=1 sm=1 tr=0 ts=6b0edb7d cx=c_pps
 a=JIY1xp/sjQ9K5JH4t62bdg==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=LKUF873DJDsn6k0zHAUA:9 a=QEXdDO2ut3YA:10 a=tNoRWFLymzeba-QzToBc:22
X-Proofpoint-ORIG-GUID: 8DE4iocvBZzfvI8Lu5CMQLHbu-GZf-7m
X-Proofpoint-GUID: 8DE4iocvBZzfvI8Lu5CMQLHbu-GZf-7m
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 adultscore=0 priorityscore=1501 suspectscore=0 malwarescore=0
 spamscore=0 lowpriorityscore=0 impostorscore=0 bulkscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010058

On 12/1/26 2:31 PM, Pankaj Patil wrote:
> On 11/25/2026 8:02 PM, Krzysztof Kozlowski wrote:
>> On 25/11/2026 12:35, Pankaj Patil wrote:
>>> On 11/10/2026 6:58 PM, Krzysztof Kozlowski wrote:
>>>> On Fri, Nov 06, 2026 at 01:29:41PM +0530, Pankaj Patil wrote:
>>>>> Add "qcom,remote-owned" boolean flag for egpio capable pins since they can
>>>>> be owned by remote island io independently of the selected mux function
>>>>> even if function is non-egpio.
>>>>>
>>>>> Presently egpio is treated as a mux function level decision where as
>>>>> hardware programming guide(hpg) specifies it as pin conf level decision
>>>>> i.e setting egpio bit is independent of selected mux function, the
>>>>> driver/apps claims the ownership of the pin if it's egpio capable in
>>>>> case of mux function being specified as anything other than egpio.
>>>>
>>>> I don't understand this. If the pin is not owned by Linux, then simply
>>>> do not list it. What is the point of listing a pin configuration which
>>>> should be skipped?
>>>>
>>>> Best regards,
>>>> Krzysztof
>>>>
>>>
>>> The pin is not owned by linux but is still being used and driven by
>>
>> If it is not used and driven by Linux, then it also CANNOT be configured
> 
> It is being used and configured by linux for the specified pin function
> in the dt node, the ownership is not something that's expected to be
> exclusive for egpio capable pins. Each gpio has an egpio present bit to
> indicate if the pin can have non-exclusive ownership.

I'm having trouble understanding this too. Please try and rewrite the
problem statement and what use cases this patchset enables. Maybe some
tables would help?

Konrad
