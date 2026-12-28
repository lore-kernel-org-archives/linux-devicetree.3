Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798455095;
	b=oZ2x2G6JxvSQzXoESCJTv1aaL69rBEj7dIxkaiojWH5BUuw1pEKPL1DC2/AP3+Ll+ejh
	 xjgNtDVCi5whyprnDfGkLtfJIJXNPkogY+8BrkGkRUm2XWHGDsQndcX4bI0XL5WabY+V9
	 dQds2VyJngAcwmNF9XEWG5T3nTBqsQgNQGquJLGEFWbLJSA1j8u+zqBV5rTco/w4pbKHz
	 4XoW958ZTn5uEqpOBFT1HeGfAT9oDf0qs/D+yA86q3vDjpLSBt+MNAA7+oj+rE217YoPF
	 XRQmw9u+JJ9GggKttzq2bGilovZahQmEfBPz+byZEHQOF0Zpm8zi9JE//KCwvfHvY8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798455095;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=9MxaS0RAD/qJU2aN1dVJb6V+mILshZC0+2zCN2x0ieA=;
	b=hr3IIchMCVtOWz79yoUASYM8EgKBD6pkv8O+/Iw58xEfVOqmKsK7qIOdr0BC6vUnV+oC
	 +V+w5xSgmZsupywJphHHSyMkLFen2r6PUAHuzCEeKYmot6IVd3omUZGq2PqHXeg8TjY/t
	 BWNGW0HC88oynz+o/jriMVQXXQ5poXAPQCfs8TVUkRrpvrE7xeVqCeEgnevcCzGeaR4Af
	 pL9c2+D5pcHjNRRLkWlA9RKqm+Xe3AG0lacwNIDUSNsnk8BDMsH/fm3ZfRsXI9Tlj4zJp
	 QJciv4416rX3pgl0e60ZOznXiP4bmayZg8f7dqEI1bW+h7aVSV9wkk12UtEv3xNNAjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TjLadvqV;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GQpcsHVQ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57CC8606A31F
	for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 10:51:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57CC8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TjLadvqV;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GQpcsHVQ
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BS7pOqs571619
	for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 10:51:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	9MxaS0RAD/qJU2aN1dVJb6V+mILshZC0+2zCN2x0ieA=; b=TjLadvqVDkcSLy6I
	PL5IXSaW+em9RynHfBVnJFKQSGcwtsv+SPloxAqQ+CUb7hF0xomHGiC6Iq+2h2bd
	rL8tSMPgLWajeMS7sUcDiOiQYLBBmSFyu336YUoQSP2rVjVS68FLaWE1+4WiDLdW
	I8I4l3ZtGUhhKhpImX7ULLNEj8Ez0LqXvTg+kRmTFnwKyIrsqvhFKA5PKNAQYGY6
	t8E1CwMp4hrIWHDoS3h2kmfMpc9NeRO2OxqQ7vd019CeC1feXDBWDRAb5psWRuF1
	Y54AU84s8enxKozlsPGmM7aYzD3kJNUyuAleneUqFtJt1nQtcq2qhysHwcLKe+9o
	IzidSQ==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt6rjvssv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 10:51:34 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3bbd9ebc831so3761019a91.1
        for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 02:51:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798455094; x=1799059894; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9MxaS0RAD/qJU2aN1dVJb6V+mILshZC0+2zCN2x0ieA=;
        b=GQpcsHVQ+rlKBxDW+SJPeABin3/nDcgoxDilmWl3Qjtr2KVmUjeKsl4VRZpJRfz0EF
         GO4EdMt82jBZL2jsZ+Mt9NHzGjkBKjI8RArsMsfz4mxxPPQLRRxcImAdd4mUe192S1HU
         tRd9pqxWRDaWHlHf14KG7UVJzcCWj8sfT79ruk3ZMdItJowodm1/4Ee7xbmX4QTR5Mty
         2kKU0G/Ce04lD/oTiCr7hn+yjwtJfaKSiNZSzOOWSF6aHDphBFfW8qo/tTk0GUqe0STy
         46/eYE/AisCRKmS3/KWWGTuo73Em6FuBXKdSFjiib8p1W+MqA/rRtS/L+56OmyvPefpp
         J1HQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798455094; x=1799059894;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9MxaS0RAD/qJU2aN1dVJb6V+mILshZC0+2zCN2x0ieA=;
        b=xZN4wdbylh+Rr5JIIU+IZRj8rAjdhBZ0NL5MseoYgpoBxOfezxENpPnTqSj9N2y7+Y
         mUZubIAlr50qEj+zuYoJxp8reu+lSrkPz3BW9jtAY4LheeLArS53zBkBiVgykbGGR1HP
         i+snIhdG4ebLV6TDkQXw5jE0RgUfs5E37yQmSPhWSWdqC5R2l4D+WPsK8HFjq07YVtty
         OhrzLfzGWoWR6ZTkbeh0hzjsx/rhPZ+p45t7yb9+1D3hIXNpDrn0nsWOgtFRSh7h85yq
         s2QxYWHTe5eul7QbEeP36QZC4A9eUihvlZOM/2vzKUq/F96TBBTKcziSUd43niyt+1jW
         KokA==
X-Forwarded-Encrypted: i=1; AL+hErF4nIubT2HWY4akQAn+n4Gm9EPmwrJo0micN1GoQ1P0cpvbn7/v96XdrsI8moxLIJxqiTsLaOljAofo@vger.kernel.org
X-Gm-Message-State: AB4q+uGMbA0HicOHaPAkc6Q+uS94UKncFJ5y4WyWhhP4QZUvyPxfChak
	aUdGRC7Y7ngJ25edWqFjlwBADfdg5oiPldwGqRrNjdkyG7D1M5YI3sHoMtFUo3+1MA858mN2XmA
	poGnvxhGUkJRxUx4WfSlkVuW4IgTs5b/EC3OVsrVqAF7yjjnCY0XetdO28DCWVgDe
X-Gm-Gg: AZFdTZcQ/X5Wy1U/x5yeShnQoXGdgM3ZOt4FcHREJvXzaQxBfH71oIO9GPNvE/hh335
	GFOXx+DkXyu0AC/wklZie3w8Fl12UgdvGmoYzstZgF8Lf3nE1kSSlSo1QBhUy8MihqPTgzdW/tq
	WjQqaPi1Fpi5K3421Da0sg2XZWRaeZO1aN5ovyyPkDdhRW3BYKnCK8BYWGmd/BqEtjMDyTPRMBD
	srBezfCacdvj0DeQgqHQVvK6BIfkwiiVoTYMfZMS/Y362PXftDQlgr9sP+TdC2HENXAevSI/kt/
	8E9bLyLNdRMsasNeOxCqVwdqA87B+qkxySPHkE5+siVRfyemv5u2X/9wWG7uSW3OpfqGXqt6X6v
	Zg5Wc8DHI18T9E3bvgfBeGcYN2NOSaVhylfZ8AakeiVXKRdE2K3f53bBBPEC9LU3trfu9C15lRB
	5XrdNA6SQ=
X-Received: by 2002:a17:90b:3d8a:b0:3bc:2e3c:b7e3 with SMTP id 98e67ed59e1d1-3bc2e3cb8a3mr7432148a91.56.1798455093794;
        Mon, 28 Dec 2026 02:51:33 -0800 (PST)
X-Received: by 2002:a17:90b:3d8a:b0:3bc:2e3c:b7e3 with SMTP id 98e67ed59e1d1-3bc2e3cb8a3mr7432125a91.56.1798455093293;
        Mon, 28 Dec 2026 02:51:33 -0800 (PST)
Received: from [10.219.2.72] ([202.46.23.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb971ad0c3sm18050980a91.1.2026.12.28.02.51.29
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 28 Dec 2026 02:51:32 -0800 (PST)
Message-ID: <9a9cafdd-f24b-4748-990a-e0a858867741@oss.qualcomm.com>
Date: Mon, 28 Dec 2026 16:21:28 +0530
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
Subject: Re: [PATCH v2 1/3] dt-bindings: pinctrl: qcom: Add QCS615 LPASS LPI
 pinctrl bindings
To: Krzysztof Kozlowski <krzk@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Bjorn Andersson
 <andersson@kernel.org>,
        Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-gpio@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261117075100.272535-1-karthik.s@oss.qualcomm.com>
 <20261117075100.272535-2-karthik.s@oss.qualcomm.com>
 <f290ccf7-1475-44c2-8152-b88db79d46fb@kernel.org>
Content-Language: en-US
From: Karthik S <karthik.s@oss.qualcomm.com>
In-Reply-To: <f290ccf7-1475-44c2-8152-b88db79d46fb@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDA0MiBTYWx0ZWRfX8LE7juYRdaqS
 VAUBAyH9jvEGFAg3cVSoviTWK/1qlqt+XDtF9ddyp38tY8bWiy0K00vD214ADjXPuRkNHpICXlC
 62UtmYlgE9yYA1yzJQcamUfJa0OkCOw=
X-Proofpoint-ORIG-GUID: jT67REHG0E6PJ1MqfFnIJUGy1nZmzhYT
X-Proofpoint-GUID: jT67REHG0E6PJ1MqfFnIJUGy1nZmzhYT
X-Authority-Analysis: v=2.4 cv=DYGCOftW c=1 sm=1 tr=0 ts=6b323f36 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=j4ogTh8yFefVWWEFDRgCtg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=RNBaOA7U7YlJmn67oloA:9 a=QEXdDO2ut3YA:10 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDA0MiBTYWx0ZWRfX/4ilCjXfq7yK
 AkIpJvspZRASANtpqs6hT2p42e8906pxm+C3nGM10s0soj+BxDk7F344r8CG51dec/COLZoOAGB
 dsO5wf+zS1uVZCGSE039PG1bafbyRCWru0rR4DHTaT8OyPvhlUuKOUVUAx0IVMCS0bQZJ2LxmBk
 vqZJr5Cepw7IyHHQyhvPEFDajEgtiw6yO+qzH0s/cuw8HoWuFxOUspleE1pWHZysFRf4q8NR8sa
 InX/fxQgPu5emmbp1AOW7UTnJlEq3FAJU5lJfY7peZpOol3epwNMwi0hiH6ZjyVYYUKIc97Rnaa
 0u+m1Rk1c6ihPFcbwQlB9VPNtTCUeW+CZ/QZ+hbbqxLUZ/kjQ4Dzm0BXpn/kS7JWMjNQCL17u2C
 73xJYYwX7BvhMfFDZXOp9gEsLoA7/x81kNB0GUkA3PhrFynRrkaCQDy6i4APF9BuSyzuP3H7+mp
 sseHI6+60Bs2x39qJTg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 clxscore=1015 malwarescore=0 priorityscore=1501
 phishscore=0 adultscore=0 bulkscore=0 impostorscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612280042



On 11/17/2026 3:51 PM, Krzysztof Kozlowski wrote:
>> +      function:
>> +        enum: [ dmic1_clk, dmic1_data, dmic2_clk, dmic2_data, gpio, i2s1_clk,
>> +                i2s1_data, i2s1_ws, spkr_i2s_mclk_a ]
> It's the first time spkr_i2s_mclk_a name appears. Are you sure that is
> the name of the pin function in the datasheet? You won't be able to
> change it later.

yes, this is the name of the pin function in the talos LPASS HPG.

Thanks and regards,
Karthik S
