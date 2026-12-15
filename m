Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797343273;
	b=XOa27zuEoOMfzZuvvk78sKdKeBZxLrDfoCaN6qxs3BgR5RZ7Qv2j9Lr9mLNf1DD6Vnow
	 j2lyQuVMKCOMSAL0cwyLKInrF0PhDF/8q/n9+IZPm0ChjI+IOFJwiSnbzqSNIVV1bGG6d
	 OkO6Ue4z5ho2SfVUGyH+GwTg5LIoKAnra5pdgcwpJkeOCvpmiakSWKjw/WgdqexflvXTI
	 sC88d3EkeNhJ84cFtwxSNiceuVH5Glj8vJpNKXAQ9dqQS6fVnD2MdKVgaZApgOhteDqbH
	 LbJBe3NIzqfR+CZ9Z3IxSD33KPemMlQaWedt3+kY1IXMUW+mnVtX0ihX/KmfPg7P9Fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797343273;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=647j28u+zUpDcGGyLnlNmsIgpwbEi8u/MItU691N/4w=;
	b=npbsssWAu8A4Uj6AeOSnicCCDc/v9Y302mAcFVyNjNEE92h3oZZkW/EwUf97mIhy4+Aq
	 SidLUe3TRgZooudR6l4R51HQzgBrx3FiL5YSIVpu1nZ5XRT2VrVPIjBg4twsSP+ONlRUj
	 P2oIj/FfTNiCXQybonUwy8MPUHbK/kypflsO5fJN7o5ifu+a6gUeF4D8PXpHmyetLcnHj
	 n63ysO8OjfvVAdiVWU95+wT51UJBQTGyijF31w8QkP8Qpul2pUrWNk/NFykLb665ydRvc
	 B3aEVV9vRQZkPtqty4hLCxh3Z8s5ARbsiKB0cOc7Zt8QZ/3+UfJTRKJRytohvUS0w3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Yiep0GmR;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ILByC+FQ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9627F606A327
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 14:01:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9627F606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Yiep0GmR;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ILByC+FQ
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1YOJ1263467
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 14:01:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=647j28u+zUpDcGGyLnlNmsIg
	pwbEi8u/MItU691N/4w=; b=Yiep0GmRnxHfVkQyzb2LGprkc8Llag1bF1DQkl6x
	z5f7syniEch7Iyrrk6rA6KW0ixwNy+ZQ9dIZ9mjvV46yPoGBInrzxVNATtlmmsTS
	05SIob0MBa9r+IZMpU3/DjbT9Llg8m7Q1ja7UMLG0BA3o7PTxTpl5xEL0yrf2/a6
	NTTbSgLseBDGFJonUoL0PosAs01fEPcCdQEZnriFZT9IQklFt6Kpc+AkrfN7VyDk
	xqN2FY/WTl+Kkw2tyb9oWndbnvVW6CLA92uLS2ZT2ihXKbqkrT3C/GqChjvCQsG6
	sR7dZpqTMyno1ojq/UXC98g27T9C1djBeqMBlzNjXAcZwA==
Received: from mail-vk1-f197.google.com (mail-vk1-f197.google.com [209.85.221.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjtuf34wb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 14:01:11 +0000 (GMT)
Received: by mail-vk1-f197.google.com with SMTP id 71dfb90a1353d-5f047fc136cso237248e0c.2
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 06:01:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797343270; x=1797948070; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=647j28u+zUpDcGGyLnlNmsIgpwbEi8u/MItU691N/4w=;
        b=ILByC+FQ7KuAGM1xcazk5BWwTGS0Z5xCcntAbueX5+Hhf0e30Z1dfEszQb1sO0NMHi
         vf1EXqSwH8k9hwz0Kl1YZQjbnS1o8gHx4NyGkty8LgM7fhc2dsopY36eXHtbD31ZnZLU
         Jd+rV9OFy1DswYeNdHKx8U9Et3I1bRrk4U6FZ5527iMUNrAf58q2hi+lKtlnlKhCDWAc
         x+pgBRvHPxAfjPnQIVCEMCJAXFWApC9R6vly/9eyd599+dMJbv/7z+5xYau5XfIqcpl4
         NLjyyUF4JYKXgR5IOjp98sPvum7p4LYpjgfq8kWyauNsrJRYS21gSdF9EKN+0WZeCALk
         3BQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797343270; x=1797948070;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=647j28u+zUpDcGGyLnlNmsIgpwbEi8u/MItU691N/4w=;
        b=L3OVBwm3IUPFkoSY7YAYH8RS5xRseFFgAksy2DLQqhsm0rH25aT1JAsWf0JY2X2Eix
         103564U/cWdJP6u3rqW/lv49AoxxAwtnquXqwtrzmRIOUK/PghMg6eeWGz3zb8YRvQjO
         yYPQC4sG1vJqKCvRXVe/mB89tx6sw5wuRANhuNNVEO/yyK/FxwqIdCsVe7Qf2psqSSAi
         43RL1+/yJb3uetnn3mdfqv6lATANJK1vONYedQR6xFdkKHVwxud6wCuTB1RPwoBlnKud
         T5J9s6jre1iamc3PeOAIjlHPQMFGbXIN0z5m4b5J6H+Wn4oNSJsAdXOL4+v08PKd21ev
         aCjA==
X-Forwarded-Encrypted: i=1; AL+hErGG1KzUnWzgG227veEo4tCRQLk/8Usn/W0Hr3o3JwoNAGUwLpE+gw/TfrAsbHESIbXGYrfZRE93E0N/@vger.kernel.org
X-Gm-Message-State: AB4q+uFL2JD/aNezWebgsaKijVxb/ZVhL4VX3yEqVWdilwYYSFUZSlyl
	SvcEqq3/1aDC5O4R+7bOYIsBMClb7x/iiTn2wHnyjL/KzDcG7HOL3pvVCWtA1XhixVEGf2x6sX5
	NNPow182Cv90gqz6qDZUWMfoAH15oKjT0R5wRwpTJQt1H2Vz9w1NsOmTuziVQK9vf
X-Gm-Gg: AZFdTZfNaoP/TAvqJrKiJlcCtJDdWDdjJQN6dRReMY/08lE8ykQLxm/5bzYFzPkeGtC
	JK+xwaF9OcLEo2EDIVBeGqvNjUBNYY/ALNtjGUTTcdjfX5NVq1g8uDllG2PfhWMaCDVx+BVxboV
	IDPOgofmoNcWnls6tqZ8GVoJP/GHQF5YafXVqZkvKNIKUR14/X4dev0Cs9my391cFkqdhdDYGU1
	8w7fv/tFE0fgy/ED8XtTqSiz+wvTOKiKOZrZOyYNDBn1pILDQ4r2DtAe1HndhuCwkWq8d25+RtE
	YCCySsBWuczWqyZNENxfpmuTknttZTwWROyByF6ec4HzP8zuYn3CajJbELViJ+vyTKi+Rw/lTbs
	EbtXjWxAiR7LSVlnx6IPbK7hRujXWr/NY4DIdNIngvl9drVleCYYKRTxdfaPMv4F5bZX0sA==
X-Received: by 2002:a05:6122:513:b0:5f0:4f22:b3e7 with SMTP id 71dfb90a1353d-5f180224094mr4244320e0c.10.1797343269594;
        Tue, 15 Dec 2026 06:01:09 -0800 (PST)
X-Received: by 2002:a05:6122:513:b0:5f0:4f22:b3e7 with SMTP id 71dfb90a1353d-5f180224094mr4244231e0c.10.1797343268919;
        Tue, 15 Dec 2026 06:01:08 -0800 (PST)
Received: from mai.linaro.org ([2a05:6e02:1041:c10:7d20:e20f:a77f:4ef7])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e9f09adc8esm1009594f8f.21.2026.12.15.06.01.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 06:01:08 -0800 (PST)
Date: Tue, 15 Dec 2026 15:01:06 +0100
From: Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>
To: Xianwei Zhao <xianwei.zhao@amlogic.com>
Cc: Guillaume La Roque <glaroque@baylibre.com>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Kevin Hilman <khilman@baylibre.com>,
        Jerome Brunet <jbrunet@baylibre.com>,
        Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
        Daniel Lezcano <daniel.lezcano@kernel.org>, linux-pm@vger.kernel.org,
        linux-amlogic@lists.infradead.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        Liming Xue <liming.xue@amlogic.com>
Subject: Re: [PATCH v5 1/2] dt-bindings: thermal: amlogic: Add C3 CPU thermal
 compatible
Message-ID: <ayFIIjUc-nseSFXz@mai.linaro.org>
References: <20261215-c3-thermal-v5-0-6f240546e666@amlogic.com>
 <20261215-c3-thermal-v5-1-6f240546e666@amlogic.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261215-c3-thermal-v5-1-6f240546e666@amlogic.com>
X-Authority-Analysis: v=2.4 cv=cuoOAF4i c=1 sm=1 tr=0 ts=6b214827 cx=c_pps
 a=JIY1xp/sjQ9K5JH4t62bdg==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=BY5PBP3jAAAA:8
 a=av3bsWqm2hqw359KhfEA:9 a=CjuIK1q_8ugA:10 a=zZCYzV9kfG8A:10
 a=tNoRWFLymzeba-QzToBc:22 a=gQW0MTutLl7eKD3OLfcZ:22
X-Proofpoint-GUID: DZMLFUj5COBWGdL2ct68dYAZKkWnAFWH
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1NSBTYWx0ZWRfXyHcDsOegsN8L
 SKQZUdRk+if6noiM3cvm0hfypwYjXFKsz4xsQT9lrj3GRXXMlSODvJlJx9stCdIrtig1NVT3OLP
 vOGb/KbpDu+bxQmq4ml2RodfPhIfzBczvRwE+6sy5DMzaYGfyArg8iYL5Yr5AE1aUXsrzSWLX1m
 pbynCa1hTzmbndGTHjA12/yJk0j/ZquR4rpIs/n4uSZR4NQ6d2vfZozLyYQmBOxIqnmyvtFz1L5
 G/E1HHGXDw6dQVaPIAVUNsCCE3AnnYd2USLodTODlfL+oX+oDsDlWX3803cUXILej6YptQXf/NA
 KyiwUIVWE9l64WhL/hUf826wPStP5Pi4Al1QWzKvWqa9B8fJOleJ33d9ht1WgIy8t8t2TZ8Fj60
 AouR3c9WGVuuH+nCU54k9XUidnVSAVZK2hWC0fHd8DaH9OZqz8p9dZX+WqBf2CDDn+24A5qkyLo
 xSPELghmS3uBk1uHwnQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1NSBTYWx0ZWRfX6DURLobOWY6N
 vjZN1ys1xjIkcELixXDzQJtLcix6NJNpbLx9aJ+rxbkbjjMmLaGPzGsHtpERBKliIH4GbzDKcSP
 O71IqBv4dBk8SqPgMaFWsv+wBO1x+pY=
X-Proofpoint-ORIG-GUID: DZMLFUj5COBWGdL2ct68dYAZKkWnAFWH
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 adultscore=0 bulkscore=0 malwarescore=0
 lowpriorityscore=0 spamscore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150055

On Tue, Dec 15, 2026 at 02:33:23AM +0000, Xianwei Zhao wrote:
> Add amlogic,c3-cpu-thermal as a variant of amlogic,t7-thermal in the
> thermal binding.
> 
> C3 follows the same thermal data access method as T7, allowing it to reuse
> the existing driver implementation without additional driver changes.
> 
> Co-developed-by: Liming Xue <liming.xue@amlogic.com>
> Signed-off-by: Liming Xue <liming.xue@amlogic.com>
> Signed-off-by: Xianwei Zhao <xianwei.zhao@amlogic.com>
> ---

Applied, thanks
