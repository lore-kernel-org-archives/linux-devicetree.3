Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797227545;
	b=2UbzNwiqKmSHnqnyh0BH0Lg8L1dVG3/tUlDUDQXrKaxeGVo0iLP2KneB9qEl8G9rrZuA
	 NnIMsf9YNeE8CKRTfBVM2MlhXHyngxMVLRc4EY7wa5W7cyrKH5us54JEmeBPOJ6QsaZyr
	 WLCVvmD3P+fEaF+fp96gCBAlXm+qIFd0dY3AdSn6JNI7xz2wNSwn8E4LyxkssHVYwTGYv
	 59l95dywtA96NsZNRFMgDgja+HibgaTRqOIAlPgxjVSkOv2A7rBOl5rsSZqOxIrQOQllx
	 /p7+dKic4g28QQKMUCRpwM/CARBNSQ5rwpN5vXPvTcu8P61cgw4T++9Ut0DcT/PZEgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797227545;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:From:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=5GjIBxlB1Q4QxfKm1SFiOsQaKffpqP0NM6YDPCizSus=;
	b=nEfXGjvHe/+lcglfhsmG3tSZuolG7bCR+BKW2iid1rWZ0z2WVKP7JpwMDqaRXHrWfxkf
	 /BtuChXWymXQGg0Eu9Cjw+mYYKioEkTRPSQn+Hl4gL1vMAI745w9pl+7XXfaiKzQFdMTO
	 ePrwbz7MxtcV0W0XPLMgPO7cPsa+TBH3HeojjOKEbvqf6TDMs+dCX236XerP6lLAQhAH+
	 TAJtxWvHCSgsbl8m2cfUIP6wPlcOAcRNKR23m0FKruC//FIDPqT3JNjpnnMHxPezVEZIW
	 UF2TieYevpt8eCxUX3iy5RE8R9XQbjalnOKlRbPHT7A1Y7pzU1K2zZFo3aig//Xt9Hw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GWP9je6O;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=B98cnDM9;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F360606A31D
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 05:52:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F360606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GWP9je6O;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=B98cnDM9
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE3fA6Z3205213
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 05:52:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	5GjIBxlB1Q4QxfKm1SFiOsQaKffpqP0NM6YDPCizSus=; b=GWP9je6ONP9sPp0b
	Hwu0jTn9L29Jc9UjdB8R/8ydWVSfS6plaXOmX7E4cuenVBU1Nk9DvIieCjh575xw
	OQJKDnZUDYQYSpwgsxe29qjNYIrovcjV4GL5G6kBJb6LEBqoazRWclp7Ib4atvrt
	Cs2Yywj4cwHSk8X2cu/2CzHHofc8BVpUzhR7jvXlxLsY55hKGYW5jNs6MBwNngbZ
	s3hM+2ffdbU0mmQf6RJryHil04SXLyJg+8j4PHOgxlsm3E/tzRzV7Nq84Y7gqlnW
	jf6+H0X9lXEHT+oXWaDtC5tY26eGJ23HGwyeY5u1hOpgBuyzwk0PGxXKmzWfJu2x
	1x7IWQ==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyjnvka1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 05:52:23 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b574438300so1191616a91.3
        for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 21:52:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797227543; x=1797832343; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=5GjIBxlB1Q4QxfKm1SFiOsQaKffpqP0NM6YDPCizSus=;
        b=B98cnDM9psROdpOYmw4QLuTkzGBFcy1FcwDZyVktyeNyH/FhJC9vkQCQRkvebxzyby
         eCszuTC76xL5eSBklONYGnYyNEdRaGOuMJFh9iHoP/n610Ukr7cZzFrfO6EEMgzWGrK5
         HBtAie0a51G+HAEqVnVC4UhrcRC94P6832jnqtBNgpqo62m2XIiafX/PXxbFLRf5jb69
         RaFB+S0U56Il9VuRv3tHtzPsM/ByXDXnPtqDOgH7HfyyF19gCv1YO9fWEMNbNIE+uhYg
         S4Sbt5QW0/Tn4jh7f9ZG2AuHRHx9WwRNqwSSIdaeofgb69dC1kxsSoLD+gCZDxa7zizV
         ys0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797227543; x=1797832343;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5GjIBxlB1Q4QxfKm1SFiOsQaKffpqP0NM6YDPCizSus=;
        b=sP4vAgVjW8fQGeI3C/R5yXOinUtWJFkjMmoSN/23q51z2T2tBgB9K5TZz8/V30++Kr
         h+jX6gFnQZDR0ONNEa5LYd/xEGHhjGQg4a7eKORYWzF02NDqi3VQ0nzVA5j2BYjC3S5+
         MSWnTyz/o5HGjNjcCvpE3uekPyf6P9MjMLh7b21d9QuJgCwKFNKSXnQ8Qz2GNKz4Q3ft
         XASP3bESk6pFaNbNMQVmU/I9AYRWUDilljY+aOKUrBIeAYZF9zF9uWBmvakWn3aEZ4hd
         Zx29BdCrsTo3ewjbgdEmufoJaAimJohMIVDitGGi9hLqTn4fQpS5sstuJ70uQo2In/H/
         ft+w==
X-Forwarded-Encrypted: i=1; AL+hErG5RgFJ7GtJKGFGGVEbC3+h1/J5nHrndqLWdG0voUj0ejmttFmqHwWAIIeofDWZIhyBfhrfaEMd3zR8@vger.kernel.org
X-Gm-Message-State: AB4q+uG1KxqLtgrh8YV9CIryPFQLlWfodf0SA01tilg9TwnY0Y+RsVZh
	mi0bebs0sNka0yjrglQbHYYT1DLC8R+cC0DxXumQAWNqI8zIRnrac7PXwc8ljZDG7FhnGnFx32D
	F9rQG7S/+Sgjdy9dajWLXcvMjOzMHJVXFm+exXEPR/SfH+Qu+Q4/sUpmE1bwqLfwB
X-Gm-Gg: AZFdTZcYzYjMALrgawbMqcbk5fT0myydbpw4GNuokOfKI4VMSgh/vlMw4YbXeLd8k4t
	JD+uAPqtzFslSj0maDBK63Y43qvXHfwLArdRHeaANCGSpttubp6W7xyd7ZNwpyLaJzOC7AKUnkL
	Ad+ajbtJkPE5lkHfJ+GWJlA8L2ml6JN+YrR9UedzL/XVqRDuZl4Qp+PsFs/E55hmaOUau1+mre5
	+xmq1xvmt3Y/mgdtxVSv0Z0Ydi3SbAn4falpNyZbAYxS4OZFX9avhoeve1E285HdVqvIkm8boEF
	vf9tXEHpnOYoZEh2Gj0PhvHYkeMUb2vWZQm3A30NuC3IIw2dLWxNU5zgfCjbCwtguSv5U8u0JjN
	D34qpN/IPDh6vOWWX3tTKSHLC6By5r+ut89UN3ZJhrtMY7Djxz5YjBO8ZsAUkg+W3nHaDR2qppM
	RudKNHaFkYWwpqeQ==
X-Received: by 2002:a17:90b:2dc5:b0:3b8:4bca:bb1f with SMTP id 98e67ed59e1d1-3b8e0717dbdmr4707929a91.67.1797227543101;
        Sun, 13 Dec 2026 21:52:23 -0800 (PST)
X-Received: by 2002:a17:90b:2dc5:b0:3b8:4bca:bb1f with SMTP id 98e67ed59e1d1-3b8e0717dbdmr4707913a91.67.1797227542681;
        Sun, 13 Dec 2026 21:52:22 -0800 (PST)
Received: from [10.92.162.102] ([202.46.23.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf0024c1sm15027977a91.3.2026.12.13.21.52.17
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 13 Dec 2026 21:52:22 -0800 (PST)
Message-ID: <e03329b4-37a9-43b0-8b44-4cc360491b0e@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 11:22:15 +0530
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
Subject: Re: [PATCH v4 0/2] Shikra: Fix qce configuration
From: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
To: Herbert Xu <herbert@gondor.apana.org.au>,
        Bjorn Andersson <andersson@kernel.org>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        linux-crypto@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
        Wenjia Zhang <wenjia.zhang@oss.qualcomm.com>,
        Bartosz Golaszewski <brgl@kernel.org>,
        "David S. Miller"
 <davem@davemloft.net>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
References: <20261120-shikra_qce_fix-v4-0-5249e31394ce@oss.qualcomm.com>
 <ae3ce68a-162a-493d-9f08-f2fb49d4d5ff@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <ae3ce68a-162a-493d-9f08-f2fb49d4d5ff@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDAyMyBTYWx0ZWRfX2lhb+2+ygifj
 E9294jdmB1AhzTQqGBRUyLTz16kM+KT5nr49alyJSGp02ZUS6aIWA0Mi7zMQvJ0aMneyx+FNHyV
 epR5TqrYIh7BnFggncdaKNlhdUFSIyjMmqgw0SeERvCOVBcgmRWQiXrn8m+mYvEKAW0XC1U906r
 2q5bQp/HSK5Lw/9kPG6hq4Jv5ADj538yU82/DW4Y2WSEIj9oymQyhiWHVkQ3t0U2xP9xCGYEYNW
 skZkwaKqPhq9gsLzg7W/rZ6ZlTvDmwLKLMmkYZBlrC/flZ3xBRSc5CwgEEtjc0+4KUqqz+KW1XD
 wwGjw90cZYg4nrxnLzztylCnm7b5vtLGVY+Izf7jTflbXPaccpyCC4mk8zuuBRYZ5R5IeqHEVGj
 fY2+yD+UI9Zjt50HYjQOsIiWlxZv/vtlb6/8Cz+LPcWnDCPDvzwcEub58Jlcf2xo8yBRmgg6KnT
 5kv2bmNatvFafLnMxaQ==
X-Proofpoint-GUID: h1wCJ0Uo4UHfP2CQDBpgW5PF_-PhJeem
X-Proofpoint-ORIG-GUID: h1wCJ0Uo4UHfP2CQDBpgW5PF_-PhJeem
X-Authority-Analysis: v=2.4 cv=V/joQuni c=1 sm=1 tr=0 ts=6b1f8417 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=j4ogTh8yFefVWWEFDRgCtg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=VwQbUJbxAAAA:8 a=QyXUC8HyAAAA:8 a=DpEX4kbBojN0pX7LdfEA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDAyMyBTYWx0ZWRfXzdoqsx4pQ4Se
 wmV+Q8v08HleQjd1C+6rnTngl8wDyn7f1rOzDCMF++6rY1J+NaolbxMT8KIhrcc/y7kBv8k2oSz
 zEnMwPh1w0JEabCUd5vilP+zLYL2sFg=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_01,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 impostorscore=0 priorityscore=1501 spamscore=0
 bulkscore=0 suspectscore=0 adultscore=0 lowpriorityscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140023

On 01-12-2026 10:52, Kuldeep Singh wrote:
> On 20-11-2026 16:59, Kuldeep Singh wrote:
>> Herbert/Bjorn,
>> This patch series fixes QCE on Shikra and targetted for v7.4.
>> Shikra crypto qce binding was consumed in v7.3 but DTS node got merged
>> in v7.4-rc1. It's important to merge this fix in v7.4 to avoid breaking
>> backward compatibility.
>> This series updates shikra fallback compatible and hence, both patches
>> should go from same tree to pass make dtbs_check otherwise patches from
>> individual tree will break dtbs_check checker. If dtbs_checker is not
>> blocker, then patches can go from individual tree.
>>
>> Bjorn, will you be able to pick both?
> 
> Hi Bjorn,
> 
> Can you please help in picking dt-binding and DT change through your
> tree as there's dependency and both are R-b too.
> Picking just binding change is making dtbs checker fail[1].
> 
> [1]
> https://lore.kernel.org/oe-kbuild-all/202409291949.Ryb99sXg-lkp@intel.com/
> 

Bjorn, this was initially intended for v7.4-fixes but seems cannot make
it now.
Can you please help in picking the series for v7.5-fixes?

Please let me know if need to resend based on latest linux-next tip.

-- 
Regards
Kuldeep

