Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797493429;
	b=OS/UIBMlGV/IqjCa8BLykzLULSZX7gbFXVS1YU908c5DMvnsDNy7yJSRD0VtoSzscsTx
	 7anrL63HElulwyNDWuXRYhLwWMuTUsTGQFgWcOPjIkZ0DAiwY8bJBufQlQPVStFmnipPh
	 wj2jw7nWKDDrzDkg3Kwr9GpF69JpYXGxdz7nQa9BPJoPDoH8gg1FAswTLrzII+YyMEJHU
	 eu6XkQByDtqjxuj3LhFGgwhe2iFtrLsBP11liyrF9DDvRG/Hs3WQyjGbjRezDVS/mUYMP
	 OV4MmB7c+ERuz/eRV9Q3XtFG5HEA92fiepgSHwNrzU/iNPhgPnwfLBsp3lge3zHzWuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797493429;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:From:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=L8IvO6Su7yh47IUHcd/Pq/g1GFD/XOnbrrm+FkmSTE4=;
	b=0V/OD7/wi+JZSHuVIUdzt2nGIH4V6IXon6VMfzNBUg5k52ZRyA8T5l3r4QuVawYq2lrL
	 YqZdHLRzAFr/rFrIwFc1XdgaXsJSp097yle/NDhweXxEUmwIXKjmbOwqdMwV0yVuHRbcE
	 aFv2vRQ2a+jG4fBkbyIsYedHNCAmfFYlDFv43QUQBO0RcOHockLtXCNIMiX4nnXgLKESX
	 eFmR7wF0tJVrEA4S9cYGAn90seh6+TpZuNtchzvcvRnhBk4PfYBmEL55JdjBKIPQek0vA
	 /ZoRsqLEQW0EIeMRt9PYwQuXskrZX36DJAY3b+XgzzKbBmaL3cEnwqstEUbSpYJjrvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PuTHA2ba;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YRyLYXOf;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53F99606A329
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 07:43:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53F99606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PuTHA2ba;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YRyLYXOf
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH7c7nQ1996417
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 07:43:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	L8IvO6Su7yh47IUHcd/Pq/g1GFD/XOnbrrm+FkmSTE4=; b=PuTHA2baPo5Igz/J
	AT6xjZW/J5WL6ycw6uOLc5GMMYH0Ma1QiCfmcIu7anPi9IJV32qpR6OMfDBMmjLz
	zAaR8BYeLqEqksTL/ER13Vw3M0ZqKyEJjnd3StO5McOu9O9h3N0oUb14SXPguPP/
	bEzEo6ZFZZOwFNRcbKWNiwPbYGM00S6RbEPcLMUrdceNTsnvysUVxfjuWewLmTpi
	7zR/tE5qhM+J4tXCUfekfGGHAgCQbUWp7axHGdXy0iRXKy6kLIjY3oW+92GVp54f
	TtqGIT1K7wH91gac51L2lQm349W83hngfKFBVDy98db4zhx0+PpDvwJDBOHTee8z
	vUIlIA==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkxrbk53n-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 07:43:48 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f20fbb4420so5900805ad.1
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 23:43:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797493427; x=1798098227; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=L8IvO6Su7yh47IUHcd/Pq/g1GFD/XOnbrrm+FkmSTE4=;
        b=YRyLYXOfZBicOmunE+7Rve44eFYlWwcnEj0Ue90OmmYxmEMvFcXYOUtjUbYMdhT3dS
         MdiVVmuHaXk0ATUcIgJoIhNJbrpPMFO7KsEXI4Rz8sm8Y3cNgwALoQi7qbb0RwnVypU4
         Xz7QWyYWt7FtTznANQHaaqMXgENYRiQ08OrYvLgCGIeW3ETqJp2lB5pIvJFnFqorkXQR
         ioTRYRM8/qOM1W6BgSkELp8fQF2nTDfcnGDkIzOnOLYuVLWrZ8vMhZ6MaYPbPf9awTcj
         doGnl+5TSw1vI59fbkc80CpprA3BJxjkSkmw97yxOYX3+ciG/PjAXoMVbNczl3fCWG5Z
         wk1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797493427; x=1798098227;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=L8IvO6Su7yh47IUHcd/Pq/g1GFD/XOnbrrm+FkmSTE4=;
        b=heLZ4Y0zQaCzCiJF39UVvktN0yF5mimT9Va8GWihu+vAo5IE5cWkJLuo89CWj/wgoy
         v8d3cUf014P1Bfl/hC7GP4U3+bpFgJ+44wiMqIZ4j2cJhr64MBFgRfJnxFSGYXa/3wbT
         SW81eFVo7u6qdMRZnj3VAdciHMfVu9E9pzNbjwcMaCQeNuUd23aDUwlOJA9DeyeTdu3T
         ykZZeffMi8mvIuAfMSPg3ggiDiVMTpV8i3pqIvr18I4/LB9TgHW8CPsfGrLTyVH3H6lE
         z5jeiQ2pAtTp3BoX3WFuexoxCOi3rdTHIkpcbOK0oonIWSqV2sz4pePxnUgJR1K6sCHh
         KWqw==
X-Forwarded-Encrypted: i=1; AL+hErEM1Z5ugMeZ+wKXnSOyQWgkRSCIhCan70WB/wozr6lMksGPNwPfNrB5QngLGyEXAQl2qSbb47b6YLg5@vger.kernel.org
X-Gm-Message-State: AB4q+uHwYtwkPbO24BjkoQcmPU/82fN6mInj9xH7fJDa2mkALcRSv38S
	r+Elde1+v8UUJtoWUaCsu/zNI8NRkK4HwkXR9Be+4BN7T3MCu+9m9ODdqU2nT81CHIvUQ2BAT1x
	s4iVZkzWbpzmPmPY1nYXir20X8MSIaYykVRIvMZBrPXWn+JlusPFwqTA38kIicIXX
X-Gm-Gg: AZFdTZcaWNhCWP/N8ZIXnUio5t1w7hicS//pm0CIeG1W/55SGSOmSie4HHbf0R3e9xu
	vJAbdEAWck0nHfVhZf0/peAy81ezZIWg4zQuh4r4DQElnQy+232krBs7IKPxB5sNNF9Eee7WABD
	Tzr80/Ux+aXAR/0CURXu2odvOZcqwoIxd0xWAQnui08hwV2C3ZgL7G6nLSsOAqPGOtoOwEBY58E
	Pm62n2XBbaSDEZBt8pBsswnfzO6zre7kcblz2hrU9U5VIlmIu/QzABoLUkRl7S8OPtuRz8NJ9AE
	4uZ2G3cR/dAHrqgNQ8IaOChTXaDkUNn66XDpUmYiKrzXg6KP7pby968wxCicCTYd2tuKmnvSqqd
	WMRXOGV7TY4zTWLd0kC7dLNc/QyuVuRQ6JLLWYd9iku30t+c0kYLeh0cAH/g/zJYOEPgKzdJW2x
	O88v0xyHTBh/7xqA==
X-Received: by 2002:a17:903:f84:b0:2e5:41d6:178c with SMTP id d9443c01a7336-2f548eb78f4mr7574985ad.33.1797493426789;
        Wed, 16 Dec 2026 23:43:46 -0800 (PST)
X-Received: by 2002:a17:903:f84:b0:2e5:41d6:178c with SMTP id d9443c01a7336-2f548eb78f4mr7574855ad.33.1797493426285;
        Wed, 16 Dec 2026 23:43:46 -0800 (PST)
Received: from [10.92.182.55] ([202.46.23.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a5d5f4sm66433205ad.38.2026.12.16.23.43.43
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 23:43:45 -0800 (PST)
Message-ID: <95835b6a-1445-4b94-a6c9-622d80bcdaf9@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 13:13:41 +0530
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
Subject: Re: [PATCH 0/5] firmware/irqchip: Add FF-A DT interrupt support for
 donated NS SGIs
From: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
To: Sudeep Holla <sudeep.holla@kernel.org>
Cc: Marc Zyngier <maz@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org
References: <20260412-b4-ffa_ns_sgi_gicv3-v1-0-af61243eb405@kernel.org>
 <86cxzr1coz.wl-maz@kernel.org>
 <fee6a6d9-1d28-4531-ab1a-94a95ac8b065@oss.qualcomm.com>
 <20261208-premium-faithful-dog-13ecbb@sudeepholla>
 <20261208-tested-amorphous-lemur-bbef60@sudeepholla>
 <db016d2b-dc77-4a73-b6e4-7f1901da1864@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <db016d2b-dc77-4a73-b6e4-7f1901da1864@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: C6LM_i0KkhI6P6PlHhYQlyWWm6wTdEW_
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAzMCBTYWx0ZWRfX8Z0pIJVAyRef
 1KHbYFYA/bfOl7jMSGn+Lg/J6jU9WPpr3pw+tqnQksQl9UGMs2vmmgIOADuUbzdwfAwt1YEDmBd
 92JuZgLv1PCDpWaZ0lFfnO86bIMlkSI=
X-Authority-Analysis: v=2.4 cv=BLgmP1QG c=1 sm=1 tr=0 ts=6b2392b4 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=j4ogTh8yFefVWWEFDRgCtg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=lxDU_4yk_78MxKKUz0cA:9 a=QEXdDO2ut3YA:10 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-ORIG-GUID: C6LM_i0KkhI6P6PlHhYQlyWWm6wTdEW_
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAzMCBTYWx0ZWRfXyMOVwIQsg+Mo
 qFe2nMzugwWuO5UrKiiyzyok89S4o3JW3wNJdBMKmpmNJje5JnuOF3jOEmUu40dWARbxskhtnBU
 1aG/QVMlV8gaHmfzguUNldLqFkhhd0gkLTtKjfbzVAqT1eDS27PaHeX5KFHNt1hG3pP+/4ZtbLK
 apdcHBLiw3XS9fahvcqNcRrasDM8Y6YUUhcBTNhkWK5eqlZa2iz3azGvXHJzzl2pexE6D91WPy6
 /nmThID3nwKvfE9fuOoXrm2GwMChfD/0QpyToZMJd7PHTfevL2+aKCTmVrCNVuDX1dNLsMdcb2X
 FCPfqf5mzMiE5X7JDVuFeEE5Tcwj9tdXxUgrnWfqdNpcyDU4DaVAWRcIpZR0xaD+4H9fTrzjo4P
 w9uy/Su/DPAozwZOwFXpJ4IyzSEMD/CzKQRpxsR3IVTnpdzLjA9P5OfTShcsMop2DS1eDPvlpZU
 k/770qJLMDi9ldYDK+Q==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 suspectscore=0 lowpriorityscore=0 adultscore=0
 impostorscore=0 bulkscore=0 phishscore=0 malwarescore=0 clxscore=1015
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170030

>>>> I would like to reinitiate this discussion on supporting FFA
>>>> notification atleast on the Qualcomm platforms where this feature is
>>>> prerequisite for multiple upcoming features like qcomtee doorbell etc.
>>>>
>>>>>
>>>>> I haven't looked at this in any detail, but these are the additional
>>>>> issues someone needs to address:
>>>>>
>>>>> - The GIC(v3) is dead, long live the GIC(v5)! SGIs don't exist in the
>>>>>   brave new world, so FFA needs to find new ways to signal interrupts.
>>>>
>>>> There are atleast few Qualcomm platforms which are implementing GIC v3.
>>>>
>>>>>
>>>>> - FFA doesn't necessarily live in secure world, and could be
>>>>>   implemented by a hypervisor. In the context of a single security
>>>>>   domain machine (that's what a VM is), the guest *owns* all SGIs. So
>>>>>   there is absolutely nothing to donate, and this doesn't work. FFA
>>>>>   also needs fixing here.
>>>>>
>>>>> - All of the above should work with the other firmware description
>>>>>   (Avoid Critical Periodic Interrupts). But maybe FFA is not a thing
>>>>>   on these machines? If not, it should be made explicit.
>>>>>
>>>>> Overall, it only indicates that FFA should behave as a device, and
>>>>> use interrupts that are valid for a device.
>>>> Any recommendation to proceed?
>>>> I am willing to pursue this effort further.
>>>>
>>>
>>> I did post GICv3 DT part[1] and ACPI needs to be addressed as well which is
>>> in progress.
>>>
>>
>> Sorry, my bad I pointed back to the same thread, I assumed it was much older
>> thread.
>>
> 
> Thanks for following up. As there was no communication on this series so
> I thought the thread became abandoned ;)
> It's better if you can continue.
> 
> For the series, seems Marc argument is to have generic infra to signal
> interrupt rather than focusing mainly on Gic v3 based SGI donation.
> 
> Instead of SGI donation, a target with a reserved interrupt number(be
> SGI or PPI) be read by arm-ffa driver and can do
> platform_get_irq_optional + devm_request_irq?
> 
> This makes more generic across Gic v5 and Gic v3 both?
> Or do you have other plans in mind?
> 

Sudeep, do you have more suggestions here?

-- 
Regards
Kuldeep

