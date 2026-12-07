Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796639725;
	b=PEjhagp00GgnLiO5GpbaoijmW/WD3m1EuQ4oJFOMhFMHpTRUjZgYgruA36Ask8ZM+wdN
	 kFCxvuKl/c6Qr7bOlfOrC1RnplABIou88rK7Dn0FPX+WVayFnGxIvzdZLBepd5dnTPPf1
	 +uJYxkH64NB/qd0Qm3wV5YZvbGxpG+eFHToZOT4Bd9Tg8LkXQTeVpdnNMD3QgxmIXXUvd
	 Kh7SesahRU4cgaYen5T1mvnCpZrM9zvFRtZsaDdlgJyNTkoaTpbr6hm+xCdgvQa6C4vwP
	 mzz+NSb3PDA6WXQZ6RgCHpaseULPhbNSb3nDLss+vmVywniwp0EOE7XHdJ1smPmJ4oA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796639725;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=w1qRTUiiGvr9MZYU+YW2Oy/ZmgL6puxze8t4xnyIzmI=;
	b=VlCokU2obzIgGk/RWlezC8bGW4cTVxB/jXQrSf1q9B1Mmw07MskwVh0H2HxOvuVVH27M
	 7u4bTJTXAro69gsFCcqm3BJDMc/HPGcJnQo5J05yM1SaXaM6oWQ4gH5IDg5kncRo5TQSd
	 h2XQxVMWPZ+Ei80NbuxgpJPAEtD65jBh40Erzj6PFdS0VPBC09UWdxu5wtzX+C1J/CtAL
	 nslbo92PvjQEDo6TxqttYsvSSqbDCy8Cy44KpTFZK7U/68U2JAkaRneM30EwTKySznup4
	 PjIiZsvoRIL6RboMRIHyEP7SIysRWwJHof8e+6zxwonhCAK0hAf/oc7XRiF5EyHLjKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lqsNJNvr;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="Pqr/yinI";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49D99606A321
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 10:35:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49D99606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lqsNJNvr;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Pqr/yinI
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AQ1D03047955
	for <devicetree@vger.kernel.org>; Mon, 7 Dec 2026 10:35:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	w1qRTUiiGvr9MZYU+YW2Oy/ZmgL6puxze8t4xnyIzmI=; b=lqsNJNvrz5uT7obf
	p/D98lbnvI8rteEOBb9ZrvFFWuiYFNFYG/WjA+l9HS6hDKWn8r/lsiIjGgInssFB
	84fsi+FoZd0CcZW1dLHGlRv9EYlimEMaY0oUvE5dLM8GYl2nkrtwpcYmaI0MA9kz
	0q3KCX9wElySh8dYg82JtpBrklbhA2wLXxBEKYCZwxOHbLidOu66JxmYOxLtvlX6
	f2Xx16e0zPFurI8uqwPMhKAH3erAP/YMByBnKjIWgCmChVza3tyIPvGYnUDGglma
	U4ekPovlGPki4ETmeGL2a2NguYKSrhhvflapWV8UEp5e5hxlorCXC2RYQvc8fxSC
	1rhZLQ==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbjtq3sm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 10:35:24 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55b9c41fc3cso6139341cf.0
        for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 02:35:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796639724; x=1797244524; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=w1qRTUiiGvr9MZYU+YW2Oy/ZmgL6puxze8t4xnyIzmI=;
        b=Pqr/yinIxDbHtcZEWf/+1H8cUGb8OCx11SZebEYr4xaxJIVPSoEbDuZNKS2Zza7dqf
         x3OQvGaqS9SE00vK9ZQ66AS1AxMcsT0IEG3gAN+YZZgjGtUNnEnezuerODR4uEDF3/am
         8kiucVRJtjf32aEFLqlDP866ehqOtpkJ7ISpmpKBt4uzrnvu/bHvgq85gtehNRrZLAah
         SPkiBFBkONw2QxMyQmPc/pCOShWLC96RU0Ff4sMV5FbqUC5hZvyWG02mrn57XhCgpRJf
         JSoAi5rj9Yi1lRVTworlNJere9roCvGhgHPc+5xjI2omnG5si+Jy9FGUta7kRpyZKU8I
         Wg8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796639724; x=1797244524;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=w1qRTUiiGvr9MZYU+YW2Oy/ZmgL6puxze8t4xnyIzmI=;
        b=W2Cd2DNouP3T6AUGY3eIkWSRROoNZEwOv9r5v2AieHdo9tD2wYdsngFydOdmz2+AuF
         Fea31/gY6BAHBTqFuTrfMrNYXNvCvH/ebHo0vMdXQA5tFKk1e+ZNfXZNmhS1NnhEaGNI
         vqM5jiHuzQrjT7GhfNqvhSPpzKl4NEfM9DbV/VtWuxLD49nysjsjS1HN59yLKEUB3S7Z
         qVL0ISKSwH7luHCzi6mkQr4hNUUaBlXRZphThGr79XolTnzivuirrDt56w7Gh2RMMqWl
         RcRen9dOQ4l9/WrVnFTNA72pe4c50AKdijiDs8XWQP8D/KjtlecZBwRJMEweP9Te9aIF
         NTfA==
X-Forwarded-Encrypted: i=1; AL+hErH22c5BuaAZvCL4hCcGXQp5alDMqFnhtr6cVthcZqfCRIssA7pOjqOA4ubaaKsS3s7IrUijwH/ciTlQ@vger.kernel.org
X-Gm-Message-State: APuU4Z9blNSmEl3sRDpdXBXWm/IdSMLm4wUWEZremuR4Js4UC542F/lp
	fNcyqhJYnjiEQJMdVWyY++Hq5BZcx8496WrHruXXrhEuGjR0HpZDGlreXWe9M8awAfs9/w7Gzi4
	ExaKgfGVyuH1qBPXLK3AaZEzoDhlNNilzfcP1vYKI9XANg5I6PabGBpckU2YxViE9
X-Gm-Gg: AZFdTZcXKyNMM+KR/z/Jve4QmabLeof7ionApxEW7OQpn5E17EupmC6qWCeoXWMnt37
	4WFYJUtsWwijvrrdPjmPHmhxKxTZLjstYWp+J++6XaUVVUSny+0P2jCYGZFt6XC4KXN6HSPiwHo
	anOzJBtCI5ztbAdZ8RLAAKID2D2pR3ZDB/GY6ybHIZVX7HnkZxNmn9mTJ1lwkQcdqB3uC1u/QLF
	i/g28bos2KQyn3peQK9cX9Rjyp40r6W936QhU+4ILckLDhv9mZoDce1ZVVyQ5jV66PI/ZiWqGFk
	JdPL4cUy4rgeDU64zHA5STFf+YQdIyOH0YVqbf4tlWygkJ9AjBX7ue2xPe1LTa7xXunLnAO1r1z
	p9L7ALkGyMbvzx19d7g+BEnjSCixqHHcfylaVlZ0XfywwU2QAlnViaMkm+nFiUL2vm15IDQ==
X-Received: by 2002:a05:620a:1586:b0:944:12fe:c8f1 with SMTP id af79cd13be357-94a8e148516mr1112603785a.0.1796639723487;
        Mon, 07 Dec 2026 02:35:23 -0800 (PST)
X-Received: by 2002:a05:620a:1586:b0:944:12fe:c8f1 with SMTP id af79cd13be357-94a8e148516mr1112602385a.0.1796639723008;
        Mon, 07 Dec 2026 02:35:23 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bcbbfe56d8sm2854391a12.21.2026.12.07.02.35.20
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 02:35:21 -0800 (PST)
Message-ID: <d61b071e-b310-4692-a09b-3915946d0f75@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 11:35:19 +0100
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
Subject: Re: [PATCH 3/4] arm64: dts: qcom: qcs8550-retroidpocket-rp6: Remove
 pwm backlight
To: webgeek1234@gmail.com, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org
References: <20261122-rp-qcs8550-display-v1-0-d513d9819a34@gmail.com>
 <20261122-rp-qcs8550-display-v1-3-d513d9819a34@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261122-rp-qcs8550-display-v1-3-d513d9819a34@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAzMSBTYWx0ZWRfXyFwNCI80f//O
 c2gXpcTRVpyYxy7kTq1WdflI5U03l/DMl0eueJYAnN7hY2H/vRvSFvhDN1Fxx7bDfyAD/xZdtq0
 4iNFB0NK72Q5f0e6IrIQ3DMGfLdEOiMZFWp3+R3+A5zg0EzuYntCVVHTJ0eO31180ddCZJDxMr7
 MSGYyIUlveS3IEK9iDrW3/HLf1FVo66LldrRk4UNvNK/9aD19knU23AP2QtoweyUT+lNE3Xp+MX
 K2AHJBucIA5pM0vw/+OuBLWta9JuxkddqWHpvG/hDYTACN5/B3UcxTEltZwz1EZYtBG6bjt4B1w
 qAzqg8b8mMTHa6oiHo5+sf0RZWx9z6bTVmtrvM8HO4R8xomt3/UwVo+CKqI9eWnBDkQNNlx1nZo
 6ZREE+eq1j3W5CIT2Y5aTq+wMxnrJ1M7SPxorPjKp+UeFDxASRgZf3f9JmwGUI+QzRUZGExbM3S
 XNal/L3eNQZ+AY/i5Gw==
X-Proofpoint-GUID: gPb8uS_hzuaWiJlQJ8aQc9fmwdkmnPDQ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAzMSBTYWx0ZWRfX5P8TCIC8hcPb
 XLv22XYxnuqOMcP+V74aucfph3yItjYNMdIu6PL7pSXIxgHkSoKmcr6+wQXC6/i8njadgD1seM/
 G9tfkd+t1kUZP52Z8XdOCDGercbg9wE=
X-Authority-Analysis: v=2.4 cv=c4U+0h9l c=1 sm=1 tr=0 ts=6b168bec cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=B_kPHPQ-aKPfKzfxQ6oA:9 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-ORIG-GUID: gPb8uS_hzuaWiJlQJ8aQc9fmwdkmnPDQ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 phishscore=0 suspectscore=0 impostorscore=0
 lowpriorityscore=0 spamscore=0 clxscore=1015 bulkscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070031

On 11/22/26 10:46 PM, Aaron Kling via B4 Relay wrote:
> From: Aaron Kling <webgeek1234@gmail.com>
> 
> This device does not use a pwm backlight, it has a backlight controlled
> by dcs commands via the panel.
> 
> Signed-off-by: Aaron Kling <webgeek1234@gmail.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
