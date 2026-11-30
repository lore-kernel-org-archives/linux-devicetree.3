Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796042236;
	b=wL889up7Ii9f1sR4g64D5krzwbovJd9QDWXeF1euvBcouie3xUXXoxqax7R9eVtz6XpD
	 TuXUzZjW6DPJko1NWbVJJoTEHD6aKA02gqncsdZk9OcS38M1onOoccdm8yWBnDif0ew82
	 OqkwxwLeYx1wWjMgYmyxoqrw5oB8jC8vCEcN8wKKtqa0uamtzy9j3x+jWeGij5uDiLlA5
	 MXrnjUB/r4FBiyvOMXRomqQoaVh3ruPWITiAJH7Ig4ELKHaoVEm4QENpLjwceSUAc1D86
	 R86aUi8gKAHjVw0db39hLUIjLrJQXc6Ikvr46FT2uvqQe8YZatrnaZLawl9GtzdINjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796042236;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=meJZdhAL9RaftHZen0n2sNYAWJjVQVrWPKYzHDJHIbM=;
	b=1zt/b9zWTbBp3Ywt8z60NboJHSc4FeeoQJgWT5A8mY8bosioy8M7oE2C8x3zNNenrYlz
	 fgvLXmVA6MV/g5xC6zMPRYlJDu9YTzdQUN+VONz6su+YyRsInLof8Qzt7KglCHVrvjZe5
	 cqwERKgniefepMTKZW/okc/tKXk7XRtJ8Lp/3Vl9JWq4/Cn5RyPk552qsOFZU/Sb9hLJ5
	 /xvsONu0WYeiM7vqw2c+uQe86o1lbqSWMl6z70EraKUNxolWWsD45x+oCdxHzWva2hiug
	 8KvmuWLys37cLqYIMQUyDJjO3vcJGqpLtVbi1oLjbJCxPrbrTtvAFzZysKuXqNPB+Jw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=R5CgdA0W;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RTFfWp0+;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7EA4606A32D
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 12:37:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7EA4606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=R5CgdA0W;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RTFfWp0+
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9V4su2004175
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 12:37:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	meJZdhAL9RaftHZen0n2sNYAWJjVQVrWPKYzHDJHIbM=; b=R5CgdA0WZyOE09LJ
	Mup126kE+JsY2tVUsx1EGF02l6vp6AeN5c8SdDvzUgF/9dKtKnJ1O16Ng6ebCvkX
	MfTQ/obFfdOApM0Nv0VbRreKwPXaN7xmEl+VP1fiAOyO2bH6LdUr3oeVgduKdavH
	9UEiayQwHH6FaQ7phq2eXfBhO0fYM23qIqNB66tU+YRDb0wdzn7MurNiZUwdwjDr
	dlNQi+uwC+IIHEGiPRA99ScWyKNPzpKFnkhoBZfHXj9hmIkZk6KcA6HU/V+QOlA6
	Q3qK9NpzINvtRdbNuO5ZPaxvGswdX/i/q10hk/qq/NTOwZhrvYDUzTjjgsh7rOu2
	LX2cfw==
Received: from mail-vk1-f199.google.com (mail-vk1-f199.google.com [209.85.221.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9477hbct-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 12:37:14 +0000 (GMT)
Received: by mail-vk1-f199.google.com with SMTP id 71dfb90a1353d-5ee433ab272so437173e0c.0
        for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 04:37:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796042234; x=1796647034; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=meJZdhAL9RaftHZen0n2sNYAWJjVQVrWPKYzHDJHIbM=;
        b=RTFfWp0+boaLQ1CTkb8+UpMsm4MzcR4fuNVQqLw/7u1YtG/4fc/DczJDZWRgZhyQDQ
         Osa+Suukur8hAOFSCw9vraC5gBTzXzTTr4g5QkNzXqOF1v5vU4l0mCGY52dHH+3Qf2OB
         v5cLEfG1ehocS4JkSI46PMG1zfQQODgk4YKPDXb3giNzfLlG9tieW4XWttjIkV8F1DGx
         RfkpO25kg2jXdFfZNBtGL97CxbSFeY+7m8TG4trXyzwyZguz0tU/VSqlzYNUo8w8XzG+
         WxR/smujILIqINvB4HYiZI4NYlHy5uRjmdK1py4P3ez4mHjxIdMpRvF8grzG8FN5CF0U
         gOuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796042234; x=1796647034;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=meJZdhAL9RaftHZen0n2sNYAWJjVQVrWPKYzHDJHIbM=;
        b=j/q8q9zBogotH+SzfbP1VbztJLUl1WtZ7A6gakuw4dAL5SKwYtMOqS+MaR4QLgoegh
         1soKcn4o+madiES7xBUHleUyPpRS+ZSyOv5+M5n37AniDpcvaHv6Fmw8PYJnCQvUfWQr
         3JpvaDvm3KMpl0eWAAJB8FsYEcYsJ63cVrBeAgeaWs/SEPahsQDlsfWm90mOg92QRhpB
         uInWgT7iTdAN3Lgnp6afaFBkbnkE5FyE1QqhzHwHwRewoD4mdmTMBwBDobqZjLNUeG6C
         jKEym+x6bhHG4kOAihxJ8syKxVYQc+2RweDmos4Wx2DBvTFlaJU6tevA2pIU+DIpU1GX
         7ivg==
X-Forwarded-Encrypted: i=1; AL+hErHckHgAj08wuA3Epma6OVtdtD8yAPdIR4CiTz3qo1oI9AzfL/HJ4ypNUKa7xciyLKJqZGavHkiq2HDa@vger.kernel.org
X-Gm-Message-State: APuU4Z9QQ2bWBjpulTIsI0iIF6409UPMH04sog58GEt4YS32eUdhaNnB
	FC4WETmQnrysaPIyZObuGe0kHyqmRjLSwpakMjDCY45Ow3uz7Sgwyg8GxpWRvoLXl2fU3nOCBD/
	Mb3Oef9LKR+Suoh39slvoRjFvecN+Oi1atj7Kx4UnfJ8gxCZDn2D0njGbLOSa77Na
X-Gm-Gg: AZFdTZfDcGH/jxLH5IihTNmBBq//yghRiaFfAxKUBP7GYLbeqkGjdL6j74/AtvcfRtw
	3JRjxDtWug8/c+kkmeVLxt+ewQtrz78+22R+NaLG2LYbg+AZB0uXuRMx9o95YIt5nOaDjZvBhf3
	LDkKOtkTI2uArgzmiIUPRHKa3PGtXdeSMoQrpznrdBXzuJsgM+IGuNtwtfbCw5b/u/LpgjKuPMu
	+xw5SOF4Y5m+O18eXA71Zbhn2p4h6A9AqNgODEJTf8fmihRYdGw6S4BZaOU8eUTi7de9FvFJWvI
	nVHUNptz6njvxuB7jBM59epDsJZjvV4g2Z6pKF8kiT3vOpicd/9a31W43wHudtptgyh9/IyfqPG
	QhBanqkeD2FoNX3FN6MBBu1o26X5KajlicTspWLBlq4Q1U41EdXpAKwVo54aQaMrorpE1FJo=
X-Received: by 2002:a05:6122:464b:20b0:5e9:397d:b197 with SMTP id 71dfb90a1353d-5ee8af551bfmr24362601e0c.3.1796042233825;
        Mon, 30 Nov 2026 04:37:13 -0800 (PST)
X-Received: by 2002:a05:6122:464b:20b0:5e9:397d:b197 with SMTP id 71dfb90a1353d-5ee8af551bfmr24362529e0c.3.1796042233261;
        Mon, 30 Nov 2026 04:37:13 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c1bd0419b7sm8213328e87.55.2026.11.30.04.37.10
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 04:37:12 -0800 (PST)
Message-ID: <de0ccfef-ccff-4a8a-83e3-a36822fc3d9a@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 13:37:09 +0100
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
Subject: Re: [PATCH V2 2/3] arm64: dts: qcom: lemans: Add CQE register region
 for SDHC
To: Monish Chunara <monish.chunara@oss.qualcomm.com>, andersson@kernel.org,
        dmitry.baryshkov@oss.qualcomm.com, konradybcio@kernel.org,
        robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
        mani@kernel.org
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, sarthak.garg@oss.qualcomm.com,
        pradeep.pragallapati@oss.qualcomm.com, nitin.rawat@oss.qualcomm.com,
        shiraz.hashim@oss.qualcomm.com
References: <20261125082055.488583-1-monish.chunara@oss.qualcomm.com>
 <20261125082055.488583-3-monish.chunara@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261125082055.488583-3-monish.chunara@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: rxRs6RcmZoEQb1QgDhnNe9gxA6bQ9e5O
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA1MCBTYWx0ZWRfX2cACU/fFeb1Y
 U7A5MNzJ4enYzZC6hR5bMnZokYPBQ7fjclpleL1ExjDoPrvR+psSCk3l65ij5LkcyMGNZt2r+ql
 8nJqddaGX/7zSAcmpMVx7MCgHNMOBNI=
X-Proofpoint-GUID: rxRs6RcmZoEQb1QgDhnNe9gxA6bQ9e5O
X-Authority-Analysis: v=2.4 cv=CN6/zhrD c=1 sm=1 tr=0 ts=6b0d6dfa cx=c_pps
 a=+D9SDfe9YZWTjADjLiQY5g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=x4N_RB_AA9w6VKicjzwA:9 a=QEXdDO2ut3YA:10 a=vmgOmaN-Xu0dpDh8OwbV:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA1MCBTYWx0ZWRfXxYdNbpNmx+o5
 hBfurVdP1ZPNTuQTaDpTi6cq04rtWO0hh7UaTCCIhJ8Y8VvceoxvibdNLWUzxm3atSQUiVImcuU
 6Wl5XHF/W6+OUOKnrteUPWVKXgL2K15k+HQiyJf8HV+Fmf620Gmm2MfbW1BJkfbkKSo+/wGPbog
 Qak01Ia11lovf4bVnCHki+0RbIkpKP3gF/zz4D8YAp7c73080pO9pKPIHmoTHjrA1BwvYdGKRhN
 BpVb0liwufWJRPTDwHlIEOmfv4BB0PislW2xYXR61zmo1MX6/jZVebNrFkboALMz6aVtocWBOC2
 vNZRY6C1boe6gPEbF4QGIcqDOcMu1wNPmuR73PxPKFhkRy8TbASH11Chopkk0TX6ENr2fA0XRow
 WqrIG7T3MtgiAgZ+HCk+IwymWxIB/2LxdNVvTSiXFUGZ3sjL4XKT/QrBX3k+0BiQUQPTWp5mFyD
 IsGodIaMgmxhEbV/vXA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 impostorscore=0 priorityscore=1501 spamscore=0 malwarescore=0
 clxscore=1015 suspectscore=0 phishscore=0 adultscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300050

On 11/25/26 9:20 AM, Monish Chunara wrote:
> The SDHC controller on Lemans has a Command Queue Engine (CQE) whose 
> registers sit in a separate region after the host controller
> registers. Describe this region in the sdhc node, along with matching
> reg-names, so the sdhci-msm driver can map it and enable command
> queuing support for eMMC.
> 
> The controller also needs the XO clock as a reference for its internal
> logic. Add RPMH_CXO_CLK as the "xo" clock for this purpose.

These are two disjoint issues, which could be fixed together, if
the commit subject was 'add missing resources' rather than the very
specific current one.

Konrad
