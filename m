Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916832;
	b=iOFKj+nVLxie+AgcmISniUyzR5W9NaPiahsFVYETk8Y7hzmUfaiAhnvq+CwfFnHpKpZp
	 U3QjeCP5SCddycoAD4H1oyIEcLRawBiPIxrCpwy4kFPHp7BSNuDHx5X8VE1UZvNXTTQKp
	 78R6hUWgtJ+LOnm8lywRap8Yjkl2YDeBNr6vmoYLxar0yqVqUDPWZQsbV+9y3kBve5D+H
	 2euxRbqkalCrgNLVkkwOhsx6v4BiSnDtiJ2S1hMxHJQsEkHtovbmczoHZnNNLZ+A7skHw
	 1W6e9ZBjYGVhU4SzDYh+qIyothvceIYmWFTWZXd4pqlq6iUPlAX496T19y8TXW3QpSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916832;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Q3vjUl458Ul1hgf30+YDyqKN6aOb2o2IDP7tYHNNb3k=;
	b=XcAstgmZ0ygN0DrGwSxqL7BbSVnC1We609cvH6wsB5MZBqUPK+f22XT0JSEoRm3xbXXN
	 qFU8Hkwzud7m0B5VOGsK63EO6wfUVMrbE/NCL8Bs7pifK7/Kpj+lDpnMUUULPJyQxsgg8
	 3jD8hLJ2dCK79akLknuKe/w1GA3wLphukEnAeF7j01LI7rNYM0ar7lrhlEs80LY67aex3
	 9IKeXemBmRsOmkSaP4+H9pfFSA8TlJa67PKyVrPBJKz5GUSl8mfN1BuBzlo6K+bQawHko
	 XYXx5RDBnmOeyjugx5FksBdwka4dHmMW7D5ms2dvDST/s97Bbq4tlCNOhPta4l8gGRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="fdzG/fYq";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="KRsO+6/A";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7199B606A339
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 15:33:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7199B606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fdzG/fYq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KRsO+6/A
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BADUbUi2509702
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 15:33:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Q3vjUl458Ul1hgf30+YDyqKN6aOb2o2IDP7tYHNNb3k=; b=fdzG/fYqxXCJZwnv
	tZpo1EzPgR8OlsB9eNt4eSYilDsk0E+BzT6PPC84dq8fGodDkTCOekPpR2ckWzAF
	eCmHuBdyf24PXHe+bgpQVz1n2JLCyDjhYn5JahP4EkDQP9gksF6af8SA1ca4hoUm
	QmlW1uPtyVdmhqtRTTZGU+YrefmwegB3HuS9nom97xo/vk8MN7+ZS93KtKIOspiu
	4Hlczi/SAMPN53zOKvwcynb6c8QqwWVK28S8z+qyTkidXvOAfO5sDQbXjOVfNpln
	PaOToTZ6GOfcbtIs5/wh/L64oJVMX3rPSxig71TDV2NW0nKrvqlAFZVhBmQpZhrg
	/KZYdw==
Received: from mail-vk1-f197.google.com (mail-vk1-f197.google.com [209.85.221.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfw1egh7a-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 15:33:51 +0000 (GMT)
Received: by mail-vk1-f197.google.com with SMTP id 71dfb90a1353d-5f0282786c5so187328e0c.2
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 07:33:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796916831; x=1797521631; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Q3vjUl458Ul1hgf30+YDyqKN6aOb2o2IDP7tYHNNb3k=;
        b=KRsO+6/AdSX4fdipDhhbP6SK30FU/YQ4Rg2H/EzGpIBjFdbrMRMzRsY6SNVjg5YITL
         EzfFXHQphOSSFHyo1HF7Vx2rwMwIAFNTvlcqC7ejfI1k7t7xJY9zq0SVbNfPvbv8H8v8
         k8ngl+RsYqyAYbD+Q6B7GQkc3ymZ2MfgwMdFfvtQtm3GLNBH+2sGLBnnkf6K50ulpcCp
         hzSmSrLTdT8nHNFIBIDpMIecJQezSuqREviFQZ8+fhZ6Z114HGSz+qwfFHkazz4GA8ak
         12BoaAZog2O8hR/YrbNGTGd/SV+Sc0PQbKQQDF4+vcqbfHKqpbbeTYpRtcunvdU4sWZE
         VYew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796916831; x=1797521631;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Q3vjUl458Ul1hgf30+YDyqKN6aOb2o2IDP7tYHNNb3k=;
        b=eNGp+RtRktinK4jvU30ECp8ThZHBdWSJENR17BUPpoTV/4y5wBY40jhVR6HlI0NdRW
         pqwRiRHkUZhALAeErZ7h5+jPUxw8IdX5D8amBtKyo7CfxLE2IBSo97fuLfJXQr24+mXa
         Kcrs9i8Fw5an0srTObxpDVz1P5TFyC1adNCWaXnlLLJdweQkppWeB7SqeDm1Og/cRnBh
         N8cgiiEZr/NQwDFOYqoVmHeLXS5IwhByV1ieYkvMA1CAFbgxLX4Xy0P5VAn5Cnh6eUPl
         Jl+ocbsI/Noxw93CtXwPL971/jit0991Gkx+ZxCktEpdREyHVE4/tqEJYypq2cIrEueL
         Al/g==
X-Forwarded-Encrypted: i=1; AL+hErF76jNdr3NgHmSsIVGfj9qXS6aVso5wfhGRiHorzhVyiQbG8t89Z2HNEpccrskaR/FRvxbJw/XtwPTL@vger.kernel.org
X-Gm-Message-State: AB4q+uHvvJkQlUHGflqT/nROlSw25S32XSZYRczVpFAw1G2X4hfuAylR
	p0NC57vcabzgt5p9qnx5haIJwN46gTaJspESiD19gwVy5H6MYRx/DpBYDim+rsJvXHIzwRt8ANv
	fZr3yi8dFTe86svIMVQJovdZnUWGe+JDkpRZK54aL9MLMwDMOmZ1v7nXEogkQjoJi
X-Gm-Gg: AZFdTZe4BACF+w5Eepk+M8cXrRBvvhYL0B7O30PkCJnd6UoKg3xVAU4ZPSgzQIOjXtz
	4a0kh8kYMMgVWU4VcrDYFq4BkGin3m/TmQn2ABS1IiNFAJDsNp3vJiUJmPtbe7U8KFqqoq92hJu
	IzPc+dzVgJinQBNq9bKUmnwBUKEog/QNYQNxORnYy1q/M5ccyjU8qhOONwgJuH/3FRMRbab34H6
	h3aKuC35xAiURugiI9MRnI+Dt0Sdfy4almi/9IGIf9eYlWAnAAYjH3RBAnS2XbKilWDCz7BP+Hn
	z522Uq7uA9uc9wrJvzyXN9dH8LxZKdgUipay5b9oS/+UOtL3Is93lnNt2AmosopIiTKgGAs3NkZ
	Gf/r4CWbixJ4CCGbYV+kwJyuFiHFg/mjrV3BRONcIt2/H8LIB0hureOSpBfGLE6qeGvrJhsk=
X-Received: by 2002:a05:6122:6b84:20b0:5ec:e6be:d626 with SMTP id 71dfb90a1353d-5f0531de186mr3709661e0c.2.1796916830796;
        Thu, 10 Dec 2026 07:33:50 -0800 (PST)
X-Received: by 2002:a05:6122:6b84:20b0:5ec:e6be:d626 with SMTP id 71dfb90a1353d-5f0531de186mr3709625e0c.2.1796916830359;
        Thu, 10 Dec 2026 07:33:50 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597c114f5sm202849766b.52.2026.12.10.07.33.47
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 07:33:48 -0800 (PST)
Message-ID: <019bf528-4bca-4c75-908e-770d93f421d6@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 16:33:46 +0100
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
Subject: Re: [PATCH v3 2/7] arm64: dts: qcom: sc7180: Mark ADSP as non-secure
To: Erikas Bitovtas <erikas99876@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        cros-qcom-dts-watchers@chromium.org,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org,
        linux-remoteproc@vger.kernel.org, Vitalii Skorkin <nikroksm@mail.ru>
References: <20261210-sm7125-samsung-remoteprocs-v3-0-1362e367ffa3@gmail.com>
 <20261210-sm7125-samsung-remoteprocs-v3-2-1362e367ffa3@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261210-sm7125-samsung-remoteprocs-v3-2-1362e367ffa3@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=DLQacCNb c=1 sm=1 tr=0 ts=6b1ac65f cx=c_pps
 a=JIY1xp/sjQ9K5JH4t62bdg==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=RgBw9RmQAAAA:8 a=5IUgFBPvlo_uhesPDpUA:9 a=QEXdDO2ut3YA:10
 a=tNoRWFLymzeba-QzToBc:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA2MSBTYWx0ZWRfXwlml9+M7xuM8
 xFOq8oK8sJGwMxM+o1t4F0M3Ga1Q9ND8JXIqKt4u/EPBa6uId15im1ZOWULYA/MeYzNo3KjIhFT
 b5xiflk4yCwvpW+rLaQic5on5y1E0t0=
X-Proofpoint-ORIG-GUID: pAutV2ldBy_P4JnozCblL8mNsVP_6DB_
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA2MSBTYWx0ZWRfX0rdNE/lwoaZc
 m0XDrbbQPUOiDFHbGLi8HKxGyTUYxs0IHTugW4hmqhFeOCWmzWfIaewmA0UZfpoWuRo1i/EPJ8d
 n4z8vaVCVO0ktfIMJSS13+ZPK3Ud4EKGsx0lwb5wnFyWnvj+VpDJ/JLYhEitKDAByEPWYJgdMfn
 ZAUT78BDf3VKBQosvkAatqVH7vQuPU2W6Ux6DEdvMZtsH7O/7LSCKdB1VdRyFmWwo1ki6uo8UIL
 6pTFCn7c9tkbjLEWtujjcDzjvsYqkG3NwpWY4DfY1XyCPp/8gNrfvNh/jIUVuHAlmC7nTjEic8B
 uMWJf8H++nsHDJPyBcmo+DuCyumkvMn1t6M/6brHE5aNKfBmVmmWp58SxZQZfA/Z4WIx3Sr7S5E
 i2vK1CypDKSyiFCodOHLpOjl4lFr6vHe5CMDhhCaZOtwpd0IWiqqfvWbdR6BImZkkviRqUmJC4p
 9oLKFYB+VufZr+Q+9tg==
X-Proofpoint-GUID: pAutV2ldBy_P4JnozCblL8mNsVP_6DB_
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 malwarescore=0 spamscore=0 bulkscore=0 priorityscore=1501
 suspectscore=0 clxscore=1015 lowpriorityscore=0 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100061

On 12/9/26 11:07 PM, Erikas Bitovtas wrote:
> From: Vitalii Skorkin <nikroksm@mail.ru>
> 
> Mark SC7180 as non-secure so user can run arbitrary programs in
> non-secure contexts on it.

Have you tested that to work?

Konrad
