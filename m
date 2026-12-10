Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796892146;
	b=aoM4vrwRZ6aBMhOjKBCPF5OtC6gplOSqAz4tl3E7zazbq5nOr3yo3qclq06ifVhyFI2k
	 2KGZn/lxxj3AhdgjkjKlS5YchFe3znklMDej1b7Wx6B9A694Fa7O08wqd1zmOQxItOGhx
	 qXCGooxs9hrpvL0Vzd5XYF25NoRccnxb54R/NJN3E/sqIM+GohVjN4OBRDFjqTVxWe67+
	 Dvma2A9DAkFq6lmMAEnpQ2b71MgRGjQvqBwMSVIoBM7Bsc2/urirc868dRZbql094CT6m
	 h0u+YzKNOcKANBa++16ThIlXIdu764JO4Cq+EIrZpc4gpi71XfLrgNDq25jSgCvQIZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796892146;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=gl/6zNfPOXbWLkfR+Gg8enqRRr1UW5MxfLEDSDv80qM=;
	b=3c84Cx6vI5LroVGjjcfyBNSHq3fUKgMZzs5plOuZQ/bgQgoW15oNvv+nNeeqJuVHfhSO
	 nW0FAgISv6m5STp9urqFKgHT9NEx/O85hePYlI5BnkzKTmSxrfh4dq/lLSwYrfCLukBhd
	 +ClQE99+yXbXCTo6RoNMoJT7NOo0vkGZumqJA+1Ni2hoC5n1OvbPtEOFor2kGhuN68bFt
	 DrIAs1Rd3ILlreXZXYPt4UWpzqH4piIErWoiAYmAeFPkMdQJ1oGV9xxeJ8WvkBDXwkhWb
	 C5Re/Xjx8vR4/ybICliR+zcE5jMh33uj3ZMKNeE4eqcmPUvjAV1IeGB9cpGHjAk5LrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="ex55oVl/";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=I2HmGKaG;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED200606A31A
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 08:42:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED200606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ex55oVl/;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=I2HmGKaG
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA7qKUT513613
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 08:42:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	gl/6zNfPOXbWLkfR+Gg8enqRRr1UW5MxfLEDSDv80qM=; b=ex55oVl/bqk4Djd/
	yIpVHYcKwBn7u6e5zTCgOfcgqaNdrnh1aNfOY/m1M5vSitAYDHsJmNFsjOqvZ++7
	Vm6LkjgQEHgww8JktlMvjOCyobpYhyjGTXUTiyx/ReUnR+RJmHNw/YN4ku2JmxKE
	MA2sXDrxuxxgouTs/7HjoVA2kf7ljC+G92StB//hd9Jea3TKv+b8+MXABD6H+cXw
	/AiZ/3ElnZqOyCTPO2FOtzCSCM/K/q6WHqosqbCaGR+NtAXyuuKasZtIuZC4qrwN
	bTvUpaQMLb+fI4U5x/ZCuaZcGdVlq1W3R5ZpWwItwb57/PzJua9m5nD6KBb8ZXH4
	WcBn8g==
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com [209.85.219.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfc0k2wg3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 08:42:24 +0000 (GMT)
Received: by mail-qv1-f71.google.com with SMTP id 6a1803df08f44-921dd7f7065so2384446d6.0
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 00:42:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796892144; x=1797496944; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gl/6zNfPOXbWLkfR+Gg8enqRRr1UW5MxfLEDSDv80qM=;
        b=I2HmGKaGTJ/0wxZpHwMF3qpbtEjzQpPG2ZqJ58PyNqEKgoxnGvdfLvucwjC3pkD7CC
         3OhSkEsZavxs2JUXGm6We6GAr8ONYaihKJJP4Uyu3HBBPODVP3s+TjiGxWnDcQvHjRr5
         lU1TRN5eOZHLe3jHPVJpAO4pOKUcdxOaQEaWi50e1iOzquhE8YI6P/JR8+w5V7Ubwrq+
         g35xeEoVu4QToeMEoIcciWBWmuKphL/eoEFYiKHcQNWCp4ekm4LDXL9GKjs8ps6yd5RT
         AlGt+bfR0NVYcEzZmNeojIKthJRrbNzECVPz9D+aMBRKF+8ac/llkA6kw6n8ycCKzF/u
         mZUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796892144; x=1797496944;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gl/6zNfPOXbWLkfR+Gg8enqRRr1UW5MxfLEDSDv80qM=;
        b=pa+FAzmTGqsXGMtSivH+85OvBSgEHW3BVd/tKcUhwdAhFWQ53E0wXx4yl+zn4QHubY
         SlQhTM3v7AFXqPOPejIH/yjNoMCZ5WKvtMdBEPCQEbWPawOerkXBZsvtu5IfSyZso/iq
         V7vO9UolufB/jzKZtT8z6ww0vJp/01/jcND3EGGJXK+gLNN9pCHd7sEGjwRXCI1qsb/w
         5MvdA550nwJxQCs2wH8ksDPlY3aACCXbfTkwvjU9ZeKE8HJFo3XL/QCotqA5p/dnUHJy
         7Xjksn+XOWnocWawfkoNuljvDKZd7FoAoUmI7ov9fTKPp4P+eba84mHdr692Z1xEUJpl
         3N1A==
X-Forwarded-Encrypted: i=1; AL+hErHMqUN0XQapcWFGsqxnmd4u8pXZpjnCL1TW1+UYSn+V5TJBKn4QvhrRMpQm8NVtgMOterq9w2B6P8g5@vger.kernel.org
X-Gm-Message-State: AB4q+uGxdf1QNJ4qZDLaQ7DTH1HvhF/gTybBpDrtsXq74QdVs+zwT4MS
	H3gtmAtDTgqE8X4H3qEOQJHPcdEQmkDfamnlXHXTq3QvpL6rd+j2/7glz6QbWyhpsk1FFkGuSe+
	JKTgWkuu+fToW2j4wnaPJl2D4GNhLdeTRxnjk2yC7ZAEi2RM82ZA8l5fDVRhBNrli
X-Gm-Gg: AZFdTZdVbi+4Rx7VFrgmLuhrARiofHenW6ZXjKegldKPI+A70pMYax0IzasMpx+wvJ1
	W8VvtX7xrR997oihOLKtrGRtlWyAsVOAm0YM2XRuAA2mcqtmw9QPosjX4c70Clxm53dDsmouDNt
	mlNjoKkmAl2t9K943HtXtiJA7TiS2Uj7i75D8B+TYWWyXOTN0YPj3Amf65pa49LxXxiAcIFyLx6
	6MaDnCMA84lqeYHAb1jCqTGw8g9PEFjO7gKXUyEggdg89kc7q3gJhPO9l4+U/ZSSFlyiRMaiQb/
	MfnxwmUongTmnZNDW/XinH8E0CprW7pjcsNIgmv7LO4l0N+w8Cu6L6WJgtqOimMtZxRwcN0prEw
	DNzJp3uoVGhT9234R77VlN0XNWgINgPcIyfeAieQW++Hwvs5ivDKCmNmm6392c2N1RuWa25A=
X-Received: by 2002:a05:6214:1248:b0:921:e1b1:77cb with SMTP id 6a1803df08f44-923c9ebdc93mr79109626d6.0.1796892144080;
        Thu, 10 Dec 2026 00:42:24 -0800 (PST)
X-Received: by 2002:a05:6214:1248:b0:921:e1b1:77cb with SMTP id 6a1803df08f44-923c9ebdc93mr79109196d6.0.1796892143551;
        Thu, 10 Dec 2026 00:42:23 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6be6666f92dsm1621716a12.29.2026.12.10.00.42.19
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 00:42:21 -0800 (PST)
Message-ID: <f00d6dd4-051b-4845-ade4-af32a3adf1bb@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 09:42:18 +0100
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
Subject: Re: [PATCH v2 1/2] dt-bindings: arm: qcom: Add Maili SoC compatible
To: Yijie Yang <yijie.yang@oss.qualcomm.com>,
        Prasad Kumpatla <prasad.kumpatla@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org
References: <20261208184155.3615314-1-prasad.kumpatla@oss.qualcomm.com>
 <20261208184155.3615314-2-prasad.kumpatla@oss.qualcomm.com>
 <fe275dc1-0d01-4432-b7a4-1c11a39fa689@oss.qualcomm.com>
 <556023cc-c0d5-44e2-a5c5-bfa1003b3a99@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <556023cc-c0d5-44e2-a5c5-bfa1003b3a99@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: S9Psm5EHCbnZW4oVMyhi5mGOpiiw6zNv
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAzNCBTYWx0ZWRfX6YrmYHvKYpwM
 FCbCjnSzA1ZEKkdqrseJKGCMvREucPAr5Ltt364VHOgmKqGUQStD9IE1Ca837/UiqkJ66jRHArU
 YRtlZNCAYRYJGTLsWl6QVW+TTtXhEMs=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAzNCBTYWx0ZWRfXxdiaRxs4KyI9
 4PEz77AKm6YC4BTKAvTUILWaIkWfKvXQrxNsR/23rrA45tBwMjDQvC4aIACzXwZrMZbUp0nw/i2
 gp1SMUjXGTdRzyuisY3EYN3k0nvPib5UZJAV6VkfbNnX7xviPNKLmw/3w5V9YlnRwfhpg7KrShs
 EA4AfSqCqwv1GhmKZl9SM4E/Rxl2kFgwSAP4AUy0RF30OCnVzzJdH3EiklPn5T8vxpAe/YjbLPv
 2KuszfS19A9t6iV006FgGkFJzVUHSJPngEzYkoxBlmCO/LyEAMifZhsg8uQKkoKXW9N2vrJX5XA
 m62nEB39alqcJizIt3VZ2B+A9Om8emVWI5OMsVsvV8bkfPjaVue+cp0xvhsFyyEfhVSuWwg4aw/
 l69gd2/0CMifhVYCJQD3BU8kCnDAW0Lv6D1/1PLvA6angA16WkWVL+1JibAqIeMb4iIvnbfXgRv
 hoZYssCUFjRxPvp3HNA==
X-Proofpoint-ORIG-GUID: S9Psm5EHCbnZW4oVMyhi5mGOpiiw6zNv
X-Authority-Analysis: v=2.4 cv=LaOpeTfi c=1 sm=1 tr=0 ts=6b1a65f0 cx=c_pps
 a=UgVkIMxJMSkC9lv97toC5g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=IPQQAa6dfdjyyo-EwhQA:9 a=QEXdDO2ut3YA:10
 a=1HOtulTD9v-eNWfpl4qZ:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 phishscore=0 clxscore=1015 malwarescore=0 bulkscore=0
 suspectscore=0 adultscore=0 spamscore=0 priorityscore=1501 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100034

On 12/10/26 3:57 AM, Yijie Yang wrote:
> 
> 
> On 12/9/2026 4:03 PM, Konrad Dybcio wrote:
>> On 12/8/26 7:41 PM, Prasad Kumpatla wrote:
>>> From: Yijie Yang <yijie.yang@oss.qualcomm.com>
>>>
>>> Add the qcom,maili SoC compatible string to the QCOM SoC bindings.
>>>
>>> Signed-off-by: Yijie Yang <yijie.yang@oss.qualcomm.com>
>>> ---
>>
>> But why if this commit has been in -next for a while:
>>
>> e36a49b011bf ("dt-bindings: arm: qcom: Document Maili SoC and its reference board")
> 
> It has been merged together with the board DTS.

Correct, so what is the reason for sending this very patch that
adds a "bare" maili compatible?

Konrad
