Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796630916;
	b=oPwe9PpbmcPuEmfU4cPIHhBYPRxn/ekWHu4yJhwgFCdO98Eu8ACgFR2+lH3T8uurXa/D
	 TUXKrelmPXYO93nfqQ5InX55Ef/K1jMff5OivKKfVWgrvbSzXW3qcue/N/XsmTAbqU7fM
	 EoVpX52WhL8nH11FjUjKJPUWABrJQ79DgUWBXw5TpsAmbToZGYMCPCy38gVUlxAyX7mEb
	 lh1F5Z36Cn23DO5A9QUKa5zKCYZ38mHH9mf4LgTSwy3ayAfroYGuua+5fZNh4hXE5vort
	 Rk00gApW1ApMkGoCKAZPKjBGsr6p35qF4oa8Z8jZxJA3ZX6gbaQ0oLPIqfwDI7smhVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796630916;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Dl6MEoiGySrs0Ho43SkgwKAOKm9j6rG84ibxC3rgsBE=;
	b=2ZdDFfiwA461JJ1mC4lOlbh2EBIl0UOxKxQYOpMUYVMmiQKvS9P6lekWSuNue/BLR+Jx
	 7ncQwE5fQnaY5zLWTIaB0cEvCr21aQOUvoVxth7F1tUPRRFzXataTIx+97zONXZlq0xU5
	 f/YJjQsrU6BvTDnz04D7YkngGOzHjXZhyhHJ7OtZhsBK4Af+1S3H0aQp5IyD2x2g3E+T7
	 rEwMWzvRL9e/0jxdrF4I826LQGn1/fy73NKtNSqLVxrp14cNhtHjbdLzG4G3dP+Ts3Njy
	 KDjm4Cuu6o53FYwpxZTYdYWWG4sYYSZ0hRnl2SKyzHLuCXi2Km6TM5KzKH+c69LvGYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=n9DkmZXU;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FT1a+vMB;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C2DF606A31D
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 08:08:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C2DF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=n9DkmZXU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FT1a+vMB
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B76kBjx3656079
	for <devicetree@vger.kernel.org>; Mon, 7 Dec 2026 08:08:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Dl6MEoiGySrs0Ho43SkgwKAOKm9j6rG84ibxC3rgsBE=; b=n9DkmZXUihHC4mYV
	w5l+xE86MEuuAK6ps8hGXii7Sa0nWVxK96tyYvTeSrbXUMylceO2j+RlxK43bLmt
	1eYzGKMuhFtaeqHf/C0/sMZW9UEEPckjaowILYqlbih9Rhjgf1LuUFi6qEHhZ/qj
	psQoxui/snhvu+iQGjmt0IeomqbkpgXoYDfA1vbyPMq07Vr4PGP5GoByXSKGisj7
	YE8T3I7nooWC969ZMtqa3t1CNXwt4A/oazaJpEZ84xn37UCgJfRrP9xTMsObgzgT
	Yv6XdwvLv2y1JPMvJYRIeYUpR904a6ZwltS8evqb/wgiGDZLeAr7Yd+ABz2za5QB
	QpuMVw==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbmwxjgb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 08:08:34 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f03a137f6aso30007315ad.3
        for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 00:08:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796630914; x=1797235714; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Dl6MEoiGySrs0Ho43SkgwKAOKm9j6rG84ibxC3rgsBE=;
        b=FT1a+vMBy0RiEz9MzvncQUAmE7jAeUqByFz19n6mWExnvE2c4JfuLdyIc6VTCyV9Df
         JJm1lPqGic7v04W+yStlz6xftsP9Pv9Uw8MwjBCiQLVaR5iwur/pFgFZpYAKMfvQM/gk
         COGdkzuuKE2bbieicbZdFrjMORBvmaQZreQy2rl0mVWCAvJh1nuCEimpv7MzS83HqHzQ
         HBd+gUcyg3Qloxh26Q69+I9BEhcfbUeHnamhyHwEBwTbGRRHGdnTQqpDzs7wACRt89gc
         tYd0h4r5cHuldngLLtMS+vDLZXg5f5F6QAQwHX7yfDA2nEl5YNSkCGWWx5F1yDBrtYip
         HjiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796630914; x=1797235714;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Dl6MEoiGySrs0Ho43SkgwKAOKm9j6rG84ibxC3rgsBE=;
        b=JHXdQAy4Az1meboY+J/CwUoymWlMDwMp60cEcObTLYtLvWiL/OXxfSAVS1o9jzZmih
         Nan2o8xYw9NaN1oRAThphAo+b7cFF2y6paat5wbJ+OfyPayjY6okhev7dwvJSR81j7OZ
         pvFig/mKAlHMBgr5K40TWK8Vb/ShzWG5M1bpGyMGlyK6+TE5kLzOWM8UfRtAWu+BIjWr
         cYYuuE3EXWiMApNbCUQ//xYNksdOEV+VsY1olmjlOnYFRDtkh/JTN+C8vKbhzwu/xrs+
         PLsx/BbWVoOUufkbiIac8E0ZdTw8HHPLxAroBzw1qyRaD2aIiMs2akrZY++MfAfUKaRl
         i3jg==
X-Forwarded-Encrypted: i=1; AL+hErF9SSjOEivq6hwkbPsTOS8HHm1KRUQHy/si+tzwBEfJI9whqWHuGhl1G4Rq0PWDVXg6hHHkVxEXqKii@vger.kernel.org
X-Gm-Message-State: AB4q+uFDug4Zfb0qceVs1wcreyW6wuJVCwPO0llCX04xWLU5ipDuTB/5
	YsjldAAs4brkFT29+UQt4t0/8NFbYVvTpNdViKf1D+NA3I/TnuPFE8wG5vYKV2YZeF4JaSR0J6T
	SBXg+xrjII9BNaIeLmlFlNlPaWdbnkfPKduGeaBldLtwiqAJw8IeoQemu4ap4udrh
X-Gm-Gg: AZFdTZcT19USDv+PYHPJmBXbLFWy3v/TwhHEvP8vYfkcAtdNirueZ5SHdk4+nkrD2Ec
	Ajh1rFkrXuIoMNjgqlzOg3ZIa6DBrrwIfwD3NN2bISuGI1z1AxeR3QQYuXOoE6D0Byy1Ku2ATDb
	x/KcPb5Vt/faTI0WndCxvcbiTC1kBxomp156tDrsTuW/PIbGabg0mD9bOHN32p05X6n8kav1FF3
	ZHdQgHRezeX8FFSHCNUuQO1NEZ/nSd/g/G4uQnwu/AP2kUuGeaKB3LkDivuEuQTXHEw2No6b8Wl
	mSxkr/bY3Pquf3pyk68TSSFpfjcsh0YRnNPWRUslYtrVC/T3xQjemZluV34BF1oT5V5ZpOsu2Rk
	kckuGLFTMdR23RCd9ImB8e3lBDZnvi5ffjpN7P0vGKTZyUNj8tJRMWNIqSwdryGB18XlgQErKwt
	Onh8DO+EsH+2p1oKcOYASJuGYBEyIV6jdmKQ==
X-Received: by 2002:a17:903:8cc:b0:2f0:e841:2e62 with SMTP id d9443c01a7336-2f1ba219ce2mr102631865ad.56.1796630913857;
        Mon, 07 Dec 2026 00:08:33 -0800 (PST)
X-Received: by 2002:a17:903:8cc:b0:2f0:e841:2e62 with SMTP id d9443c01a7336-2f1ba219ce2mr102631685ad.56.1796630913401;
        Mon, 07 Dec 2026 00:08:33 -0800 (PST)
Received: from [192.168.2.85] (mx-ll-171.5.52-41.dynamic.3bb.co.th. [171.5.52.41])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b79427c8sm45440665ad.56.2026.12.07.00.08.29
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 00:08:33 -0800 (PST)
Message-ID: <ad5c6f48-b1d0-484a-be7d-1414c97ae6f4@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 09:08:28 +0100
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
Subject: Re: [PATCH v2 2/8] dt-bindings: display/msm: eliza-hdmi-phy: Add
 Eliza HDMI PHY
To: sashiko-reviews@lists.linux.dev
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
        linux-phy@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org,
        vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
References: <20261207-drm-msm-hdmi-eliza-v2-0-844fad3d958d@oss.qualcomm.com>
 <20261207-drm-msm-hdmi-eliza-v2-2-844fad3d958d@oss.qualcomm.com>
 <sashiko-outbox-253329@kernel.org>
From: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <sashiko-outbox-253329@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: g1OnHZKxNF0LRGGq-FTzjDQtT6UiK9cj
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAyMiBTYWx0ZWRfX0ILWzDnQI1LN
 8tgEKYjdaUtSuaJW14JiAp7seXJPMBx+533MRNxjpnjvx2AsrJFxk2BCAQ+1RovedhOeIf1c/kq
 rLFMKyEL6pZi4iWUs3nB5V+OIiA/9LY=
X-Authority-Analysis: v=2.4 cv=ToJzFzXh c=1 sm=1 tr=0 ts=6b166982 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=xlTNmU7augWXnt7T9n0q3A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=VwQbUJbxAAAA:8 a=2i8_vcDzwtLybd9NXN0A:9 a=QEXdDO2ut3YA:10
 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAyMiBTYWx0ZWRfX4X6szDLz7llT
 UHVxEMqetbPdtMOtNe1Gp4fZz0V4uSJmvoEC5iVQnI889rB4Jf4kPlnHHmwAMw4gLDzNbjyWM4g
 JSHvQKiqqukHZtSVs5qUKIoevaoeRvC7wyZo1APIbRImsBYGs737mYjAs3CPVvWNB7HpYFNHlVD
 N2Lc/FKSeJsqwOqyp4AIgRQ/1kc7ZxJ2Ru1TfHsPMg7fW6p3as54hvNG7m38Iu9PIRk6Md15RQ9
 OaJGtu+X+GWsoNEyFsEK80qa9K7O/9PBqs9OkbuuO8GGgqV9w09f/tPZ0KGvv5cnjcpEcagoY5V
 yxQUuvLo83VJChHNcZSbFeZ7fBXpHbmn/ipBY/zo8sctYcclklX0b7ywv41N+iyjxwdHQL4RVgf
 6BQ4z19SDECTIpqxqJjzSl9YYQxtiMlCxrJibHV8a0+d9x7K55HC81vKjpNhF/z/SpPmECimKDr
 8QBhW1K2g1nG0pUoTEg==
X-Proofpoint-ORIG-GUID: g1OnHZKxNF0LRGGq-FTzjDQtT6UiK9cj
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 spamscore=0 suspectscore=0 impostorscore=0
 priorityscore=1501 adultscore=0 lowpriorityscore=0 malwarescore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070022

On 07/12/2026 06:13, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 3 potential
> issues to consider:
> - [Low] dt-bindings: phy: commit subject prefix display/msm mismatches
>   binding path
> - [Low] dt-bindings: phy: inconsistent property ordering across schema
>   sections
> - [Low] dt-bindings: phy: outdated maintainer email address for Rob
>   Clark
> --

ack


Best regards,
Krzysztof
