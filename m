Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797428583;
	b=VztXsifbaggPJxrJSbcGiA5EU6AzTO39NwGTKe3yPgugyBUGL1BeOab8SnuNILPLpUzX
	 rXwiUgLssuZiJvFlWEXDQQaPdFMHkhgIwpD8DMDxKm1+X+rgD6etMBoNeZUTBSekuVt8/
	 xi7VCkLFRSqSvmsCRA+raAJn5S3no9699Vmtb/C/FGbCYaLS3r3RYYwNwXeTlPcT5/hSM
	 2VXvgjaMYkQu2sQTDNF5nOAEuHKBZNAGkp0L9mEqCeXd2mEed+1Hgx6o2E1EePEuW6AtB
	 ldDWKE7rNVLSkoiBLnLU+ONiD2TMJaRHARJ3f7pgTit8K5Lo0979ZEa31JCA7LafSQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797428583;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=DqqClMsPKgVNz2ull0JqOnMffPiwBwVUK5jG2z7/9Ws=;
	b=QtQQbN9eFPsZUpaSZjcxJvwl5bsrTn1DOsKMe+UxaxMCHOhA5j3GUAam3NO1RlriY9Qz
	 DZx258S3VGR3BUFFy19kKrtgZweHoHZNq3XoXUz4KkcRRYD4SljvvdSRGUqz6cKAFbMsv
	 +vGv8TKtgEiraP2ETgEN11uayLDbh+2HLOnMJeN09XkCcO6bG2vbFjMJWxuinZ4CmUfG2
	 Yl7zx2hiPuD4tpj1sem14wfaoKdWPIJDeH7ROcuW9/o5iIIlOhOnA44HhXSc/Pg4oC9C4
	 9bt6YhLuFuAtw7jZs9X16DYpdmk3JYx0Zj1Umquwwr4192U4kXssKSBW8eLehaPks8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QKfdg7HM;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ifj6F5KJ;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12246606A322
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 13:43:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12246606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QKfdg7HM;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ifj6F5KJ
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBb2wn1449661
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 13:43:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	DqqClMsPKgVNz2ull0JqOnMffPiwBwVUK5jG2z7/9Ws=; b=QKfdg7HM/cez4IFD
	6svLIS8VVOXor1bPij1cBrwYZdNsFh82/tXaoWwbVdeOdbFa0VQwUzDX7LEZm3oR
	itImNaj51qHMrSB+Rt5tGz9ghwP6ThgJHoeoiQjj7tIV3vcaUX7tsM3hfdLW9QIb
	z+zo2FV+s3KUKOHsCwk0o6AFUWWiggDRk3DPHrA6+SQROX3grEecYIINXoYMt4vq
	p8oAK/8FQGVzFls/xqB+J0ieh7syQ32KuSbJEuksp4geIls5E0WGQpymItNnjmfY
	wetGxUWGGr69ckEYyFd9+c7BhLsnBwMQ9K6LbBI/4L2vv/X5fc2xoKRxbxij5LLm
	yHDVGA==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkse70mjy-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 13:43:01 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f50e0899b9so4040515ad.2
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 05:43:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797428581; x=1798033381; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DqqClMsPKgVNz2ull0JqOnMffPiwBwVUK5jG2z7/9Ws=;
        b=Ifj6F5KJOGynUqkr5lVPMLPnnV4iUTmKaRhXbpU6+yZMK1TnRGcO6ruXve3rV2invm
         hSw3t8x/gPx6ubElrQ+I19LEazP1odIbbtZqc/+pHOtamSYf7JBtocO9GNmoruPND9Pg
         rJNg+SNAQi/VONbR51GRevETdIWhDctX7DnSvusIyCL8I+fBOVqICzAZTBJjx17qbfJb
         qKL+zrjAAfESrXFoef/2g+kJfcGvRDxyEwKStUz7yWUZexGAuU4kidOHfgiqujx4awXy
         sTU7YqYIT3ZAkySmmyrkFzIYOUpbv+qQp4i2pGbNw5z8c0uVZiAEe88dzQCZxL4+OqBs
         sOQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797428581; x=1798033381;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DqqClMsPKgVNz2ull0JqOnMffPiwBwVUK5jG2z7/9Ws=;
        b=hlEpfrMN0k2VuI554iiJgkygdbmJ6PgzmqezspcKYApsHqXJSEBNr5hgiHkxIMI1gA
         /wS24nqlHpfyHyw1S9dnSeH7/GOnjTy59hcGXIJGMO0HOJ4YMhaUlzlWxuxKOsFZNq4k
         oiQK0/m/1C9uNd4ee//rd9Mg2XRRpPfondHHovWHhd74nypqpbcaRAJZpE5rHSM0H13l
         Guot0ofUQYVpsP2T1B2W6jn2pj2X0EEpil9uXU8n7eSgjFgZtRXS3SrChUqG2xH4wRmu
         TBBWsklYnis/g5JcMLk9S14RkHFdt7Ww1yEaI4y5y/UE/3v+GP18t2ehSfUX7HuNo5qR
         4/Nw==
X-Forwarded-Encrypted: i=1; AL+hErE7SGq1D0O5s0q0FEqGoWNqFhaeecJIQQQq+RmNbQrYqq2eYDEbf3qMoA0SHzLgO83yxSCfmsXirLof@vger.kernel.org
X-Gm-Message-State: AB4q+uGdB9/l9BBn+5gsHU01Orqmr6eHTdVmgJ+gAqH2ePApVPTeYjQK
	n7KkQ2AZwKTCj0WxLhOiU9w6+CjWzk+vykg86M8PByowqZS2/utsBRxlm5ggMXLSDIf/VgAISZM
	7UvH+0hSrlKN6SPpSJtE9RooGL2r1ujeHz5DLbsi0XoOJ37FODpHjDlAwP+nD32kh
X-Gm-Gg: AZFdTZdamM9j1m1yFoSxxQpaxZWu5fPX14kCEaTMfkOSnxXVf+eJkILGbImZ93R3ZKZ
	AnN6kYe2lZcKG4K9R9JbHlKe+LEnoO9nb4aCt2jubbYz8Aqlz/GynO/QHZFoPQaCMREPm1/MzVh
	7hXNwsFFdZ2f7WFMXYAgaoO3D0w+2gZ0G6hPMNFyTNtKq6M/L71oITkZHly/+F0izGvmEvU4AAf
	AA7fcoJDDdovrOmjoa8RyW7l5qg4KKXRxssCU3p41ZsRbjyLaXof0z1rqDApHLn/cKjlN5aDYjJ
	LxKbCrl1Ffq/Y6ox6mEU4JTq+Cl1pDcRwSR5KWMKQEOAZywlNocY9wZX/TnCQOdQG3z4q4358My
	6wPkqkt7EXbaRnfAoKVgeiWlFsI5XMLJp7cVJcNY/2SovQDX3b4ODPBk9JkrV6pd8UsAhqBWABJ
	b650RXtFAF6uieOP1VzyiQpWzx79rCFoPQwZwtneaJymkQdSZOHTGLD0h9Glf493YxrudDP9HfU
	fM=
X-Received: by 2002:a17:902:d2ce:b0:2ed:4b23:c41b with SMTP id d9443c01a7336-2f51f437bbemr43753165ad.3.1797428580746;
        Wed, 16 Dec 2026 05:43:00 -0800 (PST)
X-Received: by 2002:a17:902:d2ce:b0:2ed:4b23:c41b with SMTP id d9443c01a7336-2f51f437bbemr43752705ad.3.1797428580210;
        Wed, 16 Dec 2026 05:43:00 -0800 (PST)
Received: from [10.149.117.242] (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509b9adbdsm47158555ad.49.2026.12.16.05.42.56
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 05:42:59 -0800 (PST)
Message-ID: <5f05e8c0-b78c-4bd2-9a72-0c2669ad6106@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 19:12:55 +0530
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
Subject: Re: [PATCH 2/7] dt-bindings: arm: qcom: Add SA7255P Ride board
To: Krzysztof Kozlowski <krzk@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, Yadu M G <yadu.mg@oss.qualcomm.com>
References: <20261216-monaco-gearvm-dts-v1-0-39a5230075c0@oss.qualcomm.com>
 <20261216-monaco-gearvm-dts-v1-2-39a5230075c0@oss.qualcomm.com>
 <67f13006-ab1c-4ae7-8be9-2c17236970be@kernel.org>
Content-Language: en-US
From: Ninad Naik <ninad.naik@oss.qualcomm.com>
In-Reply-To: <67f13006-ab1c-4ae7-8be9-2c17236970be@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA1NCBTYWx0ZWRfX1vNGBN2gaKGl
 HgriX/7F8y0ykv03x1tiJGoToMw2QUU2ByhuttNImGYpXigE9DYvK2rVfmfDxXkffmjrOKoXtk8
 5ffnGUw7xjeffDUUBZZSuab4GlEIAIU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA1NCBTYWx0ZWRfXwJTmeoL502Sj
 j4Lp1/hJQ4MDrrIR7qj+CBc3LMOwkTVt5pKKRG4XtO2I91dTt1Xv0LtK6gaE6bcfnEDiEwYaEyf
 JeOZTzDjNQe08kt6YGciup+ds64AK2PF8M6ZRh5V6SO9fFD+6IZmvaOsDeWoCPTiqCOQbP57B5I
 +jGjziq6hZ6+dgsNcDqAXWTDAtsRsSfcPdyq/8OyZuFMFZQ6O26fqDLtNFk9UVJWlMItB7Iy4dX
 Y11RgFI6l8ZFvIsPrDY0L1QFyttRKju2pLODdMxxoQb3iMLRnGKD5FTyLll1e2OdsqJp6R61p8F
 tQcwrBQ/RjqjQbZ5AUFFrQX85snYNB8uONpOeMLE92Xut8n3qbiQc7M3FXbKHUlIifXHgepLnvw
 3cd441rA0pgs98geuZxfoOl4ZnFQ+60p2mCfZ/A+qosvbL+hLHBrw/+u73dKriUrUV49Fzp/AOo
 Xj7d7AmKH69ZueHIOsQ==
X-Authority-Analysis: v=2.4 cv=aognmiZV c=1 sm=1 tr=0 ts=6b229565 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=uVNn14UB8zRmxHCGjBQA:9 a=QEXdDO2ut3YA:10
 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-ORIG-GUID: FwDzd05OMPYkdZcn9kOkZicmrUfYkc5H
X-Proofpoint-GUID: FwDzd05OMPYkdZcn9kOkZicmrUfYkc5H
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 phishscore=0 adultscore=0 priorityscore=1501
 clxscore=1015 impostorscore=0 malwarescore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160054



On 12/16/2026 1:29 PM, Krzysztof Kozlowski wrote:
> On 16/12/2026 08:49, Ninad Naik wrote:
>> From: Yadu M G <yadu.mg@oss.qualcomm.com>
>>
>> Document the SA7255P Ride board. Like the other Monaco boards, it uses
> 
> You need to slow down. Send one patch, to get the naming right and
> proper acks. Only then send the rest (20 more patches).
> 
> 
> Again, we do not use the name monaco at all. It does not exist as a
> compatible. There is such file but as you can easily check it was
> renamed. Keep original naming, so describe all your patches respective
> to current naming of the product.
> 
Understood. monaco.dtsi is only the renamed qcs8300.dtsi
(e50e601ef5b9), and the SoC is still named QCS8300 in the compatibles
and bindings. In v2 the commit messages will describe the hardware as
QCS8300 and SA7255P, and use monaco only to refer to the monaco* DT
files.

I will try to first send v2 with only of the binding, like UFS alone,
and the rest once you are fine with the naming there.

Thanks,
Ninad
> git grep -i Monaco -- Documentation/
> Zero
> 
> git grep -i QCS8300 -- Documentation/
> A lot
> 
> 
> Best regards,
> Krzysztof

