Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797425838;
	b=SvACpcZYTRWVwKZ3VAdNWdS5KGyk4tnQVSHm70zU2fkpQVsuGEf56HbADHwKcvIVWizK
	 Nd9DiTE7CkUNA/oG+CxTCrcY2rFsktRB4izJ/QB3oIG+kLr002Fvx7kouwTrSudbIWvEd
	 hTtOXXOwf8wUV90Lo3uoeBuhQF9wDveZH5dvt4+NaNvtNJ+Tav7yoi2p8TW4lsa5EVjNK
	 YzMcNI1nEBC9G7l19llrV8290qCJO6yGUmUzjBDGEjLuSOUO9tbzLabz2ibic71pd7XXQ
	 ZaVkAByxm+051U/4vj8FnyVyHxA7DKfbtAlVaVwajVFNWh8TkdSt9Rj/zb+hYbefbDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797425838;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=p0WJ+43jYy4S8EkdslIQnkOICEBKYgWj/77oBvUaxuw=;
	b=My4oBAJkHLN3tjUJBzVjebmhyKF6+yoqkzOoDSSCp4eil5cqx/u2ER2EAffi/Bjc6rzG
	 GNzwrziSUg404iC/QiD5EBJ1DfBgPPgdSH6haIIMP+eDgrcf3Ydb4+v0BIz3deTe5TltI
	 KML4BBWA4m9G9JblFZAyCxAXL5BYY/Duc0sUrPp656NRRVFwmDwXeF5WPN3RZS4YLGfD2
	 N4izHWfJEVYxf6HAMdQ8CjEhnZFzPtR4MtJfZaNgfKAdmzuWV9TTmRxkopMoonV8XUNeA
	 nlxA3QFRZVkjl3hDE195k+Cnlh3U3HawZSYuMr4kngReKMzdPjMMqlL1+I1gwsBCm8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="EQf/6wQe";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aVd35G8J;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73D97606A321
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 12:57:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73D97606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EQf/6wQe;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aVd35G8J
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBbHRp258833
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 12:57:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	p0WJ+43jYy4S8EkdslIQnkOICEBKYgWj/77oBvUaxuw=; b=EQf/6wQeu9YzuThf
	WGSi+SthzWR11jb7jsxKr4Oqw2snzBgOFiMCQ7Z3fI4ooBkX4jb2J8OdEn9aGYby
	iIAQgyPBzfau8Y7zLubEzRaAAexM/0HstXuFUjZNzyMRaP94lWGEwEgqsNhncrMe
	zd+3ffL621U9kbdRu90h6lDGsYuXNCBKp4jZj7H3HLxBEqj434PzorhfA8/Qmj79
	Yw/71APS4lTn/Ixu4DaTavS+vHQI5khB4TEFtLZW9uR50rK6UKdB2ad/Y++EaENv
	OTfDAbHNUpqvi2pR+D3zc83tDpYVqF1JpGMw8euaYXt75x3yJ1v1aPaNNqRdEV2z
	1z0ZlQ==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkrd0gtdf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 12:57:17 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-56033a7dc23so2431401cf.3
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 04:57:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797425837; x=1798030637; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=p0WJ+43jYy4S8EkdslIQnkOICEBKYgWj/77oBvUaxuw=;
        b=aVd35G8JW9VnepHx1g4hMnydlRVDGYq6JgcsWqC089DSc+AAsBJUuSZA3qd1szMlwC
         aSQsdHphVC6Sk9FollKdEhTMMYDQkXinmL4pjyWdUWqVywnb8pERVHtaWToPzHGZe07t
         +t/ZIfXBdXA92cpI+lV9XGOBVLmnND6gtUidNcD1CctnHBu1pOaPl3DErgYamG/SABZ7
         Qexd+a3EFYh5h9W6gXrj0t0Wrwqbtv3CUbcKpeP0yDZDzevQJhvOZYrwAEyZ2oCLOC2E
         2dnW7DvZ4p4yObmli5RP/rgErMcPpp0Rt1uRofqik1J4yCH39eQtrHsyPyeomZ1Lkm1R
         X0PQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797425837; x=1798030637;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=p0WJ+43jYy4S8EkdslIQnkOICEBKYgWj/77oBvUaxuw=;
        b=IWX6BSspwHVsQkl81nRqD+JZSQXUVYAT+GBF751lnMosAco78QLFcG2O6EZbeDRXF6
         T2z4D27kHPUFoWNjVq5iKdZHYuijhaIIGRrgZENUn2tNXmAAfbaDxQh+JLr1u/DsAJL/
         AIqavgJ4TXOqPyiWI0xX8y+WQKbEM2ewl4QkmhLJPftscLH7C3V2RrphrmfI08JCi1mv
         e3w3JjpyEtrKYAGWb3Ij+VgBo/tgI5Szj7THEYEZIqwCyXXMb8bjB+mY1e6CwD55NNVQ
         uEiDV0eQp/NmeG0VXleJ3a6Wd5GL82LRqK++FjUeuCPV6UqZDPic+gnm75V36+0kYHMK
         KqoQ==
X-Forwarded-Encrypted: i=1; AL+hErFTm+VfzMetrdMm7hmHVeGRqD/xecHVraTduscGuB9wIUj6YJBu73WTvetB8E1vEHT0lfJNm5j9WOo8@vger.kernel.org
X-Gm-Message-State: AB4q+uGMGBLSHJ6cStKKf4TvK0gePOuBPXu2JOE5xIZv/oJgeM2uNtr0
	B/W4/pzNz/kEHnQw3UbvwWaOtroDz4uuKpixbInecHUk2hOEyoBPbjycLsbDVAEJE17gGQw2R3w
	098R2mKBFVsYLSg4MyE2+JhvpjvgCWXnwsvTV7QrfJhWqJPQ8ma94XX+q+AvErMaP
X-Gm-Gg: AZFdTZdZxQQ8lALq1YjV9cPotzKzKPdPFZ6B6b34JYAAr4Aycrqtq8l07Ti6iTLybOc
	dJ1GO+fUUU0v7uqaAsdbW1KSo856tG7pqjoD98cjUcCm6s64xi9HR3VA+sMJhTzNVQGQRJ5Cf5K
	jPlNB4rV/UOlVVgpMdtuGttm/xQ7GflDtbSe3AP2jqIIdhftWoZaHnNJhQalZJ8hCBpahOtm/Kl
	im9IuIuNfkhIJpuoQ0QJCCrG3UlJ+KNuLJZpdMlrE4oT5zduaInRf7wOMordAaMex70wvI/06fa
	QpfuOYKDtqSC0RXD5k5mjzMYYph/N/eFl+xwV2inyymCF768qbKfJ7KP1W/3ew8zqZdmEepXjez
	H+QXvI58Jc0VsuLQS/u2BzZOUBjEsxcdUzwOWqEvTrbMMNO0kTNgC1u2cgQbpkn5L4NKcfesiBv
	X3Bqknlg==
X-Received: by 2002:ac8:140f:0:b0:55e:adc4:9db9 with SMTP id d75a77b69052e-5603dda30dfmr43909321cf.3.1797425836596;
        Wed, 16 Dec 2026 04:57:16 -0800 (PST)
X-Received: by 2002:ac8:140f:0:b0:55e:adc4:9db9 with SMTP id d75a77b69052e-5603dda30dfmr43908751cf.3.1797425835924;
        Wed, 16 Dec 2026 04:57:15 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670eb1a2csm75544266b.36.2026.12.16.04.57.12
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 04:57:15 -0800 (PST)
Message-ID: <1f9b4fba-d815-4641-ac3e-8fcc0ad8ff6e@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 13:57:11 +0100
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
Subject: Re: [PATCH 2/2] ARM: dts: qcom: msm8974: Use pronto-v1 for the WCNSS
 remoteproc
To: arapaille@atlr-engineering.com, Bjorn Andersson <andersson@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Val Packett
 <val@packett.cool>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>, Luca Weiss <luca@lucaweiss.eu>
Cc: linux-arm-msm@vger.kernel.org, linux-remoteproc@vger.kernel.org,
        linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
        Luca Weiss <luca.weiss@fairphone.com>
References: <20261202-pronto-v1-send-v1-0-dff86afc652f@atlr-engineering.com>
 <20261202-pronto-v1-send-v1-2-dff86afc652f@atlr-engineering.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261202-pronto-v1-send-v1-2-dff86afc652f@atlr-engineering.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: DlQIRYxzUds3nmYD83D7SwM83F8iD--D
X-Proofpoint-GUID: DlQIRYxzUds3nmYD83D7SwM83F8iD--D
X-Authority-Analysis: v=2.4 cv=DaWCOftW c=1 sm=1 tr=0 ts=6b228aad cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=NEAV23lmAAAA:8 a=Knk3v0qlAAAA:8 a=dlmhaOwlAAAA:8 a=EUspDBNiAAAA:8
 a=QV5Qga-_acwlNs7XDmoA:9 a=QEXdDO2ut3YA:10 a=dawVfQjAaf238kedN5IG:22
 a=L2g3GqtBoyQv0ocsUjqh:22 a=y4cfut4LVr_MrANMpYTh:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA1MSBTYWx0ZWRfX0knXGRNadBKi
 GBz0+NIgfiY4JzVwdoErVhG+psbXKq7CrqfD2gauURQcXMnyS9HvBACNpRuH7rrzrzXUVabxEE+
 ynEadmMkJT1XDPMPiJdKcuXcOLvYjT4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA1MSBTYWx0ZWRfX01gt6o4Y1boo
 39qgukI/3KCZe3Mg5m/V8UUsXQCThBfphBaCMNOTqih1yrFdYOLX9nngWPgJAb76k4Ha6MgYurn
 q35mvvRfUvGUCmCpOivD1USj0kI0a6qMTqTyM1MLgm6dKrxchgB3pL3wKHYgHrZWeP/Ebw/Oa2I
 ur2xJrUxTFMOmrBi17zZg4u2sQQymGFAu5iPTgLsVZG+ywinBW3NTIKI3j1BaHUvTKXRsoYpCQQ
 l54ez5d0ROnZ03cV54eFM3vZ89l+8VoP9utezS6b3sT10e4UBpdfO6XUM0U5lkzJJiEMXSYzFyN
 cuKF3VbIAqKnoN2zwXjN1Ozv45OWSnFBcj4uIZ1NDCc/hk19gOsKoGEHHtXD7pxBt/QlC2bPUGA
 mY01ybIcwk8aNm6DebYxgmidkmgX5m7nSMPWFrJ8eRH7PEyDWOfV13k5WEHdRqXl8U6w/m8jXLL
 JdAovVtdMM81VuKlxXQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 spamscore=0 impostorscore=0 adultscore=0
 malwarescore=0 phishscore=0 priorityscore=1501 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160051

On 12/2/26 2:49 PM, Alexandre Rapaille via B4 Relay wrote:
> From: Alexandre Rapaille <arapaille@atlr-engineering.com>
> 
> The pronto-v2 data asks VDD_MX for a fixed 1.2875 V, the msm8916 value.
> msm8974 boards cap pm8841_s1 at 1.05 V, so the vote fails with
> "s1: unsupportable voltage range: 1287500-1050000uV".
> 
> The downstream msm8974 kernel asks 0.95-1.15 V, which is the pronto-v1
> data. The two entries differ in nothing else. Changing the pronto-v2 data
> instead would break older msm8916 DTs, which give it a real MX regulator.
> 
> Fixes: c7c0edecfba8 ("ARM: dts: msm8974: Introduce the wcnss remoteproc node")
> Reported-by: Luca Weiss <luca@lucaweiss.eu>
> Closes: https://github.com/msm8974-mainline/linux/issues/15
> Signed-off-by: Alexandre Rapaille <arapaille@atlr-engineering.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
