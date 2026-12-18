Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797587900;
	b=CBBzkuGIEI5Flj8u4m0qlrPpwlT2ojE9vY+uVtpWXBoAq6q9+mVTDseyXM90ltK+vHcU
	 t/7Y15jviB5f83rLZShzrTGN90mnp72hYvSHmtcDBcw3HBSj3RyR7HQN4744E8JqhP5ec
	 U51vtFgMgw987vKfG5fEhLdmmo79q0F4jskLvCBZoWKMW0cEg5L1ghoqABqOimVk7sn7c
	 PcxKu8WWFS894cazDoJnEC4lsl0pC+cV26tqt99sCbCyVoD7B1aJqWN3dlfUt41JThirq
	 SO7uhVxkX3306DIJ7kuBM8H+oddzgpi13xoqUao5PbuzYggOgnO96jdyUSHAsPHOLLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797587900;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=qAn1TO8bZdHbK7AanXBfFeUduhbDrmMx7Eo1cI0lH3k=;
	b=LxN0HJBBlisRvpnn90x9yuyQN/7Nd0RXMjDx8D1y7KkjnObfomPPRrbKoLZuQf0hCaAo
	 G1Lqj09lU5ItCXaTSBZjhYmGluhB7eKIUl90z8zkxwh1ioK9SpDY5uiA74us+ijvUCwXr
	 unOYtuQ+HNy4+arF5ckorzfkKRLJnVqhibBIiQpMmR/mqam881Bg3/uE7nBdiESNhn/u8
	 1Ex98wsFyM0NWHwRxUrcQrG7cQ5fkvgVwbfg59Xm7TmUO/ofjRuBY2xBcG4PtwU+RVvKO
	 J6zP0ShvgYlLNHzf2k9G7apiwqXMTLyKvd3rjfJDQBhrX2mlKzIvocJA+YhdbvNyZDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=L3JdlklZ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JKlHFSmb;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FBA2606A6A5
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 09:58:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8FBA2606A6A5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=L3JdlklZ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JKlHFSmb
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7PwqB1844581
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 09:58:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	qAn1TO8bZdHbK7AanXBfFeUduhbDrmMx7Eo1cI0lH3k=; b=L3JdlklZx8/0aLb1
	H2qgebgoZyP65b6yenspKJBXCu7Z+c8UvWl2wWRTtgpNGIv566f+JaTt5+vQD05m
	Ttl7bXhhXMr86wf+Ayvtidr5rMpuhf85mW3LgzdQRCOBoCrTycrvFPFSJmTHxnwn
	CQhwU4skQ+/ay9pV3uQqn3toSAQfvqVhvpmxl0cdaU1/ik2HGa2D8O6V45EO9GJ5
	HJsI1kNuwo9Ezl4Kj2lRSzSv/JDuX0aMXOzrx6IZn8Ic+ajK4PZL8DdsMZaFcS5B
	vTX4FtS6TPKo3EDGKYcdJ9O5OkRmPa+tXXdfuvFrCmPwtBRyXfto99VDbPp21yPz
	LQeFrw==
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com [209.85.219.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfp0vvw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 09:58:18 +0000 (GMT)
Received: by mail-qv1-f71.google.com with SMTP id 6a1803df08f44-9243e09e167so4984796d6.1
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 01:58:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797587897; x=1798192697; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qAn1TO8bZdHbK7AanXBfFeUduhbDrmMx7Eo1cI0lH3k=;
        b=JKlHFSmbbVSox3E/yPXeFxFVGvg0Ykk5qQegC5jLYYWZIdP7UhKAekWyugPS6n/IXb
         jONxzleoEK410LPNLzTg7oGH335kvOtZalg2TZeWm014Tga1hOFwGHZl1m8j+uvjLYZE
         q39JkSQOQDAkwZwfJB32tFi89zRixYsEUskHc8qLm2UMggzP/fxKhYi+0dL3ntvd1Yji
         PUKAlmTJfcgLZFblft7571gcLvPE8kKB+dRJkwdlJKeGE3UMXOsL9u0a+8O8o4Pcs3Xn
         sVU+nUF5And02uO5kvTVZeK9IgkfJnz5JN8kUUPnW5NwnAYKmtQsvJ9JC3aWS9VvJh8W
         JbOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797587897; x=1798192697;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qAn1TO8bZdHbK7AanXBfFeUduhbDrmMx7Eo1cI0lH3k=;
        b=qr81hnomAa5GkPByNSbwbnFGfSO6Ph3LADuvPc3fN8kXP83OY78tFUFywsAoxEO3m7
         Ww5aVZ7uOVZMYPGuSJhKy3R8aFO2A+qEXlFPRYtkRcF6kUr/lHqPFt000ADbLj0BkjXA
         cxWRQlLC8pLC16q8P67kYIV5L+ed4HDmDsH06CVoBRLbVJE6OjDvp84Qv40UzMhu462t
         f4FnL6bIfC0mOFioICNZSW8oYErnu+PHMM6uiT5wf22ptnMm+ZanChspbMJUI3SL0+zX
         WsjXXC5Oa1Ajt4qXsbnNpGWzfHfM2gHTuHlgTXWAB6hpy/8ecMadqOjlHfJcWx1GvzXz
         UoAQ==
X-Forwarded-Encrypted: i=1; AL+hErG0u4IoGvKy9iW5vQ23kmOYZ6nRdN8+serZOH4W2ji05U1HLhanMsX7uweWajlDtC3j+pHrccI2c0VM@vger.kernel.org
X-Gm-Message-State: AB4q+uFRyT1lf6R233t4MLX+oG2ELs/M/mwuxsRbBP4Qk4l7xkho5bHm
	xj3sTFIOPmnZDnYsbTvSKX3Tgw6OhsfDJFgYzPM3um72qxrvMK9/NaECsEao08njLA/xRpJY638
	+RlWWIXvv1jOOzcQOrUcg+Nq29zPBzvNS+mHLEwVcYz+g3IJtOEgu0iXFS/IIMB7s
X-Gm-Gg: AZFdTZcCvm/cX9hhprKrxdCXGQFqHu9w6CVa5WF37KXfIDC20qA43TyZZ/9Qa5z2Oa5
	jC9YP2LGk13LGN0WzJNh1y8MPULDehzAemqH5aLofLsfK5+DZqYpcL5udTnUOoPKZzT8INniLAp
	CTL8fLIVsf8I6gW+XDSqxDG5JtVCnjEZG8C5GRBnlNa1L+vzMCbycvoUG9pGKhuFRWJuDZbNuHC
	UiBhurfojXYsdF84mRWgmP34h3LIHMSOIbkSPXsmQf7rux7XDCdmeB5EmDJ7BhNOiLi5KfR56fP
	2w1Wo/d7LnB+MpvIVDbXnSTyWIAk9aO3CuqkFcQoMZzVvHP4hocyCFsz97LGR5eBlgtZz2TGroL
	HWmPsr1nZ40oeo9BiYaNsFdJ2XugDa8xrSWebAaLiIl5u6NeLq2IJU8esQMraAnhWDxaq63SiMk
	38vnfvyw==
X-Received: by 2002:a05:620a:2cc5:b0:94c:9c7d:3e3a with SMTP id af79cd13be357-94f129b15c5mr710885985a.4.1797587896925;
        Fri, 18 Dec 2026 01:58:16 -0800 (PST)
X-Received: by 2002:a05:620a:2cc5:b0:94c:9c7d:3e3a with SMTP id af79cd13be357-94f129b15c5mr710882385a.4.1797587896398;
        Fri, 18 Dec 2026 01:58:16 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c8064d7f8bsm3789796a12.31.2026.12.18.01.58.12
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 01:58:14 -0800 (PST)
Message-ID: <b2225d02-e976-4584-93ee-cc30ea2efb41@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 10:58:12 +0100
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
Subject: Re: [PATCH v3 4/4] arm64: dts: qcom: shikra: Trigger the uart2 wakeup
 IRQ on a falling edge
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Jiri Slaby <jirislaby@kernel.org>,
        Praveen Talari <praveen.talari@oss.qualcomm.com>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Bjorn Andersson
 <andersson@kernel.org>,
        Linus Walleij <linusw@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Xueyao An <xueyao.an@oss.qualcomm.com>,
        Komal Bajaj <komal.bajaj@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-serial@vger.kernel.org, linux-gpio@vger.kernel.org,
        devicetree@vger.kernel.org
References: <20261217-rb2-bt-fix-v3-0-e7cffd2cbdb8@oss.qualcomm.com>
 <20261217-rb2-bt-fix-v3-4-e7cffd2cbdb8@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261217-rb2-bt-fix-v3-4-e7cffd2cbdb8@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: 0WiCKJ_-AlJosTczeAqHDxXLghwP-V6M
X-Proofpoint-ORIG-GUID: 0WiCKJ_-AlJosTczeAqHDxXLghwP-V6M
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzOSBTYWx0ZWRfX/fuVS5ebS3ML
 wfVrl1mSkheVNwHN7nXAoOEe7FlyuLe7m/PFq86DgSJlPfOv/0Tz53kSNfn/26KzfzBQ7GGwqlu
 liVfRLmuDeNDDlNK869KKzJ6HyFJ91vdcwlkYgeWwF01hph7089V8uHjyHvUGe/RKnb+1NVlx2e
 Ef/xTlOdl+FE0ZXahv4KSZpLmUi98L43E+Woled/vtkSKi/+4w5a/iyg72Mc7nvHNlVYhphxT+y
 wLO7H1TBxVCZQ2qNLEYVA/1wndeb4WnJxOvavYMuGsWH+CVfBq9rpw+1Pa60VT3imFohFWR6xBM
 0PzGRxSUPdB4viYEYnxWexiM1HMrZZfx3apIRLtS8kDZsO0bItqqzTdeJdj4fCGzr8qAfapFZU7
 dFb8MhtZf4pj6egtG1ofkhz37+XPAvM+4GFWoMPGx0Ctu339oB/TnzMQh+EvbBPemN/ZZBHdHK9
 TJbPrk9p0Vbw/AFspEw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzOSBTYWx0ZWRfX2+FLMJwhGcGr
 gRs3qprGuhhLIx7ZbaYqacDFqQdwBPssYunlZK6xjPjqalVHZz+qwQc28wR8VaUchrNiuofMK6d
 I5Sdbe66BNw2RoDRjQhf837dgmjyf9g=
X-Authority-Analysis: v=2.4 cv=U60Hnuru c=1 sm=1 tr=0 ts=6b2503ba cx=c_pps
 a=UgVkIMxJMSkC9lv97toC5g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=oDBlyXLoEaYTYYZA4G0A:9 a=QEXdDO2ut3YA:10 a=ZXulRonScM0A:10
 a=1HOtulTD9v-eNWfpl4qZ:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 phishscore=0 priorityscore=1501 spamscore=0
 impostorscore=0 suspectscore=0 bulkscore=0 adultscore=0 clxscore=1015
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180039

On 12/17/26 6:30 PM, Dmitry Baryshkov wrote:
> The uart2 wakeup IRQ is level high, but RX idles high, so the IRQ would
> fire continuously whenever it is enabled, waking the port as soon as it
> is runtime suspended.
> 
> Trigger it on the falling edge of the start bit, like all other Qualcomm
> platforms using the GENI UART wakeup IRQ.
> 
> Fixes: 3e6a70436d36 ("arm64: dts: qcom: shikra: Add QUPv3 configuration")
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
