Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796209314;
	b=LVL4SfGSCizVf41CgKD4VoQbXGSJo+ck/srLXitKvW02gc7p6m2uEGQpZ/86v+EljauX
	 4iu4QejQ7SvhueFLQpraI85Y8A5lR6KhLOWKBOjWehJ1BsqoIDqBk+EEu9XM0bdqoRVDV
	 s4B98UbAmb5YteRRgiQXPatIksj4Lr+73Jg32HdjkWN71Tkzc2/dlTpX0yBCdVSnSvDJD
	 2QZgVOMQmXuO7C82Zlt1m8dqcV6idQRDtE85ZiZ5evYiLaxJGNs/2uAgtmP2X0JnqsQ9Q
	 WFhWzrYYV+q3NDefOxWeGLt2h2GKvtNTVh3C1Ad23pQSa8EvnIMmk1nzPAnmtx09NjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796209314;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=z3ZP4eLDHU+4x7j5V8UV5psvn0zHzAXuqg7x+zeUB2k=;
	b=Y8C1afHYrofVQ0VCb9IVP+6MFWLLxLaphGT0FQPyTkJqmJyHpqQ41rIYSxfIz4sNGmPr
	 8DqcflsIrhRbBgoPmHVS/jisJeIf++Erb2qp1hWSUqc/h66YHmH1TQvPItbO0XMrQh/ZD
	 G5nnxf9z3coMFkMQ1HRL9pPNu7vKUcms05YpJ1CluC6JtdgTXIuSqGAmPOwDl5J7Ljdrb
	 o2FsdqHzIwIvM7D/mOFFRHkMGfdpR9oki9sabb0rGO25sF7MCt9B/OJL5bhViHcuYFVE0
	 z2Mz10V9DbBoVjRutyiK+SEyDUOIpBBwuTaanqoQY4AY5NZir+w8WXo2PtHcZOzKMig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="aYjESN8/";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=H5Le27Ku;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6B0F606A323
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 11:01:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6B0F606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aYjESN8/;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=H5Le27Ku
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26pGRH3829944
	for <devicetree@vger.kernel.org>; Wed, 2 Dec 2026 11:01:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	z3ZP4eLDHU+4x7j5V8UV5psvn0zHzAXuqg7x+zeUB2k=; b=aYjESN8/i10irq3d
	o8G6hx2JMNTEl7z2eopP/JymkrUCLNxF9IR2FqX71LzIxBrRol0dvWrvJMsnvlsl
	jmGG4BfhGm8SbQKs85LbtXxkEdb51L0Ub/hHSMbrJTUB8ZAcTyb4CuF+9KpPm7nx
	f5HLKWMT0xc7wYkZxmVugaImt5/xmIoiIOC4+oqjYSGxVm8HtSQQZc8HBtl/kM7o
	HGBoXBaVP7VT3rv2OjbvWFtx2CffmyCgOi+SXZ1p2qRJRirEMJ2QHoHuYF25+Too
	dytsyFIeBvfzJEdKAut7/4xQH4yaChfORAHBM1SHsHZFE7XjxifxUL/GVfPXPRql
	tnfgNw==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4m9k6ff-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 11:01:52 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-949664eec1fso170648085a.0
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 03:01:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796209312; x=1796814112; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=z3ZP4eLDHU+4x7j5V8UV5psvn0zHzAXuqg7x+zeUB2k=;
        b=H5Le27Kuq36Zbwc2yj1KT+e/Ybx/RBMa6WjcivVn9bu1Xo1MkS3DNIaaNG2k6eiLVU
         zc4mcRyCmiFMujVoY6X12U66yf5N3fFVz7Jgf2lOb2SbW4LM89jahPY3ZgZEFJgIsucV
         qaPLN4KM2JeAmnpsZMNOJM5Ktcy92a/WRv3Ujg5LnwJLZmtvnA4N9yY8rRBtx5v1HiLs
         tb4lO/8rlKNYCgcjL6ZZ9t/dABYcXj1IIFrLQiJfa5x9xq1hItykUgc53aWOyFOs3jo3
         mKR4kipxe2ouUXUbsTn+pBTg4Kw0i1+JAsO2aX7KREVE+NHwwubB204sBDNJZb1QlW7V
         LL/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796209312; x=1796814112;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=z3ZP4eLDHU+4x7j5V8UV5psvn0zHzAXuqg7x+zeUB2k=;
        b=fP30Hmhznawj9wu/WHVdTLz4XCpEiwbmABUsDoYCtUaRIxBgLmJm+UWW6JGSkF0L22
         98sWsk9N+lZA7DaAHAU0lKGGDZj5gySGiC6uowa8HrZkruCT75aJGpVB847PKg8a/Npi
         8zLiJPmsPIntbCUpqcU9E9wod3wQWKZFZkZjnJWEcxRa2OEhu+ndTMh0Xw7A+4ZNgpsB
         HXw1Xjk1Q9Ih53eUsl0yDVq8XkeNPjM0ZnpQv3CkKtF55MIZUwfLCLEjQZmxq3Lz4UvX
         AjT6yJe39UlvqJn9Zj4Ypzijr1GduDRxqxt059+tPk1Y5dLW7oeiN7UHBcq/x1JuHj2e
         GX9Q==
X-Forwarded-Encrypted: i=1; AL+hErENcTndTxx25oJoyl2ZxRpzayINS0iMPLHZ0GDb15idUEghnX0CXra5YWiPQS+IIaX6IdUaMMTwLwZL@vger.kernel.org
X-Gm-Message-State: APuU4Z8xMSSwlQjrCPkf9e384eApb2EH64kBmy2Z/eTIAKGLMj3D+eqO
	V2kgGPgaTETmkmpjSPqYd3dPEvXRqDm4hJfziedX3oNUj6HYTmf4+EEo03RNErCZEa8sf/rWm4P
	ynp95gCSEP8VN+BwQIRPpzz9sYPoIxETRHeWw/ScYmJav6rLMFNUJnZqTkiZ5Z0Ou
X-Gm-Gg: AZFdTZekg1Po/SGdRdl8M/muRhb7GGknqrYmtlkYYXXjHCutL4e0pjro0zefC6LGmg3
	T+DWNuS1cutG/lw+k7ogQtYYsRVFaBnfFA6MCiCA1g1KyMmSPUh/1gPOIAuDEFn0ktsPrsUKetI
	1S/aTRjOYeMb/KDAiEZGkA7LzYt3I2qhEgELFJ1QS3y8Z6TE/Noaformhp/vIIeav7LdK4mSyBy
	0j+nq4+mDPbIg/ORlydtv16D0ow7XE7AaGxtDKxm0zhyUU/ha6Z53Laq3kpXH7QjmyZrIyG3Dim
	R01BXrTKIh8WkmIYv9M0O1xuyedTS4Gw+ChlK1L2AiaHc5HhL2qAstMivQULEhHG7iugkqOs/mq
	KMeDwNyXmzYwA6//4d3FQxjBda4Mfl4lJpku6KEWtIuefoebt5vBPdWUJNMARPND31ehLwg==
X-Received: by 2002:a05:620a:6587:b0:94a:26da:35aa with SMTP id af79cd13be357-94a26da3683mr2603180685a.3.1796209311881;
        Wed, 02 Dec 2026 03:01:51 -0800 (PST)
X-Received: by 2002:a05:620a:6587:b0:94a:26da:35aa with SMTP id af79cd13be357-94a26da3683mr2603176985a.3.1796209311424;
        Wed, 02 Dec 2026 03:01:51 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ba37109b55sm15678379a12.32.2026.12.02.03.01.49
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 03:01:50 -0800 (PST)
Message-ID: <ec9a35e4-3751-4583-a9ec-685804a49556@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 12:01:48 +0100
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
Subject: Re: [PATCH 2/2] soc: qcom: llcc: add configuration for Seca
To: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Conor Dooley <conor@kernel.org>,
        Jonathan Cameron <jic23@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org
References: <20261130-seca-llcc-v1-0-c44750b05f34@oss.qualcomm.com>
 <20261130-seca-llcc-v1-2-c44750b05f34@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261130-seca-llcc-v1-2-c44750b05f34@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: jzEauNXyxIQ7otbszMFZqc_wjWqORcNm
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA0MyBTYWx0ZWRfX1UuXvvxHBbJz
 zfQy5wJExfVZr5CkjBUhBNfOeuh9bvaGDbVsMA5uj8xix0bEFSkxyMV0BUVhcBuqcoAjf0UM26b
 dpfmet5D50oN8UY4mw26JvhzVY1ZX88=
X-Authority-Analysis: v=2.4 cv=Y+1tIReN c=1 sm=1 tr=0 ts=6b0ffaa0 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=7g82fDSlZGDnzrlSLkYA:9 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-ORIG-GUID: jzEauNXyxIQ7otbszMFZqc_wjWqORcNm
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA0MyBTYWx0ZWRfX5PLFubfzNYrz
 P+tKXOM9j2/uJQNmWGksGt+GXlwpNrR1Si4rDZe+ts/JLTELxTmqFG0fZ2eU4K0Yzy0LX4HfVt7
 3tFRnfnVyvRGtrUbIAoKMdJpf7zbDcjSqz+ggSCy3sm2utBsjzImVCwsyu5NVphzRtPSZEDBYhP
 bL9LpWRprDDOVI0Or5ex4ZaFbl6CL+UyPeD1j67EBO9EzDLKe8iEEhIgEeCbYTpu4s3o95pIV+N
 LWjpOchdiYvQdYR4IRvc2q/GjRuIJe3XYJVRX9zlu9iyS52rIihAYKhejpc0nSPDXwm/dilsA9B
 LCVR5mU9k6mzsDFOYlwwIKWC74WyYv/EfLfuJh0BitBLbX/wsLyl7Bh1Njt5ibZwmUU/4BlJbee
 +mcXjD6cbOLiId+j+pFk9JG+bqPHiYMms1CIVU2gshForWAeJTGFLC/SYgHdwyUHInuH7y+KP9q
 tzMc+lFpXGG4bXbgoxw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 spamscore=0 adultscore=0 lowpriorityscore=0 impostorscore=0
 malwarescore=0 priorityscore=1501 suspectscore=0 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020043

On 11/30/26 4:25 PM, Bartosz Golaszewski wrote:
> The LLCC on Qualcomm Seca is v6.1 with eight banks of twelve ways. Add
> its own slice table as none of the existing ones can be reused.
> 
> Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
> ---

[...]

> +static const struct qcom_llcc_config seca_cfg[] = {
> +	{
> +		.sct_data	= seca_data,
> +		.size		= ARRAY_SIZE(seca_data),
> +		.reg_offset	= llcc_v6_reg_offset,
> +		.num_banks	= 8,
> +		.no_edac	= true,

Please make a follow-up patch wiring up the other irq register
which seca needs for error reporting

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
