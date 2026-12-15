Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797320703;
	b=WJeaBCwlm4M3iMGqNk2CuiIuLYbWXKc8f11JcPmg4JBsgaCdIxi/LkIPXfvWB7eNYDej
	 TCBpmy0HSOssWI/CKznyqgtlUItkV+LjC7b+CYBmaSFCy+GkMinBhk3rbR4z3Nq5I7a3b
	 qyL6+GudwEzrzx9JOQ+Mit8OeBUG8uXDyUdAzYv5J84mNXaqu1144CntRzlPAexHSg6Ty
	 8bTRAYJe7OfDMLNo3lDufcBsjQPaHLFYU7k7ADVmdbtAcHnjKtHSG2+/RQv2RoI6DpsKS
	 jnlJ0lGl5aA7DBMCmIMFJ/60ZTg40lzqPgyRe1akCGYh2LupL7NrZWhiKA8K/Uvk1Kw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797320703;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=kSog66rP1rEhvX0gVKhMFzndzJt75jrJ8MqZxHZxMZ8=;
	b=o//YynavmUZqXdlShzJt2JjeDC+lP6phUzzVfCoTTUxTLZjQs3p3hTFFIgGE+d63NkhX
	 cV5mnTnbldGpMPAugn5dA/MXQl1+lmJZyA4EUdCVI0WpTOGiLqchN2Q4qLguvBZVEFfmZ
	 3TU1EpfjskhhvE4HzqI45QLHq2FDS0F0k445RORpORas0kkAlGHiErMrtE/s6Y/rqSKab
	 s9K8RF0dZaK/leQ39w9zGWpIDMnds7M62sN39YDA0h4PJUlabaY1rsjdd0DUtm0+0U0kJ
	 /xci9eWUS4Eqq2Lp7l31aDp5doGI5bAbObPQF/rE1oWlzj8s1IBH5JUkKcDZSPaGLGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RwJYlqfC;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="L9l/DpWz";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B119606A31F
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 07:45:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B119606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RwJYlqfC;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=L9l/DpWz
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF53qBB145788
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 07:45:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	kSog66rP1rEhvX0gVKhMFzndzJt75jrJ8MqZxHZxMZ8=; b=RwJYlqfChyd7Kymv
	U0508z5itxV4fsvuHELuDgLNHGZ3HTaR2YJ1I2LzTuwqxU49/vikAcC0Dzc2yM94
	VUJiVMeeU5Aj5w3QTRokRJwGLAFZBieUmcPk/PaGrJsdbdu7+oeTiZkY1P4pKugI
	nbTj/v4RCkLKNoYR7MsTu7P+ys8D6Lf+xGAczOKsxctzSH6jdNgttc6fidadqF01
	lq/DUwMkviuvBThE1exP6cJu6NvmpgmCG+N2IvhkdnR0SL0WYDofF9yBnVBKkh1t
	Vzr5SqQw2OPzCxMb14mQziPpg7HcsEgkY8bQUEN0/RXYkfugn8uQX5kn0LnNAGY/
	K/wUVg==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjy2mghvj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 07:45:01 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8e798e36558so382886b3a.1
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 23:45:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797320701; x=1797925501; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kSog66rP1rEhvX0gVKhMFzndzJt75jrJ8MqZxHZxMZ8=;
        b=L9l/DpWzMFz2S4OkJJRf8OfMabGBfabtmEiwfgJ1Ce7yWf0VHxrf32o46HDTFvE9hD
         Ng6hsjom8xahAtOnLproThLivTAhTvwTvBDM9ffL4Es+kl2W7CDufwY+WHt2h1H6A/lL
         jOYSFZhLHcdytXZHG1bI54bEDtbNTCvIK0WnQMbRy4VKVkK4KF8QHy5p2MCCR0rdDvhV
         94QWt0zvEwHA2Xbu2Iooxpq4OhZVnGSFA5UOw3CaNX9hoCmLkmIhh5MfsKobAEm7RB/d
         QCiKkrgB18WjDMmXhJCOzar2NGiOzSGLWjMMr3ribq0oEf2WKjshmUg6VHA36+03vcdm
         9xxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797320701; x=1797925501;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kSog66rP1rEhvX0gVKhMFzndzJt75jrJ8MqZxHZxMZ8=;
        b=N9WwoG6H5rmRpXmspQ23bj0sMvaY6MpsP6Hj/BEmXZtX0hAS/CLNX3vgdxAlBoqcBQ
         4ozc9TxqucWz30AtRT5xXNsKYgEBi8V6baEFauQHNqBssAFDlQ6UgQxAXeRdRTN4yhhB
         DHnJRTnjQe22Brn9w64/NXgh3gt1yJkZszqd7am0THCDzH3EqNFoKUP91fao0hojCt2Q
         3qiFJPKq9CxXXth6u81FewOtU9PgGYH/cgsgef/uz1bpIfWB+owHC27N2U4eW7VSHcdY
         sxdF2+XCJoKCa3R4d8Di7V9nhMYDgXDk7Com5LtVOzvopCbO+DuMEEeEkNUslAeVR69o
         qeJg==
X-Forwarded-Encrypted: i=1; AL+hErFBR9E4hus3wRLp2v16S+VvmWXM/U0nQkFgfJeEm+jnwock8GgX9j8b6XiY9cE1gN0JXVW4u5BkHEhM@vger.kernel.org
X-Gm-Message-State: AB4q+uFu8TOOshaFWGfH7wbTEljr82cJSSWNws+N/8UfRBoTDs/rwG1/
	v8A417rUc5BWXHdHfpXU8KMlrGqwO2X6OSo2RPlWqjV5zosoQLOMxXbOzYUqPVnIGeAL+VwSe0q
	uhdiqW4v/l9VtMhom5veV+QCfNrrv9Fh0AGlM8UHKtNAT6IqIWqRaO3CIkARZYg6a
X-Gm-Gg: AZFdTZeV3gc5edPX+URmvQbuMNjJF2r0RrXxnREENNJhTuKkNpwT4L6QFofHlHoOWeK
	mdcTw1UHcL/bn+pjRwOsg4XJTsW/Ab45vM3z9qsqXgPDR+TYREaoZ1lTtx1wYMdS07/tVVQ5bD7
	W0Mzv8m7XhzVszYfKficb2yKW5U/upAqcXrZA71I9BYB9Pgf1tu4M7VoEmC3T7J0zsYIwx4ugSo
	VWn3KQIktAyYv+EEfbJsnuMCP/Kr2D1aXmvOwlGvv0N8zvgAxWYa/mw3hprCmZwqu60NivczjBK
	zPzIHXRTIWZsX5Kgkdtlcbfczklxq0Q7d2BTpDhwFlbRpkgmeep44UXnvVAkPZeBEZcCmRmfZQw
	fb6w75U+IgkhDPM4Ekq4WBmkm6ehfiQV0gTklOx3IDk9cpT/LC7t0jWDcNfHRu8+InKiS9xqa+2
	c5SzY1f5NGttC5
X-Received: by 2002:a05:6a00:1d9c:b0:89f:3447:2ddd with SMTP id d2e1a72fcca58-8ef3d33fdfbmr899152b3a.30.1797320700866;
        Mon, 14 Dec 2026 23:45:00 -0800 (PST)
X-Received: by 2002:a05:6a00:1d9c:b0:89f:3447:2ddd with SMTP id d2e1a72fcca58-8ef3d33fdfbmr899143b3a.30.1797320700335;
        Mon, 14 Dec 2026 23:45:00 -0800 (PST)
Received: from [10.219.56.59] ([202.46.23.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a5a0b12sm1084688b3a.50.2026.12.14.23.44.56
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 23:45:00 -0800 (PST)
Message-ID: <8c08a23a-1d59-41b4-8551-f2363ec3eb36@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 13:14:55 +0530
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
Subject: Re: [PATCH 05/14] arm64: dts: qcom: kaanapali: Use hex for fastrpc
 compute-cb unit addresses
To: Shawn Guo <shengchao.guo@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261213075441.37369-1-shengchao.guo@oss.qualcomm.com>
 <20261213075441.37369-6-shengchao.guo@oss.qualcomm.com>
Content-Language: en-US
From: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
In-Reply-To: <20261213075441.37369-6-shengchao.guo@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: Sgil-i2RGRSeya2HoJjEMD4BUF0jfplN
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzMCBTYWx0ZWRfXyESQ3CixUszk
 /m+GChDlLefG9PP0JJ7TrDEBZtPDWGDHO9VP7kMQQnzzx94y1RsD4N/AkIgPgAu1hXIpYY5h0b4
 vHagj2hedOiDebgdOYQkxkJHYMhX+RX+HGDYvxXqxc46oPDO8VKs7MKaKjLp/B3hVCJbp2FnuNw
 hubDDuO3IEdaQcLv/Po3sZr3y3ctP3dmpa/Hn8+GZeXTRv+z+uWNm/zw11MHJJVvt0OmW9oi30m
 OnGa7wUED1iWhXvwD5K4gLTeMmDMi4HnSYjDLyKXb+pgEOC1FPiiDDTgA49oz87CgHtvoT0vAih
 q9FGAoNycVwa3FnECVbx9IWmD6YVSg8/CLF6OIlpDP+zreBIvThDk4mNp6vyWglQvDx5WWJILiK
 7y9ks/AiY7cYUuYzonXg8Cd0YE1ZESKGHpWYtp6gjwnkmbpv/5ZD5AVrvDVWyYlFcjPRu11Frbe
 YTwm/JkjmQm2X/xAKkg==
X-Proofpoint-ORIG-GUID: Sgil-i2RGRSeya2HoJjEMD4BUF0jfplN
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzMCBTYWx0ZWRfXyTCNcwB1LDI9
 eE65IQjKNyQN0UE2de3piS5lg3z4iD9yThkCB2JlCivdU5f0TcMOMil3iriYZpSkVlqLKzi/jnD
 JUj7ciY9y0rRTJ4jrBWlDd8oqgJWDSg=
X-Authority-Analysis: v=2.4 cv=BZlNQbt2 c=1 sm=1 tr=0 ts=6b20effd cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=j4ogTh8yFefVWWEFDRgCtg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=RUU-80SgXfBhImk50fIA:9 a=QEXdDO2ut3YA:10
 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 bulkscore=0 clxscore=1015 adultscore=0 spamscore=0
 suspectscore=0 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150030

On 13-12-2026 13:24, Shawn Guo wrote:
> Devicetree unit addresses are hexadecimal, but the fastrpc compute-cb
> nodes for context banks 10 and above use decimal unit addresses, e.g.
> compute-cb@12 with reg = <12>, which doesn't match the reg value.
> 
> Use hex unit addresses and reg values for these nodes. The values are
> unchanged, so there is no functional change.
> 
> Fixes: bc7b4b4ab2f0 ("arm64: dts: qcom: kaanapali: Add ADSP and CDSP for Kaanapali SoC")
> Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>

Reviewed-by: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
