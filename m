Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797856289;
	b=NAcSN6cyunkcKAgBp+ABtrEldDC6sPm0uBPkdWKf/OQAxxEKgNmsMDTtcV51QJ5hOkOJ
	 toXTRdrWn4pvOmcMT4VI43Bg0dii+w0g0ZhWpXt0YyI1xbvWZqAqVh+zIJzu00xbuphmg
	 v8Rpy1eGp9sZGUVRDm8Ls9i3NCkEyjxIUrlubkLYx65tMjRwti3LPnYEFIHiXq1gmWjtT
	 ku9+JRDLkmDJTffEiMMDBS6u3TVgOJ5MF0av4biFbSpX5Qyk/+t3/wbTmkfWpdmGbxkHY
	 FpTC7Fj4RoOG5e5CRDsq1QOQ3tDNqYBqk81oyaO1kM3zQ4PuMgTrfDkZyYL7f1qryLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797856289;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=3d8dS8Tgb1zOXwmcEVLZp7ZombFOCdGJfzSDsvzfhEM=;
	b=Y+tGun132AjLLhDs7eOkTFZoA+/wjhuuV4ZPri9hE55f2HickJECytSFQTvGm0E/xlHP
	 rADXNNQPc0TpEHJuQpg7nxpaaFa4ereck1OBnSSlaAN7gDTL/Rfz8bfdfm2J7aiSF/s5+
	 KsDFby5qsrzNnfynnjOGkXjcj5lv2gb5UdTl+FNbNgMQKTWeGQD/d9bJH9wcJtUZjS9kd
	 Zwdl6aj/iJjD4eQGXj6GW1jr4SKXmX86TwEjRV1p3R6xXd+LtuB6NUs/5sPviotVcCqwx
	 XnOL0PWOeazp4g6ezxtJ0AbPDkUI+Gxpc5QviJB9weVAPY1t6OHe+NpbjkyT053aIMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YLL4cfEH;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NmOEHKq0;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 334DC606A334
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 12:31:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 334DC606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YLL4cfEH;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NmOEHKq0
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBUxtO1885950
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 12:31:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	3d8dS8Tgb1zOXwmcEVLZp7ZombFOCdGJfzSDsvzfhEM=; b=YLL4cfEHjzsk5xRN
	xPDMB3kT/KJB94BUrdFYR9Ydtqq+Fgf4IldSBtB4YbIbvJgeIOq6twotI38zy/yc
	tpgGXwfwz7qFYepU2XvwjPV9oDP8eJ09KUiTLPccmAA0ENNtNRRO2mZBhDbYOzIq
	msx7dRzJpC/07NOJZGcquw/49NnRszIAkGw5d8ENgS+9SpGC/UU01ZEFBcpr/mwg
	Ry6hG7vLPllpMAPJWVtpKBeS9kAZbHRKEEmXuoSHfOZEnz35/ciLXgzDrPFsMaMa
	lDtq7LgXpcKTzpK9GZQ4FbrxTvxrOeP+HV8K6xA80ZUTXmrotG22d/1JCBfiKAlQ
	Rq9bhA==
Received: from mail-vk1-f200.google.com (mail-vk1-f200.google.com [209.85.221.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq16xgnj3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 12:31:27 +0000 (GMT)
Received: by mail-vk1-f200.google.com with SMTP id 71dfb90a1353d-5f04d6b4736so155588e0c.2
        for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 04:31:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797856286; x=1798461086; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3d8dS8Tgb1zOXwmcEVLZp7ZombFOCdGJfzSDsvzfhEM=;
        b=NmOEHKq0ofOW6XWk28Bm8uSHfsJmEJpJqrzfMwoluZD59uTKepx4me29IGRPuBosMO
         BnxK5bp7KxBGCqGALjACOD/FzAdstEumVKr+qBKyebsoq8/c80xOF/LPOqxzVGh2weok
         jJb0gAFgw7aC3vuPPA3gnKSqPBQjqbXEXXNY9FFyjUFJjlHoydtHtw76qt5UftXSW4Z+
         yKU6WnOG1FJsb5F2TVr4A6rSSgwEWXAciCR+RCVOWEjHTHtZAAPV1aoRD/Ga5ku3NmDw
         ugNmZ131hlQnhVezmo+TxR5bw2CrosjPwVmyLID0DzGxPpfRefwFXctsW02gGynVdlR7
         A09Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797856286; x=1798461086;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3d8dS8Tgb1zOXwmcEVLZp7ZombFOCdGJfzSDsvzfhEM=;
        b=lD5CQ8V6CQMXBe8WgCehiEtEEQbcaT5XDJFDAvQDnoo4joCZgGE5oubnsgHq6DdReD
         AWzJb5rVTLClz9KQTM371ilaHUJZbdYrlPW0mgOOG9UszbAULNCQMClAz14TChRZ3ePl
         oeTisVWEYVBrWH1gIY/xOMui+gJUPdBMHnk//9cSg/lmr/sGUt2HBqcVPD5ltSjR2jy7
         AcMuBfhHlpWjczpsk5hV2g8z7xs53+G3GwrNpRKv1zO9iQsVDeSxjXnTcF/LLUrUotIK
         OMzPwBX4FyYy+8boLpJGc6a/gU/9x3rNR2GFijvmb2hhVASSQ/kcDlnqK3YPG3AdIgU0
         XoFg==
X-Forwarded-Encrypted: i=1; AL+hErHbfzgpHv211oF1cLyqsvG4avdViHx48BLaT5e3OUEAYtJkxtg15ESosmWw6dV07QyDKu376h5b94I3@vger.kernel.org
X-Gm-Message-State: AB4q+uGzojuA72lC7apAQR6BWxpZiZ+28W5/Xee15H7Mpm5fRwX2aHgl
	senWl0uMpa9MDyepxmINhcdg100yTDD7GrajIMggLi218g3m6lpgmz258AqN49fmovfhxN/YrmF
	z5Qo8cgmTi7nCpyPW3EUDJsiBSuwd5bXEMQfRNTBiehhrVV7Z8TMIvjYxlfPUBgI7
X-Gm-Gg: AZFdTZelvULtq7dQgFkMwaV57FYrmUyggzm9nHAkFlqGJ65xShk18hedUbeXgv1f1Sw
	464XyueK8VOaSm3He/shlYchPYhLSDzMt+IGe10xVNOmfmMK9mXxtsnvH7eeDsBxkbwbeeYvLH3
	w80g9xw3dmrGdzOfwoHguKt41nKK4k7W8JwA/kXDQXWs75DCJi9TIXR413yrNoh0Mcxnv4qIr1W
	DXqzx9O6tHzIOrPNiXRDXmg1hJrbEGwWeEZCDvkRRRS0T76c8+rLyym4S2z+F495IVyJtc6ZzDd
	aOWxasswINVOMJJp3DVXgsh3nSN1Cgv7MaFii28C/EKJIRNtJXFtqVsYsVVNstLiQjtvWjzckBV
	tXYxZtic/FxiI07g4vpEXj3067lA+Pg7Ig8GvMuL2PQBmEiZkcryd1g4q0fuJqFAR/btLfRejpF
	uhkQd1Ow==
X-Received: by 2002:ac5:c00d:0:20b0:5f1:d75e:cf63 with SMTP id 71dfb90a1353d-5f1d88bece7mr1483599e0c.2.1797856286456;
        Mon, 21 Dec 2026 04:31:26 -0800 (PST)
X-Received: by 2002:ac5:c00d:0:20b0:5f1:d75e:cf63 with SMTP id 71dfb90a1353d-5f1d88bece7mr1483538e0c.2.1797856285942;
        Mon, 21 Dec 2026 04:31:25 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a65ec44sm164757366b.80.2026.12.21.04.31.22
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 04:31:25 -0800 (PST)
Message-ID: <d415e1dd-831a-422c-bfb2-e0d3757e1955@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 13:31:21 +0100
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
Subject: Re: [PATCH 2/8] arm64: dts: qcom: pmk8350: Add clkdiv node
To: Luca Weiss <luca.weiss@fairphone.com>, Lee Jones <lee@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Luca Ceresoli <luca.ceresoli@bootlin.com>,
        Robert Foss <rfoss@kernel.org>,
        Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
        Jernej Skrabec <jernej.skrabec@gmail.com>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, mfd@lists.linux.dev,
        devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org,
        linux-kernel@vger.kernel.org
References: <20261218-px8618-v1-0-ec6569ea3b1c@fairphone.com>
 <20261218-px8618-v1-2-ec6569ea3b1c@fairphone.com>
 <c43cb8fc-5cfb-4237-8746-4d5ae7cb6389@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <c43cb8fc-5cfb-4237-8746-4d5ae7cb6389@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=NZ5zRGD4 c=1 sm=1 tr=0 ts=6b291c1f cx=c_pps
 a=wuOIiItHwq1biOnFUQQHKA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=6H0WHjuAAAAA:8 a=5r7Jmcao08ynBwTH8FQA:9 a=QEXdDO2ut3YA:10
 a=XD7yVLdPMpWraOa8Un9W:22 a=Soq9LBFxuPC4vsCAQt-j:22
X-Proofpoint-ORIG-GUID: 9IoGFO9Ok4AV-56FgJGp4KZYvTgpFHAD
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzMSBTYWx0ZWRfX/ttuW4tcriE/
 gcgVlJdOmMIHL0JsL/JaGM+BTpbj5wKWAAkDUD+k6g8Q7OKN8c1CAHwlVc8QPi6APNuQFVHI1pc
 0Y41wa0h+sKbn+eSMao0tl8GDbFj1d9p9VpmM1ZO+5/YWM+48eeKSiLCJ9GDfeliH/hgZ1DQCQS
 3Pn1/vrvmTS5kGKGvTycF7Y/emqIUVg6O4JWhVc8EeH+Wl3RXXIl+KZTkW8mEqFFhWMXCp8nyY5
 DrJVPWWyml480wncWXXE/2wuMmYiYsYRKaph/wgKfjEhDBa7AvX4h9/WZ1f/SXn3JzqkQ6ip+LJ
 PaaFpSICc1QwXC72AJrPRx/8hayXCsLHebFboj4V0UT0JQ5RNUr+JzSdgLVqiD3fqt6aMfeV10f
 ajlOm8kbFqgl3dT1LxG1BDAhhnk5TJVqDZ61BV50jbR5nuSxRKNmpbPaq/RETb2I2JL8dnvNxG+
 q0cvqDto6c04aqq75eg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzMSBTYWx0ZWRfX9ebaTDYUNCy4
 2MXfNGk4VisguWGKKsSt0OOGfre4C8CIF63YfWKo3F0LQgrjRRW3aEmdcQ1MzLXQquWEWHGvW8x
 cBZimoNr4g2lbSqIGzn6BJh/qL5AITk=
X-Proofpoint-GUID: 9IoGFO9Ok4AV-56FgJGp4KZYvTgpFHAD
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 suspectscore=0 bulkscore=0
 clxscore=1015 malwarescore=0 phishscore=0 adultscore=0 spamscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612210031

On 12/21/26 1:29 PM, Konrad Dybcio wrote:
> On 12/18/26 5:39 PM, Luca Weiss wrote:
>> Add a node for the DIV_CLK1 block found on the PMK8350. This clock
>> output can be muxed on GPIO_01 (special function 1) or GPIO_03 (special
>> function 2).
>>
>> Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
>> ---
>>  arch/arm64/boot/dts/qcom/pmk8350.dtsi | 10 ++++++++++
>>  1 file changed, 10 insertions(+)
>>
>> diff --git a/arch/arm64/boot/dts/qcom/pmk8350.dtsi b/arch/arm64/boot/dts/qcom/pmk8350.dtsi
>> index 565752af2204..b846af3f5ec3 100644
>> --- a/arch/arm64/boot/dts/qcom/pmk8350.dtsi
>> +++ b/arch/arm64/boot/dts/qcom/pmk8350.dtsi
>> @@ -68,6 +68,16 @@ pmk8350_adc_tm: adc-tm@3400 {
>>  			status = "disabled";
>>  		};
>>  
>> +		pmk8350_clkdiv1: clock-controller@5e00 {
>> +			compatible = "qcom,spmi-clkdiv";
>> +			reg = <0x5e00>;
>> +			#clock-cells = <1>;
>> +			/* 'clocks' need to be set to XO (rpmcc/rpmhcc) in the consumer */
>> +			clock-names = "xo";
> 
> I think we can skip the -names here in bindings
> 
>> +			qcom,num-clkdivs = <1>;
> 
> This should be a hardware fact (# of instances of this block)

Or put another way, we could do it like SDAM and have a number of
node like this, perhaps

Konrad
