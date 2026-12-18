Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797585004;
	b=c8HvxHZp1KibKGTEBL0ue8xryedO39hJ6OazavFqMgjtYTJSaklvyoreKPPPeMO0o6OX
	 l7h9oF0dtZpA4fK1EuRCNtr1z5gp8J4NEGiuL2e+YK+gb9W+QE2IYTGw5BoWxpoej7iPp
	 0SirpmE2lOteFJE56hgAMwhn9+4jroiiJhELxRgCpbXOqPKXovH0xzcwT/gM5N2utoaHW
	 YLfJZW0l/eKj1e6Fp7wI4FCEkHR2li69Gbpi9o5eGzMPB5uFIoD+khwXR4UqZ3+nV9KtX
	 suFUCYMPItPy/fFbKzTIf413ZHdXj1TyG74wYFURS6DX240lZproAAH1A1Gb6gwrl1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797585004;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=9MV0nD1433ylnLxa5zxY6Mt88scTpQfUwy0ywkPXMzU=;
	b=NoKDGGXOIUd089X5XaAof2PZ7XaxfrIEPWD2Np2mG/YY9XFq97aJbcO6pX6YlDZnBAF+
	 MErddd5GdEUaPdqZ5MiJmHc0pVgBd/A47vJRGdB/DeoBN3YeJwxLQ+oyTCe/q4B+1YLPL
	 risZyGgZ2Aihyu2ZMIb20Ub9JlTICoSzD2TNWKNm4j80NpiLmlZ22htPF+T7NK13h9ALx
	 h7dScWojw6lk80rMsI6Xlf2oYwMjzxTD/2HLpZgyfqfONvt8uK2haUNPlCEG+iNIJgwKA
	 KneXGz13kogEGb20xw4QmerSeCcRtELftXs16cPD+8PmDI0gwdgncxUqOuEgJvKhnzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QV1tOT0S;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="gd7mRo/R";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A68DC606A32E
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 09:10:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A68DC606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QV1tOT0S;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gd7mRo/R
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7QEFC3126378
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 09:10:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	9MV0nD1433ylnLxa5zxY6Mt88scTpQfUwy0ywkPXMzU=; b=QV1tOT0SFz/Mhdoi
	jc5ZTgqhjdXmTzIp3aMEJOF8PcUc/Ew5fbm+fCk6AIqP9xTnAJe1NpGpcWOXSzKw
	yYwmiKMICbLmGOsbl4Cx1t0yKoG4G77QZAk/baGz0jhSPkkep3bP6WAmkvNCUZOY
	sXEkG0D7m0Yjl3XHzHyqgRjJj5qxOamvp9wT6OErTOnQJtIiGLgTlNQg70NTQBOB
	5NHuSQmDG2OGXr4Isd2OKC+Kc4B8155AoNgQ/OAaluyD1J9pSCN0bRG9yhWJZXVa
	GgBzODFX7B8MzU9cQTCNqQpNZ/M0q4cmYDA28rU0L71dEs6RR3PLkkj6NVuq5P7S
	mINdbw==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyea8n4c-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 09:10:02 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-934963b2bc0so371849285a.3
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 01:10:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797585002; x=1798189802; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=9MV0nD1433ylnLxa5zxY6Mt88scTpQfUwy0ywkPXMzU=;
        b=gd7mRo/RLiq999E0k+MM627Kt8rBlbgbEwfjGkOYsKTFnJntPhv6jnw01E+tG7ovpZ
         V80Qn4i9njCuP2b4ScMNgxSMQFlWbf/NErerXr6n8lONLCiMkEQIJkVDwz6yTBQke+tz
         FNV2s6pIYuBchslq4HIu55iJ6Du2pepLN02c952dRs2PnkcpwPxKkkJI2TY0RWig/nLW
         d6vVhcEewsnMg2+kIHy2rFIWbFq7yhkjfAwbFEDN9MwJbMIQEU3gj6212/Yy72A79vlm
         hh81q7tYZrY+IBd9aA4r48C5JtynN7tWB1vabIdJU36ZCPqNsoumYtGXWdhyDkAqzo13
         +cGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797585002; x=1798189802;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9MV0nD1433ylnLxa5zxY6Mt88scTpQfUwy0ywkPXMzU=;
        b=yQgNzl7niqBeqSTuHa5Wn2vHYHbeQi8T82ClXeYDLEnK6S52oK3lmk83mrDO24arpp
         V4Zij06NYHKpBVy1ny/OVpBGv2rZtweCJVCa5/1wqFXGc51LKcHBO1A63B16EvaOAVkn
         69DCF3HZ5plNazyNcyCMa9TpTAs8FC+A7Nhn/TGXjtg2zEYdlxDZt3mX1RCuyl2/2x/E
         YXa/IfcyKdsxyroW5zyZFdYuRFu66jLJNtxlFMA9NtvE+bwtyL7cRlWQUxutsT+X1uJ/
         blsrU+77F3ZdvFHkPtLZhSiWHRGfk0ZNVdP1SshNsQElpA44VynTG3pBVnfen+jEYSQU
         Oyyw==
X-Forwarded-Encrypted: i=1; AL+hErFg0nxvZWE+htQ1c5rSM6k/TLMDv4Si6Qs+YJfJKKSriWlsFN1cONh3WgrBuSMEwGS2RKNZemWtL+en@vger.kernel.org
X-Gm-Message-State: AB4q+uF1yn+3zuPHDg6JPAGqMMCpM49FCrKAMq5pn9CeIBYoY5m+Z7B1
	W3ZwwzrXI73pH1Fy2XQvbOGWjnGJO9pJeVR3D9KulJ1fzRZqKMebA43atJiVbwbSNur97PQ0HhM
	jkNtzOKWrwvlVKg7MYSL1L8fSpye+iiySBNfhP2VsYTh9qJN9qEe14npOe+PlaYwR
X-Gm-Gg: AZFdTZcK/S1M7tGfnwXf1AKURkyQGR9HiYag+APcImZtBxJCNYZLNyUamosCA0nMLVw
	h0SS1XPFbxI8TGR6FD9bV3s+BwRqMKaxNGqbYLeygxTr1vpo8T0eJ3fAFlr/0Um8FvOxgw0DPcQ
	7d45R4Tm/ms893VwZO45tfEkE07fSXzedBBu5uJMqB2NhHm5Fin6M3tbIvSBjxjeLwKoSMNhaGm
	Y1YKPHRkswGiYkDW5b5hFp7xzkNidZl7UotGeqpoLGj5rtYatyoqWMHiAZuCZWsfiT8PVhBgo6n
	N327S+tTbQMFFlh9dqmIJ5wJESVanEdKJxoTbWh+aXM0TIm7tEF72+iWEVc8iPnmUOoZUzSSR/5
	aya/s1QM8LP2FtZIuYAzJKzYPe2DxRv7WAtTcCrp24bxeOCEVVJrFsshPb+TvJwzPxGgLYLmnEf
	qG/H/Sj3BYvEs2
X-Received: by 2002:a05:620a:a813:b0:94b:5b51:c346 with SMTP id af79cd13be357-94f11c0d109mr708864785a.24.1797585001853;
        Fri, 18 Dec 2026 01:10:01 -0800 (PST)
X-Received: by 2002:a05:620a:a813:b0:94b:5b51:c346 with SMTP id af79cd13be357-94f11c0d109mr708862385a.24.1797585001445;
        Fri, 18 Dec 2026 01:10:01 -0800 (PST)
Received: from [192.168.68.120] ([5.133.47.210])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4ea58396485sm18561321f8f.8.2026.12.18.01.09.59
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 01:10:00 -0800 (PST)
Message-ID: <98cfc3f6-fb4e-41ad-8191-2ad3a81ab9c4@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 09:09:59 +0000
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
Subject: Re: [PATCH v6 23/25] arm64: dts: qcom: glymur-crd: add WSA speaker
 protection VI feedback
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Mark Brown <broonie@kernel.org>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>,
        Takashi Iwai <tiwai@suse.com>,
        Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>,
        Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
        Randy Dunlap <rdunlap@infradead.org>,
        Shuah Khan
 <skhan@linuxfoundation.org>, William <william@mantly.vip>,
        linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, alsa-devel@alsa-project.org,
        linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org,
        Ravi Hothi <ravi.hothi@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
References: <20261216080323.19893-1-srinivas.kandagatla@oss.qualcomm.com>
 <20261216080323.19893-24-srinivas.kandagatla@oss.qualcomm.com>
 <2ce79e46-62e0-473a-bc04-726d6c2a59a4@oss.qualcomm.com>
From: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <2ce79e46-62e0-473a-bc04-726d6c2a59a4@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzNiBTYWx0ZWRfX+uwI0BVL9bgY
 XI+FlU9DjFxJHY+G3hcJpD5dc/+TrDmwH7KUGCDyysll1UtoK3imMp5O6Hka0Sd/yp6gv/JuCeP
 N9mM3dYwHNkygNGoK4XqGtRbft/jFgk1mM4gP+4BclTcEhbKR76dzKJrkog1AcLryxOvOkVpBQD
 0zqf9B5GYMuD1tH9rBvuwVpbNC58zpFgzFOUB5KDRIVdTwSEYnQ2UVTBdd44FG6wMjb9qN8h6HM
 p27jO5a60osVWQaTwZMLY5izR5ZmLl4Cluf+3/LRn19anRjMNtN4Rblsm+6hg++HLOMZ+YAitl0
 U64fN36nRD6XSixnM04clSGpzFLZQ2Jn9/AbZYlaTMt1zOcBKw8sAdFp8kWem0lEdCW8+pll3d4
 4d16UwsD6Tfn9uVj39GIyw55+EbjdGF34K3A6SiiZ7vth3OkIX679LD6vmK/NynB16uMUoPYcvo
 VWUZ+cM9J3OiQEmySUw==
X-Authority-Analysis: v=2.4 cv=TrVzFzXh c=1 sm=1 tr=0 ts=6b24f86a cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=c92rfblmAAAA:8 a=EUspDBNiAAAA:8 a=1_QmtBK7PyBu8Y27UPoA:9 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-ORIG-GUID: HBStr4-b04aPfxo8jSGyMCXuhlCm1h5e
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzNiBTYWx0ZWRfX851uDr3ARjgR
 P1nrDTnQ2HDpNnUhCykape6Psss0WHxRfWc7SF1Tr/jLD4S2ugAfkHkyrT4rUPZ5JjpsD7kTSd1
 JDlB61mBJUIfOYJ8htpN2TmJGVDUaU0=
X-Proofpoint-GUID: HBStr4-b04aPfxo8jSGyMCXuhlCm1h5e
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 spamscore=0 clxscore=1015 bulkscore=0
 lowpriorityscore=0 priorityscore=1501 impostorscore=0 phishscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180036

On 12/16/26 10:11 AM, Konrad Dybcio wrote:
> On 12/16/26 9:03 AM, Srinivas Kandagatla wrote:
>> From: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
>>
>> Add the V/I sense DAIs of the four WSA8845 speakers, the SoundWire VI
>> ports and the WSA macro VI capture DAIs to the WSA Playback link, for
>> speaker protection. The speakers now expose two DAIs, so give them a
>> '#sound-dai-cells' of 1 and address the playback DAI explicitly.
>>
>> The playback-side WSA SPKR codec DAIs sit next to the speaker-
>> protection VI capture-side DAIs on both WSA (left) and WSA2 (right)
>> buses on the same WSA Playback link. One MM1 playback open brings up
>> both chains via the machine driver's multi_direction_codecs flag; the
>> SP<->SP_VI control link in the topology handles the DSP-side pairing.
>>
>> Signed-off-by: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
>> Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
>> Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
>> ---
> 
> Sashiko has 2 concerns for each DT patch
> 
> https://sashiko.dev/#/message/20261216080323.19893-24-srinivas.kandagatla%40oss.qualcomm.com
that is going to be fixed in soundwire driver changes, i have not posted
that patch yet on the list.
Will do that soon.

--srini
> 
> Konrad

