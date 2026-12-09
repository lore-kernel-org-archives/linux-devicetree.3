Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796827553;
	b=Jg+4TTDqUjvKW1/TFPGtmtTpJ0w0ykTvMcFZvpPdawjQGBZJNQoHymBx3ZzTXbloVu0S
	 Czg5V/EO6iw+Xfk2a9houSuX9+OyBkGM+5GTQC/iDK/XNmNl2JWyy+7wVij/cfX3A3CQ2
	 Tu4hHXXAOz5J62o2aIy2LP+UTGoV9ZFSIR6AqdQH/1TKCLDMuHesiIKs8FPtSfqTWtvi4
	 ZS1f0mS00STT9Ku4B91YViI75NF310iRlAUz5KT06sJrK2J+8o1nc7FOhPMbDjO+ulrAQ
	 yUAMieWecfIoYi+LeHp8JDD37QhYVdIUJ/tsMEiMI9o/tlfxC/jL9dXsQvQyYchWVOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796827553;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=n0oS0eGv/FI6BPFZIWzobJMj/cs78UfiudP+Ib2YAq4=;
	b=MTvC1yV31GtJuhkB9w/onJQnxAiFNAyOyGAnfSK2gH6Cyx1VIXYw8aQM+OrplSmYCxix
	 CMm41/gQ/e4G1QCwHxwOkJweN3SavoIe4nTv7luJ+KWbDNhRZ7nBy+QtV00KwAApzEqcO
	 N3oYno3B3+Pdak+XLBi8CYRgVQX5kuHO5nf6POCLzUxtwonpkEpOfaykwjZBI1ukwtJx1
	 wFtiUDxdTijfbsM2f0+GF7mdXCxEg0irHm5SS+by6zZzxQWMXimD9uV+iGaW1Kd+X2oOz
	 Pu6n/rM8txZdwI/98LFVHWc7ewJYqUH24S8TZzkuiTnN7WK+QgdknyZe0q7D3aAMnOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cFquppAW;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=F9S7Vcfl;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B61E1606A335
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 14:45:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B61E1606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cFquppAW;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=F9S7Vcfl
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9EIXXr1919130
	for <devicetree@vger.kernel.org>; Wed, 9 Dec 2026 14:45:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	n0oS0eGv/FI6BPFZIWzobJMj/cs78UfiudP+Ib2YAq4=; b=cFquppAWZlIKThbz
	C2rGiOOJ90YnCyJkBH1V5d8t+YdyV6lubrz9w0S7UQd1z40SFumu3rDfWBSD97HY
	nYIpnZN2XVtY52aSkb5hkMET5lqdNFvlkl+xeqt4X1cyz2O/yFA2L700093Gt8cy
	Ln560Q7X2sTLk9iGzCPAGIdNNMiTdh/Bta/Iqtvo9rKy/fm5cdtELtZbwOBZp6vl
	6cGFuN9tlttbOIGW4uKQvc3cYgpRRP17jfB18HucsLn7OKBDufbaM3vDq5eppXa2
	lFXpsUSFOgNYYR5jwqydMnIG3hjZ//9L8tdRltYV/lzvg52g1llJIdEbGKd8Vaf9
	L/06CA==
Received: from mail-ua1-f69.google.com (mail-ua1-f69.google.com [209.85.222.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf8mug4ak-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 14:45:52 +0000 (GMT)
Received: by mail-ua1-f69.google.com with SMTP id a1e0cc1a2514c-99e0a790645so11788241.2
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 06:45:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796827551; x=1797432351; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=n0oS0eGv/FI6BPFZIWzobJMj/cs78UfiudP+Ib2YAq4=;
        b=F9S7VcflL8hW4uhCkqqb1DoBWICoiEaa7JD8D5oRD2VO380e81qhWRpNYl9Crv8hJy
         WGF29zHqCTnY83G9KCaz7jj9QKIzAOqET/nsoLtzS3O3muLy2MPvS2553PlFUfdBZukP
         hWSWa07e7liCT9yPQld55eSlT2RnoWM6RWb51/aEMPOYU+HIrH92hVCw0AqRg1L0rDPu
         n0N+bX9urV8YqKD2gQO3NOIBdU8cec/JSN6nLmwA/8OyGIo3QEpbcKcwcal5dLLD6ou4
         QSoSTA6qJnWvWcHmAn4VQ0XqW1z5JkiOCmKNFsf70Bejncc11JfbmVLHL1eNFNmgImA2
         psUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796827551; x=1797432351;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=n0oS0eGv/FI6BPFZIWzobJMj/cs78UfiudP+Ib2YAq4=;
        b=j2kfeVqouzKypoWnKOLXrqYPP9Ahoap7T/kriLL/r1bYJZ4yBKwXf8q76YQR1ywsM6
         TClrOVc7CIf/tQH8UsxwiYFHOj3LKwHj/vEoJZ2moNh9qy1Giz5odUua86h5gICT3q3y
         EfXYWZTLBXXDwZK3icnYA/1vopI7CL5yw9/cy0mtkSswGDMJ2dWiL376iKzYQavrbOii
         79puL6yoyJhx7RCAZAJuaLWubF+yN45c1sHfmJsoIiYTLVkn5wjW0i3aKc/ec83xB7UO
         YfQHPLpv/DYnPp0HoAyqlfY4YZKKfqI8h343lKBjouxbeJffVxH4qE3lZqKAOzhjQG8R
         9o0Q==
X-Forwarded-Encrypted: i=1; AL+hErHGprhCxNH/18VetmqtdEFeE66hNHTCPWjDJ+zJBRR+8HJL1EIhLPYxme0BsM1ZjNcfhhlN99pDHWEk@vger.kernel.org
X-Gm-Message-State: AB4q+uEphNBm72iVeE6wyF8whj7E8cdQ9JzE9+Jl4I6i4aefLvZ3nv+6
	mCfU8cFk9aMEU/CAan3MoWF4WyJnEMPIO1DnD0Pd/mWQb9xi8v5PCRXBVcbWlbYXq4rB7UQRrnp
	V3Mt1HgWMBLKq9HOEpyEHQUrGGylUxg0GzT3/SAwqlVNOPOvCYZg6lWFfiKttcEtE
X-Gm-Gg: AZFdTZc0zjokgWXAJl/WvgbbXqpE6yshFETSQKI1XVknHNSB1G8l/LeqRPbJVqyQMNo
	udqiNiqestf03FmbbWcUkATi5k2UzZGqVuncE5+U3KKJ3Vw5aey8FV29Q2rnf8A3gYtfRIzQ2Lq
	MQ/47Vk+57Pgq76NSkVWJhmHDPqfatZCR5COAUiBvOgx53IvTn9ymLcywmjv+8MMmPmbSIGauq5
	xmzaTrpoTIR/wuoZnOghgPa8ZBIiXHyD+1vi8Qw1T02HU2yoR9lV5jowZdmWsH5P6V6oOAoZDzA
	m5AZzufmQmq/rkla6HOb5Nc7J3DfBTlraCvOwVax5nKxHuQUXsSQa0gk2WiRgwhgGPkaYe1KAaT
	k4te+iqeXYHdC4RQTaFUg/zCQY05lM5bTzNzLjSvcIcmcKH4Yn6/1BmTa0camkiZ9U+DXIA==
X-Received: by 2002:a05:6122:290e:b0:5f0:4bdf:8088 with SMTP id 71dfb90a1353d-5f0566112bbmr679958e0c.2.1796827550865;
        Wed, 09 Dec 2026 06:45:50 -0800 (PST)
X-Received: by 2002:a05:6122:290e:b0:5f0:4bdf:8088 with SMTP id 71dfb90a1353d-5f0566112bbmr679909e0c.2.1796827550268;
        Wed, 09 Dec 2026 06:45:50 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597c47a2bsm85992466b.56.2026.12.09.06.45.48
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 06:45:49 -0800 (PST)
Message-ID: <138400cf-54f4-42f7-a661-9c16fc888007@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 15:45:47 +0100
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
Subject: Re: [PATCH v2 2/2] arm64: dts: qcom: sc8180x: add ADSP APR audio
 services
To: robertijtsma@gmail.com, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-sound@vger.kernel.org, Srinivas Kandagatla <srini@kernel.org>
References: <20261207-sc8180x-audio-dts-v2-0-76fa3de4de5c@gmail.com>
 <20261207-sc8180x-audio-dts-v2-2-76fa3de4de5c@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261207-sc8180x-audio-dts-v2-2-76fa3de4de5c@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=VOVIDNPX c=1 sm=1 tr=0 ts=6b1969a0 cx=c_pps
 a=UbhLPJ621ZpgOD2l3yZY1w==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=FfVB4uYWELPgMJDw9qgA:9 a=QEXdDO2ut3YA:10
 a=TOPH6uDL9cOC6tEoww4z:22
X-Proofpoint-GUID: br9gIW2t7m8cQUTAlk7p6N465zt1B8OZ
X-Proofpoint-ORIG-GUID: br9gIW2t7m8cQUTAlk7p6N465zt1B8OZ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1NSBTYWx0ZWRfX6r9v8NXgfzf7
 Ytrj/d8njyQ3NzhpaTwIhp46V5APlJtNsFEJayHd/lVSxbWaJpwicZ9pyiKFufXHygnpdjFnFc/
 QwKDbQX7tOpB1IuVpTDslMaiM8FMKkc=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1NSBTYWx0ZWRfX+3tbzP9ArdeO
 VRZNSDbehwN+QKecpG3cuMTrO3t77weD41rK59gdlk//z7oxniqwetWEsSJkAEU83NWz4zrdPw1
 0qxK9WdquhP0W3DWRqzQTACY5ugAaAiRXUW8C+s5V2l7UrJsIfwYKjdol9C+CekER0xvDTO8Qv0
 qHwC4hVWhsgw2w0kDkxTXg4DECduQwKHnRysPieMnIym+4dmBViWaUsac4DM7blWUVjbmSmy9Ij
 7gwTMmYuv4EwVKlWXYtmGy+snthXI8oG+FytHKh7kWUTIs97VDfulKp2UtbuYT93DHd35/U2TU7
 ZqQlyAWUNmQjmktSMEPWBb2BaCGO+49r0fjOh1QaEjfJuqwnsCkjs0u7YWeKuaupZzvu8e5A9pc
 8OVepNrdrejj7zsLIxh0Mg4aSH/4z22P9Y01Z8WpTw3bZJICWRqu/X8otFb3kIO4xK9DzPvNgz7
 P72ItwcAfNyweLhLIRA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 impostorscore=0 lowpriorityscore=0 bulkscore=0
 priorityscore=1501 phishscore=0 malwarescore=0 spamscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090055

On 12/7/26 2:18 PM, Robert Ijtsma via B4 Relay wrote:
> From: Robert Ijtsma <robertijtsma@gmail.com>
> 
> Populate the APR v2 node and its static Q6DSP audio services (q6core,
> q6afe, q6asm, and q6adm) under the ADSP GLINK edge in sc8180x.dtsi.
> 
> The protection-domain path ("avs/audio", "msm/adsp/audio_pd") and Q6ASM
> SMMU stream ID (0x1b21) match the SC8180X ADSP firmware (adspua.jsn) and
> have been verified with WCD934x/WSA881x audio playback and capture on a
> Microsoft Surface Pro X SQ2.
> 
> Signed-off-by: Robert Ijtsma <robertijtsma@gmail.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
