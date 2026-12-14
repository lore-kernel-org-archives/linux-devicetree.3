Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797251839;
	b=PAJa4yxEKOMttWPbFZzFLjbVZ9ghxJS6Y/+Cl2BVciLYnErFPOnLINta7ADY1rwQjhsn
	 +auY0nnnllyjnkT3P4gyv24RbHXUMil91qTSiv51Y2GaRi+ZUyzVf7Qn1fyYFggDNtGfm
	 NvVKBe5IMN5Xwao6cqvfsWBCvZajC6LBVRwyHCq5TIiTJZzFippW8HdRjSOQDfVlKt6Ny
	 4hprk12joLfjj4fiHyD7i7A1DDIrxRKbkBXXFSx7ypZ7pFsjDVyYoP1ZMasH4aHRVeIO6
	 LjLSNsko5N1gAwFPRgj+oOyMQ357UzCX7hro/UKiYaD8cNgDzIE5oCjqbejUo6kD1zQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797251839;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=5s4kcH9OftyTGDQdarolxaChcVbMbp85zV3ORCViu88=;
	b=Ib1oJ4NBHTrlbdUJ55QR2qZZCp1E/6aPKf6rIe5os5qihyWUT1E5qNs5Bo3kovvSrScZ
	 X2j5/0bGHBn5jmd+qSunvdTdy4u5VMUBtdpZ8XG1jNgNAzP+NJX6jwBe3KtFMwD26cU5e
	 8Z3YnfHdHsdsPfel/zpY+NFWuYqWWq95114wDo1GlGjMXFXmK5X0OVpdhJOsnjskkmzxy
	 HlZWmKII+d6AUrPjOBxWlZkQR9O0VJaPfWTfYpfgRXXr+pKL0rxCO36iVsKmLfySnk72M
	 r5QkPaTcPmVd56AIL5MdgziaLlYl3AfwQArAEDUzG0t3Mqen/Xgec/pRdsjWKZzKG5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=R+nkILe5;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WtrW2yr0;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BED9606A32C
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 12:37:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4BED9606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=R+nkILe5;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WtrW2yr0
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBHXVN633945
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 12:37:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=5s4kcH9OftyTGDQdarolxaCh
	cVbMbp85zV3ORCViu88=; b=R+nkILe5mr9Xlh6iLoQ3F6//mh8Xd5BOSrOxpKyl
	F6DZ560r2JR/JPM0fKrr3JF0GDR73e+XRBAU7Z8AI6vQWT1TegABm80yqTmB1Ww0
	c6kCQ8GrDOjrUNALSuIe8ie1cSfEM4dwime3sUVUWCWZvjj+qxiISs4jUkCeiSJm
	M1rFSOrEB1RgGEkljXxGgDDmogrVUMXINeyohyUcjDEAkDVBPoS3tZorco9b70Cv
	dwmpSRydb9VZkORVzQUzQo3oa3plwaH58c8dqzvXXYmdZqHvn/N5jsXiOGAAPFwY
	IHGAJF4ghIYiU+PlvqBRgwmHnijJJod4HTl0mU9TsAnLOw==
Received: from mail-ua1-f71.google.com (mail-ua1-f71.google.com [209.85.222.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jj5vsj6qg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 12:37:17 +0000 (GMT)
Received: by mail-ua1-f71.google.com with SMTP id a1e0cc1a2514c-99e09f506e8so278101241.2
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 04:37:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797251836; x=1797856636; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5s4kcH9OftyTGDQdarolxaChcVbMbp85zV3ORCViu88=;
        b=WtrW2yr0LWQHOrOjAiJHMlY03QlwNbPH17I/bXsNpryxtD7Gx+hVWR0ZG+FE3cKLzB
         59esMMhqWku6ub1Nr1T1o4bnMznxdvduKi4uoQqCUemi9jlau/b9GqzogY65uTR73/PN
         t55NTwECjQGYNMOkULHIrjtd08SmpAPW8dByrcVXKSXl0ZGDcTNkhr+JTAWXookJWEFZ
         fpdXQ8+MJYFepcfKSzLs1vuDUf0KMnbtr9eILWlQkpZARSqNUcCEH/BVtPGYnxz9CDNc
         x4UxckYddv5jywX3L/AulJA6q74SfuGW/iXyEPunbDddq5MIf7Qh/xtE4Jo6306iPtQG
         /LCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797251836; x=1797856636;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5s4kcH9OftyTGDQdarolxaChcVbMbp85zV3ORCViu88=;
        b=j9J7XjCWldXvIXlrhgOFo6e/mo9bAd3HJiv5s1kWkCqJN6b5TZbV3K7BQ3CzA1rpEh
         eWfhgvp3BQrvgac/KVkXtRgretugH9aFsrWmq10GY4dw8CkCZKJ5WlFjN0eD5NJfc//W
         eFklpM7aMeM85CM8GcdVwaKqYM0dMs+wV6W+g+jnWtBctBRMmxmb8Yp4vOAFBCJ4L80y
         rtFdfxvIW8RofrmZylNjJXlCbNiQzQYEKIgGEO8tW2kn856u1NNLJuDuhBALleys2MiV
         a2GitYbo1hKQYmpJSiG4XZkFTREAHMffWK4IolmvS2cEgTme+f/D+lQ+i+ZVABVsMsIP
         nW5Q==
X-Forwarded-Encrypted: i=1; AL+hErG+CBDkbYcHEjYhcqGjA8D64Eg4jqTa/OcBzXHGPQdswpmkB9AU/WU/THuTI76aCSnheY/dzyhsinmQ@vger.kernel.org
X-Gm-Message-State: AB4q+uHfEv+luCOErhtIXni6CzgZPrBUqssY9Zyf6WR6iQakHZLmCe+v
	wOZ7/QcaHQvb9Ca1XtktelyOkZJRgPvpCml8vT09zztohMX6ssvqSyWRPt1ivWN41Iif0DPCVVU
	VM078HKm428mHvKQ5d3HYqVFwbw1r8Gp8uL3kGVpC5n4IGB3iSt1Yp3j1qBqAz1Dd
X-Gm-Gg: AZFdTZfCGwcnQ7Ajkqa1omakGa45Op2OkjF0QRZbP+PkyHUbkaGlOFvSlwM1AuBQQjj
	8r2bEg1SEGnq1Xrby7iEsClDYe5ICdjOnBCOXll1uviUFBPJmAA8jUWoqJN4gomcRxgZGxEqxUT
	MGbX5XoOekEgB27aHVQl1rzY0JuLFeMt1FVP+VhubaeoOpWg0eJuGecJghkQN0cVX4ZLa2ozKMq
	1FZ9HajPa86DZoWpYtD2zPxT7bYuNmXwvjFKtLCOO2wb/XtNzPPF0qn/pOOs+sgezoTuaopJXYj
	mnHQBcZmFoRmgojCA+PUJDu+G2IBi7HJPGatEMI18452dig/KPY6Lt/RJ+sS49uElbpTi5tl1Zf
	UyGndCkLftN6ih0U1VF1PSrw91vqQMahbCjPzykW3hwX8vK+gYvaQ6SzbrkoAbmkot3lbamgN
X-Received: by 2002:a05:6102:689a:b0:7db:4498:3ee8 with SMTP id ada2fe7eead31-7db8df1f5ddmr2890989137.6.1797251836266;
        Mon, 14 Dec 2026 04:37:16 -0800 (PST)
X-Received: by 2002:a05:6102:689a:b0:7db:4498:3ee8 with SMTP id ada2fe7eead31-7db8df1f5ddmr2890977137.6.1797251835557;
        Mon, 14 Dec 2026 04:37:15 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64d261738sm10209097f8f.52.2026.12.14.04.37.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 04:37:14 -0800 (PST)
Date: Mon, 14 Dec 2026 14:37:13 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Shawn Guo <shengchao.guo@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
        devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: Re: [PATCH 08/14] arm64: dts: qcom: maili: Use hex for fastrpc
 compute-cb unit addresses
Message-ID: <3b6onvw7wacjrmpkgde76nyrbrffefwdlqay7gq4b73cqs7xvi@4jovvd54h7rq>
References: <20261213075441.37369-1-shengchao.guo@oss.qualcomm.com>
 <20261213075441.37369-9-shengchao.guo@oss.qualcomm.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261213075441.37369-9-shengchao.guo@oss.qualcomm.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1MCBTYWx0ZWRfX6cSQzSOVWBR/
 T2kkapfaYDaLz6WcKHoO/R1eSg260y8JwbaiQM8Z979p+A58txEnslEj7T/CjxePgOqZXKkBp2U
 BB1vBLSaI6hQqnYAaH0ONsqPTF7Wask=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1MCBTYWx0ZWRfX8mVvDIL0UgBm
 DdirfDHhtgtTHPRModoNj6UwdgfZ9cLzp1HQpUAp8g0xgYBnLRv6Hv7z94QEFsUaz63dULF/ryx
 qYMVvsNYnjXqQlP0vV9j4RWXN6UHUAu0Cdf8b2iGsKqbO6NJjYO6TB57ddEKzpfUoJFV/ahAM+O
 DmasoFI25vMAHWlyrkYD1p47s9VlTxN3RG0KuB5rYsG2vCNaayTreSDpj4zTNo8AKYqjBU9p0Jy
 lM+8I5ilDEd1vNH+GEd0JKN5Uhvl3fzm2pEe1+MA9mCC7crPmBKBaqrsglm/FN4DddBHuy676Bl
 EoulrROUvRYjm3mY9DXwfdazmcRj6ZUNbLY9usdiyRBDph+ru693UVBJ56S2KRIpybKTg0nlgN/
 I0uTYS/PlwhaR3RjcbeL5xyM0CYxpCIScuclHl+cJyA374hpVPpA4q5KbuPj5l17ePofKi/CrH8
 5LeQPkLt5I7jIi1cl7Q==
X-Authority-Analysis: v=2.4 cv=CI2/zhrD c=1 sm=1 tr=0 ts=6b1fe2fd cx=c_pps
 a=KB4UBwrhAZV1kjiGHFQexw==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=RUU-80SgXfBhImk50fIA:9 a=CjuIK1q_8ugA:10
 a=o1xkdb1NAhiiM49bd1HK:22
X-Proofpoint-ORIG-GUID: TFDqCA80ki5XDeYLV6scaYq-xa9rcRZY
X-Proofpoint-GUID: TFDqCA80ki5XDeYLV6scaYq-xa9rcRZY
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 phishscore=0 spamscore=0 clxscore=1015 malwarescore=0
 lowpriorityscore=0 impostorscore=0 priorityscore=1501 adultscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140050

On 26-12-13 15:54:35, Shawn Guo wrote:
> Devicetree unit addresses are hexadecimal, but the fastrpc compute-cb
> nodes for context banks 10 and above use decimal unit addresses, e.g.
> compute-cb@12 with reg = <12>, which doesn't match the reg value.
> 
> Use hex unit addresses and reg values for these nodes. The values are
> unchanged, so there is no functional change.
> 
> Fixes: ba8ab2e12f9d ("arm64: dts: qcom: Introduce Maili SoC")
> Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
