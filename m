Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796999668;
	b=NyT9MO5UlXgWwa8DKt/MS11qelsdwtilGM9dDZt8l2AqkMppi7slEEZ1UrQyM3kCyfvs
	 np2jqylorZ84Zi2bdEq2oD57nBz30uHZHmToNAKtL7tZj36p4NbGXSL/A7bXqnRa/Zm0Q
	 jZDaYGKAe8G26F9DbltRpQbIkCsNV6dfsEkgVTu4+tkBHTJEBRFMiUj9ZVULXi+By8+ow
	 N9QHTne18q9bbLG+v+sbhbIE4sQC6LMeHrZmxD6Ta1EG8xoILFWyvCphM09OuGHCBrS9N
	 8fJo6q/kRjTmg70h56RG0wvF86ZBZOQR0AhLb3h3g11OWcjqkLQmtOipNNeSHHetDJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796999668;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=hsczPvYB+qNx9bG5c52jlhry3Eyt5u1iYuLwXRNLdvY=;
	b=xF+HtSK64RPiur3av6TBR94LQfa/tVrKWyi+r6axSqloA/dtF3fV0CUCR0E0EXoyF4aw
	 tUK+5TvTxVvtpkXKTgM3HM6yzErGIbcR42zDDGuldzUVsEdTagbyFbkYBkcp3fe11or4I
	 0HRJDjhB7MtY35whwBUXliiEfLlyTA6WkUiZ66d/4Y2bH3eIyTMsavxX16T8T9eKyf+q1
	 JAeBUQmnW5e5QW6+Bh8/n11+m6dWyDxzCCxPjTOeKEouvJLHx3EVrIzQaeJiHchlq4RBO
	 PjRxjqyt/EtDaK7M7r9RWqDzd+xmZ3UcXUokjd/nXOgF+mKe1y3bRAw0PPzDoMJnSNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aGFKzSsj;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DTOYmjOO;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3393606A336
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 14:34:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3393606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aGFKzSsj;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DTOYmjOO
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pq2m904771
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 14:34:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	hsczPvYB+qNx9bG5c52jlhry3Eyt5u1iYuLwXRNLdvY=; b=aGFKzSsjBv9p0zyi
	9NKQpIyvrvs0xvzeDM6Vw7UQOyJiqKryRODTi5cc35nAR4kJGD7C0EGhdiQ0GouX
	6d7Q/+RFAR9HLOvbHWkXgz052ehSSaFHYKVTe3jM65JWqfibcaTm/SZv1Eygg4Yw
	01HRkc3yc2vZ+Tr0ZK0ZXDeCtSw/1T1Vpt13gO/qcL9Sr/XGX4kDk52f5tBlllDx
	ZRVrDrSBj4RK5ia15wM2YCBxju6iQTA0jxRkewkEZ3i2X0jB7ouXFzLDI+0kYwYg
	CSLGbdpl14djofQdyxzuevCdEYg/vF7ykH/MCheYtu+imvrXs5CaPsQNdUM+6tBs
	vt36Kg==
Received: from mail-vs1-f71.google.com (mail-vs1-f71.google.com [209.85.217.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg6bpastu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 14:34:26 +0000 (GMT)
Received: by mail-vs1-f71.google.com with SMTP id ada2fe7eead31-7cc450e6e1aso33039137.2
        for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 06:34:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796999666; x=1797604466; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hsczPvYB+qNx9bG5c52jlhry3Eyt5u1iYuLwXRNLdvY=;
        b=DTOYmjOOjHLtvpJX5Nj4MPNxxevxLuKdAwBJQQQpT1JrfH5E+TTcheYvU9ccHyps0k
         4viUg9B5mL4R4cEUzgslncE3MmWfqkpzGEo5sVBjaQtD9xNLPJr6wrm10GnEwMPc5EgT
         lR8b2jBPD0OQxln1S+93O7SHiP10Cvj8be7mR3aq67ere4t+sp+irbXfEVFzTMWj0d3c
         tzIA/xfQqiGXZzCnyPt1w7ZiOSkP01LL58tKv70NrDG2pAXHsWHhhdrXJvgC0wOUdN6P
         lRs+uhQDRaK+DN6kw5QOrNmJki00pfHmScF+FtwCk8bWs3avDHht7eQQ7s2N4Fh8i0bz
         a8Uw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796999666; x=1797604466;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hsczPvYB+qNx9bG5c52jlhry3Eyt5u1iYuLwXRNLdvY=;
        b=1E8h6USMeCjpxBKFIYrMR3t53t3IBJ/i/0nnid31e8Q6VqgX0XYcDeciDopk0j80nm
         9LI7FUB3pwyPC12nzgxujjGfnqu3MdmNfdLmtmZBgnFefQpvIR9QlgtyKbY6b2n5X7jc
         Cd0xDTEoITjBwZjrSK0t5yiFeFZ2WyNycfFEhDM56KIpbnIEqh88KO2l+m0LeGuPJ6SG
         0OBj2mmGi7gWS+2kONhtCNRvbonM5QUpRiLEfh3DC7xQKZ0PRxVQBQyLPEB4vUKxsXgc
         OsaPKLw3/Ei5stH8W70Tma3HTCgX4dam1Pg0Z8ZTCoTiyioOf4QTmYZLDHanbG7gm+aJ
         GrPg==
X-Forwarded-Encrypted: i=1; AL+hErHBcrtn3vqWrI0EKOYCw7ZlEVN9kCEP6DNMcxQGrOCgqjJd/v9616gqTdjtwAxq9n2Ve2hzqwcsxHEf@vger.kernel.org
X-Gm-Message-State: AB4q+uFK3skcbx456cESk90YS4udI8gLsSkjNBLu6V5U2TvtUHDeiVSo
	XlFAnLrMJEt5UOOvAOPbmKPQ6ew8nUepsgOGRDTwyi0v1Z9aMbbwJzciHgJPUr8dyNgiczXcBlU
	ccHpAobKycDefftV6buNWZzMQnyQosYEFNbW3jdGRpqkghX96ySw2I6w7N4s9zG9W
X-Gm-Gg: AZFdTZeva3LgR++NVpXDRVnfSChFueKwaUVpCO3VxOqqjcjWtEB/W6YvW6PvApyJDrR
	l4gcQ9arRTqwARkeRuI262lw47TJSqaubGVIDW+zkM4TBxWkqUzoOkAzeBff3oHPu08mQvfFxV6
	nIrtSJXilbAHD0xGwW+wCoSLItSg6pyp+Ybt2Vg0LKNUe2ccSl07MSXpnebeIBCHBlIohZK+Cn3
	FnWmPhfxzOvkYtXkn0sbALV8ecyjUDORUd9Nt5NrShaVMYHfBZT86Cc8Hv7eR43wRPwPrA0uP0t
	bPeLf8GwwOVEQUZ9mLr23d7ZKpk2Jlno4A3aZbhR81f6b1r+ZnWq4s/eIpSKU6dF9h3US3SQLRu
	lis1RP4Te6xXB5YQxK9y4O+OC9VqfajK9iX+tZ5uXHfR/QOHLTKCxRbAVPVBiAWucfoHgPoo=
X-Received: by 2002:a05:6102:a15c:b0:7db:28d8:2f0e with SMTP id ada2fe7eead31-7db72d4307fmr1538546137.1.1796999665598;
        Fri, 11 Dec 2026 06:34:25 -0800 (PST)
X-Received: by 2002:a05:6102:a15c:b0:7db:28d8:2f0e with SMTP id ada2fe7eead31-7db72d4307fmr1538515137.1.1796999664988;
        Fri, 11 Dec 2026 06:34:24 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c504a389basm569968e87.48.2026.12.11.06.34.21
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 06:34:24 -0800 (PST)
Message-ID: <ca83b1d4-1f2f-41eb-bbd1-32bff95e002a@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 15:34:20 +0100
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
Subject: Re: [PATCH RFC 2/3] dt-bindings: i2c: qcom-cci: Document Nord
 compatible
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
 <20261105-ccu-v1-2-3accc4b901de@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261105-ccu-v1-2-3accc4b901de@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1NyBTYWx0ZWRfX80PsVIIKMw9R
 JBINM4qzUU9z7rcQPfVigxFxEDoh/5QqOygEGjyBuHytnr3SDqcyVImyYEDHDz9V+VY/YkvZNI9
 xXHDn+x6iIW179rzEkjdbeqHSvVE7Mw=
X-Proofpoint-GUID: T46mSRcrTrmo0ctJafZ5huIq8C4evi4D
X-Proofpoint-ORIG-GUID: T46mSRcrTrmo0ctJafZ5huIq8C4evi4D
X-Authority-Analysis: v=2.4 cv=f7Tdl+yM c=1 sm=1 tr=0 ts=6b1c09f2 cx=c_pps
 a=P2rfLEam3zuxRRdjJWA2cw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=gNKNBjcraVyFTjPa_3kA:9 a=QEXdDO2ut3YA:10 a=ODZdjJIeia2B_SHc_B0f:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1NyBTYWx0ZWRfX9Tug0z2lTzVq
 M7cmTBSx08ycrF1Y9TdaiVgsRGOS/EdmyZoCOYBYvahLRw6VaHceo4Eb2zool0fgprtkz9obI37
 jUcd/GUqMMarm5WYM0w3JMCGwtcM25OhkjW0xVeZfvqKskhJ5wKqip2asC5NaeGyTRWe3zzsGNy
 /M/srcSWtNgualw9YvoPS/UfRQSQ2fydpvD1AwUWXnm3LUJCjoU0aIL5qpU1ZFE2SbyP2700oyh
 W68rtPLMrCR4HIlKLD+1RtPrkjZ2LB/2DPsfK9MnouerO/u6OEvzpa2t8EbWC2itf02oQR/JaN4
 uwjCKVZdr+70oSNighj/7RQmFziPajZ9DstAWFu4n50iovT14rDUZ/2sB82BPF0jUe/ziGLIbTz
 pqZGyLoDLePeuevYvEA5BQKyLnhDZH13TTx5/xdSrOPdVY8bJfcdbHg2wcLMuWgad0P3BwfIbtv
 cjlsRiqzOwIhU9nqC3w==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 suspectscore=0 bulkscore=0 impostorscore=0
 malwarescore=0 phishscore=0 clxscore=1015 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110057

On 11/5/26 12:11 PM, Wenmeng Liu wrote:
> Add the Nord CCI compatible. The CCI is based on the CCI v2 core, but
> is wrapped by a CCU. After reset, the I2C ports are routed to the CCU
> and the CCU output mux must select the CCI before any transfer can
> take place.

[...]

> +  - if:
> +      properties:
> +        compatible:
> +          contains:
> +            const: qcom,nord-cci
> +    then:
> +      properties:
> +        clocks:
> +          items:
> +            - description: Camera subsystem top AHB clock, needed by the CCI
> +                register interface and to access the CCU output mux
> +            - description: CCI core clock
> +            - description: AHB clock of the CCU wrapper the CCI sits in

It's sort of my fault for not paying more attention to this discussion
earlier, but I wasn't aware that skipping CCU impacts bindings.

I see there's 5 CCI hosts and a CCU next to it, all wrapped into
the "CCU wrapper".

Unfortunately, the CCU wrapper's SWI seems to be CCU_TOP, which starts
AFTER all the CCIs' address ranges..

Then, CCU and CCI are mutually exclusive, but in my reading of the
doc there is a usecase (gpio control) that the legacy CCI is still
useful for.. do we know if that is consumed anywhere in the real
world?

Konrad
