Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797336068;
	b=tblB2vNMzcw8QgAz8s7cl7a+4kqcaHw1PbdzC993WIxiU6KyCWgXRx89pIfqA26WByJr
	 hvd0d9JJf8YIiM1Zj43lSWxoPQasxF4cbr4ieEHqABPGyE7sFmeu3korrAgmHvYZYuWJ4
	 0i6H6yjR4fJPNYz8juvxKqXz16cKgy3sY4DbnNwiJefFnc3q+rDTThW0GM+f4HdhazdO5
	 OT7VkYZk9NI2uwk0DZdLyZxsIngxZ7aS6tZOEE686bZRj3ayusbKa2RoxVqmaKa3f8wbZ
	 coqAEyk52QHVI4HiY91jjggWgyF0gTIBbn4iEyN0Q4soVLNvqIIfP5wwI7N0H9HcNgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797336068;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=+k6fQ3EpCbIfQd6gTTK/ZgqvwKG2E9Zp4dlQ1x2SrO0=;
	b=ERzohM5UhYo4R9/TMPxLHA5RK44qnFwf1vmV4gmZo6fT3Xxd1WSfWYALbByFt12nDrb4
	 VweVp03216cYcSEpG1QNdahLqmiuJnjs/qNCHkxWu/86UZDTTvHpAR4oz+jbwg62xrac2
	 nzh3aCPfBKwZjI8/Dxfpprzg/dQqEiF00g+KZYA+YtCLEvO4LPG3sxivukpr7Gp4S2gR9
	 G8Fbw/NG1/YKKKIeWeXmR0uAESm8zoi48rZBZH3pEdnyvZ+K/F1BYJyEcrtQtH3rqc0ra
	 SJEWVWBNJj1IUWkg/H3vOPKO9Q371ZsonRhLjQRrW11ypBPvnIrg63hiqlN8UqOe3Kg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=D4AY7oj9;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=U+Qi68cG;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 397EB606A31F
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 12:01:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 397EB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=D4AY7oj9;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=U+Qi68cG
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF8vqwd4125748
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 12:01:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=+k6fQ3EpCbIfQd6gTTK/Zgqv
	wKG2E9Zp4dlQ1x2SrO0=; b=D4AY7oj9p/+jZjN5HBzXZuB0W2t4G4qA0d83MsoM
	kYo+Vb4fdyPPrbMKHARV6FZdoNWFk8hdHGCBKMlP04hBWVVbyu3HglUZ23cUN4An
	lZqsbNolnIVEoEEkmFpy5oZ+mtCq44pDxIbWVUUXzulpJrr/Umpe4Lnz3zMPAv+h
	6PPpxDZouuoc7mFrWqIPlsvDwemaRsa8EajFkG08H4xhxQCkTcauGe1ZmlR8BYLG
	wifQoHEwd40G7WhDX7/UdEZ0juN/gGJq1nvmN80oLCA7n1psb2vN5C1NG72tNfap
	EO8fP6TLkp441GrwhIgn0bZiAvmIxOdKC6wUuJfWlji/CQ==
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com [209.85.219.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjtuf2nar-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 12:01:07 +0000 (GMT)
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-923c1fae708so17791926d6.1
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 04:01:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797336066; x=1797940866; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+k6fQ3EpCbIfQd6gTTK/ZgqvwKG2E9Zp4dlQ1x2SrO0=;
        b=U+Qi68cGx7OoNWYWP8kDaI0KNxU0ZPeUpFuDtpJBwAtk9IyCdNNMAWVonN6S/JxyPx
         maTmJtlN5hjoIpAeXrq2KvVZDOndqvkWR4AlNeVLtyOHAa8/epZvRnU98uCwHxgl9A2v
         5YXK6Wj9X3ZnB1cAhqOA9VnjpEJN0D0JZ4jAb9s8uwbn4kEWAIwnI40Dr98cAqUdA0Iu
         sr8pwKsocno1+SaQmOQI4bKSZyatqIS0fAJ3fZNuEP+oul3kHoZ3PCP2ByJeBGwQPlIl
         3qbxU/HYXElQfnilxxlAfp+ibcbTyEmQcOcOrxX3ae4EcKahbgnUB8gu7FkBCgl/SGlI
         mfvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797336066; x=1797940866;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+k6fQ3EpCbIfQd6gTTK/ZgqvwKG2E9Zp4dlQ1x2SrO0=;
        b=dA39T0zvEIzxrkMXqJXoLpqv8FpM6hAjR6Gef4DVS+S3uelF4nYkZEzIsCYBCBpSYt
         w/RmdqsaTtRIGiIkjzNSzWD2rVvTN6cJUPHvbeQztTyPPUz3tu+fXgM+FTH/inu6UDYV
         yLUbE+mEbjDZ3Gxyx1qSVIlvLbKDslPDpQkey0DRoqxmEsrDdNJIrEvRM93RvafwOBuu
         J9rsonJntyY9kX6+LgXv90DQz7IQ3FyOnYxAe8X3sTxhPNai+MuMkE8M424AtkyRM0m5
         YwpK4FR+Y8Y/2wj3GlDH4CY9gXDrPl2sls5efREaMjOSrRnwlTjBlztepD0GY8l4jCqr
         7G6g==
X-Forwarded-Encrypted: i=1; AL+hErHwZh6NBytruL6S8A7HoZTvDlyAwcK6UFtqNRDJw/mhqAvz3oOS/k39rgTSJzEV5YNnJQ2mvqciVWPJ@vger.kernel.org
X-Gm-Message-State: AB4q+uHnjw+OGqWENcrlDpHXC9Y+iL9CYuCCcDg0YEl0Xdj61t6dag5I
	ro2my270ZiFPQsfh2qAkXVs0IR3vFzZ4ZwXatkG4+wG5LqUr3KARp9lwZqL57ZtXw3DxY4Wx7BE
	o6JL6QnMylnNfYEVDTfeWNkxSEhdQ794cIqCVY+mWN9Fil6P0LMkmmKGNMh01B2jc
X-Gm-Gg: AZFdTZd7EvxU4DuQljfkRIPMT6AEqtCndZR7yotOSUEQkYN/uqrT1MieMsGeDhFjYfh
	Qt8VSl4AFpO+RvcmJpWDD4OyWJTrIFbEZg3pji7iUFzC16mVmOwzyjU24Xob1B64gbJd6rDfiS8
	P6YS3jfD08seG6hBtIIwu3/Y6M+5Zjv99k60dglktso+GHfmT6GyKBrk/0qLHj0RQPLNWQ4hrKz
	r6JG8o1vL1CtEOMHaf75ll6fklH30qeIXi4Tf2KpKodea6jqbg6I+sT6RMu4cgL7cdv1GMz3u86
	kmbAzzNuLEGm+dpWJBrbZOUZOaKK7wYHfArZ+6ZL16tsES5Gj1bOuN2gzkqY6vZ1X54o7Tr5itc
	9YRdcLKmbPMQ49pJvTzm2gNLuTeFrkrqBMbTWM90OOBq0I/S6CT9sVv6siG2kef04i7xL06pn
X-Received: by 2002:ac8:5995:0:b0:55c:22b:6b2 with SMTP id d75a77b69052e-5602fff3097mr37200591cf.7.1797336066240;
        Tue, 15 Dec 2026 04:01:06 -0800 (PST)
X-Received: by 2002:ac8:5995:0:b0:55c:22b:6b2 with SMTP id d75a77b69052e-5602fff3097mr37199841cf.7.1797336065558;
        Tue, 15 Dec 2026 04:01:05 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95e9eac2asm2816069f8f.32.2026.12.15.04.01.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 04:01:04 -0800 (PST)
Date: Tue, 15 Dec 2026 14:01:02 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Neil Armstrong <neil.armstrong@linaro.org>
Cc: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-clk@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: Re: [PATCH v5 2/2] clk: qcom: add SM8650 LPASS core & audio clock
 controllers
Message-ID: <p7uly5cyijuc4qv7hebai2mfkntjzxfpaaexwuf73nv7safpwf@o5d2zuelxetu>
References: <20261214-topic-sm8650-el2-clks-v5-0-02f2fde714b7@linaro.org>
 <20261214-topic-sm8650-el2-clks-v5-2-02f2fde714b7@linaro.org>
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
In-Reply-To: <20261214-topic-sm8650-el2-clks-v5-2-02f2fde714b7@linaro.org>
X-Authority-Analysis: v=2.4 cv=cuoOAF4i c=1 sm=1 tr=0 ts=6b212c03 cx=c_pps
 a=7E5Bxpl4vBhpaufnMqZlrw==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=KKAkSRfTAAAA:8 a=EUspDBNiAAAA:8 a=Piwy3_x8gJv8BfUlGC0A:9 a=CjuIK1q_8ugA:10
 a=pJ04lnu7RYOZP9TFuWaZ:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-GUID: ZIVoK0C7lGL_II1vrz9eMBf_Iv1-ADtC
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0NyBTYWx0ZWRfX05O9yCHBNwQj
 y0JPKLYh3l/2bVMA6QJsHFKZCbRf8GX84fFLJdCo9hHm/wpc7cEXXpKk9dquqZr+TSl8S8L+7l6
 3vD7JQz3oWyPquO0lyJzSfESSngtbNsgMT2wftV6YNMZpHIEQ2pl7U0cApfZ35GyI8Uzm++8xb9
 iQXDrdb06Vc0zfHV/Frz4T8sbA9ED0jNNDxi01ln1vzw7AYg4Tj0SGcnE2csz4gdDHhxctMcXRF
 lyj2UxFU7GlzDBe7KIxrzKx0xXBBT2QVk3p+SVEGvlXG60vOrzUY240VMWLPYfe1+XoADcEAYRB
 WCFTfbKGKVzZpsyGZNQkCqBlF/WiOv/a2LDUrfbEY/+ZOds37I6qldNGIB9np2xDsM2C54DUq5+
 7pziiWQxUWGrCJPI3f8XQsI3qznyXynrjQsc/GNR3sBiFWlcydJYbmqtfWoVOgdazWvefGYfZJr
 YUZkwmKnNuzHR1ZE3xQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0NyBTYWx0ZWRfX2f4dz7epGtD2
 B/7B/vBVieF7p15BE+38ropQfPOeF/tm560ZxYbFZnYWtl7VFPKsZxKCDsO+8u0i8XZ5XFuN/VV
 kDGd45fwqC2rN9/w/e1F441LZBUo8ak=
X-Proofpoint-ORIG-GUID: ZIVoK0C7lGL_II1vrz9eMBf_Iv1-ADtC
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 adultscore=0 bulkscore=0 malwarescore=0
 lowpriorityscore=0 spamscore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150047

On 26-12-14 18:44:58, Neil Armstrong wrote:
> Without the ADSP firmware, the LPASS clocks (MI2S bit clocks, codec
> macro MCLKs, LPM memory clocks...) must be controlled by Linux.
> 
> Add drivers for the SM8650 LPASS HM, core, audio and AON clock
> controllers, the HM, audio and AON controllers. With the audio
> and AON keeping their iface clock enabled while in use.
> 
> Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>

I'm a bit worried about what Sashiko is saying about the CCF
prepare_lock related ABBA deadlock.

The patch itself looks good to me otherwise, so:

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
