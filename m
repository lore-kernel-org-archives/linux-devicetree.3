Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916257;
	b=FM889x4aR96zpwDq+ohPnNckbtLxCi9JrFwUI16wve+xl9T4pQpzPZyPvsO8FE61tIW0
	 8/nbUAOXtg5CxjwVoHcWNTvRWjPk7BkZxSgbfLl9cacC6eynyQ4EsR/avR4UJMdoMmBKs
	 y5FoeisA8+AC5iVL3tIKUba3IJeREoytgJpbtqJscKhDNoQh7zIQhLYyRUxdCXCHDHirh
	 P9HFjnAVgiZzCFkRI99SBechhH7Oc0CfrBqjYJU9ZaGn5lnxychUJ+DmKoPG+OpYeff2y
	 QujAdY6vrZMDZVU9qa9WqwHToQeSIOdXI1QL0fX/9gPoLcr/LA07Pdn9gZIfva7mXgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916257;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=BamtlMgqrlztSfg0k91k+jUKNDiHZ+WqmDwS1lfZVw0=;
	b=MEG3+8cf9IY/YGQ7o0qYax+9/LCVkCQpRT/G8PhL6VK6otUzFx120uKDI3tMECPBgq5k
	 kajraDtZC+yGHnM12HzWnMyyS7vq9McKS9ruOUhHCEwe7Yd+jDQmG2u7AQmMZfvZK27ex
	 LrF6RHatX6aYR3ECdXW9Y76nUPFTeDBdpL1hF40sAcSYFK1yfRP0y5/q3zjWDljbM5qV6
	 +zyRB+9oqn17+5KEHyBiEqyzDfwnERmrb/OqcNi8ZZf2tUCejG674n/o0WyTcq3cax6IE
	 f9y8jEI4rudC8CvaS0qX46bGPHALySFFMcZlJAZrc+/7Wvnp+J6rEGU1x8by2eD/mgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JHzOwueR;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RSN7qgVp;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1891606A31A
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 15:24:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1891606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JHzOwueR;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RSN7qgVp
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BACsR8T097725
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 15:24:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	BamtlMgqrlztSfg0k91k+jUKNDiHZ+WqmDwS1lfZVw0=; b=JHzOwueRmmOj3SBJ
	FFe98GnGPi86MM9M2RS3KpoNEyZWJULVWxfE785beXSreiwPIWRxp65mpv27aHX9
	eKy5dQ569vuWVjdCdc2ACFVSWlF7M4xDU7Z4CAtt/AlQoEDwqQK7gTFnCs05537/
	dzcu9TKCiADu4zWhCaax+SNgFVGEgdPTjPdTadQSDD8V7SzoHzeHEmPC6Z4dPTMJ
	fX9utaw97llN+9IwK+nC54gS6dNC54+s4l0+Tfs0G9YrqE0Q3SIix5MRw2d5XYyY
	voLCu/QKwh7C9hCuFyhCpQyACn0OiM6x1E1r/VyYuK+5S64gyZlEM+O2S+Y/IiYD
	AR4sDw==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfqnghvgt-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 15:24:14 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94a39a014daso27906085a.1
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 07:24:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796916254; x=1797521054; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BamtlMgqrlztSfg0k91k+jUKNDiHZ+WqmDwS1lfZVw0=;
        b=RSN7qgVp4pai8dbUHKeaL2+Lz2W1KSNclsvbUYUfu1G8x+cN4UYPZIIL/9Sxo3n2vZ
         Mipv7yfNq3PW2Y6VyYyWsjBuNLs4UpxmTOAcyG6RosNfnGhmlettdmIi1/YpdqB+dCxk
         eZk4LCxMDsvnX/4Nov3OrJyO2kcWDWBJTMD9A7t/6r5Amel391/UMDRY1tZsGMlIWL96
         XjgRgZ+9B8Ghpz0r5KVC6d0n+LONnup5tEuEzsbc8pkUhjgf4PshscbW75q/GH3uTQ1L
         qng5ODIemRGhQn0z4HbDR3Gt+UzrKqZcMzAx+I/ERooCVvS9CMqLrHdu8V3R2CzaokSj
         Opag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796916254; x=1797521054;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BamtlMgqrlztSfg0k91k+jUKNDiHZ+WqmDwS1lfZVw0=;
        b=yj6hJvcrnGLDKihK05Fu3h/sKCdbK5/C0LeEF7GGiLzSx8IH+M9F5Wx9JAKS8tV+Hd
         1mHu+K3hWE7PgqVJkeA/MBhhUdl9jXms3phmoRgzFTY1pHDmpxLAqSvyHx8vXWxoo/V4
         Pn0hjI5/wNxJOhQbrMnqHA/ya9GHV/aAG9Mx4eavdO4Md9ZMLNpiVRyabr/cPVQ76Tnd
         C+TA3TAm4myqL1GuB0cbWtojJd0V9Nd204O5IC7lgcoouIpD6nTwSytJhe3JzqB5liWV
         Nggxtu2dVueYuiZ24Uc1lYQFpvKsdNysF9sxi4q23gzD8OlawpFsve0kyHe4CV7/alhf
         gYaw==
X-Forwarded-Encrypted: i=1; AL+hErGH27RRwQMz1+omRLsDgR3nrw5hX2KSgIzX7kad9520TpxiUs+X1oX3IltQNNq7tRHwWtOdCKB9sSA1@vger.kernel.org
X-Gm-Message-State: APuU4Z8CErxanuwMY06+r025J+c4NsIQnp8dJAE39hlOzcKACYQ/mIYq
	nNt53nnkymzhUfU/2orIO9TASaRau2Z+8Y9SRYUOkQK3RuHF1i1dozGkgRnSMMPDiTJ4CWUr/jo
	l1aMeO2ZITSziaSKa76BneXNz08oHNMFTR7mwFRAtI3+Jo01fUkaxfie4Oqc54E9Z
X-Gm-Gg: AZFdTZc7h0FGlbvk+E8YMMw9A2zG3kk3bUOylZK4QyuChTcpNnirXg7Qn5idtvLbpgu
	IW+FeQSks8JkxAZJNc8Qz8IzRk8TDa5L62E2HmavJfiodmvXM6Vx9cfFmX1xJ5C4ymJ/Fxctn6C
	qpjrUpatEd/ulgI9wxiROzt7g03yR4pWKZJDrqAHBRZuWlLvC1b+JmyGz5FT/2bvd7kvkuslBUc
	HDGH1LngoS6q6Or2SyQWk3RzCNTBazAOtQBwk2kYpYFRrtYTvn69pV/t4ElZOA2GODiOuA8m0//
	XdHUlTlJCgpzMJefplNubDknnsmxfrNQtUDSWqAIqohxu+7yxZD6+liAeyfaEqByT3ibIG3BEiJ
	yWlOkJgYEIDlB/0EGg3gk4LVRdBzcmgW6zz1fCrEso1WlNddFbbu+qqQ7
X-Received: by 2002:a05:620a:a7d5:20b0:949:afe9:5539 with SMTP id af79cd13be357-94ac9346b2bmr744907785a.2.1796916254058;
        Thu, 10 Dec 2026 07:24:14 -0800 (PST)
X-Received: by 2002:a05:620a:a7d5:20b0:949:afe9:5539 with SMTP id af79cd13be357-94ac9346b2bmr744904485a.2.1796916253622;
        Thu, 10 Dec 2026 07:24:13 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c104504beasm235937a12.23.2026.12.10.07.24.08
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 07:24:12 -0800 (PST)
Message-ID: <95035737-29e3-451e-9a6f-18528724fb52@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 16:24:07 +0100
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
Subject: Re: [PATCH v10 1/2] arm64: dts: qcom: sdm845-google: Group
 touchscreen pins, add mode-switch pin
To: david@ixit.cz, Abel Vesa <abelvesa@kernel.org>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Dmitry Torokhov <dmitry.torokhov@gmail.com>,
        Henrik Rydberg <rydberg@bitmath.org>,
        Konrad Dybcio
 <konradybcio@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>,
        Rob Herring <robh@kernel.org>
Cc: Petr Hodina <petr.hodina@protonmail.com>, devicetree@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, linux-arm-msm@vger.kernel.org,
        linux-input@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-stm32@st-md-mailman.stormreply.com, phone-devel@vger.kernel.org,
        Marco Mattiolo <marco.mattiolo@hotmail.it>
References: <20261210-stmfts5-v10-0-e3b112c55617@ixit.cz>
 <20261210-stmfts5-v10-1-e3b112c55617@ixit.cz>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261210-stmfts5-v10-1-e3b112c55617@ixit.cz>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: q0mdIzcbTqoNKo80MkeebNvstSvWaz-h
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA2MSBTYWx0ZWRfXzW4eYRzNu6Q6
 1dUwDWKK3DIawP5ospnxZb55b94YeJzHSJYsq3vD9oRkInBmwv87NBKf2OsfF0NRTPPR1eMm0F+
 KqO0hGeHpQ72q2NKVaRcNO/ETOs44duTu9LnlDvd5z2eCWB562x0ZWE058eAJyNerxrXvXJYg+M
 dTJQ2o+6Y8cG6aAhzfp8neUBlBmbFiNhon7S59Q5aDi+RBKl3+nsO90Tbuj4ItGLIr87HzQ9vHA
 ojdwEOj+Jqm3vIrO7NE08hJ3RpYgU4Tu2gHVj5Wg9EjJqDc2qe8r4mbczG944FO/pxhoZv6TGBb
 JgyAdH9kC7ICuYZp3Ji4JBCUhwcHZdD/IQATpyjWMDRTABTzO9/FnJym137J+ezDS4FtzF1esUI
 +j2W+z865Gu/8LRfcLvb7tsT/DjI5xJDHWasHBe3Z+eVnrAlIcyehMu9PC5YKs4i1N2yO54LRre
 MZ1TXuPAx2QvpyAbG3w==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA2MSBTYWx0ZWRfX+ZWsDnt11CQ2
 V1caXEAt3Keaj9hWVcETIrqoF7n21fg4f7Bu58+kg/Fx3OofRzwFB+qjjU0PSmZAJWMS3Z59r/P
 5STjfKYQ4rRcxmj65LVX2uSUanJS19g=
X-Proofpoint-GUID: q0mdIzcbTqoNKo80MkeebNvstSvWaz-h
X-Authority-Analysis: v=2.4 cv=S4ZMU4sP c=1 sm=1 tr=0 ts=6b1ac41e cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=iClDic_369za7VNx7J0A:9 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 bulkscore=0 priorityscore=1501 suspectscore=0 malwarescore=0
 lowpriorityscore=0 impostorscore=0 spamscore=0 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100061

On 12/10/26 12:07 AM, David Heidelberg via B4 Relay wrote:
> From: Marco Mattiolo <marco.mattiolo@hotmail.it>
> 
> Pixel 3 and Pixel 3 XL use different touchscreen controllers on the same
> pins: reset on gpio99, interrupt on gpio125, and the AP/SLPI I2C bus
> switch on gpio136. Move the reset and interrupt pin configuration into a
> single touchscreen-default-state, add the switch pin to it, and use the
> grouped state on blueline.
> 
> Suggested-by: David Heidelberg <david@ixit.cz>
> Signed-off-by: Marco Mattiolo <marco.mattiolo@hotmail.it>
> Signed-off-by: David Heidelberg <david@ixit.cz>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
