Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797425842;
	b=QHA1sWJVlj6Mp/wt0cMaAhy5KJCmi8twHTc4ppvuQqVkmUO9cP0DTUlIO2uYuH2m8DTY
	 37drky64HqIp/GEwxHwmnN1S0t90w6V2HkNikQOChWLOT7oeDJNTvxioQfYgA16pUjNMY
	 aIN9dJqGAkPi0eyyoN4hQcvFY/r6B0znzWf6XzJg5ISVVSuJe8yOwDGLC6NdptcUWI0mL
	 mZFqwmtZ5LDOOgALgHgUXhrb5uvblS+oNaheZt53WfM7Enep6W0wNcvPMLW2lXoIb3qVe
	 ztoo2lx2pdcYF/8Auq/z2Em350pbemvUW8GNOwdZu+V5TsdVaHAX0WFtyVoNxWIosvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797425842;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=gyXvHmnSN3L7/GuUtkuXWbHk1eo80oMczaf3ktrmd7Y=;
	b=T3EfrmiodhbcJYEQEee0eRkoCDChFDfR0c6hETBerXv4wtC76cYrp8aEkkPVti6+nUFw
	 h9zsr/22Pq4fakuFay9fFxjprvsfnXpoIYFZBI5vGiPRiRbZ7ekE1evZyemkRL+92kmUX
	 zNIPHnk0oWaO5fG8kc42tzYZooqQqWjscybyZhdAICGwK5uLNIkG9hw+LqcsOP0f68CVs
	 0RBhzYi83oufMyhQ5nEUIU3OByCWz0vJpA0kUXjNY8VsW3kvaI8KT6yBSVDzRG+tG8Iny
	 CFYPXoAHjSr12hnWqi2u7xGZ4gnq1F/kYkr9fFuReFVL54+OA7hg3U95na8BYlMkwow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YzWfxVUD;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=E+wDis8Q;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEFAC606A322
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 12:57:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EEFAC606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YzWfxVUD;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=E+wDis8Q
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBb9lE3380568
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 12:57:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	gyXvHmnSN3L7/GuUtkuXWbHk1eo80oMczaf3ktrmd7Y=; b=YzWfxVUDIe5sd6Dj
	XBo7Nm8UVCZtZICayHKP9Bg4N3JfBLpjMKk1PwamOasSrp25cpwOrV4VRTh3pi3f
	jRIzOJdw/egMOd+YbsKWKxvsLXcHm+/0UjJbDCt5ifO+FUJWsNg2ckVeiUiprpzV
	O18s0LBbUMO7ZLzVkfULSERnC7mvjFQYtMaEhVGxMhzNMGtBobnNgHdW8M3JOkS+
	GLqiwlIMVqSGfrKo51DiLZ7ILxHbuK2ttmR4U0vT6GlsiSeYblV/1b6qBAsolsaz
	6BgLf1TsvP4WsBtquVMF9gxvdz35DGF1MBjJZvMYTieBzeRMBELe1/xa/Qqs6dOr
	pT7Ivg==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkq9a95mt-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 12:57:21 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b4520490a6so428368a91.1
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 04:57:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797425840; x=1798030640; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gyXvHmnSN3L7/GuUtkuXWbHk1eo80oMczaf3ktrmd7Y=;
        b=E+wDis8QKcL6IO/ITtUnfkHtziBNVeDFwTq9LXIL7ySEBwJ+Z5qtyLK77WiI9ez6IE
         MSCmXXTcPakTQpjsXjKyaKwLYzg+ZMLhg58mwBMwzKXNFAlTF7fjqNE8xlvK86mGEu9p
         boSfam+hMmjYQiqJ0zyuEnkjNGgG/lT4ZfMws/K6zEsIshCNJ73jTpuflog0d0eWzeqX
         YcLtwRnhKrukR+1cRJqPRWXBBupu0Jo99X/YBMmiZa2x5oV3oIQCfWYDjzcMP7T0q+bb
         xDyUO2JoOxHcGjhqnvx1yKUK3qlCOwvDJ1hTB1+90dM3EAUhFhPu5lRMCvAJ/jSE7Y6K
         AYrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797425840; x=1798030640;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gyXvHmnSN3L7/GuUtkuXWbHk1eo80oMczaf3ktrmd7Y=;
        b=CVVkhqtioXcaGIp8TzEHfn1NKTbVyQbv3n5aIbbOu5z0BmN2HTcueG3ha0Ki3hwl8h
         RX5pRLAhZ3e7E76iPJXIKXH9Jhwv7a0NC/cw4jtcDZLO4AUteHVHeQHfj/pc/0s3Rl+3
         tBaCPhlhmX0pLKT1ChdvT1HJv0H2DBzcPVT9rryeWLxok6S6sZV4v/xwNruvyWtEGiiX
         BoplAnm6aumDMh5fsaBxfFRY8MHP+RF0AmAdFfi9tueemVtSepTU6jjkILFo4o4pYS/q
         gzLsDGuhq/pIxdSypaxEMHI7BP/XaQ4Ye5DtlQ/vUbd5htkLin+A7vXCdfwcB1MP3RNU
         OpzQ==
X-Forwarded-Encrypted: i=1; AL+hErFZESKEUjSMqjRVgt9b2kSWt03jMXNMLDf7PrwZsOtcWHG/BVqRuAFQigtSAnINPsF9CQTlCXvvN9Iq@vger.kernel.org
X-Gm-Message-State: AB4q+uHFNhh50/rQkdCIzsZUHoXSmxAOZAAyEqZbB+NA6MdKmvjj1fnW
	YYvQ8Aam4fG+LOQ3UdYNwgOJhAti+VoZS0vRYc45HqUdzX5XE92A66kdcNuK0eXRpgG2KGG78ah
	WEBZESbQODNTQlqKP/X9IWFcJvOGI5werSfXWkUPn/4P09KSfdnHdjDovSKOKxtBI
X-Gm-Gg: AZFdTZfrzj+Crlsjs7LYdnxCogeQ4IS7798YjNYWSKtgpse1CrOynfB5DnNGTqYIvyo
	QiD0y/zdiSq49eKC8RJescAvg3+fnVnYXKFJuTPy5QcgmVZGuhL++UhfQhK2/le923FV2GODFLW
	TKiMtGx78tMXmYPCk+HYoMVtiTiPcWeG7o4E8POrDBNdIx7LLEry8HQTMx++9N3OJdz7xeiqGNp
	T3md8/SsIukAnlpHiIgDbtQ2Oop20PqPbwpStBxubDgqDW5y+pQ5lJ5/ZD0smTWKRFXygV6ErNs
	X1VT92ItzJIlt2YxEX3ish9jf3I8JsMoupUjekuCb8IntlRBeiQD9zRGdT5XNu1bPzK4SWoImgC
	3d0poK5PCEoqs0BWzENkgB/UggaxaEe5zcxty4d4m7OJdL4zAMgONHRoOG0DIoYt+qqtjLI0Tsg
	61tzApVxq6Zw4wVpaRnpTpxLaclCqZJU5xzYnZeCzMMv+Fq/r2bcLlVbAusZb3eXZ1p3Ie90A3j
	Ak=
X-Received: by 2002:a17:902:d987:b0:2f0:7d6d:4a09 with SMTP id d9443c01a7336-2f51f15162cmr37553505ad.1.1797425840537;
        Wed, 16 Dec 2026 04:57:20 -0800 (PST)
X-Received: by 2002:a17:902:d987:b0:2f0:7d6d:4a09 with SMTP id d9443c01a7336-2f51f15162cmr37553125ad.1.1797425840024;
        Wed, 16 Dec 2026 04:57:20 -0800 (PST)
Received: from [10.149.117.242] (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509cfc4c0sm46970375ad.72.2026.12.16.04.57.15
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 04:57:19 -0800 (PST)
Message-ID: <66905ebc-59d1-4806-9e88-f82d59f9c177@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 18:27:14 +0530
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
Subject: Re: [PATCH 2/2] dt-bindings: qcom: geni-se-qup: Add compatible for
 SA7255P SoC
To: Krzysztof Kozlowski <krzk@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Robert Marko <robimarko@gmail.com>,
        Guru Das Srinagesh <linux@gurudas.dev>,
        Praveen Talari <praveen.talari@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        Yadu M G <yadu.mg@oss.qualcomm.com>
References: <cover.1797397676.git.ninad.naik@oss.qualcomm.com>
 <8af454a5e2d7743d51159b5162dab09b21bbb7d9.1797397676.git.ninad.naik@oss.qualcomm.com>
 <cead5cc2-e0c3-4f04-8424-4ff87c75ce2d@kernel.org>
Content-Language: en-US
From: Ninad Naik <ninad.naik@oss.qualcomm.com>
In-Reply-To: <cead5cc2-e0c3-4f04-8424-4ff87c75ce2d@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=CIi/zhrD c=1 sm=1 tr=0 ts=6b228ab1 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=mRI8T-vo9gPkOlq-E7EA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-ORIG-GUID: t9045yWdwyHz7QT_kgEHHZX9b9F8Dlqz
X-Proofpoint-GUID: t9045yWdwyHz7QT_kgEHHZX9b9F8Dlqz
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA1MSBTYWx0ZWRfX9t/qih7A32Sv
 eLjp5EhDVqQT7nTLrm6sd5HQ3RRmCCBdcxTezgMEVa0bvO3WI+JM+oKuP70kPcUmJ916Ig/g+YM
 JbUqzjjfZ6L9c6RhFZEalz+cmxA/97Y=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA1MSBTYWx0ZWRfX7cy635RqnfO/
 hYswiBXIrHkZHYxSTYAh+L0jtvZ7vU2zaR1acUyKF/tHeYySVDzETv9nyKCBMcaS5k4JwNwdMLX
 f53TRTAH0srryFtLJUTOGIVWp51aCBr+GvTJMWnljEtyHqr1KJ+R790JKVGcMwTScv0EzQlRB0G
 GswUG037q/6m/krdZ58VKYY1kJT3Ag3i7LMhg+A96MRQsmfUPM1bj9tu1y9B7Rz+lsBuuCASCA5
 zIC5yQDiO1a9m23cHzs60Aj1rJIUru99vYMe4P9E6PM/Ftwm4MoaVtIvhsxwLmMsA7BGar3KQ0Q
 RaKw95QgeyTKCbZbgJKXEEPpfug6+2JBhwWaQWWfBbNhYJeEwj1KxSkCKtMvq4YRzdXVrgr24BB
 /rl/cIgUErUijsAing9XpxGf9miOsjxhA1FuNT4at1Nowim0FgtdweW+uxxc9AKoP6BzX7JPbVE
 Lyzw7iycGZ0/vGigQTQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 clxscore=1015 bulkscore=0 phishscore=0
 suspectscore=0 malwarescore=0 adultscore=0 spamscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160051



On 12/16/2026 1:25 PM, Krzysztof Kozlowski wrote:
> On 16/12/2026 08:47, Ninad Naik wrote:
>> From: Yadu M G <yadu.mg@oss.qualcomm.com>
>>
>> Document GENI Serial Engine QUP Wrapper Controller on SA7255P SoC
>> which is compatible with SA8255P one.
> 
> Same comments.
> 
Ack. As for the I2C, SPI and serial patches, the commit message in v2
will explain that SA7255P is an automotive variant of the same die as
QCS8300, with the platform resources managed by firmware over SCMI.

Thanks,
Ninad
> Best regards,
> Krzysztof

