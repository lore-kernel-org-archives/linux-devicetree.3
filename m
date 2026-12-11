Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796997987;
	b=AeLLJp41yYYM/0/9YHw2hwMPXLyMDS8FfqWXGnPU5/vreUXU6lGp5jBMIxCx2uxwE0QA
	 60sc42qjFdujjMWuV5qMu43o9rh2E5cj66rHvM4UhX/UFhq++sWvhY3MiMkc+c1hkSV1K
	 8KG9T1CZcc0CT8jF43mUXAhbdxGvBlhbYJWwSuMZIXZYsTHfL186NppF0a58TuXFppheS
	 OBVYxUc3keK8CJkY1p9vSq3KrdB63Z8omQq7YvkyPiifBQ0cNYCOHsxF2Gm7C8/IVPB/C
	 1OFf3NKfpY8pzFL5UbF7UOqNxp92vAbtiqGDTOLS5lhaLVlOWwpvbUGuWjuc94r9ABg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796997987;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=NydUmxBClrjesmvY1fZt3nk6hzQflPvA8XCdGfVVBTA=;
	b=v6o/YLg8dE0SuEVwLO5loU1Jf+to0lRDutsFwWo2otaXkXIhkeqdX46bpq+sXE2mkDnF
	 UxR60NWyNSur+OnmcDGn+d2QQzjdzY6Dld7iozmlg+MF4Xz3Yr9bUtQC1ZtkYLYOkhQeJ
	 qHp/xEO7r18EnO+o4GCA9+X8Qf0DeikqchdFcZaBkY5WUTROpbl7g4eDY0cA4/GjQRA6A
	 Vg36PvNR6vQS/TdhdO6kv7jlWm3RagewZPlfO9A8qquS8LnwKtKPaWec4wsQg7cyjLjgF
	 XMyBxJS37WJtgDAPIfsk6oBKUTK6A5CWBew18RTW+zxQHYqvKskKdn4EDlNxTkTDEzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XOE43qOW;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FcWGjNgp;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DBBF606A691
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 14:06:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9DBBF606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XOE43qOW;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FcWGjNgp
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pFtl074272
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 14:06:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	NydUmxBClrjesmvY1fZt3nk6hzQflPvA8XCdGfVVBTA=; b=XOE43qOWSY2260nH
	nvF+P8U0oSDIzlNeJ8DKHb2OyeOHzA56AqnU68r3GToYriw4EXs4cKHNb20Z5KqY
	JFrrfOaG8OH5qXwMcZDl4WBbsHHN0dj2xe8/fSfFyZ//Lq967yu+n02hQUaH9LDp
	ANTcnlNCiZ4kouF1uIRxpUo43pUxZZ11j+DHSTpCaJDkIe8PfJ7WMXT15O9P0hPh
	nVKlLsmVbPwFe8shBG5rmMLq0/D5UiirqKz5yITmvZfrPL0iFwV+j0syqluc1VKV
	AGjQj6Zj/JccJAkC6StAZQV6kqq1OHk1JEN+EwYiaYuFc4e1KQk2Au0rFSB6LXyM
	0R/GJQ==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbt91jw5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 14:06:19 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b427e5a37dso936024a91.2
        for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 06:06:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796997979; x=1797602779; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NydUmxBClrjesmvY1fZt3nk6hzQflPvA8XCdGfVVBTA=;
        b=FcWGjNgpmpArEDxIXa0qisXYl5I6EMX2sRhWeC51k9z8ZRL4U82Qu6d1BwSKPLKelN
         NABJm4MnJLLAYAZlonfIeGHsETdjroE1+OUNRvhr3Xc1d1IEAI6GW/f2+rjbA7J1IdXX
         USSPWMrRcluk0gJccRZxRl4LwT5gc9kgDRgU+Wc1/rRpkPq4X/HQZjCjYR/HY175jGYr
         85BOibtaaSR9RLa22WhN5VSa+vOQRIH3pznPykY0oRb4WB3SUN4lIT6c+q8VhqofPazF
         JN0SESmN9Zq8SbabzEZ9M9/9TMKC7V6I4HXzD7+TBuJf/i6Noy8vrrRDbE7hPeJsmL88
         7tNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796997979; x=1797602779;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NydUmxBClrjesmvY1fZt3nk6hzQflPvA8XCdGfVVBTA=;
        b=RYEM2VOI0L8aeRcSZlxBw7alK6p8MvXAAwqsYUge5i1bkjLUZIBwVRBw8C05nq8ECY
         BR4vDZfhReasQXM/3pRlGMQvCruZsPvcUxq3bK5koRI5Ag6j7CVz4V/aqxNnjwxty7JS
         kStt402/whRtTt/6u1ArCe8JNXm9fzOMkLSCNIc2+iOn46u5c0u3iUnjr1MPPvNhLCdO
         dMNZRnxXvlVoZ5A4vfDBkK402GlenQvodzFYcs/MRCQCBTgdeY17drg0c8qYm5e86nB8
         M+AhJQ30xjX8B5xNB1Pjxtp3j1ztpeITehgnlmnejK8bbExhox/VG+SbD3MHw8ESutxb
         n1uQ==
X-Forwarded-Encrypted: i=1; AL+hErF1QtyuZBW3rjODSyHBRvACv7rnsIZLSUVjysP3PhAiO80I6Iwk+xISo8JDr4M8PO3BAD8MrDTAbQb/@vger.kernel.org
X-Gm-Message-State: AB4q+uEI8xIp00LQBYvTviMMKxrW2mqmPIbnwFBQPJFCSOrjfW0/FVn+
	5TGLIUBI8GpqvAbzR24bIyOhSgA6sGOGNzAtkhc6wC8I9jARXc225aD2gniFpgq9o+s2E1ZNS4c
	14QdAycSfH7VQDmqaY61XbQwsLIpSIFn467eV9FMp/F1clB/qluoxyGu/BOjuaWbq
X-Gm-Gg: AZFdTZdYFLaz7jhfrok0pZaDfBFRkEaxfZT2fZahCU1nzi67viRibkG0/C+z7h9u4d9
	6O/1VGDu6gbybzNgz3OlmvLVAyyjCJQGRs+jeYcqUrP0vzxm5qMv5PBqguU3H4V8txFfaeXkZKW
	1LgTx9Pb74tZ1EpMWK85V0G1LjayxUNeUyjNwDkvIKFg3lokmFHmNAlnWLWhG7u8ZikVJFF0zrx
	0khFmNTNX6qlxvKXoRRxkcJzr0x79xW2Iii2DwETyHsv8laHaf/oVNM2m+52Df/TtPjzQ44rd/3
	1B+x8EJwbHnQRrpDrRS7QH8aIqHYGEaAcwN234XT6JxuC9VWvZZnNlOQBVCk/UsW3y9X1AAZ1+X
	JgXBuTp/0oaNaxn3p3qLEjvDY8LgUuC6xZeL03Pps4uzPPv2lwYNWeOfHLEVzG8Q9T4qtlR648x
	dEhnRmL4k=
X-Received: by 2002:a17:90b:1dc6:b0:3ac:9d26:5532 with SMTP id 98e67ed59e1d1-3b8ba1c35dbmr2268367a91.3.1796997978488;
        Fri, 11 Dec 2026 06:06:18 -0800 (PST)
X-Received: by 2002:a17:90b:1dc6:b0:3ac:9d26:5532 with SMTP id 98e67ed59e1d1-3b8ba1c35dbmr2268301a91.3.1796997977590;
        Fri, 11 Dec 2026 06:06:17 -0800 (PST)
Received: from [10.92.195.53] ([202.46.23.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf339f31sm3974413a91.1.2026.12.11.06.06.13
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 06:06:17 -0800 (PST)
Message-ID: <b8e7b590-1a9e-4f50-84f3-62565b7d3af0@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 19:36:12 +0530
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
Subject: Re: [PATCH v4 2/3] powercap: qcom: Add SPEL powercap driver
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org
References: <20261206-qcom_spel_driver_upstream-v4-0-168697736e95@oss.qualcomm.com>
 <20261206-qcom_spel_driver_upstream-v4-2-168697736e95@oss.qualcomm.com>
 <affd5f0a-bac8-43dc-b2cf-a645aa606552@oss.qualcomm.com>
Content-Language: en-US
From: Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>
In-Reply-To: <affd5f0a-bac8-43dc-b2cf-a645aa606552@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1NiBTYWx0ZWRfX8J2w8reFvyA1
 vacl3fm30pdsAkvtqmdefX3WblbFIDlxFMm6jyZyihcTyxFUaja5WRmp9Jm9TEPeiRES7XrjXl9
 VQib5qlbu8lUj28MsCUk1DLJmcs7b0c=
X-Authority-Analysis: v=2.4 cv=VJBIDNPX c=1 sm=1 tr=0 ts=6b1c035b cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=j4ogTh8yFefVWWEFDRgCtg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=c92rfblmAAAA:8 a=EUspDBNiAAAA:8 a=4ySCbDD2GaTZIS15sFEA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-GUID: 4GCqIOD4JvCXN0C5mfYNE_2Mg3OYdsPP
X-Proofpoint-ORIG-GUID: 4GCqIOD4JvCXN0C5mfYNE_2Mg3OYdsPP
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1NiBTYWx0ZWRfX1t/idQpCxSu9
 DWS7M9QL0fqYkekkUQIVyU4vMJQe8TBzKmjb1TkYAt0GqwNUE7NcWF7LywSV4Kuy3owUZTuG0K1
 NsxfF7CvgtODhouUZk0P+NeLZOXVyJVeZwOiEJA/gwnhgEejDGkgMSt7JMsYv8iyVdWwlaE5Xij
 0ZkswA04ti11k4HxSJiug+SK4VKeRGn+HpZ3FYP8O6IAz+Zf/p7VXtOR2YbT4U+8lZl6VYJ9ZzM
 NGJcJuLYhZj27JWTUrqxAwVE/icd3uN3OVAXuzCHPK7cf68sG2+TMBJyUDIPhwtoa+WBMV3Sj//
 FiG9Z34qv1cHegZGH5fmfBeLpPXe7Xb60lgd9SDecMPY/o8oL3UZm0ITE8vFGFcAU8nAfiG5rwt
 CRaftIDpZs788Smq7qmNwTJoxLRh1qRP60NAVbS4cRr6UIx2WgeCnUecSW9LDhAXvye6WTpIlEx
 iVlhkCt9BequO6yv+ZA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0
 priorityscore=1501 clxscore=1015 adultscore=0 spamscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110056

Hi Konrad,

On 12/9/2026 3:55 PM, Konrad Dybcio wrote:
> On 12/6/26 12:56 PM, Manaf Meethalavalappu Pallikunhi wrote:
>> The Qualcomm SoC Power and Electrical Limits (SPEL) provides hardware
>> based power monitoring and limiting capabilities for various power
>> domains including System, SoC, CPU clusters, GPU, and various other
>> subsystems.
>>
>> The driver integrates with the Linux powercap framework, exposing SPEL
>> capabilities through powercap sysfs interfaces.
>>
>> Signed-off-by: Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>
>> ---
> 
> Sashiko has a number of comments
> 
> https://sashiko.dev/#/patchset/20261206-qcom_spel_driver_upstream-v4-2-168697736e95@oss.qualcomm.com
> 
> [...]
>> +static void spel_system_pm_freeze(struct spel_system *sp)
>> +{
>> +	for (size_t i = 0; i < sp->hierarchy->nr_nodes; i++) {
>> +		struct powercap_zone *zone = sp->hierarchy->nodes[i].zone;
>> +
>> +		if (zone)
>> +			spel_domain_pm_freeze(power_zone_to_spel_domain(zone));
>> +	}
>> +}
>> +
>> +static void spel_system_pm_restore(struct spel_system *sp)
>> +{
>> +	for (size_t i = 0; i < sp->hierarchy->nr_nodes; i++) {
>> +		struct powercap_zone *zone = sp->hierarchy->nodes[i].zone;
>> +
>> +		if (zone)
>> +			spel_domain_pm_restore(power_zone_to_spel_domain(zone));
>> +	}
>> +}
>> +
>> +static int spel_pm_freeze(struct device *dev)
>> +{
>> +	spel_system_pm_freeze(dev_get_drvdata(dev));
> 
> ??? please don't create single-use functions
> 

ACK

Thanks,
Manaf

> But more importantly, you had a driver that was stuck in review
> for a year, and you decided to increase the scope of it for no good
> reason, only delaying it further.. I don't think we want hibernation
> support until we get our feet under us
> 
> Konrad

