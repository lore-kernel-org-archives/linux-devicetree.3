Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796038727;
	b=Fp0ttGCwMj+D54MQZGuf3sERKSkNeorUnh+MXdnHSP+C/MFq82txCMW4T9eLDQnTZFu3
	 GLLDrxx3AI/9f75s0ePShSj7kuSmiMysySiIFFirS6cyIAYSb69p/Vj4PYk7Lfafdjqew
	 vTDOgmuA8S4g9gAcemqp4V+a5YNEjr6mJUHAKgOz74RqWWEg/gGveSMMSsEQflJGCZifh
	 +l9Pjdj5T9CYl6FaAexAE+69X2QhAh225VarAuVNmlnUuwtvRTRp5MnLcs19OSrCP0cnA
	 qNVRLtWWTZC0WHQhRcKvvWHnDQXL5Wb+bAcSfT4JKdTuakPBUzXTdyJam3gHMPaeYpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796038727;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=qJCzfVTmEXlEVCx/RCB/PbGYekgcw9MzhJMBqbEpZtg=;
	b=cLVeFvTdlv1ZwxcnbxvR187Vg9RlmOmI5Sycl3VB6H926SxLotpKPgez5hgcrkL4wl9i
	 CELYsqtJfrbEOyCYlKiFweQ285yQiRUUWk2GfrRqXX+l/600udzSlgAyuq6OGRtOE7G7b
	 pq0lzBy08NzqzkKw9nT7Mo8yY0StwijGADxkaVFhOaii+LIjRbJhade1mo6LluoaElRK3
	 hzKxFtTwsR0AlNMjf53ROzttnuCdx3eXGlVxvvLKPMQKUUi8Ii/kEDuMw7WaRLdYTlGv/
	 gpJ2dHUM0B7QSeYLxCNicrLnhPQsDBYrgBHldLXvV4w8rQx1/wjycjBxA1QO+RmONUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="QQkps/TV";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="BOdJO7k/";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96FDD606A320
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 11:38:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96FDD606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QQkps/TV;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BOdJO7k/
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9UqqQ2375747
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 11:38:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	qJCzfVTmEXlEVCx/RCB/PbGYekgcw9MzhJMBqbEpZtg=; b=QQkps/TVnWD9LsRN
	Lk1E4REb46sW/f4Y8oLckkhgmtXcSfQnS4KzeLJUYUGn17Uo5G2k7zoSNeFiEPcA
	fSPLPBoBrLVAZkAba9/MBPFOZhDlDwx0QvHVLUhxWEwp69CkCISo+5BD1yCYvSbS
	bU/m26dJ1D4bBsincxopP+o5UART4CwdC4ObahvtRj0WhH/KeEWRG0IcvT9AkZeI
	hRR9D15rPE4ZzZWI0uwvNCdTpHo9CIx+NzS3YRxbCwzH3eNsGgMCshJnSNbsO3on
	8Igpxo6pGZtkXKa2lZI2V865/BUlBcGVSfJBjzi5IP/EAVqdIBI6sC3O649T939t
	Yh6JsQ==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j96c0rjw7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 11:38:45 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55dc507006bso10363861cf.1
        for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 03:38:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796038725; x=1796643525; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qJCzfVTmEXlEVCx/RCB/PbGYekgcw9MzhJMBqbEpZtg=;
        b=BOdJO7k/yELmJkyN1bPrXnJn7YJouv1R38Rk95pLWIU70CvVC5Y0owqScmqf3b6RNZ
         qIoga528JahtwdVzNcUKei6Ki4vGHjSqPbY5L7xotqK9LNlcv2WoAdJyG7DC4dXcdDG9
         ldq+f8MPoj+qI9r/DJ1RV7j0qSVD+hzo70g8SzYKG7Ml+QBe5m9LYmE+oU+ZsWIIds4b
         s5AGnFz9uzMIAIyFTXyL4sVTdKc29/cPAYu3z1yDTbJDCPSUDpoyl0UjANmuEmIK6f/X
         OSn6MVYiT+6f290OtLAevrDBPYjX0P/1fxExR6BhcoeJZwr2GyI4T0Gc85/zoTUedngp
         7TTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796038725; x=1796643525;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qJCzfVTmEXlEVCx/RCB/PbGYekgcw9MzhJMBqbEpZtg=;
        b=IAcjYHPd8gQ2ufI4ysHt3rr14ipMzPUIL7qXYvo6e2sezDBy/msqg5OeElsKbQKgVF
         XxRgw66P9fKqsdelbrL+abUryyS5IZieWjcLmVK87rSqHiJZDWCgtoGWveW3FnD13MJo
         YWyHV6CYOBB6ZIjPJhPR85uIORnSylij/Wdm2I3p34NeTRHTjAvIjNMuAkinc1AyQWq8
         Skfo58OA7GDvg/bQxIfJNB14xAMF4rfD1DIStC2DcZrRzfozpryUzWdWnzL2HOtY1E9M
         jgCndgRp4mPOf0DZEo1b22pPmnzWnlqwZPtV6QmYEfHdujbQu3ZDQBjK9Ex8KBeHRwa0
         ZyvQ==
X-Forwarded-Encrypted: i=1; AL+hErEi78ywX5p627Ll8g51oKEwrCuaYOzhMe9TjWrCL14YgjBYrl5nwDctdqLJBD4GZ25begKz9pXn9aek@vger.kernel.org
X-Gm-Message-State: APuU4Z80goqj9xgLAxCIlq78O68aIa6wxfuqIkGNmr+mTV+WsbCUQhbg
	89mHsnZNFddNfFLM5rf2z5HpFh797m3ewPpmPWSYPfP4XnQ2voKDx3wazGg2ZCNtYxKe+F4B5yJ
	/79lEjpS5sp24tI3EY3LGWQLtpTq7gPJX13sTO9Rs812NP+7SGOC4MaX6otTL2sbd
X-Gm-Gg: AZFdTZdp84ymTbp5pxOYEOwhatYDc0CwneoJDjPtQnl4uF0cSZgBxmv6rm3lh+Ve+dc
	K0d+0ZWszoFhVuzxElSgBLOU5ycpJFEa9QFTv2dbWgAI+v3Uvmq7yhEmdZ1/egjDWDi3YvbxNNK
	qNWWJ1429Ie5Z5o0V7Xdea2+1TbO7Dm5UIXNqzsOnB5+pRabjibZ96VzKwmbDtWBKo+k6LBYL5A
	/tfuj+EgrMzr0Z6wK2Y1lblqEnvrcy5XwKJQMjFMnHhZQtabwpVgFVVYcjs8P4t2msLZn9qgqUb
	H5Z7R989lHLKYT35qHWdIz2s3ZguAAtDiN3TP7dTkw/+n/qkMkh3wrMKDLblBTHLv2+SR1BYGSR
	YXGpN2f+4NJ6UA70VKJ8UJrnErDbNrkppzgVgtGY3I+ChO5uNOVvofkYbga4NAolH7bF2U1k=
X-Received: by 2002:a05:622a:22ca:20b0:55d:3123:cc62 with SMTP id d75a77b69052e-55d768889bdmr551503611cf.1.1796038724806;
        Mon, 30 Nov 2026 03:38:44 -0800 (PST)
X-Received: by 2002:a05:622a:22ca:20b0:55d:3123:cc62 with SMTP id d75a77b69052e-55d768889bdmr551503171cf.1.1796038724342;
        Mon, 30 Nov 2026 03:38:44 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513b003eacsm1131136266b.81.2026.11.30.03.38.42
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 03:38:43 -0800 (PST)
Message-ID: <a9e9895e-0f70-4371-a4cc-09013ce5b6c0@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 12:38:41 +0100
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
Subject: Re: [PATCH v3 0/7] arm64: dts: qcom: lemans-draco-evk: Add display
 panel overlays
To: Mohit Dsor <mohit.dsor@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, venkata.valluru@oss.qualcomm.com,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Vishnu Saini <vishnu.saini@oss.qualcomm.com>,
        Anand Tiwari <anand.tiwari@oss.qualcomm.com>
References: <20261126-draco-evk-display-v3-0-6864d09e916f@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261126-draco-evk-display-v3-0-6864d09e916f@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: xQzg5o6WMejTCapdTQ-xOWEL1uhAFSIb
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA0NiBTYWx0ZWRfX4WqbWkk8Wrk3
 bCBBipgML0oPcY0cZSuqESRq/ncqF8ncp8FIq+fAVdVyJmAlijPdPosgQHK23E3uPjobo6wdfqw
 Ckf3frWWC98/ZUh6l9jCuL8ipo39nD4=
X-Authority-Analysis: v=2.4 cv=OvnaWC/t c=1 sm=1 tr=0 ts=6b0d6045 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=vUCnnoZqDB26peMukKcA:9 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA0NiBTYWx0ZWRfX9e0Zs5hKqpOY
 6q/Y1jG6pC713h0dkzzUINdrdvRinZyOLd8N6J0Bovr2WhuX4dcA28WpHRsnlQJBsVR7ASRhNVX
 IVc98UOreEed22hJON/lNBAvYADSQ/RWXXVWve2UoedUI+4vjYfdtyEPp1uUa6Tjlo6bPmfrrIc
 8Y3ie8rbvPkd5M6dfPRb+wzXX75itgtZG4KSp4oHtv+9wapJ6Yo1wHdnKDfNHZnm8TN09h5Xbmh
 BsAKVcDp4aF+k0imdpsZ84z+QONMPzO0PPS8Mc0QD/tuJKjEI+lJvsbLDvOzan+1WqtMzHQVXfr
 +r+zbm8ZUQO4BhPVzPODIbcO9vTXXlsFh131WlUb3slzDwzbrhRBn8uxyh6p5Eu2XtaP5MjwwE8
 v9Lb4+vmHkAb15rgaWy8IdCQCA/8JPvDWk0dmSbqP1DfCvIsPNUP8We81WqCmaW2r8uQGFUBcof
 7t1oTujXg6NJ8FH431A==
X-Proofpoint-ORIG-GUID: xQzg5o6WMejTCapdTQ-xOWEL1uhAFSIb
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 priorityscore=1501 malwarescore=0 clxscore=1015 suspectscore=0
 lowpriorityscore=0 adultscore=0 impostorscore=0 spamscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300046

On 11/26/26 9:32 AM, Mohit Dsor wrote:
> The Qualcomm SA8775P/QCS9100 (LeMans) SoC card is mounted on the
> Draco EVK carrier card. The DSI0 interface from the SoC card is
> routed to either the 22-pin DSI connector on the carrier card named
> JDISP1 DSI0 or to the DSI0_B2B connector, through a MUX which can
> be selected by a hardware DIP switch. There are multiple daughter
> cards designed that can be connected to this B2B connector.
> 
> The below B2B display interface is enabled by default in the base DTB:
>   - DSI-to-HDMI using the LT9611UXD daughter card
> 
> The following overlay DTs are added for additional display
> configurations:
>   - lemans-draco-evk-dlc0697-dsi: DLC DLC0697 DSI panel with DLC
>     daughter card
>   - lemans-draco-evk-raspberrypi-dsi-7inch: Raspberry Pi 7-inch DSI
>     panel with touch via the 22-pin DSI connector
>   - lemans-draco-evk-waveshare-dsi-8inch: Waveshare 8-inch DSI panel
>     with touch via the 22-pin DSI connector
>   - lemans-draco-evk-lvds-auo,g133han01: AUO G133HAN01 LVDS panel
>     with LVDS daughter card
> 
> These overlays are applied on top of the lemans-draco-evk base DTB.
> 
> Changes in v3:
> - Fix node sequence order in lemans-draco-evk.dts: sort i2c1 alias
>   alphabetically, place HDMI connector and bridge regulator nodes in
>   correct order, and move &mdss0_dsi0/out/phy nodes to their
>   alphabetical position (after &mdss0_dp1_phy)
> - Link to v2: https://lore.kernel.org/all/20261126-draco-evk-display-v2-0-95395c5ee387@oss.qualcomm.com/

Please hold off resending this until the base DT for this board is
merged. We can't really do anything beforehand.

Help your colleagues by reviewing their changes and/or leaving
tested-by changes on their patches

Konrad
