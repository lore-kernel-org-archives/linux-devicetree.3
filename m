Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796998690;
	b=F8kpuFF+SRJBv9/lmx7kskMbcmJOzTPZG2PNLaqZRqrrYpGF9X75aL4lsTfjDdelf0qL
	 UoWg3FS2AZvj6+Nowesu+hcvsS97vMSo9qDbDmJkwv80aSvm2LY38ZwsCKDfosjEyS0wq
	 Xgv0KVjG+548nOUt7bxCMclK7pOrALXn3w64fwORLGFP9xSW49R+kkhxr+Qg4xIRQMQ69
	 dereOb2UjPbbWKIz9E9dMILmoNI1HsPBZ32+saYYKXEJxdBqy0JzA2mCSWqonSxKbDOfr
	 4/W17IWvQuH5TXw7AIyZGZqXGca9Za7zu+2lLQsfTFuu7BKtJSX6VNIYIhknHp/VBfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998690;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=wukckpgEvCghUZznbqnpK37SuOxhz4iZ+AM5LCy+o14=;
	b=4rTgfD8EuAlofhWsdyF+k+YsQD3xJAyBLbpOhLlaTV9FTK633QNG8lpjS9yTXQzCum8g
	 a9Ukz3ojuRccAlzIdOYhrYvMudzIfgATs04T10/mkz3L+jgwIhzyaQUhvZ1LABgam3StA
	 yhzzU1gwKdAdARN9z85tgHEfTY4kEtVtsIszVeKX374fAubNtIIyK4lDFkazxysDRyS+S
	 iLLtoqd/ebxgUJxaI268NYx1//K7hW5gK2gFQEf391vyqX4uwtpgPCWQXy6biZWy8Jd4G
	 V3TJb//K6TM6Xku8FWreV+XYNT9WSXdG85vw9bMv8eRVxJMitKBcPdxfgKjcXdlM4cA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZFbH4THu;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ioog2tCd;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DAF7606A329
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 14:18:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9DAF7606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZFbH4THu;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ioog2tCd
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8p5F41483855
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 14:18:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	wukckpgEvCghUZznbqnpK37SuOxhz4iZ+AM5LCy+o14=; b=ZFbH4THu3sM/8+Hc
	qnw7ANFUPDSz1f69ISDXn2I/PHEbTY7ALCVPZ3/4DrH0CxnWpSZu4ixYuI5Q2Jg+
	DLHr+2LnxealF1Q57uV/GbGzptm0dMBct9CtvansSwOIRMVPALCAcCtQnOW2iWvU
	AxOzBqOaSDkDsUawKj83pLxDVZIsuMcfdt09+zbd0JS620wlkF+WVttHm/kBf6/z
	ONfx1KkufE13geWkyewDG6xJyaV33c4oI0IN9agsSGcgFXM0T38MM1fqbPc6dkeA
	2YWBuJCy++Msl8hzwI1u0e0rFoWeDRW1qeCXBZfYSzHEUoqqYvxWdriv++jE5+W4
	qblUIw==
Received: from mail-vs1-f71.google.com (mail-vs1-f71.google.com [209.85.217.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbukhkk5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 14:18:08 +0000 (GMT)
Received: by mail-vs1-f71.google.com with SMTP id ada2fe7eead31-7cc450e6e1aso30447137.2
        for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 06:18:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796998688; x=1797603488; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wukckpgEvCghUZznbqnpK37SuOxhz4iZ+AM5LCy+o14=;
        b=ioog2tCdENr+k0gGCAcxCPfLDhN1pspYaZ9N7wm67xNVF0PS8ZVi6ebPzSuoneJQfC
         i4XHd05cInmhLJxAfOJVZc75VWxKAhkEAC4Ndp25+prKnMLa2dd/jl39qe5PJE5VtiGc
         Hs4zRrEYVX1s72yzfnfB9YXzMsDLi8ssp9EJLi4R0LW3PxrqOu3nn0gtGOIZLHXWPwkR
         9L05YiY2KjNrbghwkNY0U9zz/i0G0auz/JAN5FsDBkz1OATkNVJji/kS3AhylPsbdtul
         7ZqgnuFOku9ql5rNrS5Jj5MxADctg4I9J4MEgH97knJtwA+IUJIXM88vjYXr3uDfp0rY
         2c0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796998688; x=1797603488;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wukckpgEvCghUZznbqnpK37SuOxhz4iZ+AM5LCy+o14=;
        b=sOujKkcDUHJ7D0NXYWLnIBEOcEQAa9jm22BVz6uF7PT1eCH6sLiNBQScs81xJQCXFL
         u48/hfH9UENU4dBxAXCagseWkCxsHesfReMlQdxmwi1pyV9QrsPhL97QGugdO9WE60Jo
         xXXPLF5Gtm5X8Bw9T4eUoO3c/SHtuqfZN3SXxzXG/P+wQuju1qns3Z+EMHekpBSQSKDe
         votrrhU3hjjohSZT0U/d05V5w5JEf6C9lFOP71LBm4KXD2/5TvW07VTYjEG13FKk79Bv
         I0AWWTnjbXKtXJQmGfQpqZc0WwpqxrUAmvc+6ypY2vAsQChr6+Gj7aS6zj6EuWWcuaDB
         llNA==
X-Forwarded-Encrypted: i=1; AL+hErEeYwYGbHs/C0bbe+5vZYUzA42T4odtPN2pz3fskbs+XGGPb+cJ4EbysvamJBQfFThFkFhwv8225vl2@vger.kernel.org
X-Gm-Message-State: AB4q+uHzfhaVeXtXBE+1YWA9IyP7iZqFE7F+mGU9U8lysE8j/iJcGKeb
	W1O9B2gkGyn9tcAlA6rMmqCX9oZkURsm6jVYLsNt8tpRhnV3xo+Ngpa2pYT7Q63YgV7++laanpW
	bhqJ2v2F91YPJ6qPg2SVgxFJMiJu8Pj68rl7v6JuAQ9+iJ1J6k0Xv2QxbDLxOwYYI
X-Gm-Gg: AZFdTZfwP6ON37WF+7i0v+4lM1FDpohVzfwFeSSQSM+IJgLgj1Vj/BC5/SRw/l9UAJH
	eGOQhxOqJXvLdVk2jWeWoItS0H9O9VhwneTNuECCzjoCcAINIeAgRhMBIJokjpVJ698lwNim7q3
	KOSOOfLGWF0t5R3PkwYzNf36cB6d9z7z0yi7j+/UKHsCVkyUrB4INCClvm0iEuqCdwv/nLziPpN
	QxEWOHGRQdCddkieqLcipGr7iQdAwdE+1loGNenSnQ10TY3Bi8pNbgCAyY+BKfU3O+cOJIGk/R4
	lsdy4iBje6Yw0kgz+65yviR5kBfsri26GuvW04VIFvnUcIHCn1PhL/m1q+FLwGahfNEmRq4Of7J
	hQPbBNScDZajwNv+tzMJHX6I9KHLHZbBQJJHrNsPPbq3HoLYl3dob1QzARkvxiu3dumhIAMI=
X-Received: by 2002:ac5:cb51:0:b0:5f0:4838:5672 with SMTP id 71dfb90a1353d-5f06735d776mr2148692e0c.0.1796998687894;
        Fri, 11 Dec 2026 06:18:07 -0800 (PST)
X-Received: by 2002:ac5:cb51:0:b0:5f0:4838:5672 with SMTP id 71dfb90a1353d-5f06735d776mr2148638e0c.0.1796998687334;
        Fri, 11 Dec 2026 06:18:07 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d094f9bcsm85672466b.13.2026.12.11.06.18.04
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 06:18:06 -0800 (PST)
Message-ID: <7dba69fe-5548-4855-9cd4-151c254c60df@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 15:18:03 +0100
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
Subject: Re: [PATCH RFC 0/3] Support the Nord CCI CCU output mux
To: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>, Lee Jones <lee@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Robert Foss
 <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>
Cc: mfd@lists.linux.dev, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-i2c@vger.kernel.org, vikram.sharma@oss.qualcomm.com,
        nihal.gupta@oss.qualcomm.com, vtumati@quicinc.com,
        bryan.odonoghue@linaro.org
References: <20261105-ccu-v1-0-3accc4b901de@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261105-ccu-v1-0-3accc4b901de@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: gOKJtGMQljf9C2v4woCRCG057Neelbn0
X-Proofpoint-ORIG-GUID: gOKJtGMQljf9C2v4woCRCG057Neelbn0
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1NiBTYWx0ZWRfX7i1XQX4GnZJf
 OwOoDXv6Ow4ZVdrRjEZ4eJNJqtjIoNVS9nzaJhtSEPKAZ+ODKzexBvZqFq8auoPLqu2p+q3PGE9
 4KJNex06LfA+xw51Vi7O3CYA6pcREVjnzt3WZ9b0GQEaQFIsAAYvePgmiDOXHNSiaCgZxEmAytT
 Pc9pZ4Ng1Ed1QsPYx/jW3/P0MbjedCEDTnxjn2NK6v9CY4awGJIUlxj5tOTzi/gLfFVoQQHcIbk
 r53wUYRvHcY5SzlNM9+h428KpNBeoVO0AH44LuyTxXg/myla3/2dZS8x2wAuFrfgRxOw+BeJcHE
 iu+C1An+/O+PBPoDMcNUbAj2V9DTeLzoWMuFaBDwYq1iW5OYNx5/VjJ7mklMmtnxJCBHX2HaWMb
 DhgAt28BACmkaA0t17k4XsWX1qiDJ6s8hR0KqUFAYw7iKiDqw5tgax998akxcy/u8YpyGqJpVeO
 JEmVzqrVYz4ISq2LMQw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1NiBTYWx0ZWRfXx6wHlQDuzvWD
 s1Sk0BQ4EzIUvGNL1u1FyDGAkQ1YioiHKix/g56eMOB5GiQ323x8zpoQa8TMs2nwl49Vn5EFwFt
 M/9dLiovRwHvxPUuGkKgmdfvmpLwZFI=
X-Authority-Analysis: v=2.4 cv=BNgmP1QG c=1 sm=1 tr=0 ts=6b1c0620 cx=c_pps
 a=P2rfLEam3zuxRRdjJWA2cw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=gIUBf7DKTi6cb_oZSvEA:9 a=QEXdDO2ut3YA:10 a=ODZdjJIeia2B_SHc_B0f:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 priorityscore=1501 adultscore=0 spamscore=0
 lowpriorityscore=0 malwarescore=0 clxscore=1015 bulkscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110056

On 11/5/26 12:10 PM, Wenmeng Liu wrote:
> On Nord, the CCI controllers are wrapped by a CCU. After reset, the
> CCI I2C ports are routed to the CCU, and the CCU output mux must select
> the CCI before it can be used.

I think it would be useful to explain what a CCU is here

Konrad
