Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796656513;
	b=jObZClmPB2G+usa/qkKCtQgXTxGdccW39xWnEZEQgxMTKyuo7wQ3Dc7JablzzahxsxYR
	 g/nwphRZpDL8HKaDynqE5txpBGuXsPVehFqZZX2U4HXh2OdwBhHYyiackn7O+GLpHG7OK
	 HxHRvyWTEaUTEdZqGSJomCCfAVxy5gvsixl1VFp/BM/SRukICqV0H1F00p3gXwAEpQaHM
	 G/U9BOcECDs2VZeezsugu2olmu420u7EbKUB3G3PtteDhnIX8p0abdWl6yl0Cly6888uX
	 vzO7ROcYMF7hgYIsZoDgfttf4DgcH/ud9nZklTTAymtO+xoPqpG82ojNHu66F8E1B6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796656513;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:From:Subject:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=7037RRBEt89NmhBXNvvR2BCT0g+Znq1Qlp9J+8qLRCY=;
	b=4lMa043Nmvj/woxWMIMQ9d36z3bSm/4wY7MHt8aKCgkZp2P+qlWzaZ5JkacKnMcjyjcL
	 VlgfJ/dWXwrxGjs0a0ZWC0E8YGC3+zDM/mm2a665b8GxaaPmBUWkPi25jc0Q71gwAB+Ag
	 48jxkyr2/pZNx6pPmoKq9EvHKrsoOqFr89F3t+l4o9KV/gLCUSpxVMcpgyDrat+Qhjg+v
	 sP8fzKzflvDAXEv0XfhBP9hL4FaU2+sDRmRFNScEiH9V4Co3ELbqdMjPTz3BzgOnj41ah
	 cniy7hNUVw26YgzN59pQxTiW3OKVAY8itsFtujLrfZp4ZpkjmjNNySZ2LFFQ+MJJy7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="nrPojE5/";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dEyAxVXe;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFF81606A687
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 15:15:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DFF81606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nrPojE5/;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dEyAxVXe
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AsCsg2889240
	for <devicetree@vger.kernel.org>; Mon, 7 Dec 2026 15:15:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	7037RRBEt89NmhBXNvvR2BCT0g+Znq1Qlp9J+8qLRCY=; b=nrPojE5/ccx5hQPt
	f0q3kcG4FAw7eCbxjMeytpypCy4oPZtA96EL28dm7m1gOb6M2d2vwPscGUwPYf6Q
	IJvvLiaDGCgwA3Q5zRF/v4hJnEouHZPj7i+TgLa5JGv76fZwUQzgVGiGxwg2NChc
	YVdlSdD570xlKh2uRA6MwXwpHfxITLt4LrWUE7wjEX+xaP/Xb+Tcr9btoD3zQnHt
	SWwKUg0X5MEaUdEJKTmoxNibBaSmtzBJQOuYpUCY0A08w9pTsKZBBOG7BKCM+w/K
	JDrILb5oj5BGO/vMQzc4JSaQ0Vgd40pknvHyTt65W6J5EZeaFtPRsZ61nijgXmbc
	CUL8QQ==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jduf40yc4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 15:15:09 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-93f32050e72so983490685a.1
        for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 07:15:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796656509; x=1797261309; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=7037RRBEt89NmhBXNvvR2BCT0g+Znq1Qlp9J+8qLRCY=;
        b=dEyAxVXei59vJWf0MJ2tE7vgKx2b3gHbdN5kx8nAVcl2oFlq87LpcHMx3WY7wMba3F
         xHEx+cNMvYvUxknbFOc+oZJ45bKmpzcl6N0Ak0eyK/V/dNx7MYFcw4xfLecyov6++swT
         cQDj1X3OWWIDeplDfIwxmf+q08/PY4kPKXHhmIZaJ2t/oNrFizGnnkj1D3oeXKICtx0d
         l533pNnYqdhXcGH8cK965M74FRvc0SdJfSNFqPV/KNfk7LGBdVeFDAUtg3ANhea4VLjg
         HDMIwBjinjJFw4UIKonOpnwBihoq2o81jmjR3AwfnrcjhfpCCczl0htsetRiEgJE2zxN
         /c2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796656509; x=1797261309;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7037RRBEt89NmhBXNvvR2BCT0g+Znq1Qlp9J+8qLRCY=;
        b=r0JDvvdLYw2XUkxMyIzDKespGmbyJQjBW/hedJEdN5ul+N96yw9x5Z2CKgGXtG4JaL
         jkUMXeP5kO9gknEI88C50PLhaNisOq3AqsNh0MjPq+JnWfwAicOuVwU/yialw4XVv+hT
         nB/Nb6cSzIod+9EFUZ/SQvQlnNg/XWiegAoUsfUBb8c8Sot12OPaNNEtHQGvRtIDWugx
         yz4wPU9BmniKBmQn9O9q3JJ3FmITiXvqsnxh1kaM/66cfJjEljhh+caJ6ZNKOoNhp6wk
         LF0eY4cDWi8ttd1OsrLsIfVg16o+9CPpoogkHmgRsqAARkC2XyRcfSVmHULY+YeOUcVa
         shXg==
X-Forwarded-Encrypted: i=1; AL+hErEY1hlrCdnQ5+mn92RnhOLdGtfWJT5bxo2eC4FQRDR1xKckDXkYAFN8flXEo98wddaOUpIZgBvyQvWM@vger.kernel.org
X-Gm-Message-State: APuU4Z+GPcAhMauiW/mXvsjtm+56lyKDtWep93zzV7I+2a9R3VA/mQ7y
	P0Cz6C8DI8BJz35FAyBxqu8MwQelUkrY4/I41Q1w2CzJGCPUUpqTj0isiCtxpO4MOpwx3MiNk+B
	aSyrmQ0FsiIA/2UsNpK8SA28UezqvVP21BgmwqLBCZTjd/gU3yce2sm7bZkxgOcnY
X-Gm-Gg: AZFdTZfiPQGNUGqyjEWXjPjmsminHXOWMKFOe3xry3VqlMbVBmAilBvIIu85/zZ3bk/
	O174E72hKHmglPpFu2Dl0/Tc/wLxwWtnW8KXZE7o3jnF8LMb0C2ylO7cXvQvL+CoYWVb8BOjMXT
	QF94VxpEFWKXF1GF0lZGSCbm2VseOoAVnbrYY+YrQSb1al5xDWqk9+cWQdVh/XNkU5CspnXTGVi
	lJeWk1lmKklLs+HtG1JqNIow1fU/EzPAIknG5Zuh/2DV0A6FBwkMT9jUHLvrBW+ExQxeA1vt9/D
	CrfDsNUsNAy1bBI25IbTCtEBQgompI+6ZF/r6JKj1tbFdgFKylR3qkhMfcM6xhgsEIf0pI4FtW/
	FdG6n0MUOo7XM8fp126qWLouTAJQzic+QMcoZqE6AZYtoUmGxTbIhm9X04Vsh3Mfl0Z0=
X-Received: by 2002:a05:620a:4411:b0:94a:57df:83bb with SMTP id af79cd13be357-94a826b6eaemr1700554885a.12.1796656508858;
        Mon, 07 Dec 2026 07:15:08 -0800 (PST)
X-Received: by 2002:a05:620a:4411:b0:94a:57df:83bb with SMTP id af79cd13be357-94a826b6eaemr1700544585a.12.1796656508224;
        Mon, 07 Dec 2026 07:15:08 -0800 (PST)
Received: from [10.40.99.77] ([78.108.130.194])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c556503e62asm77393566b.28.2026.12.07.07.15.07
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 07:15:07 -0800 (PST)
Message-ID: <56199c49-136a-4f8b-b65a-f087507bab5d@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 16:15:05 +0100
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
From: Hans de Goede <johannes.goede@oss.qualcomm.com>
Subject: Re: [PATCH 1/2] arm64: dts: qcom: x1e78100-lenovo-thinkpad-t14s:
 Describe the PCIe M.2 Key M connector
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        manivannan.sadhasivam@oss.qualcomm.com,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org
References: <20261207-pci-m2-glymur-dts-v1-0-adf125da736d@oss.qualcomm.com>
 <20261207-pci-m2-glymur-dts-v1-1-adf125da736d@oss.qualcomm.com>
 <23bf8937-cf75-4ec4-b832-c9a0b9c9e2a2@oss.qualcomm.com>
Content-Language: en-US, nl
In-Reply-To: <23bf8937-cf75-4ec4-b832-c9a0b9c9e2a2@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: kSNcCy50Fh1nUny4GUxGgKQKJ5VOqvx1
X-Proofpoint-GUID: kSNcCy50Fh1nUny4GUxGgKQKJ5VOqvx1
X-Authority-Analysis: v=2.4 cv=dJszC+Zb c=1 sm=1 tr=0 ts=6b16cd7d cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=rrvG0T/C2D967D07Ol03YQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=8TDD6eQzMhtxZVWb3vMA:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA1MCBTYWx0ZWRfX81Qeo9cslS9a
 KDjWGS7eR57nCLq9avEPKCbmJ3lCw2MKtcB1x92aBf2R2yL7FoqkOIFYPYp9fg0JKzjnb5MC3uX
 AvQ7UmrCGKvc+OBWI3N94ygZj3MU7jw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA1MCBTYWx0ZWRfX4nMyyhibaDqm
 XOmUqthD86rJDCsv+G5wK5jtDhQX+YKy1n86RjikIhinCKqHO909llBNGltWZkE9mIKsSJFWVhL
 iNAMuixilKZBste8S4hPeEJOmnDqv8JG+qX5eJPmWpiIsYrNQeH53RLUYh2++ypCFgY4ZmRo4E9
 FwZ1HrqrBMq1EMsfxXJ1m19VvFniyJB/NPHi6XyAWl5dQbFokEhpF+UyQv+MkLaV2+9n+/1s6KY
 /DYl54bxHXPAaRbY0Y6BGQmMNrV1kyDTzStj6aY0it9WJT6XCkbSbJ9XpO6sV7NmTiHmyc3JqXR
 QRZxnAT6/Nj0L8lqt/BcE0gz2vxy5tifvZgtaDYG5iRvWQz80RGurRKzDpBfp3EI/1dek5OrvQc
 0R1FNBzMIp0JcvqSRk2QsLjpZ49CfglPKIekVyl3KJUG/lRu1m4KpTRH3YE2nnVhhj/t0pUuhqS
 8e9a+tY4M6fSeN5ix2w==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 adultscore=0 suspectscore=0 spamscore=0
 clxscore=1015 bulkscore=0 lowpriorityscore=0 priorityscore=1501
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070050

Hi,

On 7-Dec-26 16:12, Konrad Dybcio wrote:
> On 12/7/26 3:38 PM, Manivannan Sadhasivam via B4 Relay wrote:
>> From: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
>>
>> This platform has the PCIe M.2 Mechanical Key M connector to connect the
>> SSDs over the PCIe interface. Hence, describe the connector node and link
>> it with the PCIe 6 Root Port node.
>>
>> Signed-off-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
>> ---
> 
> [...]
> 
>>  &pcie6a_port0 {
>> +	compatible = "pciclass,0604";
> 
> This belongs in the SoC DTSI, PCIe3/4 set it already, but for some
> unknown reason, 5 and 6A don't

IIRC doing this in the dtsi causes a wifi regression on Abel's
Dell XPS13  ?

Which is why this was done in the board specific DTS rather then
in hamoa.dtsi.

Regards,

Hans


