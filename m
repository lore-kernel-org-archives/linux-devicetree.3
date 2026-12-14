Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797241736;
	b=1dmBixwOIZ40o6CUyD2jIQsiQRS2c7G9mzZPvGmYzaGaOsdniEF2rjA4/9lHx8RfxsRC
	 LcJpFKimkuoPUCuCBWqv0DsbpbyoWSwkx8wuQbQQm7dhLMZVAc2z+ySe7jWTd4W9vfyuu
	 dD3OWBLwa9NOP70B5T0px4B+5bKxHFC/AT7GVOF9r1WlG3KzowICW/rXbbXFH3A2S7iYB
	 B4JGpa5Xc27rgKcANTvDE6+0bqCcWfVkDDb/uf9pfsn2Fe77k6R11NiDW1qhGHnK7uJko
	 K/vU7yOcuw1p19n9gOhBXjGtgqPEqEWNlctRG7YkplFByseqp5JD6hFP2jQWYKU8rsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797241736;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=TyFH5zo2AdROaYM6D1STIydcLtD3TW12l7JpkMWX8ug=;
	b=rQrU8/5hmc+GslVEs8H/zJ6ftK33lmFblvXC0j1DjkIdWwJwWjaHGLq2XCsoDoE/qyal
	 ralRtmodXxrD1N3MMkTg+6jbfsiDhvO+GWgUZtXucGJNPZTRdjgBlUjcSmk5ZsH5ms215
	 qTCNN+ziIrQ8pnRrOTTxEasGxKdGWVl9NyrNV93FbIHn1KzKoPEVVrz0Q51cFGg+DUX7V
	 iER7pzHGciSlMLKAaOrqzrkHEpyXZU5IHDLn5QEnwNFsS50+yeUcoCHMR/JEUGmJWCUZg
	 1/Fu9wgWgKqTWezx8J32uAhPC4vOhrVrWWMfEY6Boy5TYT8wlg9cXU56YEzkxDnItKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=T4Q9AEFt;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iKt3OgQL;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AFBA606A334
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 09:48:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1AFBA606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=T4Q9AEFt;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iKt3OgQL
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE7V4Ji559995
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 09:48:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	TyFH5zo2AdROaYM6D1STIydcLtD3TW12l7JpkMWX8ug=; b=T4Q9AEFtbyJlAzgq
	s4JuRqZedzH8ZIXcoDT3oCkJYsZ99HmNZX1xJaOP9eSq8vXe89wP/Dyp6tY1rY+x
	mcqrc7CN99o6Z2rSu5ma4ca9z2yGHCQ9kw84bdidn9/TxJgBERRt39LIdIVI9I2S
	1IKYxYjUI3AZhXE4KhadN0Z+87kntBPDVDr/c4fLD7o6uBymrJYdJhI4sHzzkLrl
	qR1jTt0hSHRtM88+kNGBIwqtpFPk0ZoZZjRbxh8/1dQEb1jKWezriwgIXV7GAX6F
	6npF0k0b0md9TF6dvcpmOPf1e94VA7p78pom5dq54f/nh2HEBy6EvKuhwRgKaxN/
	jyKq+Q==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyj35de9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 09:48:55 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55ece5baa1eso4967311cf.1
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 01:48:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797241734; x=1797846534; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TyFH5zo2AdROaYM6D1STIydcLtD3TW12l7JpkMWX8ug=;
        b=iKt3OgQLl5dJiV/i0uDtGl1m9utM8WQaz4ECWlUHDOphN0mxCgomBNFFDKtrifuCSK
         WLY+mQlBYzqBt7yM492PJpGSEnxzY1/J6nvzKzqMromqBYfNC9/hwNTg4Ac6wAYee0qT
         gzuLEJcck0wdLfd5ola7NVTEkXMMIKBxW+EdClik1iNFj+VpFuHxSaXGjnDoc/oxgmHD
         2G/RMUILWcRYFcrthdkK6el1KPT4Z5OUX+sRY3zfNtXqm28D48ih3i4g7EXBCYsMFUkb
         ssIimz5+FphjV3y6vsI+1CpYIEeku1kIo9nvl7WEFDx4DlimJIryIcHNygx3zu/TDUGi
         IHjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797241734; x=1797846534;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TyFH5zo2AdROaYM6D1STIydcLtD3TW12l7JpkMWX8ug=;
        b=HKuSLnE/f46Yb6krQriV0KCs4nvWGqfrS8lmIB0YyYIE+Doc3NFs9BYN86rhXgoEUq
         1bKeduQjfZXJEs9gnxY8bP18xABUJXD1C4Ow4cZYZ6/vQPeFtEfe5v6lGSYWVchNqDOS
         tncUr58+jkFeRO6gnz/9oQrS1kJtN8fy8W1tnPZBQICZds+UOVchXT2z2ce/pxD9qwEw
         BSZOqlbB0+AzcadL/yBVAoMt0MvfB+qB/Jo5hq6jQ1c2yvU8ch6tjjUa+eJeBikXIA1P
         wkSqXp23jybSz/6yEWEgxbdCsYh5I3Ctde3wYkGZdcK4ZZW7JfyaSP+56HE37D7JUDrL
         UNsg==
X-Forwarded-Encrypted: i=1; AL+hErE2q7fIuODycE5b46/GzlWkg/tDpSW4j7Ct8Uu7BX8OhMZv0xnmzVDz6DnhAGznN7Hi40u1p/+/USxp@vger.kernel.org
X-Gm-Message-State: APuU4Z9OZz+YS9cRIpaxMKrXog/+DyHwU/LKEHginvApWVvwrGbqEpAr
	MeWMQOb5j52ZNC8cybUQ2lFebrPp7GgNVO9CCq3UuZO+m2Ed2CwTYIObcovCPd8ZvKgl8yLrIGK
	f2eV0JVin4j93zdC0wxW/XbOIOZuQUmBRCTPuU/80o7LDmhKs2ilZh1YPfuNfv7tP
X-Gm-Gg: AZFdTZd47hTt55uLimYcgaqUwDqtEv28oQSn4YpvvsDNxvYT/+fOyYUDG/jkkCDcPBv
	abteLk1WhR6WZ8Uu2FGP0IWAse/W3ww1/vJIvkRJypAHo+IQPkFnrOJL8715NtUAg8m/lQv8kf+
	dEcohXaqIRlhNi031x5C1kYcLGMZTAn+GSB0fwq+5jwsrV6sqbBZTRIZPYtzzIECkXeG4WrWC7G
	/avG1yHwRhXXWoLTWqA6+0Lq5KwhiJxHRQo4AzF95HIMrJWZNp5B7BOwfoLqKmR99Qz5h4a6o12
	z1EroFOYw7GSqtvT0Ni8GzP6Nb9aGbrDeaDrtRC6203vlFf/SQMvfORwk1z3IY58pftVo8u4w7I
	b7cuQsbJpnvTA9ksjgcRUUWjVjlboSBEYENAsA2R+wEYJPYvS31d6EQI/XjeK9VCuYbpxXjuaej
	i+Jz+RfzA=
X-Received: by 2002:ac8:6056:0:b0:55f:fe2c:92ed with SMTP id d75a77b69052e-55ffe2c9579mr61210561cf.1.1797241734218;
        Mon, 14 Dec 2026 01:48:54 -0800 (PST)
X-Received: by 2002:ac8:6056:0:b0:55f:fe2c:92ed with SMTP id d75a77b69052e-55ffe2c9579mr61210281cf.1.1797241733757;
        Mon, 14 Dec 2026 01:48:53 -0800 (PST)
Received: from [192.168.0.242] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56017b681esm153475066b.53.2026.12.14.01.48.52
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 01:48:53 -0800 (PST)
Message-ID: <57f4ac2b-fbf3-4288-adb1-4950470956f0@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 10:48:51 +0100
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
Subject: Re: [PATCH 2/2] pinctrl: qcom: Add Camano pinctrl driver
To: Aditya Choudhury <mail@inferno0230.in>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Bjorn Andersson
 <andersson@kernel.org>,
        Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-gpio@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261214-camano-pinctrl-v1-0-f73c206b7553@inferno0230.in>
 <20261214-camano-pinctrl-v1-2-f73c206b7553@inferno0230.in>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261214-camano-pinctrl-v1-2-f73c206b7553@inferno0230.in>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: ElXl4ZMiOW3LUemlVJpnH2FazJIQv2eK
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDAzOCBTYWx0ZWRfX9uwSPGkYnSMF
 SlMpkMQUK0k7p/tnZQUvuZTa3KQNhEzCKaDOBdTDt2zdfMACIqbhh1s8ihv0ffuAFkkl5QlFENt
 VKE6haWjwdkulUPiqQ+7gYm5esCXJeWC3ucSEwnMxqpxrGITO/Z782ttBjTW/HZlcir/7lfZAGr
 eecD8HFECjrjBStYzWkL051Lc0YO0hM565+lnY6CP9TyJcHIAIJ8bSAKsyYYTJCgVe9K+tc5+8u
 btidNwGBbNg5nvCLhDYCzPJItuWqaKU5Oxo+NrzoXRqb6cQVXo7Sw+kLqIM7zAjduKhPPNNwMR+
 Y2mxTL61TA5za2isipiyu/4NO+kGmPHVK3aMFrh9Hr1WqYKmLguU/qHqUh3Gac/k4QY6eQXnfhg
 vvx9S1Ksq6q5EK2TSpLyreKR1av5NJH04Kqy082dNqqh5TR2yf86PyYQvWE9lFW8jkr5BcMLx5p
 GbRB5A/tROp6OXQJEFg==
X-Authority-Analysis: v=2.4 cv=M4HYuCws c=1 sm=1 tr=0 ts=6b1fbb87 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=YIRO4eJe_6PGzu_dSmoA:9 a=QEXdDO2ut3YA:10 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDAzOCBTYWx0ZWRfX+LPwdCGlh2fY
 n8FkjC1FI1Ih7v/cQaIafSh6Uxzf5/NSsmV1ivM5y3Qu9ZTeQkkwJwd6eLO/RTpa5O98c/HTV4q
 L0hvaA0uOpg2FPktEZRUaeJi1Otmipk=
X-Proofpoint-ORIG-GUID: ElXl4ZMiOW3LUemlVJpnH2FazJIQv2eK
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_02,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 malwarescore=0 priorityscore=1501 phishscore=0
 adultscore=0 impostorscore=0 suspectscore=0 clxscore=1015 bulkscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140038



On 14-Dec-26 08:06, Aditya Choudhury wrote:
> Add pinctrl driver for TLMM block found in the Camano SoC.
> 
> Signed-off-by: Aditya Choudhury <mail@inferno0230.in>
> ---

Feedback from my doc-reading LLM regarding missing funcs:

+-------------+--------------------------+---------------+
| Function    | GPIO route               | Mux slot      |
+-------------+--------------------------+---------------+
| rffe        | 101-110 (rffe0-4 pairs)  | 1             |
| grfc        | 100:grfc12; 101-112:     | 2 for 100-112 |
|             | grfc0-11; 113:grfc0_mira | 1 for 113     |
| gp_pdm_mira | 19, 20, 21               | 5, 3, 3       |
| gp_pdm_mirb | 43, 44, 45               | 3, 2, 2       |
| gp_mn       | 22                       | 3             |
+-------------+--------------------------+---------------+

Konrad
