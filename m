Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797245912;
	b=ANRNBFFl3FuK3GngLPwqB7M7c4XT6dXpzNzSdR9pvI3aDfHmG/Ur6pM1S9XtKI44YQo6
	 I8NXbUGQXoARpjAj7JMVFqIC6winqjq9jMUb39YpMsGcbJvUo1tvuDPtPe0y7ulWsqOIy
	 gQ1+waY7LeINhuLdzi/1jBXQgzdHfkIjAydmgmAZn+ErDUabYQNqCWwAh3FD2GTF0wTsQ
	 v2TcPPCX/3XCd/WnAsYNlD3W/GVaeNM6R9bNiP/i7k93mXQgOteXMTgJDZLQnvSp0P72/
	 yp6mGyfxzrVhBDYOolq/c/6xsVVzcRist5ethIQDBJUOCQT+710f0iHOLKC8ifDRo6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797245912;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=f3uUJqRb6Kblbijns3SkDutslW3iQ1iStVsP4o/fgMg=;
	b=hkVDcrSBaG4a2cw0Ln+iUQ9kW77fPs2GdvaGyrS/d0vT4ADdMHkoUPr3R+hl6/yamsrx
	 AEINyvj1ZQCeNTDEPL4NUJaqbW9MpSXxKxAR0yw7ep6VXAF4GRIzQwr5jpZWNdTfL6rcp
	 1LDL/FVBQS3FlZ+D2JRfsM9gE2rskr2tHs1JETcx9DVTCi+/VGrqlkDDYSx2vaqd3v+Y2
	 BsV/JlOWblJGJwIHTiuSRQjbFSLXatKEo6133u/F/9gJ/lUg+YjiDQDtYwpH02qpZp5xh
	 Yb/aYtC7sfVJWo1mX69v0/BAAOiN0xW4HnEDiZiG1SM0nKapEfC71xI1WtRmhAR/GPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FXX+rHV7;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hX9BpnjM;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B56C0606A32E
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 10:58:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B56C0606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FXX+rHV7;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hX9BpnjM
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEAh4w11119764
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 10:58:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	f3uUJqRb6Kblbijns3SkDutslW3iQ1iStVsP4o/fgMg=; b=FXX+rHV7s4pLVcJK
	dxmEY3qUc1XZZqHAW0ncMsUnHRHIP3eF6YESQNG1LUsaRgNBDNS9JiAhTePbL/rI
	rmxNsncjyKT6yB5+ib7ugNJ6CFOi76pAzRfXXvuX7DmjmMJdTLfEowxeYpVUIB9k
	IOSt6PLWL9yvInpvfXHb9FSNT1mx/08Ih2/nHR92KudYVKEdSfCXVsXOYKUjTOyl
	Umb4H7BY80BpjsIxXURIJROgenrtx9zaju0aIi1RrIxQBs6BZIszUkuTegXXjd8+
	CGkcONNd2cRAzqbCoFIyELXFSw8kWGHCZw+R6F6VpYidPumywbY8rN6AFVrHIQRn
	aAQgFA==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyhkwm8q-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 10:58:29 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-530cd3dff25so4719231cf.0
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 02:58:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797245909; x=1797850709; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=f3uUJqRb6Kblbijns3SkDutslW3iQ1iStVsP4o/fgMg=;
        b=hX9BpnjM53w0WzjFSnz83zKGuQbH822A9YXTgXGO0JF3tX+aKSy97bFwVSOebAGo9p
         t0/VTdNfB1wY8QjrZsPGc4G+pQm8BzNYVbr71V9nWvjAbXDUAmZ4QJPxc533HukvxkLB
         KFxhyUA3uKP0DT/3HwPq7D7gzijqlSjKJ8zJcUPTRf7+MfYUzEWFFbu+SsH0qikKb1n+
         0Q6RXc7AbbwllgIkSaOiN4m4LLgB4Vt8jRRYW1XCCwoFED1Hm1Z4aq1AiE+SgkkN+pNa
         +/aHCmp/eZdBovGsMR5CGmxsSem0WAWtgZ+ivGY2s6C70bzER0+hbNYR3Pdjzquxg6v9
         Tigg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797245909; x=1797850709;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=f3uUJqRb6Kblbijns3SkDutslW3iQ1iStVsP4o/fgMg=;
        b=EPOzVt/GuW3gVftYfX88chXFu+uChAONWZj1PKYseH4MnwNRhnZDBHzYwMKc1Ty2uE
         fDt52Jla1dEknyWneWwDxC0+XeFlnASsGo0S2fCTvebQ8qlJGCZUcGQo7/neH0J9GdBA
         v/23b4NjpeNMvZBazmm2UnYhlOQv8ZRAsjYangk3JojaQcxqtdAs6tv3fzDp+r8YhwJw
         2kXGh5/XkAtvNaGod1NSpru9D4YuiHalo4nWR7U3XPGKDNWwpM19Ray2jCmO822P/E1e
         gTH+NrHDM+Lx46uJ7WdcHOqps8zn9Vsq32+LlWV1woYfQwz9NRDbef+YriZ1qxS4AbfI
         rEpg==
X-Forwarded-Encrypted: i=1; AL+hErE0UJsdkPWA5Oa4h5jRP3oY4QpydD1RzZO0X/zBEvPdpFvGyfVkAOyasXnWFQ7c77ayI6vaL/PLZ1ye@vger.kernel.org
X-Gm-Message-State: APuU4Z/jHIqy+B7ndyCWGi/h0BcT1mwSrFUqIvcd5QCGfWJCup26Hpjg
	Ggc99I6uZVHeyY4yOtBg3QhtkAilDHlYHGIqkVfLq6H4PtIx1YfWvpMVMX2EJryA7TiY3jgH8hF
	CLn2UogGRDtpiTMjOJYM1FIVRJwpe+iG8+J8rRJhToRbWP7SX8VC2SjqqS55562BEXv2exFkE
X-Gm-Gg: AZFdTZfR51ZYgL+s/RHhoTaP4W7RM1p/MIaK+s/53BkZzG+dk5g6dWd5TKCvJJf0bsb
	kZQbaGiVRYOHlDNW0V0ivpVxZDjMbvwTcmHDLZM80wq8k6yXyiBdMcZsTBRW2EdDBUu3pu3g5Es
	xcI04HsgIK8Ano8G1Hwk/OJZOC+9SEN9DE8VeWbc98EtOc+ym5M9mtpp5m0E6voI5QgfmBU51jk
	OSeHoWqTAYp0w9joUBhFv89/cE/LbmwMpnQ6Hx0cU5VKRHIlPmG1Nz7FuiUPyabjtKnEGZ3dWEw
	Rxcd+2/WbP/h1urrEXIdW431WG3KSPcK6eIpG5VB+OyWs7z5+hJ9zRp2kP/r1KiFOhUToTUPqq3
	3b+NaQgmkXf7KpsLhW6puweM7MKviIHyPbdZlmUzTlxB646xiroh1VYXXHjoQHpBgZ+c8wE8=
X-Received: by 2002:ac8:47d7:0:b0:55f:5a27:cf07 with SMTP id d75a77b69052e-55f5a27d000mr89162121cf.1.1797245908845;
        Mon, 14 Dec 2026 02:58:28 -0800 (PST)
X-Received: by 2002:ac8:47d7:0:b0:55f:5a27:cf07 with SMTP id d75a77b69052e-55f5a27d000mr89161911cf.1.1797245908464;
        Mon, 14 Dec 2026 02:58:28 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56017892b7sm163687766b.20.2026.12.14.02.58.25
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 02:58:27 -0800 (PST)
Message-ID: <71d90d6a-3f30-4ab3-863b-47fea07fd536@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 11:58:24 +0100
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
Subject: Re: [PATCH v4 7/7] arm64: dts: qcom: sm7125-samsung: enable
 remoteprocs
To: Erikas Bitovtas <erikas99876@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        cros-qcom-dts-watchers@chromium.org,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Stephen Boyd <swboyd@chromium.org>, Nikita Travkin <nikita@trvn.ru>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org,
        stable@vger.kernel.org, linux-remoteproc@vger.kernel.org
References: <20261211-sm7125-samsung-remoteprocs-v4-0-6373edc3cf60@gmail.com>
 <20261211-sm7125-samsung-remoteprocs-v4-7-6373edc3cf60@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261211-sm7125-samsung-remoteprocs-v4-7-6373edc3cf60@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA0MyBTYWx0ZWRfX1ddacZamu86n
 EN2dBiqiaTeWZw5pUqwCDGDrR80zuq9d4flWbWfM8+E57CB5F1wP5+K8PIp65XN8+ELwJ2Hi6ZW
 a2SF1JflT7pDKXvb++GwDy1CJB0Y6q0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA0MyBTYWx0ZWRfX3/w2ARV7ZO/A
 fE6k+vg5Dfxzei5HROmk6l5POSua8PxDHj1LyPjvf3O85X/cfQi//pnt1DZiBP61vsO/hz6Rjr0
 IsAhlLfReZSeyEHdiMGAGl1idhPJKmVLHubs42MFdIhaG1/WoJfKWU+p58w4UvGCj4I9DibBepw
 CJz/KI1/JMSaGytxL0AvjCuHwmQaQdAcvh5hvsZ3cs/NO9qT47Z/zdDpy3hn66cUC2s6Go1ypUu
 5rz9I4oYQnbM9sa/gHVPHBawaO/ogd3LASKsHaTO8LHUWCs+/THB6NDoLech3qKKPDQSJASJq9E
 ehcmgy/PNw7QedpDTPwGP6m5Xf2Pl0haxOgbSAJZCgzafJFDjhZBZ4fXLlZVIPwIUSvIGYIqi8w
 bBDsdCLGXWRdSCDnhz4ofu9m8ZdUPhtvhWgJqU02+jKbFw5+tfh/DpL+fC4EHBqnlCBZaltJiay
 6dycdJzfKxuBXokavcg==
X-Proofpoint-GUID: tFdrsc-IY1ZECnYtYYaxNtsslkH0Q6WC
X-Authority-Analysis: v=2.4 cv=Uo72pOwB c=1 sm=1 tr=0 ts=6b1fcbd5 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=YzURGcWesGG-5-xJePcA:9 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-ORIG-GUID: tFdrsc-IY1ZECnYtYYaxNtsslkH0Q6WC
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_02,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 malwarescore=0 impostorscore=0 phishscore=0
 clxscore=1015 priorityscore=1501 suspectscore=0 spamscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140043

On 12/11/26 5:48 PM, Erikas Bitovtas wrote:
> Enable ADSP, CDSP, IPA, MPSS remoteproc and Venus video codec nodes
> for Samsung Galaxy A52 and A72, and list firmwares needed for them.
> 
> Signed-off-by: Erikas Bitovtas <erikas99876@gmail.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
