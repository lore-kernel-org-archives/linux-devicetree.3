Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797500359;
	b=eK6QZBMv07prlFrYC5rmmP911ExLJgL/9tJqYWMb6HTJDns5FQff6UyARwEydfpHiYYF
	 PIo5b1tGOFfnEtuzKG+r+yMOqTe8rSgigmC/7C5dDQvR5chMsJfgGAJuUWjh2k2iLZkcT
	 VLoPCoVtUJ7k7qplMGhcUm8+HFwq9QLhn47CR5LwtcRfDzF1ZRvPoKTf+YdrNglzIYeI/
	 3Sy9b9Ka3oJaiqANLnT7CeLoakCVR+d/BqmHnTh2a7n+v0Cx2sl2e7vn2lj9ynBDtnDgn
	 tYjaSTRvG12MFNsbOgpjJ+WaqTqGAyppninGvsAiM/JiKfIA2W35hf4KmQjcwbcEpXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797500359;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ZtQYRMXk37iKxevd5qT0VmHC73I1pDJ0S63bWlCaRlQ=;
	b=jCjhynm7+idDicShEaGmjEgcJEr23Z7KD0X8DU7krkkveO2NxNpIrSW3r9NYyP8B5x3S
	 HH8v6F5UV0l8w9JBcqO/iTr+5NonOXkgBUodJXt3lv38R9RQzJUQkgE82itBzF/QZgAAg
	 vHImgHSmpN7rJO4kD3xVCsXJElwIxTH0rZ2OFTioRh2MBoUazxd6yDVCKltyTlVudSX+e
	 yLzprScbhZgg3Sl/NKkWaOkmsF1bGjcNuouyl+VEy0pqDPyWjZpYOfQHxX3pONuPZNVSl
	 J9zx1JvU1uRvcY/znUPTnjBmsfzX2anuUoiKBmomPsXmE1S17TmOVDiDO5Jfi3cGtWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RqHPqFvX;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="b/pRFXWQ";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46933606A329
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 09:39:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46933606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RqHPqFvX;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=b/pRFXWQ
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH7cYKU3571688
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 09:39:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ZtQYRMXk37iKxevd5qT0VmHC73I1pDJ0S63bWlCaRlQ=; b=RqHPqFvXH054tD90
	dRBq6irIatrRQae5uPE1auhmBNUIzrEfgPrLCW5E2ebXfGW/rrdJFwaA1amXU8YE
	S12r6Emq626zEuJWl7A7rW4RAhRPEApqb9Gsn0y/31hCo/XIdK3/uBRsPv0oOeHB
	xcEHKelvPDltRaoLdbGrIYRr/agG5QR7LzNh6wPVZAxukV8XKpIJPPB9Xn92mfqw
	rwKYxoxN0alMOEDNVgZCWdCNHbOJVXlPeNKEaG2h7/u3kdQL7nkk6k1vx+yRIyUC
	XLPxVMOAKXRfLLceSfUDqVUuy1tzQ4S+bXMmhAtCZgumh/T1+I7r72GqkNt+W7E6
	zswoxQ==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm01cb7s4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 09:39:17 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94cb06009daso7140985a.1
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 01:39:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797500357; x=1798105157; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZtQYRMXk37iKxevd5qT0VmHC73I1pDJ0S63bWlCaRlQ=;
        b=b/pRFXWQ10wM2heav+S+EbvKnosRJnwSqLxrrLklhUQZh8+rpOD9emGEclkC+gDX31
         fhOv56drJ3m8rKau6olYiI5BWPjIzdfyW4uUDvvXStob/TK71h9/VedaJu6rS9sTor4O
         jMA5o276pZV08oQ8Y33uwy/8jBTTEgI2PGgitmhbiduZ2aeIhRO3Q+nees8zhmvw+CC4
         G/3REp+jYj8pFEHyMLRFgsISuSFkYwxRw6Sylh/VSYPLhFZynHkicGmxWfu4WijdWO0G
         JcnMmZk94ASy9Xt6mOuIExeazSJ7zQeD04fin040tg9hde9xYIhAgXTioDcPhSePy4YS
         Iv7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797500357; x=1798105157;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZtQYRMXk37iKxevd5qT0VmHC73I1pDJ0S63bWlCaRlQ=;
        b=GpLgApI2Xxcsb/ylPHfiWnTMSZPf0O7A+irn9XX1bex+gihEDt7YxrZEru/eTUu0XP
         jh+BT++nLpO/SrEZdOVH5ktDtmhYHw5NjJQg8WbMTp6AhYAokYIeptPcnY1bK/Zoa/gW
         mecYAmMV6R8HjafuGVIHTR2rI8D0idrDGx2tCgxOWs9CH0P61yp7mp267OVJCmBYzPcu
         mlmZJRHIphCrsaUs9Tk+uF8uy1d82bBwigQPBb6A5We3BCsfDNo4vtYwLR30p3d1rLa7
         Xxm/A0Ze7AebIbeNXnePTKLYLCldSqvXSsRJYhHML8eO65gl08U98gjNZj1bj8vnZQD3
         kPPg==
X-Forwarded-Encrypted: i=1; AL+hErGX4qJ3Oq4iXwBuuXdshcZNhOJFUuoA3oUMlC8v9pi+EQJHISKMs/5EV7P+1ty1ITgmbyhs+IIUcE0c@vger.kernel.org
X-Gm-Message-State: AB4q+uGA0XEYQ8uaulpSrsQLiLfCqzyBwV6H5YjyQ6K17AuwxDBhHzna
	LRMMbs2LuVvoJffH2pWd1nDE0ORjGWrQaMd1k4P/yYE82a6Rq8pK+aBH2N7JLaq8oYey0vppuRH
	7zspGJq0tsyy2Mf8p0UhTJNypUrUKyquOpRDvttxvUQGJP96JPkbgYDQzLaE0+iLl
X-Gm-Gg: AZFdTZcPYKABUgvGiVYLcX0cUNACujpUmNUQjjBGFFt+9av3CmWAHeVKQNyzILcH9gd
	y/Q9lWV3LNLThgANq3QZHxOHCoCCKm7tJv+EThK1UrqG2N1PvXFigKrtDMJVj4P2xFrg1ledhpN
	5L0yg7s408GoCn5+3T+BBbMjEkILcVsCvDnbBljQhHSpR7AJ0fudzrnM5geefp6siI6F8M0/7Zs
	z+6KgwUmgA4xh1eseSgCZNDr32A1tH1p0wODPHHQRNTSYxyYeaUoM47PiSUfhz90lavlS+b5RR/
	b7iQn3okoHdSpo9M5+6QTmgNrd5N3qpCmQarbPZml8XAG5ISMy1w/PaloFVb9GJc6oI5y007fA2
	01CGCaf6I1ypqlCCTi9VAGhi8qwIw7HjoQH7pmRucv/N4yXHcWqF9k6O+2bsKnvFJiJeSfI7IKU
	iXNlNKmQ==
X-Received: by 2002:a05:620a:8e89:b0:94b:65:7b8 with SMTP id af79cd13be357-94f129af5b1mr168933585a.3.1797500356473;
        Thu, 17 Dec 2026 01:39:16 -0800 (PST)
X-Received: by 2002:a05:620a:8e89:b0:94b:65:7b8 with SMTP id af79cd13be357-94f129af5b1mr168930685a.3.1797500355932;
        Thu, 17 Dec 2026 01:39:15 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ed2c26sm154885966b.64.2026.12.17.01.39.14
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 01:39:15 -0800 (PST)
Message-ID: <83438474-0516-421d-879d-f9cb7ad49e97@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 10:39:13 +0100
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
Subject: Re: [PATCH RESEND v3 4/6] arm64: dts: qcom: sm8250-hdk: Enable the
 PCIe ports
To: ShiTou Hong <redstone.dcity@gmail.com>, andersson@kernel.org,
        konradybcio@kernel.org, conor+dt@kernel.org
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        ShiTou Hong <dc_redstone@outlook.com>,
        KancyJoe <kancy2333@outlook.com>
References: <20261214100225.2115624-1-dc_redstone@outlook.com>
 <20261214100225.2115624-5-dc_redstone@outlook.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261214100225.2115624-5-dc_redstone@outlook.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: bskYQ614IMFEAXklouw0MNBd6uekXHZe
X-Authority-Analysis: v=2.4 cv=LKPz05W9 c=1 sm=1 tr=0 ts=6b23adc5 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=UqCG9HQmAAAA:8 a=EUspDBNiAAAA:8 a=UH1h5DlT3M63y5KwZ2QA:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAzOCBTYWx0ZWRfX1rJZVRbKHlu7
 2IH5CVArWKOogmBmh2sMLhtrRrL806jzqxdvYRXnAtvu7KJ+gz7by9wi7o25Y34c9nmgkTRLHsj
 wXfA+ny6Nyn1zZ4mKYzwsj/7UadQ75w=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAzOCBTYWx0ZWRfX8DJGnM/4MzjL
 1mQQaYirSBdUGflEuFpKN1FmPJ9/kRugGp167MHf+vlxr5FinT5R12g1dL1O8HIsCsk3XIuOh1x
 TqNkbT0Psjxu932X1xe5FagzvZU7DsJ/pdLe2y+gQms+KmN4n7TAOw2uvyv6ytvDiQt9HC23v5a
 /9ChuOYL9Ika+tquVrl+zeqYY+xJR3lvFI8GcfoJyOceLdcvjhGdvuoWcJJpcwjrwV2qCSnsh/d
 ox1XpR/85Q7xfXY5crC139o5+OduzK0G+Yq/qQb8Kz89HEpPXly+Gn8sGNLQCQ6+KPgSa8F3o4m
 TZY3ix3+dnIb2P4Esfa41BslWPaOBgwKGzrIGfL5AnhGLjriizSXEkXpwsXRevgkTjJWEYMjGKI
 hyr0v3ElPbi1iXSxOkRTggQokRcUXQBTZTPdqJKgdu7CKSZ5uRYW7xR7pDCRhuPFaC9ZyleIlnn
 34yTYTix0ImDw0M12aQ==
X-Proofpoint-ORIG-GUID: bskYQ614IMFEAXklouw0MNBd6uekXHZe
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 suspectscore=0 lowpriorityscore=0 impostorscore=0 spamscore=0
 priorityscore=1501 phishscore=0 clxscore=1015 bulkscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170038

On 12/14/26 11:02 AM, ShiTou Hong wrote:
> The sm8250-hdk has 2 PCIe ports which are not enabled in the dts.
> The pcie0 is for the on-board ath11k WiFi/BT module;
> while the pcie2 is for the M.2 connector.
> 
> Add the 3V3 regulator node for pcie2.
> Enable the 2 pcie controllers and phys.
> 
> Co-developed-by: KancyJoe <kancy2333@outlook.com>
> Signed-off-by: KancyJoe <kancy2333@outlook.com>
> Signed-off-by: ShiTou Hong <dc_redstone@outlook.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
