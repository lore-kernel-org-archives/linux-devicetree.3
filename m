Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796995771;
	b=kifQpe5dDZrpkLTxVbJnjDRddKU8Pb5GR7740uPO2ydRw+su4olgaldeYyyjk7XCVhR9
	 dy2frDzLNNhyDM7TkH/3KAU4rzOyGnw3sVBMNx+PNPDRxbiKYfw2UO3b9hxm+hbzH+SrC
	 1LjCS9BJonKCn0lfP84QH9G6R7BSL+/MEFoCbg4IgaD5NN2cinbE9MpeWDBqZ2L8kgZLm
	 lmZZUUH5KrrZfvEnKxwtBL+21uF9IG7nwYJ4/iVfUOiMSl7Y1HdJKlb5f96KmwdxuHo4P
	 yd56uapf2GBzQNC0oIIzgctpOVxKTFjziFRmgJ/JfnpLpSBw4RZrx7pkxDSnWsW34ZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796995771;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=9PdUcB6323guI6hInZ9TkHIC6tBZEYInm00o6ss3VPs=;
	b=Y7bHmisfPsykDnPhbFugKAUlKsbYjGfs27pqYNII5OxLoJ7hRvXzfcuhBK2LrsQ+wWu3
	 cKayNDsEAy/MtYWGOECi3U/cCMR8mXcJsLrKgyq4UKxrJpsM0dfMV/wL7lpD3ZSBAbFpM
	 50VjRrO7S+ezlLkBPMhvd+VmVOAgpuOt/7AUxuCEcxh1k+Kp6MjEs+Vc6OK53F0cUP6Fy
	 zpyZFzQ0uGyKdXxnZI7XY+rxF0p6AL644UzQlTtwwXONYx3GrC6lARkWQFwmWVaJgc1Do
	 DZRYZRl8Q3Na18L3N4Zrf/VC5TNOEUz3oxCSo4U5CRudJXy9urz9NreG94GzWccLSBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nr+V0LgG;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dbceFFAV;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D71C606A31D
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 13:29:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D71C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nr+V0LgG;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dbceFFAV
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pVDY2019487
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 13:29:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	9PdUcB6323guI6hInZ9TkHIC6tBZEYInm00o6ss3VPs=; b=nr+V0LgGmtVoj9yP
	AMOLHreRFr7vNrcGrpaylArFXll7wYv+YBJRlBw1+PYnCKCkGVXqPm01pZ5Qi5mU
	d32CHrlXtMfBRnOCQ8EfLHmwj8J9HTj5Zo7qqoOZokm2xqqCaWCrf4TG67GllXeK
	RYXM8b5YMyIwLj0heTIJNIAeVvVpR9+QCGWxb64vYe1WS9Ny7jZluXikZtrsltGA
	t+cHb3Lz9zoRLyKn5hixh/HjBdNiZhR7fsFik1VapuDlx8cKoiBLqTQZJsbSsz6d
	nJhMKiZHArpFloJyLlhtja3S+wp3Mv3Avs9Py6kD/0zzqrq/3QGpqz5AoAqZuMyC
	h9FQEA==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg2h1uf25-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 13:29:30 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-53657d237ddso1975891cf.2
        for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 05:29:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796995769; x=1797600569; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9PdUcB6323guI6hInZ9TkHIC6tBZEYInm00o6ss3VPs=;
        b=dbceFFAVauEbF+qgA9eMlaNk7jBRKJKshmg9NGZy3WVNoHlIhPaxqsuKjFYXyd+you
         9kX7x8mQDgq7f/tWNi4KS2cVBlTL3D09ksV8iTUyvZQPSvXVnXRwOZZdmBQ8TmggEnVg
         OOkm8UVaJLoIR1c172WGjljfH1tTe4D/GjC7qEZFVW4Ie2tUgu3O+7Jd2P0p2IS2Ad4K
         BlErEaCoKm4NCHx1bgqW29hZMko2+yrxI0qUDtxkONbDJSVtGqzPopa782J16XZisV/H
         pXZ956iEYBN0N3ie8f4LqArAF9OaPc9bhxxEW1g+Uc94JtiYn1bXDe8/leU/R2chL43r
         TZTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796995769; x=1797600569;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9PdUcB6323guI6hInZ9TkHIC6tBZEYInm00o6ss3VPs=;
        b=r5Kf2P0/VbB/Czh8yhL5x6i3C1d2Ap6X7yGbnvnTROoi+vbdA5//Ovcgpw5gpcGxuZ
         riTi2udnqmANUf6PuG+Ec3aX5zN1nphPKFLG8vwrhSp3GQHt5+2JQOHuC9n4U5i7UpQA
         zzlnTQyLj0Pnfkvg4EP2WmStTymKsIi3EZS9zgZkL9uL4MfCqz1EF0Sy5BtNqbiKscE2
         x9KjE9BKhVM84WU8WC1oJCY3MC2EJfE87MLwBlUZuLIl0Tjh5/ghS9kCQhkv1hNCsSNS
         DxPWzkjTGeg1IK8Wevwa7b7nETDQMEejCMRrH1gdwVraHY7XNSh992lqf2sCAD4ZvRpn
         9CiQ==
X-Forwarded-Encrypted: i=1; AL+hErF72GVA0sMqcwgoNEW+a8+THeQ4R6JbdcrMgUTSGsYKrISOq06297azQsEXJ0qiA17fkT2huAicfBjn@vger.kernel.org
X-Gm-Message-State: APuU4Z95YMnDn9r9FzQ9XY7jXAtiCl9xiF/4rzmiVGVZQsue4DRN1lYn
	Rog2B/FkY52Bcj1dKuEt5zO31Ddu4dj77gWRoAArezG/m/YXWsw78laBa9kd3C9M3VFJ78Ag5Fc
	XVHr9qRWmq6YI010S6nQZtAWI7XHWHSeOWss32V/XnDMAC2ntZnTReGSPelOXb5TY
X-Gm-Gg: AZFdTZcxJFdrSyrvLU3hIKhtR3jItDEk41LY4DmpXGmMWfXm8/Ocoi98MHuMc2MKVqX
	1iFIy393AvE7Q+3PFFu2gVuvGfc8J0bGHGuJCoJU3kW3FB8zNlmWUKhiuB9yRDwOvwV9j7uElEI
	p1x9pcwDPsLA+W7uXQBxu+aHDIxzaDcnrDmwPbRqlzV/wFc3W79piEbR0PYUO4HMwMhcsvyhJgM
	sCSbzmrcJtToq1+nNElolOWesufZU1UHoauh2uqQEXSTsDDUwjam8wp/9b28UWBv5MYriZ2HB92
	ORKqnQCKkMbjbiVoAOYoypSRL1DO+7bGmpf46ax/m0pGEFciBxSekiIsawsZD1jL0/GJmljnGFi
	nKcoljI1hRq5jEL3CFJoLVJXZMcskgfvejBsyBTbB/K9Vers2EYI1kSEbK04T6PtuwnzyQTE=
X-Received: by 2002:a05:620a:4eb:b0:949:6e6a:e85c with SMTP id af79cd13be357-94ae6d81285mr376972885a.4.1796995769309;
        Fri, 11 Dec 2026 05:29:29 -0800 (PST)
X-Received: by 2002:a05:620a:4eb:b0:949:6e6a:e85c with SMTP id af79cd13be357-94ae6d81285mr376968785a.4.1796995768767;
        Fri, 11 Dec 2026 05:29:28 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c160943728sm723481a12.22.2026.12.11.05.29.26
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 05:29:28 -0800 (PST)
Message-ID: <933362ae-7072-4d3c-a1e9-aa171811fde5@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 14:29:25 +0100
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
Subject: Re: [PATCH v3] arm64: dts: qcom: sm7125-samsung: add fuel gauge
To: Erikas Bitovtas <erikas99876@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org
References: <20261204-sm7125-samsung-fuelgauge-v3-1-af0083219ffd@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261204-sm7125-samsung-fuelgauge-v3-1-af0083219ffd@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1MyBTYWx0ZWRfXz8pf8v481jnQ
 HY/NPx1oJWZS5hZyccqS4FemMLkjXcdQKaXnHE4QlijEA3V5IMezqqYSRAx9SzlAgrDqfGwiD9V
 5Ec9hSXgF31rhxtzGlkZE0+1sc2YcAUlTa9FG8KDQplHCWBwaEH5UiYfNIzaKSO8NXhLl/eYg8g
 oYX8XCxdE26e7FY0hVbhBLmLsYnFpXudHhss5M0JTxxh1YfBICNT8+QX126OkvPwGp/ENiSEtaq
 Qw6+IP7yRHpW3w8MefO+bMNY6dEaLiAUvSx3SCT3EV5lkP51hgIISz8W2g4k8g6qVr5TJAPTO+M
 Fk9NTBpHEwhvDWsVhgxXLxYKAWc4WABz5+ZF+dTlAXaJXXyO6tw19ZswHr7xKb1HRssQ8qRLoJG
 Zy+UUTtvnNjvhwegCM5fXjl/NkEJjTEnxba+tnXow6bfLiS6bRkWCUV9ClV/Fv/kqJerS9Vllf/
 n84uwQCMPUAVht+XyBw==
X-Proofpoint-GUID: LdaHFPy-Znnl8pltlc1n30VHjiWsEeRV
X-Proofpoint-ORIG-GUID: LdaHFPy-Znnl8pltlc1n30VHjiWsEeRV
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1MyBTYWx0ZWRfXybOhQ6Z6gll2
 saS6lFmzhNAAnHpCuS0wwfUgTeHyK27HXLU4pyscJdFpbY3BtGOPHn3kXacd+OHYox5wi+shysi
 KhuidqAa1rz+wb5IdCfEw+iSmteNOM8=
X-Authority-Analysis: v=2.4 cv=MoLHeGae c=1 sm=1 tr=0 ts=6b1bfaba cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=XmiYohXuadbeDBPi9fMA:9 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1015 priorityscore=1501 impostorscore=0 bulkscore=0
 lowpriorityscore=0 malwarescore=0 suspectscore=0 spamscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110053

On 12/4/26 9:21 AM, Erikas Bitovtas wrote:
> Samsung Galaxy A52 and A72 use Silicon Mitus SM5714 interface PMIC,
> which includes a fuel gauge as one of its features. Enable GPI DMA and
> I2C controllers, add battery bindings and enable the interface PMIC fuel
> gauge.
> 
> Signed-off-by: Erikas Bitovtas <erikas99876@gmail.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
