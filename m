Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797418597;
	b=un9cMuMzJZEZVbQyv9NHedTAga1d2i46dXf1WBg3HWEZEB2OLog6mdICk86ANEDKV4hE
	 8p68+6mecqfaXqPTV+Dj+8dYYASEHj4ijwZ0yspMSrRXLP/jPIiZn+uJ4ZFpLt6jB/dVq
	 alrH6259e5hl0Vzy8ww1/XnnodDo3ohrnYpAFd2TAfAutLZDZGIzTFX/vuZhzwZfvaWmy
	 9pAuagNcyAWM8nqJHtdITxddXIjDu1t8qMPHGm5lYJdH4hI+/dAw6NWAEedS8ficVE5sv
	 dlMI47DohTSPRryAdPARYyL8Yu6jFLns5TOKg5Gf3GaajbgYhr1DGrIywNUOz75Uu6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797418597;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=avMTfc8/UjNVb2VYVyvT4orHUUp1xwrRTpI4qwPeJd0=;
	b=tttaOqQltaDGXHjAK0aoHXJb2nisVoY3eKMQgWCbdeVetnQh0pOA7dDWj3IplD/tY3Lg
	 4NhtzKHru3DMtP87UZ0JjIk6Im8c5Q9wJthjPCGMZxrVDXlkW4/1GCgm0MBoqEttUV8jX
	 9RavKAEMULFPXgS770z/mcVNSoE8H5aPI1tfGzFAuH7zRbOxyP5cqPJV+XhPvsmFkAteO
	 /la7M8ulrmoL225fk+cIOAai5JGW1vIHOHQktD5V0B54kDvUDEpL6rM/rbpGb7Tzhxlt5
	 H5chIP5NviDnoSW8ycQIhqCtCkjQ8W+ucbq0EC7Koz3zH574eOWV/0S1Fsgai3IXVxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=E1iGpUSt;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Dt2v91r6;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF2F1606A321
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 10:56:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF2F1606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=E1iGpUSt;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Dt2v91r6
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG8Bsuv939631
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 10:56:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	avMTfc8/UjNVb2VYVyvT4orHUUp1xwrRTpI4qwPeJd0=; b=E1iGpUStuVZ6FmuK
	ZzDE3vIhmI6ZzUzLO5fUUnhN4icD/nhTvV5lGJRAAeSbaa/o5kmz/fP1sbmbWwBe
	AD6Kc6vtmIn/pY7W4+5LJ58ZpxpwTjRX/J9PlJWWA0vMXI9bFbYmqsk+3L6QxsED
	7EOBHA9eZEN1dqkfNd+bUH+LszFQSdGS/ZaU6UNqed/Ri0NarWrDgBSXX5PghfP0
	TP2KFdlAY1h8qeLmW67GsfwZHSF4G+B0FFGxOVdfZAgcs0AT6Lt+LU6NbGzjnBHg
	Df7JP3kJGJowBhgBmvR9VCfEbpWQ9S2+A9W/gsTvLHg7emRmTpAlcjnm2/LwdL+h
	G3j20w==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkbp5bb33-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 10:56:36 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8e0f756c8d0so1501415b3a.0
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 02:56:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797418595; x=1798023395; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=avMTfc8/UjNVb2VYVyvT4orHUUp1xwrRTpI4qwPeJd0=;
        b=Dt2v91r6p+Kvbt8TMf5r/Mfqv2BU8XSQOHXjuw6vUKtbeb64vwmlJn2woOndICFqa6
         yQdmOK1dIW7kmAc3oaDkRo2b3KMHTFpR+asIbPOW2j2c3cbc8D/GOXMe72GiKU1H8+1e
         8QbzllWVx2EF0Umloi9VnzIQCqrz8+mRgIbesg33nOMw7ZQHnOK8mPQpi/Hu6zRAWKhO
         mvuyHxpp1MRc3lB+t3WkZgkvfK2FEpdudoF7SS6CtIIc+SbDtlFSfXzY9zBWZaVZ4mu3
         o7xSzfO3u/oaoJdWxdew85u+ekzXLUK+179nLOvRIudsP0RQK4oqu8dbPGrmNboRr3cf
         PPPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797418595; x=1798023395;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=avMTfc8/UjNVb2VYVyvT4orHUUp1xwrRTpI4qwPeJd0=;
        b=p6r9RuSCsX+6E1LCt5E6qAZO46q97DFvwH7im1PUbrF3FopFVDDscj4o4QxglnNj4C
         d71TYZiI+WgI/xnaR5bIatKRsZ3X3Dc7/hSehzdGF8/rODetVcrQFkBWt1lu6XfkkvQt
         l0t3RWY9veBadKDW8xqmfwnyUD3YfLMF0rNSqxaRKgddeAi7auMc2zuGL8WAc/tfK4M1
         ygufQ0z2BE7lpKw36TZ79ZJGdYAYesW3o0JfKMMaPRtJdXYnngKcRWWmq+LC6cyNlaPX
         8vw2gg3OsrsPl8l2Hd0Hb8PnfmIPMs8QH4Jcp1fYt43IshzKPlssWt4fMHslZ0hpBrN7
         CPVA==
X-Forwarded-Encrypted: i=1; AL+hErFJteYip7J9oVvm9PyputiHCd4lO+A40GhaTTJte6jHy0KdM1+0v226SCZzdsolRsrxGfLIiASrkgpR@vger.kernel.org
X-Gm-Message-State: AB4q+uGzM7itvDd0EShV85Onl/3fC0cKrwPu6Pq6WXlpts3YtkNBEcst
	PpL+ZBy7jhbXMFpmJDaYyXGyRNon5xSQKKbRVnK1jomZYahF2c+9ptT4XFankUtwaPrjigOEcx8
	uppNJCrXix8ht20EFaCzccRAYYMM46OYQW2ItOGm4gNnv2+zwJQBqEeb27E1u2/U+
X-Gm-Gg: AZFdTZeXEUbOjgG0ba5+y9iHcyWt0r4MniGoUgeurIR1Ig1f6k/g3HAsl/EID2LdFDf
	jP5+vt9qmBThESrcoffzdMKrF6UHVnLINjyvWqOSp2WlJhZgm3zCzO+sRing3iNZTqxQLvaMwFw
	9W5URzBnRF4DvHdm+b6tPfLeELiqkej3/bLSXPmz0/nqJBEWZf9UcQifTM1biEZ8tLbcXopK9u8
	7sT7JXzq71FdYbEttB/70rpR5T86segi1Ce+ZjsH1jt4CzT34I8R87ar3uJsFTQf4n36s3T/wZN
	ULDNj3DKY/NduetHfu+01GahGZFf3rHjsIfZgxugjqmIYdLn5lw/Otlnpgpo3V6DAck/tBpBJze
	hvqIXo3gTgTphmJD/fcbF/y2xopCo6Zqq97uQDdbMLvyYxJUu6EicIH8jrOmbCVlBwOtFas7MET
	rk6tHynLWae4JwJCXXR/Ua+xgP2nHtz7ory1h8rR7nRoPn3HYGwcmap+OT/m3h9cqxCHRsxg72b
	u2A
X-Received: by 2002:a05:6a00:909f:b0:8a0:6417:8f9b with SMTP id d2e1a72fcca58-8f0a287f6dfmr1162668b3a.32.1797418595322;
        Wed, 16 Dec 2026 02:56:35 -0800 (PST)
X-Received: by 2002:a05:6a00:909f:b0:8a0:6417:8f9b with SMTP id d2e1a72fcca58-8f0a287f6dfmr1162654b3a.32.1797418594811;
        Wed, 16 Dec 2026 02:56:34 -0800 (PST)
Received: from [10.79.117.70] (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a5ad101sm4766638b3a.53.2026.12.16.02.56.31
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 02:56:34 -0800 (PST)
Message-ID: <7b753c8e-e976-40bf-9930-c56cef86bbcf@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 16:26:29 +0530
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
Subject: Re: [PATCH 7/7] arm64: dts: qcom: monaco: Enable monaco-sa7255p-ride
 board support
To: Ninad Naik <ninad.naik@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, Yadu M G <yadu.mg@oss.qualcomm.com>
References: <20261216-monaco-gearvm-dts-v1-0-39a5230075c0@oss.qualcomm.com>
 <20261216-monaco-gearvm-dts-v1-7-39a5230075c0@oss.qualcomm.com>
Content-Language: en-US
From: Pankaj Patil <pankaj.patil@oss.qualcomm.com>
In-Reply-To: <20261216-monaco-gearvm-dts-v1-7-39a5230075c0@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0MyBTYWx0ZWRfX8bMI4bEd2U2Q
 e2x9+YYXkPj7xx0SYWE7/REKspJFPe1eI0U2c/RDJ1mrVCC5oAtc0ILPo2s/+vuNFY8A0rCUuVK
 6Ox9xXWj+JVTtcnmEnGMybQLJRgIJbE=
X-Proofpoint-GUID: HqZMv9M4aM0AWTuW3LczoXhdwPYOLh4f
X-Proofpoint-ORIG-GUID: HqZMv9M4aM0AWTuW3LczoXhdwPYOLh4f
X-Authority-Analysis: v=2.4 cv=PddqFShd c=1 sm=1 tr=0 ts=6b226e64 cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=-bEA4yYpntUSsZkInmYA:9 a=QEXdDO2ut3YA:10
 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0MyBTYWx0ZWRfX1xJQlPjU9GJF
 5uT3AF+Do8jv/pmmACPuU/YmOTwPnmwbgKDCChQ/zQp3sNifxy5eCHdBuB+IuSTy48AnhXyRkvm
 OdIOkUfWo+DtmRwYYVO8FlmKizQYYxdifAXqp10EA10FeqfkHrGHidcQGHNOfBjvOqVPGM2H1ad
 xJwHFetK9J6JqkCP4bIJDOyu9Z2AeZXojeH0Eb2yKSoGAQ0d39NQu3+1qxOsXW9xIs6ten9Zkty
 fv12fmAi9JGvOUFLwmyDHt4OIRRS6oCKM/nsSnCbkQyewEtFhuEPfMwbOS/hVthihmp23CQI/4+
 HzSkDbcVrLsLxb5z3XFcDe+l56Otl8Fn+MO3/GCVV6xEvi+SYTk8fKk3sK9fY9/B+FB/tfhT6PC
 oVVnq3PC6+47BTWeY9WomIqkb/9KGlBFEXYVtVW8wcYivS32yHe5TPXJv43EkRW9Q8rxB9TrxLC
 HC4iniLABQZ3sqjlabw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 lowpriorityscore=0 bulkscore=0 suspectscore=0
 adultscore=0 spamscore=0 priorityscore=1501 impostorscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160043

On 12/16/2026 1:19 PM, Ninad Naik wrote:
> Add initial device tree support for the Monaco SA7255P Ride board. Enable
> UFS storage, UART7 as the serial console, I2C, SPI and UART interfaces,
> thermal zones for PMM8654AU sensors, and SCMI protocol nodes.
> 
> Co-developed-by: Yadu M G <yadu.mg@oss.qualcomm.com>
> Signed-off-by: Yadu M G <yadu.mg@oss.qualcomm.com>
> Signed-off-by: Ninad Naik <ninad.naik@oss.qualcomm.com>
> ---
>  arch/arm64/boot/dts/qcom/Makefile                |   1 +
>  arch/arm64/boot/dts/qcom/monaco-sa7255p-ride.dts | 223 +++++++++++++++++++++++
>  2 files changed, 224 insertions(+)
> 

[...]

> +&gpll0_board_clk {
> +	clock-frequency = <300000000>;
> +};
> +
> +&i2c15 {
> +	clock-frequency = <400000>;
> +
> +	status = "okay";
> +};
> +
> +&qupv3_id_0 {
> +	status = "okay";
> +};
> +
> +&qupv3_id_1 {
> +	status = "okay";
> +};
> +
> +&scmi3 {
> +	status = "okay";
> +};
> +
> +&scmi9 {
> +	status = "okay";
> +};
> +
> +&scmi10 {
> +	status = "okay";
> +};
> +
> +&scmi11 {
> +	status = "okay";
> +};
> +
> +&scmi15 {
> +	status = "okay";
> +};
> +
> +&scmi23 {
> +	status = "okay";
> +};
> +
> +&spi10 {
> +	status = "okay";
> +};
> +
> +&uart2 {
> +	status = "okay";
> +};
> +
> +&uart7 {
> +	status = "okay";
> +};
> +
> +&uart12 {
> +	status = "okay";
> +};
> +
> +&ufs_mem_hc {
> +	status = "okay";
> +};
> 

Most of these nodes don't have the status as disabled in the dtsi, this
makes status="okay" redundant since it's "okay" by default.
Please update the list accordingly

