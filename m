Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797502599;
	b=p5132omxWKIINQGLCSZP0iGPZrE43IcefBXSsFCzbBLKA1vr+sfGWiq/YkHtLaD+JVpL
	 3RysmjtaLYsRYhpgFuajB4aDLNVXDzNvJH2VdHZjQHDt4CWiYY3t3bz9BsyinmsnlMVgu
	 +9eX3GIyXAv8SuOGB6SNDXZC7mvWrE8AtEVDTfLGh4n+YKEy3WB6qqZaYw75FcKsmkpmm
	 0S6V7r0g/MnV9Tsycc0gdIIyllfjQP4aCYPVNo6m3igkiAWbq+lKZZza6UpnGgxTmDjTK
	 ZVn7tPzZF6qMWCjW35NaNItAQO5GGswRj5wMeFfVjuNQWfnSp/LWjkJHjLhz9o4tTbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797502599;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=fO3fkTuyDBSwAZ8xSwDTefznyvxWhmzSx5Yc+PHjBiY=;
	b=MebmWjptymqI6bGro3ovQlyZY6rrLV+EuAYWxvU/6YR9vwLGehyFD4kxS4dGiJaeI+XN
	 GoUAHLCM7UejGSSmnLZ15dtSJkGh2B2HTwacnn03i1PcfWY+yDtSveJ1N7ol77mcyQrqb
	 94JcO3qq+Rb/RpWebDKjFt8kT0puiKxuYDcqWUzASZq70i5CeFa0iiQQFQGVjjKczNmDb
	 81wvfuTjbYURAEDE0gheF/SyXKCD64VZk+Y3+L+vAaoO/wBby4tka1gluNs959/tC9T3V
	 VK3+ABAhRd+vbdPh+Bqbs35PwYixyo7vibi2Db71JBjVy1nluHe3S0yFvaJ8i+VzYoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bnHgEQxl;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=U7uuoZVw;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A170606A331
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 10:16:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A170606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bnHgEQxl;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=U7uuoZVw
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH7booT1417636
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 10:16:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	fO3fkTuyDBSwAZ8xSwDTefznyvxWhmzSx5Yc+PHjBiY=; b=bnHgEQxl7Vk2DiUz
	TO1Fo3FIjTCUAtTBS9BfeVcGR3mIWjXmvw5ranaViePXTrBtkh8fhfABMgyFrLU9
	dvulnOrOGXZKtMmbCyyJH2ZYMKgpsa44S6J8Oy4PdDRcZSOZykSEI2w+Ve9H9dm8
	nH/hNEQWaWWXcggMxcqWkA4NiTWSpR9sQZuqbyUWGvu/EpGDc+TfymQ7+foXqOYW
	EnXNaeC0C651GRO+rBNDeUj/jcQ1R47d0guWr9LYZO8ct9nRoZ61b/OuBHtcvPA8
	2Q6gaDTn95AaTvVnKO6O8fw+d9PAh1yruQoKw1f6ikHfY7LzEPJlrB1nJd1zqYeO
	4qPVmw==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm9nxs3yg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 10:16:37 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-53657d237ddso1684281cf.2
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 02:16:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797502597; x=1798107397; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fO3fkTuyDBSwAZ8xSwDTefznyvxWhmzSx5Yc+PHjBiY=;
        b=U7uuoZVwWnJHEkMElJO6lqW6UjMR6igFzJkA9JfOJjvbtsu0PNuqeMrVvxSgSPGwZ2
         uotJ0CMqI00qzpUz7IfpT1nPpHDQEGi1pvJS1rxjWfCfuYRd+mbF70M5QC8aLnmPP0/c
         pX7XNzqX5tCMZmYtuTpDNwXLiXxE/Ewh+Mjiq/NF8SsXtz0aXG5CGnW2ZUmqLo8NjD1l
         2/+SFRR0LDjrUBYHA+B2s3cjUqOpcSBHdks0lsWAX+DrfOva3Icl2Z00qrirky1qCdZB
         AbtuLoiTjY9IuXvmuuB+8B3s5pMc8uaMoYWLFtZ7aW5oMEkCG44RDcgKSnfHlAKRGbWg
         xEog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797502597; x=1798107397;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fO3fkTuyDBSwAZ8xSwDTefznyvxWhmzSx5Yc+PHjBiY=;
        b=rDUieULpKSsisI1QTVY5JMepB+XCFzrDbS8TXLyxOJbIeLCnGh/tSlQbGkXf4G7jD+
         OG9RRZR3gO09lOzSNQhn5tLICk97fi4fd4PlETQ5Lf6CdZAqusgo/U8azdty8Kyc6lgB
         v2w7hOu1OrxeWXpiy4JAtL0NsBKzet0k4ivXm4KJ5G3tEz2hsok/gKkPsrQvhiB4Z2wn
         XlfVL/kdFqPqIXyNMldl1ixud3nDDlxcdwIRs10QkAgncwrxu73Dnjd+/Er9rfKMpGYW
         bLcmBAQbiSMBPT9NxHsv5PuUGJeZ9EPjDQhFxQg84Bl/Zh51v3kjgZp4rYbf6VEMjqEk
         XZTw==
X-Forwarded-Encrypted: i=1; AL+hErFy3w+gvgu0unjG6J8nXp2MzmmQ4knyhnyRiYkNOcbLh/va2cZCmyRTu5Mz6B1ktp+r638Btq8ZcZGm@vger.kernel.org
X-Gm-Message-State: AB4q+uGeAtrUqwpSxjV0SD/LggXTTSxBOs2Zjz0gezTBKmKNfAiqDHyF
	SS21RFlusqhlnV+O2wfCKyG+enEk3QENsQw78lLQcMGCSAW4853YeaQ1eosuorr0uEsfBoDSuES
	LWyLqQQdVpL+ilzMDxUXOiGqnfSt+psZSpqWJhygcJgPsjEUsJSvN+3l9iB2oGsnA
X-Gm-Gg: AZFdTZeh1DF7LFGpq/AZDasTll1XkbGC01YE3XwFvBECFiOxNhlpChcMOwhqbX61g1d
	JfajvOW+n6cSF/ikDYQeO2lAbZ537rRQpQvstJC7ghuy8vA2jxKYqZx+pf8qc/eGNNIqQeI1j+i
	QYXO5AeuDiQ9jAJa5zqv5AeROy0AOv76g5TnI/XBPhqaA768jW8P5iunCaL5H7KGC8w/oKUoEoR
	6p6St7+jauJBBz53z7EjzTi3zPOo11Ww31PZZaeK888vEx9+tlWzZAHUtLM6UEYyWi1CW7Q9Z+P
	xAaIg/+yArpB6pVxtQHd51Uw9x3YM7hpMsT7c/+Bnc2sJ6xW+tlon6yFFxr2Mn5QIm5eLlhrEsC
	kqnfhIup6QQWnFoSIi9cHo2QSrZ+ubnPfnQSoCJlPUDW4KVb5sU/83kNm0K6/+YocvC8UzZpIQg
	shQLaoYg==
X-Received: by 2002:a05:622a:a8cc:20b0:55f:df53:2577 with SMTP id d75a77b69052e-56050a29c82mr17951321cf.5.1797502596724;
        Thu, 17 Dec 2026 02:16:36 -0800 (PST)
X-Received: by 2002:a05:622a:a8cc:20b0:55f:df53:2577 with SMTP id d75a77b69052e-56050a29c82mr17950861cf.5.1797502596124;
        Thu, 17 Dec 2026 02:16:36 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670cae31csm162039566b.12.2026.12.17.02.16.32
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 02:16:35 -0800 (PST)
Message-ID: <d377711c-5e7d-4dd8-91c2-fc28e2cc68ce@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 11:16:31 +0100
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
Subject: Re: [PATCH v3 1/7] backlight: qcom-wled: fix string detection
 brightness on WLED5
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Lee Jones <lee@kernel.org>, Daniel Thompson <danielt@kernel.org>,
        Jingoo Han <jingoohan1@gmail.com>, Helge Deller <deller@gmx.de>,
        Kiran Gunda <quic_kgunda@quicinc.com>,
        Subbaraman Narayanamurthy <quic_subbaram@quicinc.com>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Dmitry Baryshkov <lumag@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        linux-fbdev@vger.kernel.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org, mfd@lists.linux.dev
References: <20261217-sm8150-display-card-v3-0-19c16f1f2afe@oss.qualcomm.com>
 <20261217-sm8150-display-card-v3-1-19c16f1f2afe@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261217-sm8150-display-card-v3-1-19c16f1f2afe@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=fO2sTpae c=1 sm=1 tr=0 ts=6b23b685 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=pR8HlTViKUemitO5yZcA:9 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-ORIG-GUID: U_i9fMczRlQqKz7ieqwH2hmueSiFK7_I
X-Proofpoint-GUID: U_i9fMczRlQqKz7ieqwH2hmueSiFK7_I
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA0MCBTYWx0ZWRfX1W6ua6aSaDEG
 IB86VRbLOCWEbL4zElFoE5RFPJTjiTWI/nxUn5+j3u2h4yGL5E/wAX4C1YBht3ixk2EpDiG16Aq
 Wc1qqZtR/MW4K1Ek0RaOiptRtC3tZ0371STxGBgvsiJBPCCbB6NdLRxZRoUhB+bxn5+HWHe1JaP
 NoTxaXhGYsOfO4cuki73a9fsglMY2O8H7FUQ9WLwD6JJ2xwy0QXqBvnDhiwQevNsdXSoKamVZEB
 SJraRH1+IO1GI6rpfJBCgeEf0h12C+XE+nqlfRxEhqQ7sFiIXivYbbrZ8igbt+asW8P5ZH5if5r
 MYeXX/m2+hUJ6IX3z46sSovlVM5T1zQXnKccx5Gq+fINVcxNDR6fh8GLB9YVw91Bnc2ik096lj0
 FeFNnG8jWEFyeUAH7hv8PduIlH1H+V5JSSSHDfYCBXeDiJAaeN8hhVn0xyNVD5ZY1PZqmH81Psu
 /3gNK+zWTYZNs8l7TWw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA0MCBTYWx0ZWRfXyJ1ZSm3/CDV0
 0ActdKuCbgQQMXfAAJxOB2KVVuK7jMqVAcMlZzoaVe3vJN1HQDGdrTgFPFWBYfzY/Ht1XERvZ97
 1/bOVjf0jKbKq/0Yg49o1Bsgvfk4I9E=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 suspectscore=0 clxscore=1015
 phishscore=0 bulkscore=0 malwarescore=0 spamscore=0 adultscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170040

On 12/17/26 11:08 AM, Dmitry Baryshkov wrote:
> The string detection sets the test brightness through
> wled4_set_brightness(). On WLED5 that writes to unrelated registers and
> the detection runs with whatever brightness has been programmed before.
> 
> Use the per-version callback. A WLED5 brightness write also only takes
> effect once the module sync bit is toggled, which so far was done by
> wled_update_status() alone. Toggle it in wled5_set_brightness() instead,
> so that every caller of the callback gets the new value.
> 
> The detection runs at probe, before the brightness is read back, and
> restores a brightness of 0. wled5_set_brightness() raised any value
> below 0.1% to that limit, so the module would be left lit and the
> backlight registered with that brightness instead of the default one.
> Clamp only non-zero values, as wled4_set_brightness() does.
> 
> Fixes: 62a1d3f623ac ("backlight: qcom-wled: Add support for WLED5 peripheral that is present on PM8150L PMICs")
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
