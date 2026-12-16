Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797425911;
	b=IUMhcQT2IErEaiHGUg1PKnyXx0Ba6q5JYo06aCdkJErqLC/Brr+8SkqZXijOxIhXSekW
	 guS+IFtqNJSd8wre+L0gaZU29EVNkkAJJ7P63UOv3B9PQIK8fOZF+YbwNJmrB8g+Qcta/
	 pLsRhnXtmNrT4dqEF/Wb5Pycz63FgqaaOm30NAT3j1s2x3yYb90yki+ViJcMV39IjMa5h
	 5g9RvuqUBdWLrHwoM+f+Oj0XG9tR68OOuk+P1zD1CvZjqrVsvqmYgFvMGBEf9XhRCYcUK
	 km1yqIO8pQ8G7YIFsqC5xjl9WJUtu57rCeAmkoe6wF5P6t8wOeaHOja45vTc/7NzyRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797425911;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=m2hC1GsaSsDt1Tl5zI3IpA8PIwEmJrB8D9lxly5Ra7E=;
	b=up1wGO5b6cJSf0cF1b3ILaL0oy2sOWOAJsvIt4UDJ5Rv9qHyYeSHate3rKPMrRDc0HGr
	 5FxTg6M4USxTmTMYmilWeISPgtjXCWwWdjSxOMuTiurGKesbz2UN2Wwcln7FTpFjohdcF
	 oKpw/FCZLZNMdSLQpGiZvWBsEz5EBB+27XLWten6lXnyK2ZsHJYN9ug12C3h4K7Vh2byR
	 Wu9gYwgMO66pO7NkDrEe5oJFnaPxOOr7QE8/p3UTe7bgES5+fAw46nYtTWe0CQVIg3UIS
	 C6e9pM7uaOHu8nDwUY89Ii157PyuJK+QQrscixAuOzlqNlhnn6FOdvZO+MIxXcDf9NQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MRaFyDow;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Rq4EfaxN;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02B2E606A31D
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 12:58:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02B2E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MRaFyDow;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Rq4EfaxN
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBbF7U3909909
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 12:58:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	m2hC1GsaSsDt1Tl5zI3IpA8PIwEmJrB8D9lxly5Ra7E=; b=MRaFyDowH2eBIRoE
	EmlDyZAZlyPCfbHhXS39X3aSedQAlbV5UZb8has2pImBVA38RB9CeuKz27gggtAt
	JlxAYMTEAect5kf3+ZoCBE9/MSbh6L6AwhCxqcpnOnoj8GSyojKVqoeAKh9tiseR
	1DffjC5+yKRfJ3Q5m6KPPPNVw7Ooovnv7kN+UlECB+PaM1p1jQullivz6oXNU7Q+
	2uTtW473EBAiqUnmnwOvZUjBm6jwnxEYbs/VaoSQHUelG61EPzelU4WZUja4X1EY
	a+sLZMrjxEo712HFKlw6Dw1FcVLw+wdBb1gpWbW/iaDEpudarOqCz30K9gA1rz5z
	KUmhDg==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkgmh2ss2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 12:58:30 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8e3024bd34dso115033b3a.2
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 04:58:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797425909; x=1798030709; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=m2hC1GsaSsDt1Tl5zI3IpA8PIwEmJrB8D9lxly5Ra7E=;
        b=Rq4EfaxNmTAMmx+mkBjeOe6DW6HyC1HbT/0pItfKG9v3INpyBmeCIqwJWmICouyhyf
         V+4ejxXf7PW7FR+iB/8246q0M/uL/SA73ZvlJwLUYvZXB80kp441V/IyUcpRNzuzvORt
         jU4v1h55vtuXd54aGYC1CZS5wNvS14joZ2FckCFEyF6h895c8k8PCtSoim+LskEYPV+A
         23RUCgISzRrPhve2QnB09XRAN2fqIzoIo+R56H9KFgr3N+Wfmbp/dy1MqrRImEz2DR+d
         yb6Fc4TmOiJIg5ot6vmei0Si0xlciN0y2VN61LzztCUxnUd4j40xAOa2KZBnzMeQNXM/
         RnPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797425909; x=1798030709;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=m2hC1GsaSsDt1Tl5zI3IpA8PIwEmJrB8D9lxly5Ra7E=;
        b=Y4SZhUKX3I2fMKATIoD7h+hraY4fNauU0dpehaCrkw3/vnK/amGwAfgKKvdXYmOi2b
         c/f6BYrGOhOAOAYhLiup1Urfb5hrpyklkPjlTpCHxL9ihRJBmWm7KGr2wB8tgjzDRaHh
         1kRycC5Z6nqOmGkCUluYWQHUsO14I5n3spMa/fr4/vvT0322BMQ0wK32vvTpDHTXjc0J
         kboA8lCuxWJFr/AYKYSm2SRYpTB5PDpZ/yAxDfhjR4AepWhAZTVXUVy195jjnGj4nKGf
         7AcnfqVrkqzBHSUEQQF7OQvxANv8Tome/hByh2Yk6vevu2Py1vCZgPjps80bQtKos9Kl
         sC7A==
X-Forwarded-Encrypted: i=1; AL+hErG/IlLzU2NxjDb+ZZdIzvWoO/UgoZa1N+v8B8z4M0wPAZj/RrHh8x+T2Rjt+Nrux1T2IUpebwFgp12C@vger.kernel.org
X-Gm-Message-State: AB4q+uFxOSu348xBQP+2mj5KBKv2h13LQ8yJhJzHe07vd++44L67wCTc
	KitilqDDWTfcf3H4hvmjY5xaGp3qNLOPviCjyjD6Qg9vfqzh9vuqKT373M27h8wQg8AEYi3Td9b
	ynsHyM0Uk1B+7/mWSNO8m83K/Nf0WMxuvWta09OpFqCcqJX87PYt0nDWKrxaenT5V
X-Gm-Gg: AZFdTZfYbUDW/GA7+LNuWUoFkkncKGPZ8EQeV5eEbLeNDvo8xHtYDlh2otoV8nyqbjs
	J8lDuixsXct7G5JIuQMCfmAKfi4RD5Ur0zcDC6Om1YH66/Wp7kbk7u+ALBATRpitoUblieCbkk3
	IDi+UTCqFeK3ntYcd7vwDSHzFIZ+mvp2/DeyXfV46aj/nnUtcZJMgBbGSg99cuEs62XL213PLjf
	JGBRZKnCXTzMRqS7gj4eEGibEYPsjar6+JzTSmg+drkwSxs7uJb4FMVfkChkKKNhj7hIC3y1cdh
	eWzM9RjWx5yQ3EWymAQEBMxK7v26D5EA4qkxl9NJbdITQliMLAlXhKsk15yjVuzbXYaqRmBk6R8
	bVnbIg/Ja/pK1lYIMlILAeaAm0LdkbQLcogCWrM3jyw3zT84acLwQGoo/bUI4GqZaqiyRhBQyqB
	KYa32Y7NQLy06WxJOg8D+9n9l2wjCkDXobh6ppy5ZV02LYN/yVRIgf+Nes9PqkuCSnmn79borU0
	X0=
X-Received: by 2002:aa7:9e9d:0:b0:8a0:646e:7e16 with SMTP id d2e1a72fcca58-8f08d2e93c3mr2507026b3a.2.1797425909488;
        Wed, 16 Dec 2026 04:58:29 -0800 (PST)
X-Received: by 2002:aa7:9e9d:0:b0:8a0:646e:7e16 with SMTP id d2e1a72fcca58-8f08d2e93c3mr2507005b3a.2.1797425909004;
        Wed, 16 Dec 2026 04:58:29 -0800 (PST)
Received: from [10.149.117.242] (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef8876654asm5170838b3a.36.2026.12.16.04.58.24
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 04:58:28 -0800 (PST)
Message-ID: <593e3c08-bfbd-44d6-9459-7f20dc1f2407@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 18:28:22 +0530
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
Subject: Re: [PATCH] scsi: ufs: dt-bindings: Add compatible for SA7255P UFS
 Host Controller
To: Krzysztof Kozlowski <krzk@kernel.org>,
        "Martin K . Petersen" <mkp@kernel.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Alim Akhtar <alim.akhtar@samsung.com>,
        Bart Van Assche <bvanassche@acm.org>, Bean Huo <beanhuo@micron.com>,
        Stanley Jhu <stanleyjhu@google.com>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Ram Kumar Dwivedi <ram.dwivedi@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-scsi@vger.kernel.org,
        devicetree@vger.kernel.org, Yadu M G <yadu.mg@oss.qualcomm.com>
References: <54889078481dba90f31a794aae19ef81b0fc813c.1797397676.git.ninad.naik@oss.qualcomm.com>
 <70023091-9167-432a-930a-940d19c3c3e4@kernel.org>
Content-Language: en-US
From: Ninad Naik <ninad.naik@oss.qualcomm.com>
In-Reply-To: <70023091-9167-432a-930a-940d19c3c3e4@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: hd9gN1BgkyJfMGo5Cu1aF051WLyxKUcK
X-Authority-Analysis: v=2.4 cv=Y+1tIReN c=1 sm=1 tr=0 ts=6b228af6 cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=ymbKR9tsC9--HFqUVoEA:9 a=QEXdDO2ut3YA:10
 a=IoOABgeZipijB_acs4fv:22
X-Proofpoint-ORIG-GUID: hd9gN1BgkyJfMGo5Cu1aF051WLyxKUcK
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA1MSBTYWx0ZWRfX8W8iZFzD2Got
 N+AyDXaMcRHc8XMQKXfgrYa+SfiiHopjgE8iX5/JIDDtBpcKmxgDO1B5Bo9ee7E7Si6yubmMeyJ
 jyA6Hu33zmSt+qKsGDpLaamBHJfBQA4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA1MSBTYWx0ZWRfX7QG91H7Ik7tj
 2AG68fQPJ0rYWlqg8an1gyx5KccJ8y+rMQ7n2Rabg6WZss8qVn9jNlV9P6f53EyTCnE2rS6Wdx1
 43PxYocaHOmdV1FZatuy0/KMGz6KT40ANaMNV8KolBPopclmEKP3iuv+U0Vz6iGAzRdqmncNEaS
 sBqqYp1xwOCFz6+CrK9n34BGte1zIDmle21+mswJIcbKxNBI1VQY6WiZaZGIliZTYwv2MV8W+C2
 33Yze+DmoORv3A9gm53P8S+cDlDA9765sU6r+TQje7NuscpwSZiDS9fH55F1bfdMyNub+d6HY2g
 osXwgcACmJafJpLqu/YFSB8fKlwcXw5AkZIZEsPz9nJFb0/jb+bXKKE5M/UykM58GittsT8feHZ
 MCF4Dze9m91mfXCnbZ4Wveqr7nsN5lZ13DgAT8rVrgqCTL+gf1C29Dp3UuzgzncWmY6NZ6mtCei
 qryVxCtEMCLlbkOArug==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 suspectscore=0 adultscore=0 priorityscore=1501 phishscore=0
 bulkscore=0 clxscore=1015 spamscore=0 lowpriorityscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160051



On 12/16/2026 1:24 PM, Krzysztof Kozlowski wrote:
> On 16/12/2026 08:48, Ninad Naik wrote:
>> From: Yadu M G <yadu.mg@oss.qualcomm.com>
>>
>> SA7255P is the automotive variant of the Monaco SoC. Like SA8255P, its
>> platform firmware implements an SCMI server that manages UFS resources
>> such as the PHY, clocks, regulators and resets via the SCMI power
>> protocol. As a result, the OS-visible DT only describes the controller's
>> MMIO, interrupt, IOMMU and power-domain interfaces, making SA8255P the
>> appropriate fallback compatible.
> 
> All this is fine except there is no Monaco SoC upstream. No such name
> appears in the dts and bindings, except Monaco EVK.
> 
Right, it is QCS8300 instead. In v2 the commit message will say that
SA7255P is an automotive variant of the same die as QCS8300.

Thanks,
Ninad
> 
> Best regards,
> Krzysztof

